const pool = require('../../config/connect');

module.exports = {
    get: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            const data = await connect.query(`
                SELECT * FROM tbl_faq
                WHERE deleted_at IS NULL
                ORDER BY created_at DESC
            `);

            return res.status(200).send({
                status: true,
                message: 'SUCCESS',
                result: data.rows,
            });
        } catch (e) {
            return res.status(500).send({
                status: false,
                message: "Server failure!",
            });
        } finally {
            connect.release();
        }
    },
}