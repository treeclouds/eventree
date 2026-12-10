const pool = require('../../config/connect');
const bcrypt = require('bcryptjs');
const { signAuthToken, signMagicToken, verifyToken, sanitizeUser } = require('../../config/jwt');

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
                var token = signAuthToken(checkUsername.rows[0].id);
                return res.status(200).send({
                    status: true,
                    message: 'success',
                    token,
                    user: sanitizeUser(checkUsername.rows[0]) ?? null,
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
                        var token = signAuthToken(checkUser.rows[0].id);
                        return res.status(200).send({
                            status: true,
                            message: 'success',
                            token,
                            user: sanitizeUser(checkUser.rows[0])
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
        } finally {
            connect.release();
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
            const decode = verifyToken(token);
            if (decode && decode.id) {
                await connect.query(`
                UPDATE tbl_users 
                SET login = $1, 
                    last_login = NOW() 
                WHERE id = $2
                `, [true, decode.id]);
                // Magic links never expire, so the page they land on (which users
                // bookmark or share) must not either. Links sent before tokens
                // became permanent-per-user land on the same URL. An expiring
                // session token is passed through, never upgraded.
                const landingToken = decode.exp ? token : signMagicToken(decode.id);
                return res.redirect(`${process.env.APP_URL}/login/magic/` + landingToken);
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