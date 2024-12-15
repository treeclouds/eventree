var express = require('express');
var router = express.Router();
const pool = require('../config/connect');
const path = require('path');
const { getRandFileName } = require('../config/rand_filename');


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
            message: "SUCCESS",
        });

        // req.flash('success', 'Program submitted successfully!');
        // res.redirect('/program');
    } catch (e) {
        next(e);
    } finally {
        await connect.release();
    }
});

module.exports = router;