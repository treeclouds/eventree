const pool = require('../../config/connect');

module.exports = {
    getAvailable: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            const { id } = req.user;

            const survey = await connect.query(`
                SELECT 
                    COUNT(id) AS total 
                FROM 
                    tbl_user_survey WHERE user_id = $1 AND status = $2 
            `, [id, 'AVAILABLE']);

            return res.status(200).send({
                status: true,
                message: "SUCCESS",
                count: survey.rows[0].total,
                thumbnail: 'souvenir.png',
            });
        } catch (e) {
            console.log(e);
            return res.status(500).send({
                status: false,
                message: 'Server failure!',
            });
        } finally {
            await connect.release();
        }
    },
    getList: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            const { id } = req.user;
            let query = ` SELECT 
                    tbl_user_survey.survey_id AS id,
                    tbl_user_survey.status AS status,
                    tbl_survey.is_required AS is_mandatory,
                    tbl_programs.title_en AS program_name,
                    tbl_programs.image AS program_image
                FROM 
                    tbl_user_survey 
                LEFT JOIN
                    tbl_survey
                ON  
                    tbl_survey.id=tbl_user_survey.survey_id
                LEFT JOIN
                    tbl_programs
                ON  
                    tbl_programs.id=tbl_survey.program_id
                WHERE user_id = $1   `;

            const surveyPending = await connect.query(query + 'AND status = $2', [id, 'PENDING']);

            const surveyAvailable = await connect.query(query + `AND (status = $2 OR status = $3)`, [id, 'AVAILABLE', 'COMPLETED']);

            return res.status(200).send({
                status: true,
                message: "SUCCESS",
                data: {
                    pending: surveyPending.rows,
                    available: surveyAvailable.rows
                }
            });
        } catch (e) {
            console.log(e)
            return res.status(500).send({
                status: false,
                message: "Server failure!",
            });
        } finally {
            await connect.release();
        }
    },
    getDetail: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            const { id } = req.params;

            const survey = await connect.query(`
                SELECT 
                    tbl_programs.title_en AS program_name,
                    tbl_programs.image AS program_image,
                    tbl_survey.finish_message_title_en AS finish_message_title,
                    tbl_survey.finish_message_description_en AS finish_message_description,
                    tbl_survey.is_required AS is_mandatory
                FROM 
                    tbl_survey 
                LEFT JOIN
                    tbl_programs
                ON
                    tbl_programs.id = tbl_survey.program_id
                WHERE tbl_survey.id = $1    
            `, [id]);

            const userSurvey = await connect.query(`
                SELECT status FROM tbl_user_survey WHERE survey_id = $1 AND user_id = $2    
            `, [id, req.user.id]);

            const surveyQuestion = await connect.query(`
                SELECT
                    id,
                    question_en AS question,  
                    option_question_en AS options,
                    type
                FROM
                    tbl_survey_question
                WHERE 
                    survey_id = $1
            `, [id]);

            return res.status(200).send({
                status: true,
                message: "SUCCESS",
                data: {
                    survey: survey.rows[0] ?? null,
                    question: surveyQuestion.rows,
                    status: userSurvey.rows[0].status
                }
            });

        } catch (e) {
            return res.status(500).send({
                status: false,
                message: "Server failure!",
            });
        } finally {
            await connect.release();
        }
    },
    submitAnswer: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            const { id } = req.params;
            const { answer } = req.body;

            for (let i = 0; i < answer.length; i++) {
                const e = answer[i];
                const checkQuestion = await connect.query(`
                    SELECT * FROM tbl_survey_question WHERE id = $1    
                `, [e.id]);

                if (checkQuestion.rowCount == 0) {
                    await connect.query(`
                        INSERT INTO tbl_survey_answer(survey_id, question_id, user_id, answer)
                        VALUES($1, $2, $3, $4)    
                    `, [
                        id,
                        e.id,
                        req.user.id,
                        e.value
                    ]);
                }
            }

            await connect.query(`
                UPDATE tbl_user_survey SET status = $1 WHERE survey_id = $2 AND user_id = $3    
            `, ['COMPLETED', id, req.user.id]);

            return res.status(200).send({
                status: true,
                message: 'SUCCESS'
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
    },
    getSurveyProgress: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            const { id } = req.user;

            const userSouvenir = await connect.query(`
                SELECT * FROM tbl_user_souvenir WHERE user_id = $1    
            `, [id]);

            const mandatorySurvey = await connect.query(`
                SELECT 
                    COUNT(tbl_survey.id) AS total_survey 
                FROM 
                    tbl_user_survey
                LEFT JOIN
                    tbl_survey
                ON
                    tbl_survey.id=tbl_user_survey.survey_id
                WHERE 
                    tbl_user_survey.user_id = $1     
                AND
                    tbl_survey.is_required = $2
                GROUP BY tbl_user_survey.id
            `, [id, true]);

            const completedSurvey = await connect.query(`
                SELECT 
                    COUNT(tbl_user_survey.id) AS total_survey 
                FROM    
                    tbl_user_survey
                WHERE 
                    user_id = $1
                AND 
                    status = $2
            `, [id, 'COMPLETED']);

            var total_mandatory = mandatorySurvey.rows[0] ? mandatorySurvey.rows[0].total_survey : 0;
            var total_completed = completedSurvey.rows[0] ? completedSurvey.rows[0].total_survey : 0;

            return res.status(200).send({
                status: true,
                message: 'SUCCESS',
                result: {
                    total_mandatory: total_mandatory,
                    total_completed: total_completed,
                    status_completed: total_mandatory == total_completed ? true : false,
                    souvenir_claimed: userSouvenir.rows[0] ? userSouvenir.rows[0].claimed : false,
                }
            });
        } catch (e) {
            return res.status(500).send({
                status: false,
                message: 'Server failure!',
            });
        } finally {
            await connect.release();
        }
    },
}