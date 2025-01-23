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
        if (!req.files) {
            req.flash('failure', 'No file uploaded!');
            return res.redirect('/users/');
        }

        const { file } = req.files;
        if (!checkFileIsExcel(file.mimetype)) {
            req.flash('failure', 'File extension is not allowed!');
            return res.redirect('/users/');
        }

        const uploadPath = 'public/document/';
        const fileImport = getRandFileName() + path.extname(file.name);
        await moveFile(file, uploadPath + fileImport);

        const workbook = xlsx.readFile(uploadPath + fileImport);

        // Extract program list from all sheets until we find it
        let listProgram = [];
        let spouseProgram = null;
        for (const sheetName of workbook.SheetNames) {
            const sheet = workbook.Sheets[sheetName];
            const data = xlsx.utils.sheet_to_json(sheet, { header: 1 });
            const spProgD = await connect.query(`
                SELECT * FROM tbl_programs WHERE access_pass = $1    
            `, [data[2][13]]);
            spouseProgram = spProgD.rows[0] ?? null;
            // Look for program list in first few rows
            for (let i = 0; i < Math.min(5, data.length); i++) {
                if (data[i] && data[i].length > 12) {
                    const tempProgram = [];
                    for (let j = 8; j <= 12; j++) {
                        if (data[i][j] !== undefined && data[i][j] !== null && data[i][j] !== '') {
                            tempProgram.push(data[i][j]);
                        }
                    }
                    if (tempProgram.length === 5) {
                        listProgram = tempProgram;
                        break;
                    }
                }
            }
            if (listProgram.length === 5) break;
        }

        console.log(listProgram);

        if (listProgram.length !== 5) {
            console.error('Program list found:', listProgram);
            throw new Error('Could not find valid program list in Excel file');
        }

        // Extract user list from all sheets
        let listUser = [];
        for (const sheetName of workbook.SheetNames) {
            const sheet = workbook.Sheets[sheetName];
            const data = xlsx.utils.sheet_to_json(sheet, { header: 1 });
            // Skip header rows and add all non-empty rows
            const users = data.slice(4).filter(row => row && row.length > 0);
            listUser = listUser.concat(users);
        }

        // Prepare password hash once
        const passBcrypted = await bcrypt.hash('P4ssw0rd', 10);

        await connect.query('BEGIN');

        // Prepare program IDs map to avoid repeated queries
        const programQueries = await Promise.all(
            listProgram.map(program =>
                connect.query('SELECT id FROM tbl_programs WHERE access_pass = $1', [program])
            )
        );
        const programMap = new Map(
            programQueries
                .map((result, index) => result.rows[0] ? [listProgram[index], result.rows[0].id] : null)
                .filter(Boolean)
        );

        console.log(programMap);

        // // Process users in batches
        const BATCH_SIZE = 50;
        for (let i = 0; i < listUser.length; i += BATCH_SIZE) {
            const batch = listUser.slice(i, i + BATCH_SIZE);
            await Promise.all(batch.map(async (e) => {
                if (!e[5]) return;

                let mainUser = await processMainUser(connect, e, passBcrypted);
                if (!mainUser) return;

                const spousePromise = processSpouse(connect, e, mainUser, passBcrypted, spouseProgram);

                const programPromises = processPrograms(connect, mainUser, e, programMap);


                const accommodationPromise = processAccommodation(connect, e, mainUser);

                const souvenirPromise = processSouvenir(connect, e, mainUser);


                await Promise.all([
                    spousePromise,
                    ...programPromises,
                    accommodationPromise,
                    souvenirPromise
                ]);
            }));
        }

        await connect.query('COMMIT');
        req.flash('success', 'Import user success!');
        return res.redirect('/users');
    } catch (error) {
        await connect.query('ROLLBACK');
        console.error('Import error:', error);
        req.flash('failure', error.message);
        return res.redirect('/users');
    } finally {
        await connect.release();
    }
});

async function processMainUser(connect, e, passBcrypted) {
    if (!e[4]) return;
    if (e[4].length <= 1) return;
    const checkTdcId = await connect.query(`
        SELECT * FROM tbl_users WHERE tdc_id = $1    
    `, [e[4]]);
    if (checkTdcId.rowCount == 0) {
        const result = await connect.query(`
            INSERT INTO tbl_users(
                fullname, email, phone, password, city, meal_preferences,
                category, gender, company_name, company_branch, position,
                type, is_eligible_spouse, login, tdc_id
            ) VALUES($1, $2, $3, $4, '', null, $5, $6, $7, $8, $9, 'MAIN', true, false, $10)
            RETURNING id
        `, [e[5], e[27], e[26], passBcrypted, e[24], e[25], e[28], e[30], e[21], e[4]]);
        await connect.query(`DELETE FROM tbl_users WHERE tdc_id = '6'`);
        return result.rows[0].id;
    } else {
        await connect.query(`
            UPDATE tbl_users SET fullname = $1, phone=$2, email = $3, category = $4, gender = $5, company_name = $6, company_branch = $7, position = $8
            WHERE id = $9
        `, [e[5], e[26], e[27], e[24], e[25], e[28], e[30], e[21], checkTdcId.rows[0].id]);
        await connect.query(`DELETE FROM tbl_users WHERE tdc_id = '6'`);
        return checkTdcId.rows[0].id;
    }
}

async function processSpouse(connect, e, mainUser, passBcrypted, spouseProgram) {
    if (!e[46]) return;

    const spouseData = [e[46], e[47], e[48], mainUser, 'SPOUSE', passBcrypted];
    const checkSpouse = await connect.query(`
        SELECT * FROM tbl_users WHERE parent_user = $1    
    `, [mainUser]);

    if (checkSpouse.rowCount > 0) {
        await connect.query(`
            UPDATE tbl_users SET fullname= $1, email = $2, phone = $3 WHERE id = $4
        `, [e[46], e[47], e[48], checkSpouse.rows[0].id]);
        await processAccommodation(connect, e, checkSpouse.rows[0].id);

        if (e[49]) {
            const spSouveinsert = await connect.query(`
                WITH inserted_souvenir AS (
                    INSERT INTO tbl_souvenir(name, image, total_claim)
                    VALUES($1, null, 0)
                    ON CONFLICT (name) DO UPDATE SET name = EXCLUDED.name
                    RETURNING id
                )
                INSERT INTO tbl_user_souvenir(
                    user_id, souvenir_id, date, start_time,
                    end_time, location, claimed
                )
                SELECT $2, id, $3, $4, null, $5, false
                FROM inserted_souvenir
                WHERE NOT EXISTS (
                    SELECT 1
                    FROM tbl_user_souvenir
                    WHERE user_id = $2 AND souvenir_id = (SELECT id FROM inserted_souvenir)
                )
            `, [e[49], checkSpouse.rows[0].id, e[51] ?? null, e[52] ?? null, e[50]]);
        }
        if (spouseProgram) {
            const checkSurvey = await connect.query(`
                SELECT * FROM tbl_survey WHERE program_id = $1    
            `, [spouseProgram.id]);

            const checkProgram = await connect.query(`
                SELECT * FROM tbl_user_program WHERE program_id = $1 AND user_id = $2 
            `, [spouseProgram.id, checkSpouse.rows[0].id]);


            if (checkSurvey.rowCount > 0) {
                await connect.query(`
                    INSERT INTO tbl_user_survey(survey_id, user_id, status) 
                    VALUES($1, $2, $3)  
                `, [checkSurvey.rows[0].id, checkSpouse.rows[0].id, false]);
            }

            if (checkProgram.rowCount == 0) {
                await connect.query(`
                    INSERT INTO tbl_user_program(user_id, program_id, venue_gate, venue_seat, checkin_date)
                    VALUES($1, $2, $3, $4, $5)    
                `, [checkSpouse.rows[0].id, spouseProgram.id, null, null, null]);
            }
        }
        return checkSpouse.rows[0].id;
    } else {
        await connect.query(`
            INSERT INTO tbl_users(fullname, phone, email, parent_user, type, password)
            VALUES($1, $2, $3, $4, $5, $6)
            ON CONFLICT (email, phone)
            DO UPDATE SET fullname = EXCLUDED.fullname
            RETURNING id
        `, spouseData).then(async (result) => {
            await processAccommodation(connect, e, result.rows[0].id);
            if (e[49]) {
                const spSouveinsert = await connect.query(`
                    WITH inserted_souvenir AS (
                        INSERT INTO tbl_souvenir(name, image, total_claim)
                        VALUES($1, null, 0)
                        ON CONFLICT (name) DO UPDATE SET name = EXCLUDED.name
                        RETURNING id
                    )
                    INSERT INTO tbl_user_souvenir(
                        user_id, souvenir_id, date, start_time,
                        end_time, location, claimed
                    )
                    SELECT $2, id, $3, $4, null, $5, false
                    FROM inserted_souvenir
                    WHERE NOT EXISTS (
                        SELECT 1
                        FROM tbl_user_souvenir
                        WHERE user_id = $2 AND souvenir_id = (SELECT id FROM inserted_souvenir)
                    )
                `, [e[49], result.rows[0].id, e[51] ?? null, e[52] ?? null, e[50]]);
            }
            if (spouseProgram) {


                const checkSurvey = await connect.query(`
                    SELECT * FROM tbl_survey WHERE program_id = $1    
                `, [spouseProgram.id]);

                const checkProgram = await connect.query(`
                    SELECT * FROM tbl_user_program WHERE program_id = $1 AND user_id = $2   
                `, [spouseProgram.id, result.rows[0].id]);


                if (checkSurvey.rowCount > 0) {
                    await connect.query(`
                        INSERT INTO tbl_user_survey(survey_id, user_id, status) 
                        VALUES($1, $2, $3)  
                    `, [checkSurvey.rows[0].id, result.rows[0].id, false]);
                }

                if (checkProgram.rowCount == 0) {
                    await connect.query(`
                        INSERT INTO tbl_user_program(user_id, program_id, venue_gate, venue_seat, checkin_date)
                        VALUES($1, $2, $3, $4, $5)    
                    `, [result.rows[0].id, spouseProgram.id, null, null, null]);
                }
            }
            return result;
        })
            .catch(error => {
                console.error(`Error processing spouse program:`, error);
                throw error;
            });
    }
}

function processPrograms(connect, mainUser, e, programMap) {
    console.log('Processing programs for user:', mainUser);
    console.log('Program Map:', programMap);

    const programData = [
        { seatIndex: null, gate: null, participant: 8 },
        { seatIndex: 15, gate: null, participant: 9 },
        { seatIndex: null, gate: null, participant: 10 },
        { seatIndex: 17, gate: 16, participant: 11 },
        { seatIndex: 19, gate: 18, participant: 12 }
    ];


    return [...programMap.entries()].map(([programName, programId]) => {
        console.log(`Processing program: ${programName} with ID: ${programId}`);

        const index = Array.from(programMap.keys()).indexOf(programName);
        const data = programData[index];

        if (!data) {
            console.warn(`No program data found for index ${index}`);
            return Promise.resolve();
        }

        const seat = data.seatIndex ? e[data.seatIndex] : null;
        const gate = data.gate ? e[data.gate] : null;
        const isParticipant = e[data.participant] === 'O';


        console.log(`Inserting program with seat: ${seat}, gate: ${gate}`);

        if (isParticipant) {
            return connect.query(
                'SELECT id FROM tbl_user_program WHERE user_id = $1 AND program_id = $2',
                [mainUser, programId]
            )
                .then(existingProgram => {
                    if (existingProgram.rowCount === 0) {

                        return connect.query(`
                    INSERT INTO tbl_user_program(
                        user_id, 
                        program_id, 
                        venue_gate, 
                        venue_seat, 
                        checkin_date
                    )
                    VALUES($1, $2, $3, $4, null)
                    RETURNING id
                `, [mainUser, programId, gate, seat]);
                    }
                    return existingProgram;
                })
                .then(async (result) => {
                    const surveyCheck = await connect.query(`
                    SELECT * FROM tbl_survey WHERE program_id = $1    
                `, [programId]);
                    if (surveyCheck.rowCount > 0) {
                        await connect.query(`
                        INSERT INTO tbl_user_survey(survey_id, user_id, status)
                        VALUES($1, $2, $3)
                        RETURNING id
                    `, [surveyCheck.rows[0].id, mainUser, 'PENDING']);
                    }
                    console.log(`Program insertion/check result:`, result.rows);
                    return result;
                })
                .catch(error => {
                    console.error(`Error processing program:`, error);
                    throw error;
                });
        }

    });
}

async function processAccommodation(connect, e, mainUser) {
    if (!e[33]) return;
    if (e[33] == null) return;
    const parseDate = (dateStr) => {
        if (!dateStr || dateStr === '') return null;

        try {
            const currentYear = new Date().getFullYear();
            let date = new Date(dateStr);

            if (isNaN(date.getTime())) {
                date = new Date(`${dateStr} ${currentYear}`);
            }

            if (isNaN(date.getTime())) {
                console.warn(`Invalid date: ${dateStr}`);
                return null;
            }

            return date.toISOString().split('T')[0];
        } catch (err) {
            console.warn(`Error parsing date: ${dateStr}`, err);
            return null;
        }
    };

    const checkIn = parseDate(e[36]);
    const checkOut = parseDate(e[37]);


    const accommodationResult = await connect.query(`
        INSERT INTO tbl_accommodation(hotel_name, check_in, check_out)
        VALUES($1, $2::date, $3::date)
        ON CONFLICT (hotel_name) 
        DO UPDATE SET 
            check_in = EXCLUDED.check_in,
            check_out = EXCLUDED.check_out
        RETURNING id
    `, [e[33], checkIn, checkOut]);

    const accommodationId = accommodationResult.rows[0].id;


    await connect.query(`
        INSERT INTO tbl_user_accommodation(
            accommodation_id, 
            room_no, 
            room_type, 
            room_preferences,
            room_remark, 
            check_in, 
            check_out, 
            user_id
        )
        VALUES ($1, $2, $3, '', $4, $5::date, $6::date, $7)
        ON CONFLICT DO NOTHING
    `, [
        accommodationId,
        e[34],
        e[35],
        e[38],
        checkIn,
        checkOut,
        mainUser
    ]);
}

async function processSouvenir(connect, e, mainUser) {
    if (!e[39]) return;

    const result = await connect.query(`
        WITH inserted_souvenir AS (
            INSERT INTO tbl_souvenir(name, image, total_claim)
            VALUES($1, null, 0)
            ON CONFLICT (name) DO UPDATE SET name = EXCLUDED.name
            RETURNING id
        )
        INSERT INTO tbl_user_souvenir(
            user_id, souvenir_id, date, start_time,
            end_time, location, claimed
        )
        SELECT $2, id, $3, $4, null, $5, false
        FROM inserted_souvenir
        WHERE NOT EXISTS (
            SELECT 1
            FROM tbl_user_souvenir
            WHERE user_id = $2 AND souvenir_id = (SELECT id FROM inserted_souvenir)
        )
    `, [e[39], mainUser, e[41] ?? null, e[42] ?? null, e[40]]);
}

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

        return res.status(500).send({
            success: false,
            message: "Server failure!",
        });
    } catch (e) {
        console.log(e);
        return res.status(500).send({
            success: false,
            message: "Server failure!",
            err: e,
        });
    } finally {
        connect.release();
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

        // req.flash('success', 'User created successfully!');
        // return res.redirect('/users');
        return res.status(200).send({
            status: true,
            message: "SUCCESS",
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
            var html = await ejs.renderFile('views/partials/to_participant.ejs', {
                fullname: data.fullname,
                token: `https://api.toyotadealerconvention.com/api/v1/authentication/update-login/${token}`
            });

            await sendMail([data.email], `${data.fullname} Toyota Dealer Convention 2025 Invitation`, data.fullname, `https://api.toyotadealerconvention.com/api/v1/authentication/update-login/${token}`);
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
                var html = await ejs.renderFile('views/partials/to_participant.ejs', {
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

                var html = await ejs.renderFile('views/partials/to_participant.ejs', {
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