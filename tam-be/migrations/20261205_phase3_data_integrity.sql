-- Phase 3: data integrity for survey, check-in, souvenir and import.
--
-- Run ONCE per database, BEFORE deploying the matching code:
--   * survey create/update writes tbl_survey_question.sort_order
--   * import uses ON CONFLICT on the three unique indexes below
--
--   psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -f migrations/20261205_phase3_data_integrity.sql
--
-- Take a backup first (pg_dump). Everything runs in one transaction: if any
-- step fails, nothing is changed.

BEGIN;

-- ---------------------------------------------------------------------------
-- 0. Report what is about to change
-- ---------------------------------------------------------------------------
SELECT 'duplicate survey answers (extra rows)' AS check,
       COALESCE(SUM(c - 1), 0) AS rows
FROM (SELECT COUNT(*) c FROM tbl_survey_answer
      GROUP BY user_id, question_id HAVING COUNT(*) > 1) d
UNION ALL
SELECT 'duplicate user_survey (extra rows)',
       COALESCE(SUM(c - 1), 0)
FROM (SELECT COUNT(*) c FROM tbl_user_survey
      GROUP BY survey_id, user_id HAVING COUNT(*) > 1) d
UNION ALL
SELECT 'answers whose question no longer exists',
       COUNT(*)
FROM tbl_survey_answer a
LEFT JOIN tbl_survey_question q ON q.id = a.question_id
WHERE q.id IS NULL;

SELECT s.name, s.total_claim AS recorded,
       (SELECT COUNT(*) FROM tbl_user_souvenir us
        WHERE us.souvenir_id = s.id AND us.claimed) AS actually_claimed
FROM tbl_souvenir s ORDER BY s.name;

-- ---------------------------------------------------------------------------
-- 1. Duplicate survey answers
--    Check-in used to reset COMPLETED surveys to AVAILABLE, so users submitted
--    again. Keep the FIRST answer per (user, question): that is the original
--    submission.
-- ---------------------------------------------------------------------------
DELETE FROM tbl_survey_answer a
USING (
    SELECT id,
           ROW_NUMBER() OVER (PARTITION BY user_id, question_id
                              ORDER BY created_at ASC, id ASC) AS rn
    FROM tbl_survey_answer
) ranked
WHERE a.id = ranked.id AND ranked.rn > 1;

-- ---------------------------------------------------------------------------
-- 2. Duplicate survey assignments: keep one row per (survey, user),
--    preferring COMPLETED, then the oldest.
-- ---------------------------------------------------------------------------
DELETE FROM tbl_user_survey us
USING (
    SELECT id,
           ROW_NUMBER() OVER (PARTITION BY survey_id, user_id
                              ORDER BY (status = 'COMPLETED') DESC, created_at ASC, id ASC) AS rn
    FROM tbl_user_survey
) ranked
WHERE us.id = ranked.id AND ranked.rn > 1;

-- A user who has answers for a survey has completed it.
UPDATE tbl_user_survey us
SET status = 'COMPLETED', updated_at = NOW()
WHERE us.status IS DISTINCT FROM 'COMPLETED'
  AND EXISTS (SELECT 1 FROM tbl_survey_answer a
              WHERE a.survey_id = us.survey_id AND a.user_id = us.user_id);

-- ---------------------------------------------------------------------------
-- 3. Souvenir counters: total_claim grew on every tap of the claim button.
--    Recompute from the per-user claimed flag.
-- ---------------------------------------------------------------------------
UPDATE tbl_souvenir s
SET total_claim = (SELECT COUNT(*) FROM tbl_user_souvenir us
                   WHERE us.souvenir_id = s.id AND us.claimed),
    updated_at = NOW();

-- ---------------------------------------------------------------------------
-- 4. Question order: new column, backfilled from creation order.
-- ---------------------------------------------------------------------------
ALTER TABLE tbl_survey_question ADD COLUMN IF NOT EXISTS sort_order integer;

UPDATE tbl_survey_question q
SET sort_order = ranked.rn - 1
FROM (
    SELECT id,
           ROW_NUMBER() OVER (PARTITION BY survey_id ORDER BY created_at ASC, id ASC) AS rn
    FROM tbl_survey_question
) ranked
WHERE q.id = ranked.id AND q.sort_order IS NULL;

-- ---------------------------------------------------------------------------
-- 5. Unique indexes
--    tbl_survey_answer (user_id, question_id): one answer per question.
--    The other three are the ON CONFLICT targets used by the user import.
-- ---------------------------------------------------------------------------
DO $$
BEGIN
    IF EXISTS (SELECT 1 FROM tbl_users WHERE parent_user IS NOT NULL
               GROUP BY fullname, parent_user HAVING COUNT(*) > 1) THEN
        RAISE EXCEPTION 'tbl_users has spouses with the same fullname under one parent_user; resolve them manually, then rerun';
    END IF;
    IF EXISTS (SELECT 1 FROM tbl_user_accommodation
               GROUP BY accommodation_id, user_id HAVING COUNT(*) > 1) THEN
        RAISE EXCEPTION 'tbl_user_accommodation has duplicate (accommodation_id, user_id) rows; resolve them manually, then rerun';
    END IF;
END $$;

CREATE UNIQUE INDEX IF NOT EXISTS ux_survey_answer_user_question
    ON tbl_survey_answer (user_id, question_id);
CREATE UNIQUE INDEX IF NOT EXISTS ux_user_survey_survey_user
    ON tbl_user_survey (survey_id, user_id);
CREATE UNIQUE INDEX IF NOT EXISTS ux_users_fullname_parent
    ON tbl_users (fullname, parent_user);
CREATE UNIQUE INDEX IF NOT EXISTS ux_user_accommodation_acc_user
    ON tbl_user_accommodation (accommodation_id, user_id);

-- ---------------------------------------------------------------------------
-- 6. Answers whose question was deleted (37 rows in the 30 Apr 2026 dump).
--    Their question was hard-deleted by the old survey editor and cannot be
--    recovered, but the answer still proves the user submitted the survey.
--    They are kept. To hide them, uncomment:
-- ---------------------------------------------------------------------------
-- UPDATE tbl_survey_answer a SET deleted_at = NOW()
-- WHERE NOT EXISTS (SELECT 1 FROM tbl_survey_question q WHERE q.id = a.question_id);

COMMIT;
