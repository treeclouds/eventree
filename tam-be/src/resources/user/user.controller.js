const pool = require('../../config/connect');
const bcrypt = require('bcryptjs');

module.exports = {
    getUserLists: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            const data = await connect.query(`
                SELECT * FROM tbl_users    
            `);

            return res.status(200).send({
                status: true,
                message: 'SUCCESS',
                result: data.rows,
            });
        } catch (e) {
            return res.status(500).send({
                status: false,
                message: "Server failure",
            });
        } finally {
            await connect.release();
        }
    },
}