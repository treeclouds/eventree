const pool = require('../../config/connect');
const bcrypt = require('bcryptjs');
var xlsx = require('xlsx');
const path = require('path');
var express = require('express');
const { splitId, generateImportRequest } = require('../../config/helpers');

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

            var workbook = xlsx.readFile(filePath);
            var sheet_name_list = workbook.SheetNames;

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
                    position,
                    type,
                    is_eligible_spouse)
                VALUES($1, $2, $3, $4, $5, $6, $7, $8, $9, $10, $11, $12, $13, $14)  
                ON CONFLICT (email) 
                DO UPDATE SET 
                    fullname = EXCLUDED.fullname,
                    phone = EXCLUDED.phone,
                    city = EXCLUDED.city,
                    category = EXCLUDED.category
                    RETURNING *
            `, fields);


                /// 
                /// SEND EMAIL HERE
                /// 
            }

            return res.status(200).send({
                status: true,
                message: 'SUCCESS',
            });
        } catch (e) {
            console.error('Error in importUser:', e);
            return res.status(500).send({
                status: false,
                message: 'Server failure!',
            });
        } finally {
            if (connect) {
                await connect.release();
            }
        }
    },
    registerUser: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            const { fullname, email, phone, password, dealer, city, parent_user, category, gender, company_name, company_branch } = req.body;

            var passBcrypted = await bcrypt.hash(password, 10);

            const checkEmail = await connect.query(`
                SELECT * FROM tbl_users WHERE email = $1       
            `, [email]);

            const checkPhone = await connect.query(`
                SELECT * FROM tbl_users WHERE phone = $1        
            `, [phone]);

            if (checkEmail.rowCount > 0) {
                return res.status(400).send({
                    status: false,
                    message: 'Email already taken!',
                });
            }

            if (checkPhone.rowCount > 0) {
                return res.status(400).send({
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
                    city,
                    meal_preferences,
                    parent_user,
                    category,
                    gender,
                    company_name,
                    company_branch,
                    position,
                    type,
                    is_eligible_spouse)
                VALUES($1, $2, $3, $4, $5, $6, $7, $8, $9, $10, $11, $12, $13, $14)    
            `, [
                fullname,
                email,
                phone,
                passBcrypted,
                company_name,
                city,
                parent_user,
                category,
                gender,
                company_name,
                company_branch,
                category,
                'MAIN',
                true
            ]);

            return res.status(200).send({
                status: true,
                message: 'SUCCESS',
            });
        } catch (e) {
            console.error('Error in registerUser:', e);
            return res.status(500).send({
                status: false,
                message: 'Server failure!',
            });
        } finally {
            if (connect) {
                await connect.release();
            }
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
            console.error('Error in uploadImportData:', e);
            return res.status(500).send({
                status: false,
                message: 'Server Failure!',
            });
        }
    },
}