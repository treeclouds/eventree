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

router.post('/create', async (req, res, next) => {
    const connect = await pool.connect();
    try {
        var programPublic = 'public/program/';
        var settingPublic = 'public/setting_layout/';
        var dresscodePublic = 'public/dress_code/';
        const { title, description, address, venue, latitude, longitude, date, start_time, end_time, dress_code_description, rules } = req.body;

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

        const insertProgram = await connect.query(`
            INSERT INTO tbl_programs(title, description, address, venue, latitude, longitude, date, start_time, end_time, setting_layout, image)
            VALUES($1, $2, $3, $4, NULLIF($5, '')::DOUBLE PRECISION, NULLIF($6, '')::DOUBLE PRECISION, $7, $8, $9, $10, $11)  
            RETURNING id
        `, [
            title,
            description,
            address,
            venue,
            latitude,
            longitude,
            date,
            start_time,
            end_time,
            settingImage,
            programImage
        ]);

        if (dress_code_description && dressCodeImage) {
            await connect.query(`
            INSERT INTO tbl_program_dress_code(program_id, value, image)
            VALUES($1, $2, $3)    
        `, [insertProgram.rows[0].id, dress_code_description, dressCodeImage]);
        }
        var rules_parse = JSON.parse(rules);
        for (let i = 0; i < rules_parse.length; i++) {
            const e = rules_parse[i];
            await connect.query(`
                INSERT INTO tbl_program_rules(program_id, value)
                VALUES($1, $2)    
            `, [
                insertProgram.rows[0].id,
                e
            ]);
        }

        res.status(200).send({
            status: true,
            message: "Program submitted successfully!",
        });

        // req.flash('success', 'Program submitted successfully!');
        // res.redirect('/program');
    } catch (e) {
        next(e);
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
            var email = data['10'] ?? '';
            var phone = data['9'] ?? '';
            let idUser = '';
            const checkUser = await connect.query(`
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
                const accessPass = uuidv4().substring(0, 5).toUpperCase();
                await connect.query(`
                        INSERT INTO tbl_user_program(user_id, program_id, venue_gate, venue_seat, access_pass)
                        VALUES($1, $2, $3, $4, $5)    
                    `, [
                    insert.rows[0].id,
                    id,
                    e.__EMPTY_27 ?? '',
                    e.__EMPTY_29 ?? '',
                    accessPass
                ]);
            }
        }

        req.flash('success', 'Participat for program ' + program.rows[0].title + ' successfully imported!');
        return res.redirect('/program/detail/' + id);
    } catch (e) {
        next(e);
    }
});

module.exports = router;