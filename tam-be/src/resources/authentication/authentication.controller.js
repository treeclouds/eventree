const pool = require('../../config/connect');
const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');

module.exports = {
    login: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            const { username, password } = req.body;

            const checkUsername = await connect.query(`
                SELECT * FROM tbl_users WHERE email = $1 OR phone = $1    
            `, [username]);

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
    loginAdmin: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            const { email, password } = req.body;
            const checkUser = await connect.query(`
                SELECT * FROM tbl_users WHERE email = $1 OR phone = $1
            `, [email]);

            if (checkUser.rowCount == 0) {
                return res.status(403).send({
                    status: false,
                    message: "User not found!",
                });
            } else {
                if (checkUser.rows[0].category == 'ADMIN' || checkUser.rows[0].category == 'SUPERADMIN') {
                    const compPassword = await bcrypt.compare(password, checkUser.rows[0].password);
                    
                    if (compPassword) {
                        var token = jwt.sign(checkUser.rows[0], process.env.SECRET_KEY);
                        return res.status(200).send({
                            status: true,
                            message: 'success',
                            token,
                            user: checkUser.rows[0]
                        });
                    } else {
                        return res.status(401).send({
                            status: false,
                            message: 'Password you entered is wrong!',
                        });
                    }
                } else {
                    return res.status(403).send({
                        status: false,
                        message: "Not allowed to access this route!",
                    });
                }
            }
        } catch (e) {
            return res.status(500).send({
                status: false,
                message: 'Server failure!'
            });
        }
    },
    checkUsername: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            const { username } = req.body;

            const check = await connect.query(`
                SELECT * FROM tbl_users WHERE email = $1 OR phone = $1    
            `, [username]);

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
    updateLogin: async (req, res, next) => {
        const connect = await pool.connect();
        const { token } = req.params;
        try {
            const decode = jwt.verify(token, process.env.SECRET_KEY, { ignoreExpiration: true });
            if (decode) {
                await connect.query(`
                UPDATE tbl_users 
                SET login = $1, 
                    last_login = NOW() 
                WHERE id = $2
                `, [true, decode.id]);
                console.log('https://app.toyotadealerconvention.com/login/magic/' + token);
                return res.redirect('https://app.toyotadealerconvention.com/login/magic/' + token);
            } else {
                return res.status(500).send({
                    status: false,
                    message: "Not authorized",
                });
            }
        } catch (e) {
            console.log(e);
            return res.status(500).send({
                status: false,
                message: "Not authorized",
            });
        } finally {
            connect.release();
        }
    },
}