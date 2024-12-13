const pool = require('../../config/connect');
const bcrypt = require('bcryptjs');
var xlsx = require('xlsx');
const path = require('path');
var express = require('express');
const { splitId, generateImportRequest } = require('../../config/helpers');
const { sendMail } = require('../../config/mailgun_helpers');
const jwt = require('jsonwebtoken');
const checkFileIsExcel = require('../../config/validate_excel');
const moveFile = require('../../config/upload_file');


module.exports = {
    importUser: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            let data = [];

            const { filename } = req.body;

            const filePath = path.join('public', 'document', filename);
            console.log(filePath);
            var workbook = xlsx.readFile(filePath);
            var sheet_name_list = workbook.SheetNames;
            console.log(sheet_name_list);

            for (let i = 0; i < sheet_name_list.length; i++) {
                const e = sheet_name_list[i];
                var datas = xlsx.utils.sheet_to_json(
                    workbook.Sheets[e]);

                for (let idx = 0; idx < datas.length; idx++) {
                    const e = datas[idx];
                    if (idx > 1 && e.__EMPTY_4 != null) {
                        data.push(e);
                    }
                }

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
                    RETURNING *
            `, fields);

                var token = jwt.sign(insert.rows[0], process.env.SECRET_KEY);

                //                 const mg = await sendMail([insert.rows[0].email], 'Berhasil invite!', 'YOURE INVITED!',
                //                     ` <!DOCTYPE html>
                // <html>
                // <head>
                //   <title>Magic Link Login</title>
                //   <style>
                //     body {
                //       font-family: Arial, sans-serif;
                //       background-color: #f9f9f9;
                //       margin: 0;
                //       padding: 0;
                //     }
                //     .email-container {
                //       max-width: 600px;
                //       margin: 20px auto;
                //       background: #ffffff;
                //       border: 1px solid #ddd;
                //       border-radius: 8px;
                //       padding: 20px;
                //       box-shadow: 0 4px 8px rgba(0,0,0,0.05);
                //     }
                //     h1 {
                //       color: #333333;
                //     }
                //     p {
                //       color: #555555;
                //     }
                //     .btn {
                //       display: inline-block;
                //       padding: 10px 20px;
                //       margin-top: 20px;
                //       background-color: #007BFF;
                //       color: #ffffff;
                //       text-decoration: none;
                //       border-radius: 5px;
                //     }
                //     .btn:hover {
                //       background-color: #0056b3;
                //     }
                //     footer {
                //       margin-top: 20px;
                //       font-size: 12px;
                //       color: #777777;
                //     }
                //   </style>
                // </head>
                // <body>
                //   <div class="email-container">
                //     <h1>Magic Link Login</h1>
                //     <p>Hi {{username}},</p>
                //     <p>Click the button below to securely log in:</p>
                //     <a href="{{magic_link}}" class="btn">Log In Now</a>
                //     <p>If you didn't request this, you can safely ignore this email.</p>
                //     <footer>
                //       &copy; {{year}} Your Company. All rights reserved.
                //     </footer>
                //   </div>
                // </body>
                // </html>
                // `
                //                 );
                /// 
                /// SEND EMAIL HERE
                /// 
            }

            return res.status(200).send({
                status: true,
                message: 'SUCCESS',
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
    uploadImportData: async (req, res, next) => {
        try {
            let uploaded = false;
            const uploadPath = 'public/document/';
            if (!req.files) {
                return res.status(500).send({
                    status: false,
                    message: 'No files uploaded!',
                });
            }

            var checkExtension = checkFileIsExcel(req.files.files.mimetype);

            if (!checkExtension) {
                return res.status(500).send({
                    status: false,
                    message: 'File extension is not recognized!',
                });
            }


            uploaded = moveFile(req.files.files, uploadPath + req.files.files.name);

            return res.status(200).send({
                status: true,
                message: 'SUCCESS',
                result: {
                    filename: req.files.files.name
                }
            });
        } catch (e) {
            return res.status(500).send({
                status: false,
                message: 'Server Failure!',
            });
        }
    },
}