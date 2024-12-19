var express = require('express');
var router = express.Router();
const pool = require('../config/connect');
const checkFileIsExcel = require('../config/validate_excel');
const { getRandFileName } = require('../config/rand_filename');
const moveFile = require('../config/upload_file');
const path = require('path');
var xlsx = require('xlsx');

router.post('/import-user', async (req, res, next) => {
    const connect = await pool.connect();
    try {
        const uploadPath = 'public/document/';
        let data = [];
        let idUser;
        if (!req.files) {
            req.flash('failure', 'No file uploaded!');
            return res.redirect('/users/');
        }

        const { file } = req.files;

        var checkExtension = checkFileIsExcel(file.mimetype);

        if (!checkExtension) {
            req.flash('failure', 'File extension is not allowed!');
            return res.redirect('/users/');
        }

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

        data.forEach(async (e) => {
            var email = e['10'] ?? '';
            var phone = e['9'] ?? '';
            var name = e.__EMPTY_8 ?? '';
            var hotel = e.__EMPTY_32;

            let id_accommodation = '';

            const checkHotel = await connect.query(`
                SELECET * FROM tbl_accommodation WHERE hotel_name = $1    
            `, [hotel]);

            if (checkHotel.rowCount == 0) {
                const hotelInsert = await connect.query(`
                    INSERT INTO tbl_accommodation(hotel_name) 
                    VALUES($1)  
                    RETURNING id 
                `, [hotel]);
                id_accommodation = hotelInsert.rows[0].id;
            } else {
                id_accommodation = checkHotel.rows[0].id;
            }

            if (email != '' && phone != '') {
                const checkUser = await connect.query(`
                    SELECT * FROM tbl_users WHERE email = $1 AND phone = $2    
                `, [email, phone]);

                if (checkUser.rowCount == 0) {

                }
            } else {
                if (name != '') {
                    const checkName = await connect.query(`
                        SELECT * FROM tbl_users WHERE fullname = $1    
                    `, [name]);

                    if (checkName.rowCount == 0) {

                    }
                }
            }
        });

        req.flash('success', 'Import user success!');
        return res.redirect('/users');
    } catch (e) {
        req.flash('failure', e);
        return res.redirect('/users');
    } finally {
        await connect.release();
    }
});

module.exports = router;