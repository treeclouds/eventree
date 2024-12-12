const pool = require('../../config/connect');
const bcrypt = require('bcryptjs');
var xlsx = require('xlsx');
var express = require('express');
const { splitId, generateImportRequest } = require('../../config/helpers');
const { sendMail } = require('../../config/mailgun_helpers');


module.exports = {
    importUser: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            let data = [];
            var workbook = xlsx.readFile('data.xlsx');
            var sheet_name_list = workbook.SheetNames;
            for (let i = 0; i < sheet_name_list.length; i++) {
                const e = sheet_name_list[i];
                var datas = xlsx.utils.sheet_to_json(
                    workbook.Sheets[e]);

                datas.forEach(e => {
                    if (e.__EMPTY != null) {
                        data.push(e);
                    }
                });
            }

            for (let i = 0; i < data.length; i++) {
                const e = data[i];
                var fields = await generateImportRequest(e);

                const insert = await connect.query(`
                    INSERT INTO tbl_users(
                        fullname,
                        email,
                        phone,
                        password,
                        city,
                        meal_preferences,
                        parent_user,
                        category,
                        gender,
                        company_name,
                        company_branch,
                        position)
                    VALUES($1, $2, $3, $4, $5, $6, $7, $8, $9, $10, $11, $12)  
                    ON CONFLICT (email, phone) 
                    DO UPDATE SET 
                        fullname = EXCLUDED.fullname,
                        city = EXCLUDED.city,
                        category = EXCLUDED.category
                        RETURNING email, phone
                `, fields);

                console.log(insert.rows);
                /// 
                /// SEND EMAIL HERE
                /// 
            }

            const mg = await sendMail(['lutfi020117@gmail.com'], 'Berhasil invite!', 'YOURE INVITED!', '<b>Youre invited to eventree!</b>');

            return res.status(200).send({
                status: true,
                message: 'SUCCESS',
                result: [],
            });
        } catch (e) {
            console.log(e);
            return res.status(200).send({
                status: false,
                message: 'Server failure!',
            });
        } finally {
            await connect.release();
        }
    },
    registerUser: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            console.log(req.body);
            const { fullname, email, phone, password, dealer, city, parent_user, category, gender, company_id } = req.body;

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

            var passBcrypted = await bcrypt.hash(password, 10);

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
                null,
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