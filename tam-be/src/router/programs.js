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
const ejs = require('ejs');
const QRCode = require('qrcode');
const { uploadFile } = require('../config/upload_configuration');
const { generateQr } = require('../config/generate_qr');
const crypto = require('crypto');
const fs = require('fs');
const { publicFolderPath } = require('../../config');

router.post('/update/:id', async (req, res, next) => {
    const connect = await pool.connect();
    try {
        const { id } = req.params;
<<<<<<< HEAD
        const { title_id, title_en, description_id, description_en, address, venue, latitude, longitude, date, start_time, end_time, dress_code_description_id, dress_code_description_en, rules = '[]', program_id, rundown = '[]', dress_code_rules = '[]', information_id, information_en } = req.body;
=======
        const { title_id, title_en, description_id, description_en, address, venue, latitude, longitude, date, start_time, end_time, dress_code_description_id, dress_code_description_en, rules, program_id, rundown, dress_code_rules, information_id, information_en, dc_rules_id, dc_rules_en, program_rules_en, program_rules_id } = req.body;
>>>>>>> origin/lutfi-dev
        let programPublic = 'program/';
        let settingPublic = 'setting_layout/';
        let dresscodePublic = 'dress_code/';
        let programImage = null;
        let settingImage = null;
        let dressCodeImage = null;

        await connect.query(`BEGIN`);

        try {
            if (req.files) {
                const { program, setting, dress_code_image } = req.files;
                if (program) {
                    var randName = getRandFileName();
                    var extension = path.extname(program.name);
                    programImage = programPublic + randName + extension;
                    uploadFile(program, programImage);
                }
                if (setting) {
                    var randName = getRandFileName();
                    var extension = path.extname(setting.name);
                    settingImage = settingPublic + randName + extension;
                    uploadFile(setting, settingImage);
                }
                if (dress_code_image) {
                    var randName = getRandFileName();
                    var extension = path.extname(dress_code_image.name);
                    dressCodeImage = dresscodePublic + randName + extension;
                    uploadFile(dress_code_image, dressCodeImage);
                }
            }

<<<<<<< HEAD
            // Update program
=======
        const checkProgram = await connect.query(`
            SELECT * FROM tbl_programs WHERE id = $1    
        `, [id]);

        const program_rules_id_arr = program_rules_id.split(",").map(item => item.trim());
        const program_rules_en_arr = program_rules_en.split(",").map(item => item.trim());

        const updateProgram = await connect.query(`
            UPDATE tbl_programs SET 
            title_id = $1,
            title_en = $2,
            description_id = $3,
            description_en = $4,
            address = $5,
            venue = $6,
            latitude = $7,
            longitude = $8,
            date = $9,
            start_time = $10,
            end_time = $11,
            rules_id = $12,
            rules_en = $13
            WHERE id::TEXT = $14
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
            program_rules_id_arr,
            program_rules_en_arr,
            id
        ]);

        const checkInformation = await connect.query(`
            SELECT * FROM tbl_program_information WHERE program_id = $1    
        `, [id]);

        if (checkInformation.rowCount == 0) {
>>>>>>> origin/lutfi-dev
            await connect.query(`
                UPDATE tbl_programs SET 
                title_id = $1,
                title_en = $2,
                description_id = $3,
                description_en = $4,
                address = $5,
                venue = $6,
                latitude = $7,
                longitude = $8,
                date = $9,
                start_time = $10,
                end_time = $11,
                image = COALESCE($13, image),
                setting_layout = COALESCE($14, setting_layout)
                WHERE id::TEXT = $12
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
                id,
                programImage,
                settingImage
            ]);

            // Update or insert program information
            const checkInformation = await connect.query(`
                SELECT * FROM tbl_program_information WHERE program_id = $1    
            `, [id]);

            if (checkInformation.rowCount == 0) {
                await connect.query(`
<<<<<<< HEAD
                    INSERT INTO tbl_program_information(program_id, title_id, title_en)
=======
                    UPDATE tbl_programs SET qr_data = $1 WHERE id = $2    
                `, [generatedQR.key, id]);
                fs.unlinkSync(path.resolve(publicFolderPath, generatedQR.name));
            }), 3000);
        }


        if (programImage) {
            await connect.query(`
                update tbl_programs SET image = $1 WHERE id::TEXT = $2    
            `, [programImage, id]);
        }

        if (settingImage) {
            await connect.query(`
                update tbl_programs SET setting_layout = $1 WHERE id::TEXT = $2    
            `, [settingImage, id]);
        }

        if (dressCodeImage) {
            await connect.query(`
                UPDATE tbl_program_dress_code SET image = $1 WHERE program_id = $2    
            `, [dressCodeImage, id]);
        }

        await connect.query(`
            DELETE FROM tbl_program_rules WHERE program_id = $1  
        `, [id]);

        await connect.query(`
            DELETE FROM tbl_program_rundown WHERE program_id = $1  
        `, [id]);



        const programDressCode = await connect.query(`
            SELECT * FROM tbl_program_dress_code WHERE program_id = $1    
        `, [id]);
        const dc_rules_id_arr = dc_rules_id.split(",").map(item => item.trim());
        const dc_rules_en_arr = dc_rules_en.split(",").map(item => item.trim());
        console.log(dc_rules_id_arr);
        console.log(dc_rules_en_arr);
        if (programDressCode.rowCount == 0) {
            await connect.query(`
                INSERT INTO tbl_program_dress_code(program_id, title_id, title_en, image, rules_id, rules_en)
                VALUES($1, $2, $3, $4, $5, $6)    
            `, [id, dress_code_description_id, dress_code_description_en, dressCodeImage, dc_rules_id_arr, dc_rules_en_arr]);
        } else {
            await connect.query(`
                    UPDATE tbl_program_dress_code SET title_id = $1, title_en = $2, rules_id = $3, rules_en = $4
                    WHERE id = $5
                `, [dress_code_description_id, dress_code_description_en, dc_rules_id_arr, dc_rules_en_arr, programDressCode.rows[0].id]);

            if (dressCodeImage) {
                await connect.query(`
                        UPDATE tbl_program_dress_code SET image = $1
                        WHERE id = $2
                    `, [dressCodeImage, programDressCode.rows[0].id]);
            }
        }

        let rules_parse = null;

        if (rules.length > 0) {
            rules_parse = JSON.parse(rules);
        }

        let rundown_parse = null;

        if (rundown.length > 0) {
            rundown_parse = JSON.parse(rundown);
        }

        let dress_code_parse = null;

        if (dress_code_rules.length > 0) {
            dress_code_parse = JSON.parse(dress_code_rules);
        }

        if (rules_parse) {
            for (let i = 0; i < rules_parse.length; i++) {
                const e = rules_parse[i];
                console.log(e.en);
                const rulesEN = e.en;
                const rulesID = e.id;
                await connect.query(`
                    INSERT INTO tbl_program_rules(program_id, title_id, title_en)
>>>>>>> origin/lutfi-dev
                    VALUES($1, $2, $3)    
                `, [id, information_id, information_en]);
            } else {
                await connect.query(`
                    UPDATE tbl_program_information SET title_id = $1, title_en = $2 WHERE id = $3    
                `, [
                    information_id,
                    information_en,
                    checkInformation.rows[0].id
                ]);
            }

            // Update or insert dress code
            const programDressCode = await connect.query(`
                SELECT * FROM tbl_program_dress_code WHERE program_id = $1    
            `, [id]);

            if (programDressCode.rowCount == 0) {
                await connect.query(`
                    INSERT INTO tbl_program_dress_code(program_id, title_id, title_en, image)
                    VALUES($1, $2, $3, $4)    
                `, [id, dress_code_description_id, dress_code_description_en, dressCodeImage]);
            } else {
                await connect.query(`
                    UPDATE tbl_program_dress_code 
                    SET 
                        title_id = $1, 
                        title_en = $2,
                        image = COALESCE($4, image)
                    WHERE id = $3
                `, [
                    dress_code_description_id,
                    dress_code_description_en,
                    programDressCode.rows[0].id,
                    dressCodeImage
                ]);
            }

            // Parse and validate JSON inputs
            let rules_parse = [];
            let rundown_parse = [];
            let dress_code_parse = [];

            try {
                rules_parse = JSON.parse(rules);
                rundown_parse = JSON.parse(rundown);
                dress_code_parse = JSON.parse(dress_code_rules);
            } catch (parseError) {
                console.error('Error parsing JSON:', parseError);
                throw new Error('Invalid JSON format in rules, rundown, or dress code rules');
            }

            // Update rules using a transaction
            await connect.query(`DELETE FROM tbl_program_rules WHERE program_id = $1`, [id]);
            if (rules_parse && rules_parse.length > 0) {
                for (const rule of rules_parse) {
                    await connect.query(`
                        INSERT INTO tbl_program_rules(program_id, rules)
                        VALUES($1, $2)
                    `, [id, rule]);
                }
            }

            // Update rundown using a transaction
            await connect.query(`DELETE FROM tbl_program_rundown WHERE program_id = $1`, [id]);
            if (rundown_parse && rundown_parse.length > 0) {
                for (const item of rundown_parse) {
                    await connect.query(`
                        INSERT INTO tbl_program_rundown(program_id, start_time, activity_id, activity_en)
                        VALUES($1, $2, $3, $4)
                    `, [id, item.time, item.activity_id, item.activity_en]);
                }
            }

            // Update dress code rules using a transaction
            await connect.query(`DELETE FROM tbl_program_dress_code_rules WHERE program_id = $1`, [id]);
            if (dress_code_parse && dress_code_parse.length > 0) {
                for (const rule of dress_code_parse) {
                    await connect.query(`
                        INSERT INTO tbl_program_dress_code_rules(program_id, title_id, title_en)
                        VALUES($1, $2, $3)
                    `, [id, rule.title_id, rule.title_en]);
                }
            }

            await connect.query('COMMIT');

            return res.status(200).send({
                status: true,
                message: 'Program updated successfully'
            });

        } catch (innerError) {
            await connect.query('ROLLBACK');
            throw innerError;
        }
    } catch (e) {
        console.error(e);
        await connect.query('ROLLBACK');
        return res.status(500).send({
            status: false,
            message: e.message || "Server failure!"
        });
    } finally {
        connect.release();
    }
});

router.post('/create', async (req, res, next) => {
    const connect = await pool.connect();
    await connect.query('BEGIN');
    try {
        var programPublic = 'program/';
        var settingPublic = 'setting_layout/';
        var dresscodePublic = 'dress_code/';
        const { title_id, title_en, description_id, description_en, address, venue, latitude, longitude, date, start_time, end_time, dress_code_description_id, dress_code_description_en, rules, rundown, dress_code_rules, information_id, information_en, dc_rules_id, dc_rules_en, program_rules_id, program_rules_en } = req.body;

        let programImage = null;
        let settingImage = null;
        let dressCodeImage = null;

        if (req.files) {
            const { program, setting, dress_code_image } = req.files;

            if (program) {
                var randName = getRandFileName();
                var extension = path.extname(program.name);
                programImage = programPublic + randName + extension;
                uploadFile(program, programImage);
            }
            if (setting) {
                var randName = getRandFileName();
                var extension = path.extname(setting.name);
                settingImage = settingPublic + randName + extension;
                uploadFile(setting, settingImage);
            }
            if (dress_code_image) {
                var randName = getRandFileName();
                var extension = path.extname(dress_code_image.name);
                dressCodeImage = dresscodePublic + randName + extension;
                uploadFile(dress_code_image, dressCodeImage);
            }
        }

        const uniquePass = uuidv4().substring(0, 5).toUpperCase();
        const accessPass = crypto.createHash('sha256').update(uniquePass).digest('hex').substring(0, 5).toUpperCase();
        const program_rules_id_arr = program_rules_id.split(", ").map(item => item.trim());
        const program_rules_en_arr = program_rules_en.split(", ").map(item => item.trim());
        const insertProgram = await connect.query(`
            INSERT INTO tbl_programs(title_id, title_en, description_id, description_en, address, venue, latitude, longitude, date, start_time, end_time, setting_layout, image, access_pass,rules_id, rules_en)
            VALUES($1, $2, $3, $4, $5, $6, NULLIF($7, '')::DOUBLE PRECISION, NULLIF($8, '')::DOUBLE PRECISION, $9, $10, $11, $12, $13, $14, $15, $16)  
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
            accessPass,
            program_rules_id_arr,
            program_rules_en_arr
        ]);

        if (information_id && information_en) {
            await connect.query(`
                INSERT INTO tbl_program_information(program_id, title_id, title_en)
                VALUES($1, $2, $3)
            `, [insertProgram.rows[0].id, title_id, title_en]);
        }

        var generatedQR = await generateQr(accessPass, insertProgram.rows[0].id);

        await connect.query(`
            UPDATE tbl_programs SET qr_data = $1 WHERE id = $2    
        `, [generatedQR.key, insertProgram.rows[0].id]);

        // var dress_code_rules_parse = JSON.parse(dress_code_rules);
        // for (let i = 0; i < dress_code_rules_parse.length; i++) {
        //     const e = dress_code_rules_parse[i];
        //     await connect.query(`
        //         INSERT INTO tbl_program_dress_code_rules(title_id, title_en, program_id)
        //         VALUES($1, $2, $3)    
        //     `, [e.rules_id, e.rules_en, insertProgram.rows[0].id]);
        // }

        if (dress_code_description_id && dress_code_description_en && dressCodeImage) {
            const dc_rules_id_arr = dc_rules_id.split(", ").map(item => item.trim());
            const dc_rules_en_arr = dc_rules_en.split(", ").map(item => item.trim());
            await connect.query(`
            INSERT INTO tbl_program_dress_code(program_id, title_id, title_en, image, rules_id, rules_en)
            VALUES($1, $2, $3, $4, $5, $6)    
        `, [insertProgram.rows[0].id, dress_code_description_id, dress_code_description_en, dressCodeImage, dc_rules_id_arr, dc_rules_en_arr]);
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

        var rundown_parse = JSON.parse(rundown);
        for (let i = 0; i < rundown_parse.length; i++) {
            const e = rundown_parse[i];
            await connect.query(`
                INSERT INTO tbl_program_rundown (program_id, start_time, activity_id, activity_en)    
                VALUES($1, $2, $3, $4)
            `, [
                insertProgram.rows[0].id,
                e.time,
                e.activity_id,
                e.activity_en
            ]);
        }

        await connect.query('COMMIT');
        res.status(200).send({
            status: true,
            message: "Program submitted successfully!",
        });
    } catch (e) {
        console.log(e);
        await connect.query('ROLLBACK');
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
        let idUser;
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
            SELECT * FROM tbl_programs WHERE id::TEXT = $1    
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

            if (checkUser.rowCount == 0) {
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
    } finally {
        connect.release();
    }
});

router.get('/invite-all/:id', async (req, res, next) => {
    const { id } = req.params;
    console.log(id);
    const connect = await pool.connect();
    try {
        const userProgram = await connect.query(`
            SELECT
                tbl_users.id  AS user_id,
                tbl_users.*,
                tbl_user_program.*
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
            var token = jwt.sign({ id: e.id }, process.env.SECRET_KEY);

            const program_id = e.program_id;
            const programs = await connect.query(`
                SELECT * FROM tbl_programs WHERE id::TEXT = $1    
            `, [program_id]);

            const program_row = programs.rows[0];

            const html = await ejs.renderFile('views/partials/invitation_mail.ejs', {
                fullname: userProgram.rows[0].fullname,
                program_name: program_row.title_en,
                location: program_row.address,
                venue: program_row.venue,
                date: new Date(program_row.date),
                start_time: program_row.start_time,
                end_time: program_row.end_time,
                token: `https://tam-stg.vercel.app/login/magic/${token}`
            });

            await sendMail([e.email], 'Berhasil invite!', 'YOURE INVITED!', html);
        }
        req.flash('success', 'Invitation has been sent!');
        return res.redirect('/program/detail/' + id);
    } catch (e) {
        req.flash('failure', e);
        console.log(e);
        return res.redirect('/program/detail/' + id);
    } finally {
        connect.release();
    }
});

router.get('/invite/:id/:id_program', async (req, res, next) => {
    const { id, id_program } = req.params;
    const connect = await pool.connect();
    try {
        const userProgram = await connect.query(`
            SELECT 
                tbl_users.id AS user_id,
                tbl_users.*,
                tbl_user_program.*
            FROM 
                tbl_user_program
            LEFT JOIN
                tbl_users
            ON
                tbl_users.id = tbl_user_program.user_id
            WHERE user_id = $1   AND tbl_user_program.program_id = $2
        `, [id, id_program]);

        const program_id = userProgram.rows[0].program_id;
        const programs = await connect.query(`
            SELECT * FROM tbl_programs WHERE id::TEXT = $1    
        `, [program_id]);

        const program_row = programs.rows[0];
        var token = jwt.sign({ id: userProgram.rows[0].user_id }, process.env.SECRET_KEY);

        const html = await ejs.renderFile('views/partials/invitation_mail.ejs', {
            fullname: userProgram.rows[0].fullname,
            program_name: program_row.title_en,
            location: program_row.address,
            venue: program_row.venue,
            date: new Date(program_row.date),
            start_time: program_row.start_time,
            end_time: program_row.end_time,
            token: `https://tam-stg.vercel.app/login/magic/${token}`
        });

        // return res.render(html);
        // res.render('partials/invitation_mail', {
        //     fullname: userProgram.rows[0].fullname,
        //     program_name: program_row.title_en,
        //     location: program_row.address,
        //     venue: program_row.venue,
        //     date: new Date(program_row.date),
        //     start_time: program_row.start_time,
        //     end_time: program_row.end_time,
        //     token: `http://tam-stg.vercel.app/login/magic/${token}`
        // });

        await sendMail([userProgram.rows[0].email], 'YOURE INVITED!', 'YOURE INVITED!', html);

        req.flash('success', 'Invitation has been sent!');
        return res.redirect('/program/detail/' + id_program);
    } catch (e) {
        req.flash('failure', e);
        return res.redirect('/program/detail/' + id_program);
    } finally {
        connect.release();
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
    } finally {
        connect.release();
    }
});

router.post('/delete-program/:id', async (req, res, next) => {
    const connect = await pool.connect();
    try {
        const { id } = req.params;
        await connect.query(`
            DELETE FROM tbl_programs WHERE id::TEXT = $1    
        `, [id]);

        await connect.query(`
            DELETE FROM tbl_user_program WHERE program_id = $1    
        `, [id]);

        await connect.query(`
            DELETE FROM tbl_survey WHERE program_id = $1    
        `, [id]);

        await connect.query(`
            DELETE FROM tbl_program_rundown WHERE program_id = $1    
        `, [id]);

        await connect.query(`
            DELETE FROM tbl_program_rules WHERE program_id = $1    
        `, [id]);

        await connect.query(`
            DELETE FROM tbl_program_dress_code_rules WHERE program_id = $1    
        `, [id]);

        await connect.query(`
            DELETE FROM tbl_program_dress_code WHERE program_id = $1    
        `, [id]);

        await connect.query(`
            UPDATE FROM tbl_program_information WHERE program_id = $1
        `);

        req.flash('success', 'Program has been deleted!');
        return res.redirect('/program');
    } catch (e) {
        console.log(e);
        req.flash('failure', e);
        return res.redirect('/program');
    } finally {
        connect.release();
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
        const checkSurvey = await connect.query(`
            SELECT * FROM tbl_survey WHERE program_id = $1    
        `, [id]);

        for (let i = 0; i < userList.length; i++) {
            const e = userList[i];
            const checkUserProgram = await connect.query(`
                    SELECT * FROM tbl_user_program WHERE user_id = $1 AND program_id = $2    
                `, [e, id]);

            if (checkSurvey.rowCount > 0) {
                const checkUserSurvey = await connect.query(`
                    SELECT * FROM tbl_user_survey WHERE user_id = $1 AND survey_id = $2    
                `, [e, checkSurvey.rows[0].id]);

                if (checkUserSurvey.rows == 0) {
                    await connect.query(`
                        INSERT INTO tbl_user_survey(survey_id, user_id, status)
                        VALUES($1, $2, $3)    
                    `, [checkSurvey.rows[0].id, e, 'PENDING']);
                }
            }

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
        connect.release();
    }
});

router.post('/re-generate/:id', async (req, res, next) => {
    const { id } = req.params;
    const connect = await pool.connect();
    try {
        const checkProgram = await connect.query(`
            SELECT * FROM tbl_programs WHERE id =  $1    
        `, [id]);
        if (checkProgram.rows[0].qr_data) {
            var generatedQR = await generateQr(checkProgram.rows[0].access_pass, id);

            setTimeout((async () => {
                const data = await fs.existsSync(path.join(publicFolderPath, generatedQR.name));
                const fileBuffer = fs.readFileSync(path.resolve(publicFolderPath, generatedQR.name));
                console.log(data);
                console.log(fileBuffer);
                var file = {
                    data: fileBuffer,
                    mimetype: 'image/png',
                };
                uploadFile(file, generatedQR.key);
                await connect.query(`
                    UPDATE tbl_programs SET qr_data = $1 WHERE id = $2    
                `, [generatedQR.key, id]);
                fs.unlinkSync(path.resolve(publicFolderPath, generatedQR.name));
            }), 3000);
        }

        req.flash('success', 'Qr created successfully!');
        return res.redirect('/program/detail/' + id);
    } catch (e) {
        req.flash('failure', e.error);
        return res.redirect('/program/detail/', +id);
    } finally {
        connect.release();
    }
});

module.exports = router;