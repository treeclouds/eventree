const pool = require('../../config/connect');
const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');

module.exports = {
    login: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            const { username, password } = req.body;
            const checkUsername = await connect.query(`
                SELECT * FROM tbl_users WHERE email ILIKE '%${username}%' OR phone ILIKE '%${username}%'    
            `);

            if (checkUsername.rowCount == 0) {
                return res.status(403).send({
                    status: false,
                    message: "Email or Phone is not registered!",
                });
            }

            const compPassword = await bcrypt.compare(password, checkUsername.rows[0].password);

            if (compPassword) {
                var token = jwt.sign(checkUsername.rows[0], process.env.SECRET_KEY);
                return res.status(200).send({
                    status: true,
                    message: 'success',
                    token,
                    user: checkUsername.rows[0] ?? null,
                });
            } else {
                return res.status(401).send({
                    status: false,
                    message: 'Password you entered is wrong!',
                });
            }
        } catch (e) {
            return res.status(500).send({
                status: false,
                message: "Server failure!",
            });
        } finally {
            await connect.release();
        }
    },
    checkUsername: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            const { username } = req.body;

            const check = await connect.query(`
                SELECT * FROM tbl_users WHERE email ILIKE '%${username}%' OR phone ILIKE '%${username}%'    
            `);

            if (check.rowCount > 0) {
                return res.status(200).send({
                    status: true,
                    message: "SUCCESS",
                });
            }

            return res.status(403).send({
                status: false,
                message: 'Username not registered!',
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
}