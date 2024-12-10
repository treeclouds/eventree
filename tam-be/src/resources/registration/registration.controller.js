const pool = require('../../config/connect');
const bcrypt = require('bcryptjs');

module.exports = {
    registerUser: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            console.log(req.body);
            const { fullname, email, phone, password, dealer, city, meal_preferences, parent_user, category, gender, company_id } = req.body;

            var passBcrypted = await bcrypt.hash(password, 10);

            const checkEmail = await connect.query(`
                SELECT * FROM tbl_users WHERE email ILIKE '%${email}%'       
            `);

            const checkPhone = await connect.query(`
                SELECT * FROM tbl_users WHERE phone ILIKE '%${phone}%'        
            `);

            if (checkEmail.rowCount > 0) {
                return res.status(200).send({
                    status: false,
                    message: 'Email already taken!',
                });
            }

            if (checkPhone.rowCount > 0) {
                return res.status(200).send({
                    status: false,
                    message: 'Phone already taken!',
                });
            }

            await connect.query(`
                INSERT INTO tbl_users(
                    fullname,
                    email,
                    phone,
                    password,
                    dealer,
                    city,
                    meal_preferences,
                    parent_user,
                    category,
                    gender,
                    company_id)
                VALUES($1, $2, $3, $4, $5, $6, $7, $8, $9, $10, $11)    
            `, [
                fullname,
                email,
                phone,
                passBcrypted,
                dealer,
                city,
                meal_preferences,
                parent_user,
                category,
                gender,
                company_id,
            ]);

            return res.status(200).send({
                status: true,
                message: 'SUCCESS',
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
}