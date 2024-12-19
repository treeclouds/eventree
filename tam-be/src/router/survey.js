var express = require('express');
var router = express.Router();
const pool = require('../config/connect');

router.post('/create', async (req, res, next) => {
    const connect = await pool.connect();
    try {
        const { program_id, thank_message, thank_description, question } = req.body;

        const insertQuestion = await connect.query(`
            INSERT INTO tbl_survey(program_id, thank_message, thank_desc)
            VALUES($1, $2, $3)   
            RETURNING id 
        `, [
            program_id,
            thank_message ?? '-',
            thank_description,
        ]);

        var rules_parse = JSON.parse(question);
        for (let i = 0; i < rules_parse.length; i++) {
            const e = rules_parse[i];
            console.log(e);
            await connect.query(`
                    INSERT INTO tbl_survey_question(survey_id, question, type, option_question)
                    VALUES($1, $2, $3, $4::text[])    
                `, [
                insertQuestion.rows[0].id,
                e.question,
                e.type,
                e.answer.split(',').map(item => item.trim()),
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
    }
});

module.exports = router;