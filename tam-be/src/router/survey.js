var express = require('express');
var router = express.Router();
const pool = require('../config/connect');
const { optionsToList } = require('../config/list_input');

// A checked box posts "true"; an unchecked one posts nothing.
const isChecked = (value) => value === true || value === 'true' || value === 'on';

// The form sends option arrays; see list_input.js for older comma strings.
const splitOptions = optionsToList;

const insertQuestion = (connect, surveyId, e, sortOrder) => connect.query(`
    INSERT INTO tbl_survey_question(survey_id, question_id, question_en, type, option_question_id, option_question_en, sort_order)
    VALUES($1, $2, $3, $4, $5::text[], $6::text[], $7)
    RETURNING id
`, [surveyId, e.questionID, e.questionEN, e.type, splitOptions(e.answerID), splitOptions(e.answerEN), sortOrder]);

router.post('/create', async (req, res, next) => {
    const connect = await pool.connect();
    try {
        const { program_id, finished_message_id, finished_message_en, finished_description_id, finished_description_en, question, is_required, survey_code } = req.body;

        await connect.query('BEGIN');

        const insertSurvey = await connect.query(`
            INSERT INTO tbl_survey(program_id, finish_message_title_id, finish_message_title_en, finish_message_description_id, finish_message_description_en, is_required, code)
            VALUES($1, $2, $3, $4, $5, $6, $7)   
            RETURNING id 
        `, [
            program_id,
            finished_message_id ?? '-',
            finished_message_en,
            finished_description_id,
            finished_description_en,
            isChecked(is_required),
            survey_code
        ]);

        var rules_parse = JSON.parse(question);
        for (let i = 0; i < rules_parse.length; i++) {
            await insertQuestion(connect, insertSurvey.rows[0].id, rules_parse[i], i);
        }

        const userProgram = await connect.query(`
            SELECT * FROM tbl_user_program WHERE program_id = $1    
        `, [program_id]);

        for (let i = 0; i < userProgram.rows.length; i++) {
            const e = userProgram.rows[i];
            await connect.query(`
                INSERT INTO tbl_user_survey(survey_id, user_id, status)
                VALUES($1, $2, $3)    
            `, [
                insertSurvey.rows[0].id,
                e.user_id,
                'PENDING'
            ]);
        }

        await connect.query('COMMIT');

        return res.status(200).send({
            status: true,
            message: "Program submitted successfully!",
        });
    } catch (e) {
        await connect.query('ROLLBACK').catch(() => {});
        console.log(e);
        return res.status(500).send({
            status: false,
            message: "Server failure!",
        });
    } finally {
        connect.release();
    }
});

router.post('/update/:id', async (req, res, next) => {
    const connect = await pool.connect();
    const { id } = req.params;
    try {
        const { program_id, finished_message_id, finished_message_en, finished_description_id, finished_description_en, question, is_required, survey_code } = req.body;

        const question_parse = JSON.parse(question);

        await connect.query('BEGIN');

        await connect.query(`
            UPDATE tbl_survey SET 
            finish_message_title_id = $1,
            finish_message_title_en = $2,
            finish_message_description_id = $3,
            finish_message_description_en = $4,
            is_required = $5,
            code = $6,
            updated_at = NOW()
            WHERE id = $7 
        `, [finished_message_id, finished_message_en, finished_description_id, finished_description_en, isChecked(is_required), survey_code, id]);

        // Questions are updated in place (keeping their id) instead of being
        // deleted and recreated, so existing answers keep their question.
        const existing = await connect.query(`
            SELECT id FROM tbl_survey_question WHERE survey_id = $1 AND deleted_at IS NULL
        `, [id]);
        const existingIds = new Set(existing.rows.map(r => r.id));
        const keptIds = [];

        for (let i = 0; i < question_parse.length; i++) {
            const e = question_parse[i];
            if (e.id && existingIds.has(e.id)) {
                await connect.query(`
                    UPDATE tbl_survey_question SET
                        question_id = $1,
                        question_en = $2,
                        type = $3,
                        option_question_id = $4::text[],
                        option_question_en = $5::text[],
                        sort_order = $6,
                        updated_at = NOW()
                    WHERE id = $7 AND survey_id = $8
                `, [e.questionID, e.questionEN, e.type, splitOptions(e.answerID), splitOptions(e.answerEN), i, e.id, id]);
                keptIds.push(e.id);
            } else {
                const inserted = await insertQuestion(connect, id, e, i);
                keptIds.push(inserted.rows[0].id);
            }
        }

        // Questions removed in the form are soft-deleted; their answers stay.
        await connect.query(`
            UPDATE tbl_survey_question SET deleted_at = NOW()
            WHERE survey_id = $1 AND deleted_at IS NULL AND NOT (id = ANY($2::uuid[]))
        `, [id, keptIds]);

        await connect.query('COMMIT');

        return res.status(200).send({
            status: true,
            message: "Program updated successfully!",
        });
    } catch (e) {
        await connect.query('ROLLBACK').catch(() => {});
        console.log(e);
        return res.status(500).send({
            status: false,
            message: "Server failure!",
        });
    } finally {
        await connect.release();
    }
});

router.post('/delete-survey/:id', async (req, res, next) => {
    const connect = await pool.connect();
    try {
        const { id } = req.params;

        await connect.query('BEGIN');
        await connect.query(`DELETE FROM tbl_user_survey WHERE survey_id = $1`, [id]);
        await connect.query(`DELETE FROM tbl_survey_question WHERE survey_id = $1`, [id]);
        await connect.query(`DELETE FROM tbl_survey WHERE id = $1`, [id]);
        await connect.query('COMMIT');

        req.flash('success', 'Deleted successfully!');
        res.redirect('/survey');
    } catch (e) {
        await connect.query('ROLLBACK').catch(() => {});
        console.log(e);
        req.flash('failure', 'Failed to delete survey');
        res.redirect('/survey');
    } finally {
        connect.release();
    }
});

module.exports = router;