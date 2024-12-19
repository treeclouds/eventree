var express = require('express');
var router = express.Router();
const pool = require('../config/connect');
const path = require('path');
const { getRandFileName } = require('../config/rand_filename');
const checkFileIsExcel = require('../config/validate_excel');
const moveFile = require('../config/upload_file');
const { generateImportRequest } = require('../config/helpers');
var xlsx = require('xlsx');
const { v4: uuidv4 } = require('uuid');
const { sendMail } = require('../config/mailgun_helpers');
const jwt = require('jsonwebtoken');
const { user } = require('pg/lib/defaults');

router.post('/create', async (req, res, next) => {
    const connect = await pool.connect();
    try {
        var programPublic = 'public/program/';
        var settingPublic = 'public/setting_layout/';
        var dresscodePublic = 'public/dress_code/';
        const { title_id, title_en, description_id, description_en, address, venue, latitude, longitude, date, start_time, end_time, dress_code_description_id, dress_code_description_en, rules } = req.body;

        let programImage = null;
        let settingImage = null;
        let dressCodeImage = null;

        if (req.files) {
            const { program, setting, dress_code_image } = req.files;
            console.log(setting);
            if (program) {
                var randName = getRandFileName();
                var extension = path.extname(program.name);
                programImage = randName + extension;
                program.mv(programPublic + randName + extension);
            }
            if (setting) {
                var randName = getRandFileName();
                var extension = path.extname(setting.name);
                settingImage = randName + extension;
                setting.mv(settingPublic + randName + extension);
            }
            if (dress_code_image) {
                var randName = getRandFileName();
                var extension = path.extname(dress_code_image.name);
                dressCodeImage = randName + extension;
                dress_code_image.mv(dresscodePublic + randName + extension);
            }
        }

        const accessPass = uuidv4().substring(0, 5).toUpperCase();

        const insertProgram = await connect.query(`
            INSERT INTO tbl_programs(title_id, title_en, description_id, description_en, address, venue, latitude, longitude, date, start_time, end_time, setting_layout, image, access_pass)
            VALUES($1, $2, $3, $4, $5, $6, NULLIF($7, '')::DOUBLE PRECISION, NULLIF($8, '')::DOUBLE PRECISION, $9, $10, $11, $12, $13, $14)  
            RETURNING id
        `, [
            title_id,
            title_en,
            description_id,
            description_en,
            address,
            venue,
            latitude,
            longitude,
            date,
            start_time,
            end_time,
            settingImage,
            programImage,
            accessPass
        ]);

        console.log(accessPass);

        if (dress_code_description_id && dress_code_description_en && dressCodeImage) {
            await connect.query(`
            INSERT INTO tbl_program_dress_code(program_id, title_id, title_en, image)
            VALUES($1, $2, $3)    
        `, [insertProgram.rows[0].id, dress_code_description_id, dress_code_description_en, dressCodeImage]);
        }
        var rules_parse = JSON.parse(rules);
        for (let i = 0; i < rules_parse.length; i++) {
            const e = rules_parse[i];
            await connect.query(`
                INSERT INTO tbl_program_rules(program_id, title_id, title_en)
                VALUES($1, $2, $3)    
            `, [
                insertProgram.rows[0].id,
                e.id,
                e.en
            ]);
        }

        res.status(200).send({
            status: true,
            message: "Program submitted successfully!",
        });
    } catch (e) {
        req.flash('failure', e);
        res.redirect('/program');
    } finally {
        await connect.release();
    }
});

router.post('/import-participant/:id', async (req, res, next) => {
    const connect = await pool.connect();
    try {
        const { id } = req.params;
        const uploadPath = 'public/document/';
        let data = [];
        if (!req.files) {
            req.flash('failure', 'No file uploaded!');
            return res.redirect('/program/detail/' + id);
        }

        const { file } = req.files;

        var checkExtension = checkFileIsExcel(file.mimetype);

        if (!checkExtension) {
            req.flash('failure', 'File extension is not allowed!');
            return res.redirect('/program/detail/' + id);
        }

        const program = await connect.query(`
            SELECT * FROM tbl_programs WHERE id = $1    
        `, [id]);

        var randName = getRandFileName();
        var extension = path.extname(file.name);
        var fileImport = randName + extension;
        await moveFile(file, uploadPath + fileImport);

        var workbook = xlsx.readFile(uploadPath + fileImport);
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
            var email = e['10'] ?? '';
            var phone = e['9'] ?? '';
            console.log(email);

            var checkUser = await connect.query(`
                SELECT * FROM tbl_users WHERE email = $1 OR phone = $2  
            `, [email, phone]);

            if (checkUser.rowCount = 0) {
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
                idUser = insert.rows[0].id;

                await connect.query(`
                        INSERT INTO tbl_user_program(user_id, program_id, venue_gate, venue_seat)
                        VALUES($1, $2, $3, $4)    
                    `, [
                    insert.rows[0].id,
                    id,
                    e.__EMPTY_27 ?? '',
                    e.__EMPTY_29 ?? '',
                ]);
            } else {
                const checkProgram = await connect.query(`
                    SELECT * FROM tbl_user_program WHERE user_id = $1 AND program_id = $2    
                `, [
                    checkUser.rows[0].id,
                    id
                ]);

                if (checkProgram.rowCount == 0) {
                    await connect.query(`
                        INSERT INTO tbl_user_program(user_id, program_id, venue_gate, venue_seat)
                        VALUES($1, $2, $3, $4)    
                    `, [
                        checkUser.rows[0].id,
                        id,
                        e.__EMPTY_27 ?? '',
                        e.__EMPTY_29 ?? '',
                    ]);
                }
            }
        }

        req.flash('success', 'Participat for program ' + program.rows[0].title + ' successfully imported!');
        return res.redirect('/program/detail/' + id);
    } catch (e) {
        next(e);
    }
});

router.get('/invite-all/:id', async (req, res, next) => {
    const { id } = req.params;
    console.log(id);
    const connect = await pool.connect();
    try {
        const userProgram = await connect.query(`
            SELECT
                tbl_users.*
            FROM 
                tbl_user_program 
            LEFT JOIN
                tbl_users
            ON
                tbl_users.id = tbl_user_program.user_id
            WHERE program_id = $1    
        `, [id]);

        for (let i = 0; i < userProgram.rows.length; i++) {
            const e = userProgram.rows[i];
            var token = jwt.sign(e.id, process.env.SECRET_KEY);

            const mg = await sendMail([e.email], 'Berhasil invite!', 'YOURE INVITED!',
                ` <!DOCTYPE html>
            <html>
            <head>
            <title>Magic Link Login</title>
            <style>
            body {
              font-family: Arial, sans-serif;
              background-color: #f9f9f9;
              margin: 0;
              padding: 0;
            }
            .email-container {
              max-width: 600px;
              margin: 20px auto;
              background: #ffffff;
              border: 1px solid #ddd;
              border-radius: 8px;
              padding: 20px;
              box-shadow: 0 4px 8px rgba(0,0,0,0.05);
            }
            h1 {
              color: #333333;
            }
            p {
              color: #555555;
            }
            .btn {
              display: inline-block;
              padding: 10px 20px;
              margin-top: 20px;
              background-color: #007BFF;
              color: #ffffff;
              text-decoration: none;
              border-radius: 5px;
            }
            .btn:hover {
              background-color: #0056b3;
            }
            footer {
              margin-top: 20px;
              font-size: 12px;
              color: #777777;
            }
            </style>
            </head>
            <body>
            <div class="email-container">
            <h1>TAM Event Login</h1>
            <p>Hi ${e.fullname},</p>
            <p>Click the button below to securely log in:</p>
            <a href="${token}" class="btn">Log In Now</a>
            <p>If you didn't request this, you can safely ignore this email.</p>
            <footer>
              &copy; 2024 Eventree. All rights reserved.
            </footer>
            </div>
            </body>
            </html>
            `
            );
        }
        req.flash('success', 'Invitation has been sent!');
        return res.redirect('/program/detail/' + id);
    } catch (e) {
        req.flash('failure', e);
        return res.redirect('/program/detail/' + id);
    }
});

router.get('/invite/:id/:id_program', async (req, res, next) => {
    const { id, id_program } = req.params;
    const connect = await pool.connect();
    try {
        const userProgram = await connect.query(`
            SELECT 
                tbl_users.*
            FROM 
                tbl_user_program
            LEFT JOIN
                tbl_users
            ON
                tbl_users.id = tbl_user_program.user_id
            WHERE user_id = $1   AND tbl_user_program.program_id = $2
        `, [id, id_program]);

        var token = jwt.sign(userProgram.rows[0].id, process.env.SECRET_KEY);

        const mg = await sendMail([userProgram.rows[0].email], 'Berhasil invite!', 'YOURE INVITED!',
            ` <!DOCTYPE html>
        <html>
        <head>
        <title>Magic Link Login</title>
        <style>
        body {
          font-family: Arial, sans-serif;
          background-color: #f9f9f9;
          margin: 0;
          padding: 0;
        }
        .email-container {
          max-width: 600px;
          margin: 20px auto;
          background: #ffffff;
          border: 1px solid #ddd;
          border-radius: 8px;
          padding: 20px;
          box-shadow: 0 4px 8px rgba(0,0,0,0.05);
        }
        h1 {
          color: #333333;
        }
        p {
          color: #555555;
        }
        .btn {
          display: inline-block;
          padding: 10px 20px;
          margin-top: 20px;
          background-color: #007BFF;
          color: #ffffff;
          text-decoration: none;
          border-radius: 5px;
        }
        .btn:hover {
          background-color: #0056b3;
        }
        footer {
          margin-top: 20px;
          font-size: 12px;
          color: #777777;
        }
        </style>
        </head>
        <body>
        <div class="email-container">
        <h1>TAM Event Login</h1>
        <p>Hi ${userProgram.rows[0].fullname},</p>
        <p>Click the button below to securely log in:</p>
        <a href="${token}" class="btn">Log In Now</a>
        <p>If you didn't request this, you can safely ignore this email.</p>
        <footer>
          &copy; 2024 Eventree. All rights reserved.
        </footer>
        </div>
        </body>
        </html>
        `
        );

        req.flash('success', 'Invitation has been sent!');
        return res.redirect('/program/detail/' + id_program);
    } catch (e) {
        req.flash('failure', e);
        return res.redirect('/program/detail/' + id_program);
    }
});

router.post('/delete-participant/:id/:id_program', async (req, res, next) => {
    const { id, id_program } = req.params;
    const connect = await pool.connect();
    try {
        await connect.query(`
            DELETE FROM tbl_user_program WHERE user_id = $1 AND program_id = $2    
        `, [id, id_program]);

        req.flash('success', 'Participant has been deleted!');
        return res.redirect('/program/detail/' + id_program);
    } catch (e) {
        req.flash('failure', e);
        return res.redirect('/program/detail/' + id_program);
    }
});

router.post('/delete-program/:id', async (req, res, next) => {
    const connect = await pool.connect();
    try {
        const { id } = req.params;
        await connect.query(`
            DELETE FROM tbl_programs WHERE id = $1    
        `, [id]);

        await connect.query(`
            DELETE FROM tbl_user_program WHERE program_id = $1    
        `, [id]);

        req.flash('success', 'Program has been deleted!');
        return res.redirect('/program');
    } catch (e) {
        req.flash('failure', e);
        return res.redirect('/program');
    }
});

router.post('/add-participant/:id', async (req, res, next) => {
    const connect = await pool.connect();
    const { id } = req.params;
    try {
        let userList = req.body['userList[]'];

        if (!Array.isArray(userList)) {
            userList = [userList];
        }
        for (let i = 0; i < userList.length; i++) {
            const e = userList[i];
            const checkUserProgram = await connect.query(`
                SELECT * FROM tbl_user_program WHERE user_id = $1 AND program_id = $2    
            `, [e, id]);

            if (checkUserProgram.rowCount == 0) {
                await connect.query(`
                    INSERT INTO tbl_user_program(user_id, program_id)    
                    VALUES($1, $2)
                `, [e, id]);
            }
        }

        req.flash('success', 'Add participant success!');
        return res.redirect('/program/detail/' + id);
    } catch (e) {
        console.log(e);
        req.flash('failure', e);
        return res.redirect('/program/detail/' + id);
    } finally {
        await connect.release();
    }
});

module.exports = router;