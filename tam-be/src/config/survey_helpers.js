// After a check-in, open the program's surveys for the user. Surveys the user
// already COMPLETED are left alone: resetting them to AVAILABLE let users
// submit again and caused the duplicate answers found in prod.
const makeProgramSurveysAvailable = (connect, userId, programId) => connect.query(`
    UPDATE tbl_user_survey
    SET status = 'AVAILABLE', updated_at = NOW()
    FROM tbl_survey
    WHERE tbl_survey.id = tbl_user_survey.survey_id
      AND tbl_user_survey.user_id = $1
      AND tbl_survey.program_id = $2
      AND tbl_user_survey.status IS DISTINCT FROM 'COMPLETED'
`, [userId, programId]);

module.exports = { makeProgramSurveysAvailable };
