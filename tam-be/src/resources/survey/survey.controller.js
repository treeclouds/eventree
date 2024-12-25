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
}