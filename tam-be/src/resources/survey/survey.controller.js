const pool = require('../../config/connect');

module.exports = {
    getAvailable: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            const { id } = req.user;

            const survey = await connect.query(`
                SELECT * FROM tbl_user_survey WHERE user_id = $1    
            `, [id]);

            return res.status(200).send({
                status: true,
                message: "SUCCESS",
                count: survey.rowCount,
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
                WHERE user_id = $1  AND status = $2`;

            const surveyPending = await connect.query(query, [id, 'PENDING']);

            const surveyAvailable = await connect.query(query, [id, 'AVAILABLE']);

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
}