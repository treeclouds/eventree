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
                thumbnail: 'souvenir.jpeg',
            });
        } catch (e) {
            console.error('Error in getAvailable:', e);
            return res.status(500).send({
                status: false,
                message: 'Server failure!',
            });
        } finally {
            connect.release();
        }
    },
    getList: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            const { id } = req.user;
            const { lang } = req.query;
            let lang_query = ``;
            if (lang == 'id') {
                lang_query = `
                    tbl_programs.title_id AS program_name,
                `;
            } else {
                lang_query = `
                tbl_programs.title_en AS program_name,
            `;
            }
            let query = ` SELECT 
                    tbl_user_survey.survey_id AS id,
                    tbl_user_survey.status AS status,
                    tbl_survey.is_required AS is_mandatory,
                    ${lang_query}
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
            console.error('Error in getList:', e);
            return res.status(500).send({
                status: false,
                message: "Server failure!",
            });
        } finally {
            connect.release();
        }
    },
    getDetail: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            const { id } = req.params;
            const { lang } = req.query;
            let lang_query = ``;
            let question_query = ``;

            if (lang == 'id') {
                question_query = `
                    question_id AS question,  
                    option_question_id AS options,
                `;
                lang_query = `
                    tbl_programs.title_id AS program_name,
                    tbl_survey.finish_message_title_id AS finish_message_title,
                    tbl_survey.finish_message_description_id AS finish_message_description,
                `;
            } else {
                question_query = `
                question_en AS question,  
                option_question_en AS options,
            `;
                lang_query = `
                    tbl_programs.title_en AS program_name,
                    tbl_survey.finish_message_title_en AS finish_message_title,
                    tbl_survey.finish_message_description_en AS finish_message_description,
                `;
            }

            const survey = await connect.query(`
                SELECT 
                    ${lang_query}
                    tbl_programs.image AS program_image,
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
                    ${question_query}
                    type
                FROM
                    tbl_survey_question
                WHERE 
                    survey_id = $1 AND deleted_at IS NULL
                ORDER BY sort_order NULLS LAST, created_at, id
            `, [id]);

            return res.status(200).send({
                status: true,
                message: "SUCCESS",
                data: {
                    survey: survey.rows[0] ?? null,
                    question: surveyQuestion.rows,
                    status: userSurvey.rowCount > 0 ? userSurvey.rows[0].status : false
                }
            });

        } catch (e) {
            console.error('Error in getDetail:', e);
            return res.status(500).send({
                status: false,
                message: "Server failure!",
            });
        } finally {
            connect.release();
        }
    },
    submitAnswer: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            const { id } = req.params;
            const { answer } = req.body;

            // Validate input
            if (!answer || !Array.isArray(answer) || answer.length === 0) {
                return res.status(400).send({
                    status: false,
                    message: 'Invalid answer format',
                });
            }

            await connect.query('BEGIN');

            // Lock the user's survey row so two submits cannot both pass the
            // check below (this produced duplicate answers in prod).
            const userSurvey = await connect.query(`
                SELECT id, status FROM tbl_user_survey
                WHERE survey_id = $1 AND user_id = $2
                FOR UPDATE
            `, [id, req.user.id]);

            if (userSurvey.rowCount === 0) {
                await connect.query('ROLLBACK');
                return res.status(403).send({
                    status: false,
                    message: 'Survey is not assigned to this user',
                });
            }

            if (userSurvey.rows.some(r => r.status === 'COMPLETED')) {
                await connect.query('ROLLBACK');
                return res.status(409).send({
                    status: false,
                    message: 'Survey already submitted',
                });
            }

            // Validate all questions exist first
            const questionIds = answer.map(a => a.id);
            const validQuestions = await connect.query(`
                SELECT id FROM tbl_survey_question 
                WHERE id = ANY($1) AND survey_id = $2 AND deleted_at IS NULL
            `, [questionIds, id]);

            if (validQuestions.rowCount !== answer.length) {
                await connect.query('ROLLBACK');
                return res.status(400).send({
                    status: false,
                    message: 'Invalid question IDs provided',
                });
            }

            // Insert all answers
            for (let i = 0; i < answer.length; i++) {
                const e = answer[i];
                
                // Validate answer value exists
                if (typeof e.value !== 'string' || e.value.trim() === '') {
                    await connect.query('ROLLBACK');
                    return res.status(400).send({
                        status: false,
                        message: `Answer required for question ${e.id}`,
                    });
                }

                await connect.query(`
                    INSERT INTO tbl_survey_answer(survey_id, question_id, user_id, answer)
                    VALUES($1, $2, $3, $4)    
                `, [id, e.id, req.user.id, e.value]);
            }

            // Mark survey as completed
            await connect.query(`
                UPDATE tbl_user_survey SET status = $1 WHERE survey_id = $2 AND user_id = $3    
            `, ['COMPLETED', id, req.user.id]);

            await connect.query('COMMIT');

            return res.status(200).send({
                status: true,
                message: 'SUCCESS'
            });
        } catch (e) {
            await connect.query('ROLLBACK').catch(() => {});
            console.error('Error in submitAnswer:', e);
            return res.status(500).send({
                status: false,
                message: "Server failure!",
            });
        } finally {
            connect.release();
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
                    COUNT(*) as total_survey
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
            `, [id, true]);

            const completedSurvey = await connect.query(`
                SELECT
                    COUNT(tbl_user_survey.id) AS total_survey
                FROM
                    tbl_user_survey
                LEFT JOIN
                    tbl_survey
                ON
                    tbl_survey.id=tbl_user_survey.survey_id
                WHERE
                    tbl_user_survey.user_id = $1
                AND
                    tbl_user_survey.status = $2
            `, [id, 'COMPLETED']);

            var total_mandatory = mandatorySurvey.rows[0] ? mandatorySurvey.rows[0].total_survey : 0;
            var total_completed = completedSurvey.rows[0] ? completedSurvey.rows[0].total_survey : 0;

            return res.status(200).send({
                status: true,
                message: 'SUCCESS',
                result: {
                    total_mandatory: total_mandatory,
                    total_completed: total_completed,
                    status_completed: total_mandatory <= total_completed ? true : false,
                    souvenir_claimed: userSouvenir.rows[0] ? userSouvenir.rows[0].claimed : false,
                    souvenir_eligible: userSouvenir.rows[0] != null,
                }
            });
        } catch (e) {
            return res.status(500).send({
                status: false,
                message: 'Server failure!',
            });
        } finally {
            connect.release();
        }
    },
}