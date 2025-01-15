var express = require('express');
var router = express.Router();
const pool = require('../config/connect');
const checkFileIsExcel = require('../config/validate_excel');
const { getRandFileName } = require('../config/rand_filename');
const moveFile = require('../config/upload_file');
const path = require('path');
var xlsx = require('xlsx');
const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');
const ejs = require('ejs');
const { generateImportRequest } = require('../config/helpers');
const { sendMail } = require('../config/mailgun_helpers');
const { connect } = require('http2');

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
        console.log(sheet_name_list);

        for (let i = 0; i < sheet_name_list.length; i++) {
            const e = sheet_name_list[i];
            console.log(e);
            var datas = xlsx.utils.sheet_to_json(
                workbook.Sheets[e]);
            console.log(data);
            for (let idx = 0; idx < datas.length; idx++) {
                const e = datas[idx];
                if (idx > 1 && e.__EMPTY_4 != null) {
                    data.push(e);
                    console.log(e);
                }
            }
        }
        connect.query(`BEGIN`);

        data.forEach(async (e) => {
            // console.log(e);
            var email = e['10'] ?? '';
            var phone = e['9'] ?? '';
            var name = e.__EMPTY_8 ?? '';
            var hotel = e.__EMPTY_32 ?? '';
            var room_no = e.__EMPTY_33 ?? '';
            var room_type = e.__EMPTY_34 ?? '';
            var room_preferences = e.__EMPTY_35 ?? '';
            var room_remark = e.__EMPTY_36 ?? '';
            var checkin = `${e.__EMPTY_37 ?? ''} `;
            var checkout = `${e.__EMPTY_38 ?? ''} `;
            var souvenir_name = e.__EMPTY_41 ?? null;
            var souvenir_location = e.__EMPTY_42 ?? null;
            var spouse_souvenir = e.__EMPTY_45 ? e.__EMPTY_45 != 'NO SPOUSE' ? e.__EMPTY_45 : null : null;
            const startDate = new Date(1900, 0, 1); // January 1, 1900
            const actualCheckin = new Date(startDate.getTime() + (checkin - 1) * 24 * 60 * 60 * 1000);
            const actualCheckout = new Date(startDate.getTime() + (checkout - 1) * 24 * 60 * 60 * 1000);

            let id_accommodation = '';
            let id_souvenir = null;
            let id_user = '';
            if (e.__EMPTY_46 != 'NO SPOUSE ') {
                // console.log(e);
            }
            console.log('here name = ', name);

            var passSpouse = await bcrypt.hash('12345678', 10);

            var fields = await generateImportRequest(e);

            if (email != '' && phone != '') {
                const checkUser = await connect.query(`
                    SELECT * FROM tbl_users WHERE email = $1 AND phone = $2    
                `, [email, phone]);

                if (checkUser.rowCount == 0) {

                    const insertUser = await connect.query(`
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
                        RETURNING id
                    `, fields);
                    id_user = insertUser.rows[0].id;
                } else {
                    id_user = checkUser.rows[0].id;
                }
            } else {
                if (name != '') {
                    const checkName = await connect.query(`
                        SELECT * FROM tbl_users WHERE fullname = $1    
                    `, [name]);

                    if (checkName.rowCount == 0) {
                        const insertUser = await connect.query(`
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
                            RETURNING id
                        `, fields);

                        id_user = insertUser.rows[0].id;
                    } else {
                        id_user = checkName.rows[0].id;
                    }
                }
            }

            const checkHotel = await connect.query(`
                SELECT * FROM tbl_accommodation WHERE LOWER(TRIM(hotel_name)) = LOWER(TRIM($1))   
            `, [hotel]);

            if (checkHotel.rowCount == 0) {
                const hotelInsert = await connect.query(`
                    INSERT INTO tbl_accommodation(hotel_name, check_in, check_out) 
                    VALUES($1, $2, $3) 
                    ON CONFLICT (hotel_name) 
                    DO UPDATE 
                    SET hotel_name = EXCLUDED.hotel_name,
                    check_in = EXCLUDED.check_in,
                    check_out = EXCLUDED.check_out
                    RETURNING id;
                `, [hotel, actualCheckin, actualCheckout]);
                id_accommodation = hotelInsert.rows[0].id;
            } else {
                id_accommodation = checkHotel.rows[0].id;
            }

            const checkSouvenir = await connect.query(`
                SELECT * FROM tbl_souvenir WHERE LOWER(TRIM(name)) = LOWER(TRIM($1))  
            `, [souvenir_name]);


            if (checkSouvenir.rowCount == 0) {
                if (souvenir_name) {
                    const insertSouvenir = await connect.query(`
                        INSERT INTO tbl_souvenir(name, image, total_claim)
                        VALUES($1, $2, $3)  
                        ON CONFLICT (name) 
                        DO UPDATE 
                        SET name = EXCLUDED.name 
                        RETURNING id  
                    `, [
                        souvenir_name,
                        null,
                        0
                    ]);
                    id_souvenir = insertSouvenir.rows[0].id;
                }
            } else {
                id_souvenir = checkSouvenir.rows[0].id;
            }

            if (id_souvenir) {
                const checkUserSouvenir = await connect.query(`
                SELECT * FROM tbl_user_souvenir WHERE user_id = $1 AND souvenir_id = $2    
            `, [id_user, id_souvenir]);

                if (checkUserSouvenir.rowCount == 0 && souvenir_location) {
                    const dateObject = e.__EMPTY_43 ? new Date(e.__EMPTY_43.replace('Februari', 'February')) : null;
                    const formattedDate = e.__EMPTY_43 ? dateObject.toISOString().split('T')[0] : null;
                    const startTime = e.__EMPTY_44 ? e.__EMPTY_44.split('-')[0].replace('.', ':') : null;
                    const endTime = e.__EMPTY_44 ? e.__EMPTY_44.split('-')[1].replace('.', ':') : null;
                    await connect.query(`
                    INSERT INTO tbl_user_souvenir(user_id, souvenir_id, date, start_time, end_time, location, claimed)   
                    VALUES($1, $2, $3, $4, $5, $6, $7) 
                `, [
                        id_user,
                        id_souvenir,
                        formattedDate,
                        startTime,
                        endTime,
                        souvenir_location,
                        false
                    ]);
                }
            }

            const checkUserAccommodation = await connect.query(`
                SELECT * FROM tbl_user_accommodation WHERE user_id = $1 AND accommodation_id = $2    
            `, [id_user, id_accommodation]);



            if (checkUserAccommodation.rowCount == 0) {
                await connect.query(`
                    INSERT INTO tbl_user_accommodation(accommodation_id, room_no, room_type, room_preferences, room_remark, check_in, check_out, user_id) 
                    VALUES($1, $2, $3, $4, $5, $6, $7, $8)   
                `, [
                    id_accommodation,
                    room_no,
                    room_type,
                    room_preferences,
                    room_remark,
                    actualCheckin,
                    actualCheckout,
                    id_user
                ]);
            }

            const checkSpouse = await connect.query(`
                SELECT * FROM tbl_users WHERE parent_user = $1 AND type = $2    
            `, [id_user, 'SPOUSE']);

            if (checkSpouse.rowCount == 0 && e.__EMPTY_17) {
                let emailSpouse = e.__EMPTY_21;
                let phoneSpouse = e.__EMPTY_20;
                let spouse_souvenir_id = null;
                if (emailSpouse == 'NA') {
                    emailSpouse = null;
                }
                if (phoneSpouse == 'NA') {
                    phoneSpouse = null;
                }
                const loc = e.__EMPTY_46 ? e.__EMPTY_46 : null;
                const dateObject = e.__EMPTY_47 ? new Date(e.__EMPTY_47.replace('Februari', 'February')) : null;
                const formattedDate = dateObject ? dateObject.toISOString().split('T')[0] : null;
                const startTime = e.__EMPTY_48 ? e.__EMPTY_48.split('-')[0].replace('.', ':') : null;
                const endTime = e.__EMPTY_48 ? e.__EMPTY_48.split('-')[1].replace('.', ':') : null;

                const insertSpouse = await connect.query(`
                        INSERT INTO tbl_users(
                            fullname,
                            email,
                            phone,
                            password,
                            parent_user,
                            type,
                            is_eligible_spouse)
                        VALUES($1, $2, $3, $4, $5, $6, $7)
                        RETURNING id  
                `, [e.__EMPTY_17, emailSpouse, phoneSpouse, passSpouse, id_user, 'SPOUSE', false]);

                if (spouse_souvenir) {
                    const checkSpouseSouvenir = await connect.query(`
                    SELECT * FROM tbl_souvenir WHERE  LOWER(TRIM(name)) = LOWER(TRIM($1))   
                `, [spouse_souvenir]);

                    if (checkSpouseSouvenir.rowCount == 0) {

                        const insertSpouseSouvenir = await connect.query(`
                            INSERT INTO tbl_souvenir(name, image, total_claim)
                            VALUES($1, $2, $3)
                            ON CONFLICT (name) 
                            DO UPDATE 
                            SET name = EXCLUDED.name
                            RETURNING id
                        `, [
                            spouse_souvenir,
                            null,
                            0
                        ]);

                        spouse_souvenir_id = insertSpouseSouvenir.rows[0].id;

                    } else {
                        spouse_souvenir_id = checkSpouseSouvenir.rows[0].id;
                    }
                }

                if (spouse_souvenir_id) {
                    const checkSpouseUserSouvenir = await connect.query(`
                        SELECT * from tbl_user_souvenir WHERE user_id = $1 AND souvenir_id = $2
                    `, [insertSpouse.rows[0].id, spouse_souvenir_id]);

                    if (checkSpouseUserSouvenir.rowCount == 0) {
                        await connect.query(`
                            INSERT INTO tbl_user_souvenir(user_id, souvenir_id, date, start_time, end_time, location, claimed)
                            VALUES($1, $2, $3, $4, $5, $6, $7)    
                        `, [
                            insertSpouse.rows[0].id,
                            spouse_souvenir_id,
                            formattedDate,
                            startTime,
                            endTime,
                            loc,
                            false
                        ]);
                    }
                }
            }

            const checkUserAdditional = await connect.query(`
                SELECT * FROM tbl_user_additional_info WHERE user_id = $1    
            `, [id_user]);

            if (checkUserAdditional.rowCount == 0) {
                await connect.query(`
                    INSERT INTO tbl_user_additional_info(
                        lang,
                        secretary_name,
                        secretary_mail,
                        secretary_phone,
                        arrival_flight,
                        est_arrival_date,
                        est_arrival_time,
                        departure_flight,
                        est_departure_date,
                        est_departure_time,
                        user_id,
                        transport) 
                    VALUES($1, $2, $3, $4, $5, DATE '1900-01-01' + ($6 - 2) * INTERVAL '1 day', $7, $8, DATE '1900-01-01' + ($9 - 2) * INTERVAL '1 day', $10, $11, $12)   
                `, [
                    e.__EMPTY_49 ?? null,
                    e.__EMPTY_51 ?? null,
                    e.__EMPTY_52 ?? null,
                    e.__EMPTY_53 ?? null,
                    e.__EMPTY_54 ?? null,
                    e.__EMPTY_55 ?? null,
                    e.__EMPTY_56 ?? null,
                    e.__EMPTY_58 ?? null,
                    e.__EMPTY_59 ?? null,
                    e.__EMPTY_60 ?? null,
                    id_user,
                    e.__EMPTY_57 ?? null,
                ]);
            }


        });

        connect.query(`COMMIT`);

        req.flash('success', 'Import user success!');
        return res.redirect('/users');
    } catch (e) {
        console.log(e);
        req.flash('failure', e.error);
        return res.redirect('/users');
    } finally {
        await connect.release();
    }
});

router.post('/update/:id', async (req, res, next) => {
    const connect = await pool.connect();
    const { id } = req.params;
    try {

        const { fullname, email, phone, city, meal_preferences, main_user, category, gender, company, company_branch,
            detail_position, user_type, accommodation_id, room_no, room_type, room_preferences, room_remark, check_in, check_out, is_eligible_spouse,
            souvenir_id, souvenir_date, souvenir_start_time, souvenir_end_time, souvenir_location } = req.body;

        await connect.query(`
            UPDATE tbl_users SET
                fullname = $1,
                email = $2,
                phone = $3,
                city = $4,
                meal_preferences = $5,
                parent_user = $6,
                category = $7,
                gender = $8,
                company_name = $9,
                company_branch = $10,
                position = $11,
                type = $12,
                is_eligible_spouse = $13
            WHERE id::TEXT = $14
        `, [
            fullname,
            email,
            phone,
            city,
            meal_preferences,
            main_user,
            category,
            gender,
            company,
            company_branch,
            detail_position,
            user_type,
            is_eligible_spouse ?? false,
            id
        ]);

        const checkAccommodation = await connect.query(`
            SELECT * FROM tbl_user_accommodation WHERE user_id::TEXT = $1    
        `, [id]);

        if (accommodation_id) {
            console.log(checkAccommodation.rows);
            if (checkAccommodation.rowCount == 0) {
                await connect.query(`
                    INSERT INTO tbl_user_accommodation(accommodation_id, room_no, room_type, room_preferences, room_remark, check_in, check_out, user_id)
                    VALUES($1, $2, $3, $4, $5, $6, $7, $8)
                `, [
                    accommodation_id,
                    room_no,
                    room_type,
                    room_preferences,
                    room_remark,
                    check_in,
                    check_out,
                    id
                ]);
            } else {
                console.log(check_in);
                await connect.query(`
                    UPDATE tbl_user_accommodation SET accommodation_id = $1, room_no = $2, room_type = $3, room_preferences = $4, room_remark = $5, check_in = $6, check_out = $7, user_id = $8 WHERE id = $9
                `, [
                    accommodation_id,
                    room_no,
                    room_type,
                    room_preferences,
                    room_remark,
                    check_in,
                    check_out,
                    id,
                    checkAccommodation.rows[0].id
                ]);
            }
        }

        const checkSouvenir = await connect.query(`
            SELECT * FROM tbl_user_souvenir WHERE user_id = $1    
        `, [id]);

        if (checkSouvenir.rowCount == 0) {
            await connect.query(`
                INSERT INTO tbl_user_souvenir(user_id, souvenir_id, date, start_time, end_time, location, claimed)
                VALUES($1, $2, $3, $4, $5, $6, $7)    
            `, [
                id,
                souvenir_id,
                souvenir_date,
                souvenir_start_time,
                souvenir_end_time,
                souvenir_location,
                false
            ]);
        } else {
            await connect.query(`
                UPDATE tbl_user_souvenir SET souvenir_id = $1, date = $2, start_time = $3, end_time = $4, location = $5    
                WHERE user_id = $6
            `, [
                souvenir_id,
                souvenir_date,
                souvenir_start_time,
                souvenir_end_time,
                souvenir_location,
                id
            ]);
        }

        return res.json({
            status: true,
            message: 'User updated successfully!'
        });
    } catch (e) {
        console.log(e);
        req.flash('failure', e.error);
        res.redirect('/users/edit/' + id);
    } finally {
        await connect.release();
    }
});

router.post('/create', async (req, res, next) => {
    const connect = await pool.connect();
    try {
        const { fullname, email, phone, password, meal_preferences, main_user, category, gender, company, company_branch, detail_position, user_type, accommodation, room_no, room_type, room_preferences,
            room_remark, check_in, check_out, is_eligible_spouse, souvenir_id, souvenir_date, souvenir_start_time, souvenir_end_time, souvenir_location } = req.body;
        var passBcrypted = await bcrypt.hash(password, 10);
        const insertUser = await connect.query(`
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
                RETURNING id
        `, [
            fullname,
            email,
            phone,
            passBcrypted,
            '',
            meal_preferences,
            main_user,
            category,
            gender,
            company,
            company_branch,
            detail_position,
            user_type,
            is_eligible_spouse ?? false
        ]);

        await connect.query(`
            INSERT INTO tbl_user_accommodation(accommodation_id, room_no, room_type, room_preferences, room_remark, check_in, check_out,user_id)
            VALUES($1, $2, $3, $4, $5, $6, $7, $8)
        `, [
            accommodation,
            room_no,
            room_type,
            room_preferences,
            room_remark,
            check_in,
            check_out,
            insertUser.rows[0].id
        ]);

        await connect.query(`
            INSERT INTO tbl_user_souvenir(user_id, souvenir_id, date, start_time, end_time, location, claimed)
            VALUES($1, $2, $3, $4, $5, $6, $7)    
        `, [
            insertUser.rows[0].id,
            souvenir_id,
            souvenir_date,
            souvenir_start_time,
            souvenir_end_time,
            souvenir_location,
            false
        ]);

        req.flash('success', 'User created successfully!');
        return res.redirect('/users');
    } catch (e) {
        console.log(e);
        req.flash('failure', e.error);
        return res.redirect('/users/add');
    } finally {
        await connect.release();
    }
});

router.get('/invite-user/:id_user', async (req, res, next) => {
    const connect = await pool.connect();
    try {
        const { id_user } = req.params;
        const user = await connect.query(`
            SELECT 
                tbl_users.*
            FROM 
                tbl_users
            WHERE id::TEXT = $1
        `, [id_user]);

        if (user.rowCount > 0) {
            var token = jwt.sign({ id: user.rows[0].id }, process.env.SECRET_KEY);
            var data = user.rows[0];
            var html = await ejs.renderFile('views/partials/invitation_mail.ejs', {
                fullname: data.fullname,
                token: `https://api.toyotadealerconvention.com/api/v1/authentication/update-login/${token}`
            });

            await sendMail([data.email], `${data.fullname} Toyota Dealer Convention 2025 Invitation`, `${data.fullname} Toyota Dealer Convention 2025 Invitation`, html);
        }

        req.flash('success', user.rows[0].fullname + ' invitation has been sent!');
        return res.redirect('/users');
    } catch (e) {
        req.flash('failure', e.error);
        return res.redirect('/users');
    }
});

router.post('/delete-user/:id', async (req, res, next) => {
    const connect = await pool.connect();
    try {
        const { id } = req.params;

        await connect.query(`
            DELETE FROM tbl_users WHERE id::TEXT = $1    
        `, [id]);

        await connect.query(`
            DELETE FROM tbl_user_survey WHERE user_id = $1    
        `, [id]);

        await connect.query(`
            DELETE FROM tbl_user_program WHERE user_id = $1    
        `, [id]);

        await connect.query(`
            DELETE FROM tbl_user_accommodation WHERE user_id = $1    
        `, [id]);

        req.flash('success', 'User deleted successfully!');
        return res.redirect('/users');
    } catch (e) {
        console.log(e);
        req.flash('failure', e.error);
        return res.redirect('/users');
    }
});

router.post('/invite-bulk', async (req, res, next) => {
    const { list } = req.body;
    const connect = await pool.connect();
    try {
        let listId = [];
        if (list) {
            const listParse = JSON.parse(list);
            console.log(listParse);
            const userList = Object.values(listParse).map(user => ({
                id: user[1],
                name: user[2],
                email: user[3],
                phone: user[4],
                role: user[5],
                position: user[6],
                actions: user[7]
            }));

            userList.forEach((e) => {
                if (e.id) {
                    listId.push(e.id);
                }
            });
        }
        if (listId.length > 0) {
            for (let i = 0; i < listId.length; i++) {
                const e = listId[i];
                const user = await connect.query(`
                    SELECT * FROM tbl_users WHERE id = $1::UUID  
                `, [e]);
                var token = jwt.sign({ id: e }, process.env.SECRET_KEY);
                var data = user.rows[0];
                var html = await ejs.renderFile('views/partials/invitation_mail.ejs', {
                    fullname: data.fullname,
                    token: `https://api.toyotadealerconvention.com/api/v1/authentication/update-login/${token}`
                });

                await sendMail([data.email], `${data.fullname} Toyota Dealer Convention 2025 Invitation`, `${data.fullname} Toyota Dealer Convention 2025 Invitation`, html);
            }
        } else {
            const users = await connect.query(`
                SELECT * FROM tbl_users    
            `);

            users.rows.forEach(async (e) => {
                var token = jwt.sign({ id: e.id }, process.env.SECRET_KEY);

                var html = await ejs.renderFile('views/partials/invitation_mail.ejs', {
                    fullname: e.fullname,
                    token: `https://api.toyotadealerconvention.com/api/v1/authentication/update-login/${token}`
                });

                await sendMail([e.email], `${e.fullname} Toyota Dealer Convention 2025 Invitation`, `${e.fullname} Toyota Dealer Convention 2025 Invitation`, html);
            });
        }
        return res.status(200).send({
            status: true,
            message: "Invitation has been sent successfully!",
        });
    } catch (e) {
        console.log(e);
        return res.status(500).send({
            status: false,
            message: 'Server failure!',
        });
    } finally {
        connect.release();
    }
});

module.exports = router;