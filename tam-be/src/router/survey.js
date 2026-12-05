var express = require('express');
var router = express.Router();
const pool = require('../config/connect');

router.post('/create', async (req, res, next) => {
    const connect = await pool.connect();
    try {
        const { program_id, finished_message_id, finished_message_en, finished_description_id, finished_description_en, question, is_required, survey_code } = req.body;

        const insertQuestion = await connect.query(`
            INSERT INTO tbl_survey(program_id, finish_message_title_id, finish_message_title_en, finish_message_description_id, finish_message_description_en, is_required, code)
            VALUES($1, $2, $3, $4, $5, $6, $7)   
            RETURNING id 
        `, [
            program_id,
            finished_message_id ?? '-',
            finished_message_en,
            finished_description_id,
            finished_description_en,
            is_required ?? false,
            survey_code
        ]);

        var rules_parse = JSON.parse(question);
        for (let i = 0; i < rules_parse.length; i++) {
            const e = rules_parse[i];
            console.log(e);
            await connect.query(`
                    INSERT INTO tbl_survey_question(survey_id, question_id, question_en, type, option_question_id, option_question_en)
                    VALUES($1, $2, $3, $4, $5::text[], $6)    
                `, [
                insertQuestion.rows[0].id,
                e.questionID,
                e.questionEN,
                e.type,
                e.answerID.split(',').map(item => item.trim()),
                e.answerEN.split(',').map(item => item.trim()),
            ]);
        }

        const userProgram = await connect.query(`
            SELECT * FROM tbl_user_program WHERE program_id = $1    
        `, [program_id]);

        for (let i = 0; i < userProgram.rows.length; i++) {
            const e = userProgram.rows[i];
            console.log(e.user_id);
            await connect.query(`
                INSERT INTO tbl_user_survey(survey_id, user_id, status)
                VALUES($1, $2, $3)    
            `, [
                insertQuestion.rows[0].id,
                e.user_id,
                'PENDING'
            ]);
        }

        return res.status(200).send({
            status: true,
            message: "Program submitted successfully!",
        });
    } catch (e) {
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

        await connect.query(`
            UPDATE tbl_survey SET 
            finish_message_title_id = $1,
            finish_message_title_en = $2,
            finish_message_description_id = $3,
            finish_message_description_en = $4,
            is_required = $5,
            code = $6
            WHERE id = $7 
        `, [finished_message_id, finished_message_en, finished_description_id, finished_description_en, is_required, survey_code, id]);

        await connect.query(`
            DELETE FROM tbl_survey_question WHERE survey_id = $1    
        `, [id]);

        var question_parse = JSON.parse(question);
        for (let i = 0; i < question_parse.length; i++) {
            const e = question_parse[i];
            console.log(e.answerID);
            await connect.query(`
                    INSERT INTO tbl_survey_question(survey_id, question_id, question_en, type, option_question_id, option_question_en)
                    VALUES($1, $2, $3, $4, $5::text[], $6::text[])    
                `, [
                id,
                e.questionID,
                e.questionEN,
                e.type,
                e.answerID.split(',').map(item => item.trim()),
                e.answerEN.split(',').map(item => item.trim()),
            ]);
        }

        return res.status(200).send({
            status: true,
            message: "Program updated successfully!",
        });
    } catch (e) {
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

        await connect.query(`
            DELETE FROM tbl_survey WHERE id = $1    
        `, [id]);

        await connect.query(`
            DELETE FROM tbl_survey_question WHERE survey_id = $1    
        `, [id]);

        await connect.query(`
            DELETE FROM tbl_user_survey WHERE survey_id = $1    
        `, [id]);

        req.flash('success', 'Deleted successfully!');
        res.redirect('/survey');
    } catch (e) {
        req.flash('failure', e);
        res.redirect('/survey');
    } finally {
        connect.release();
    }
});

module.exports = router;