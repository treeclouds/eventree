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
const { signMagicToken } = require('../config/jwt');
const ejs = require('ejs');
const { generateImportRequest } = require('../config/helpers');
const { sendMail, sendSpouseMail, sendSpouseWithoutMail } = require('../config/mailgun_helpers');
const { sendWhatsAppInvite, formatPhoneNumber } = require('../config/whatsapp_helpers');
const { connect } = require('http2');
const { processMainUser, processSpouse, processSpouseProgram, processAccommodation, processSouvenir, processPrograms } = require('../config/helpers');
const userController = require('../resources/user/user.controller.js'); // Assuming this is where the getLoggedInUsersByType function is defined
const { assignRolesToUser } = require('../config/role_helpers');

router.post('/import-user', async (req, res, next) => {
    const dbConnection = await pool.connect();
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


        let listProgram = [];
        let spouseProgram = null;
        for (const sheetName of workbook.SheetNames) {
            const sheet = workbook.Sheets[sheetName];
            const data = xlsx.utils.sheet_to_json(sheet, { header: 1 });

            const spProgD = await dbConnection.query(
                'SELECT * FROM tbl_programs WHERE access_pass = $1',
                [data[2][13]]
            );
            spouseProgram = spProgD.rows[0] ?? null;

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

        if (listProgram.length !== 5) {
            throw new Error('Could not find valid program list in Excel file');
        }

        let listUser = [];
        for (const sheetName of workbook.SheetNames) {
            const sheet = workbook.Sheets[sheetName];
            const data = xlsx.utils.sheet_to_json(sheet, { header: 1 });
            const users = data.slice(4).filter(row => row && row.length > 0);
            listUser = listUser.concat(users);
        }

        const passBcrypted = await bcrypt.hash('P4ssw0rd', 10);

        await dbConnection.query('BEGIN');

        const programQueries = await Promise.all(
            listProgram.map(program =>
                dbConnection.query('SELECT id FROM tbl_programs WHERE access_pass = $1', [program])
            )
        );
        const programMap = new Map(
            programQueries
                .map((result, index) => result.rows[0] ? [listProgram[index], result.rows[0].id] : null)
                .filter(Boolean)
        );

        // Process users in batches
        const BATCH_SIZE = 50;
        for (let i = 0; i < listUser.length; i += BATCH_SIZE) {
            const batch = listUser.slice(i, i + BATCH_SIZE);
            await Promise.all(batch.map(async (e) => {
                if (!e[5]) return;

                const mainUser = await processMainUser(dbConnection, e, passBcrypted);
                if (!mainUser) return;


                await Promise.all([
                    processSpouse(dbConnection, e, mainUser, passBcrypted, spouseProgram),
                    processAccommodation(dbConnection, e, mainUser),
                    processSouvenir(dbConnection, e, mainUser),
                    processPrograms(dbConnection, mainUser, e, programMap)
                ]);
            }));
        }


        await dbConnection.query('COMMIT');
        req.flash('success', 'Import user success!');
        return res.redirect('/users');
    } catch (error) {
        await dbConnection.query('ROLLBACK');
        console.error('Import error:', error);
        req.flash('failure', error.message);
        return res.redirect('/users');
    } finally {
        dbConnection.release();
    }
});

router.post('/update/:id', async (req, res, next) => {
    const dbConnection = await pool.connect();
    const { id } = req.params;
    try {

        const { fullname, email, phone, city, meal_preferences, main_user, category, gender, company, company_branch,
            detail_position, user_type, accommodation_id, room_no, room_type, room_preferences, room_remark, check_in, check_out, is_eligible_spouse,
            souvenir_id, souvenir_date, souvenir_start_time, souvenir_end_time, souvenir_location } = req.body;

        // Convert empty date strings to null
        const sanitizedCheckIn = check_in || null;
        const sanitizedCheckOut = check_out || null;
        const sanitizedSouvenirDate = souvenir_date || null;
        const sanitizedSouvenirStartTime = souvenir_start_time || null;
        const sanitizedSouvenirEndTime = souvenir_end_time || null;

        await dbConnection.query(`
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

        const checkAccommodation = await dbConnection.query(`
            SELECT * FROM tbl_user_accommodation WHERE user_id::TEXT = $1    
        `, [id]);

        if (accommodation_id) {
            console.log(checkAccommodation.rows);
            if (checkAccommodation.rowCount == 0) {
                await dbConnection.query(`
                    INSERT INTO tbl_user_accommodation(accommodation_id, room_no, room_type, room_preferences, room_remark, check_in, check_out, user_id)
                    VALUES($1, $2, $3, $4, $5, $6, $7, $8)
                `, [
                    accommodation_id,
                    room_no,
                    room_type,
                    room_preferences,
                    room_remark,
                    sanitizedCheckIn,
                    sanitizedCheckOut,
                    id
                ]);
            } else {
                console.log(check_in);
                await dbConnection.query(`
                    UPDATE tbl_user_accommodation SET accommodation_id = $1, room_no = $2, room_type = $3, room_preferences = $4, room_remark = $5, check_in = $6, check_out = $7, user_id = $8 WHERE id = $9
                `, [
                    accommodation_id,
                    room_no,
                    room_type,
                    room_preferences,
                    room_remark,
                    sanitizedCheckIn,
                    sanitizedCheckOut,
                    id,
                    checkAccommodation.rows[0].id
                ]);
            }
        }

        if (souvenir_date && souvenir_start_time) {
            const checkSouvenir = await dbConnection.query(`
            SELECT * FROM tbl_user_souvenir WHERE user_id = $1    
        `, [id]);

            if (checkSouvenir.rowCount == 0) {
                await dbConnection.query(`
                INSERT INTO tbl_user_souvenir(user_id, souvenir_id, date, start_time, end_time, location, claimed)
                VALUES($1, $2, $3, $4, $5, $6, $7)    
            `, [
                    id,
                    souvenir_id,
                    sanitizedSouvenirDate,
                    sanitizedSouvenirStartTime,
                    sanitizedSouvenirEndTime,
                    souvenir_location,
                    false
                ]);
            } else {
                await dbConnection.query(`
                UPDATE tbl_user_souvenir SET souvenir_id = $1, date = $2, start_time = $3, end_time = $4, location = $5    
                WHERE user_id = $6
            `, [
                    souvenir_id,
                    sanitizedSouvenirDate,
                    sanitizedSouvenirStartTime,
                    sanitizedSouvenirEndTime,
                    souvenir_location,
                    id
                ]);

            }


        }

        return res.status(200).json({
            success: true,
            message: 'User updated successfully'
        });
    } catch (error) {
        console.error(error);
        res.status(500).json({
            success: false,
            message: 'Failed to update user',
            error: error.message
        });
    } finally {
        dbConnection.release();
    }
});

router.post('/create', async (req, res, next) => {
    const dbConnection = await pool.connect();
    try {
        const { fullname, email, phone, password, meal_preferences, main_user, category, gender, company, company_branch, detail_position, user_type, accommodation, room_no, room_type, room_preferences,
            room_remark, check_in, check_out, is_eligible_spouse, souvenir_id, souvenir_date, souvenir_start_time, souvenir_end_time, souvenir_location, roles } = req.body;
        var passBcrypted = await bcrypt.hash(password, 10);
        const insertUser = await dbConnection.query(`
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

        if (accommodation) {
            await dbConnection.query(`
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
        }

        if (souvenir_id) {
            await dbConnection.query(`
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
        }

        // Assign roles to the newly created user
        if (roles) {
            const roleIds = Array.isArray(roles) ? roles : [roles];
            try {
                await assignRolesToUser(insertUser.rows[0].id, roleIds, req.user?.id || insertUser.rows[0].id);
            } catch (roleError) {
                console.error('Error assigning roles:', roleError);
                // Continue even if role assignment fails
            }
        }

        req.flash('success', 'User created successfully!');
        return res.redirect('/users');
        // return res.status(200).send({
        //     status: true,
        //     message: "SUCCESS",
        // });
    } catch (e) {
        console.log(e);
        req.flash('failure', e);
        return res.redirect('/users')
        // return res.status(500).send({
        //     status: false,
        //     message: 'Server failure!',
        // });
    } finally {
        await dbConnection.release();
    }
});

router.get('/invite-user/:id_user', async (req, res, next) => {
    const dbConnection = await pool.connect();
    try {
        const { id_user } = req.params;
        const user = await dbConnection.query(`
            SELECT
                tbl_users.*
            FROM
                tbl_users
            WHERE id::TEXT = $1
        `, [id_user]);

        if (user.rowCount === 0) {
            req.flash('failure', 'User not found');
            return res.redirect('/users');
        }

        {
            var token = signMagicToken(user.rows[0].id);
            var data = user.rows[0];

            // Send Email
            await sendMail([data.email], `${data.fullname} Toyota Dealer Convention 2026 Invitation (TDC)`, data.fullname, `${process.env.API_URL}/api/v1/authentication/update-login/${token}`);

            // Send WhatsApp
            if (data.phone) {
                const formattedPhone = formatPhoneNumber(data.phone);
                // await sendWhatsAppInvite(data.fullname, formattedPhone, token);
            }

             // update is_invited
            await dbConnection.query(`
                UPDATE tbl_users
                SET is_invited = TRUE,
                    updated_at = NOW()
                WHERE id = $1
            `, [data.id]);
        }

        req.flash('success', user.rows[0].fullname + ' invitation has been sent!');
        return res.redirect('/users');
    } catch (e) {
        console.error('[INVITE-USER]', e);
        req.flash('failure', e.message || 'Failed to send invitation');
        return res.redirect('/users');
    } finally {
        dbConnection.release();
    }
});

router.post('/delete-user/:id', async (req, res, next) => {
    const dbConnection = await pool.connect();
    try {
        const { id } = req.params;

        // Delete the user, their spouse account(s) and every row that points
        // at them, in one transaction. The old version left souvenirs, survey
        // answers, additional info and the spouse account behind.
        await dbConnection.query('BEGIN');
        const target = await dbConnection.query(`
            SELECT id FROM tbl_users WHERE id::TEXT = $1 OR parent_user::TEXT = $1
        `, [id]);
        const userIds = target.rows.map(r => r.id);

        if (userIds.length > 0) {
            for (const table of [
                'tbl_survey_answer',
                'tbl_user_survey',
                'tbl_user_program',
                'tbl_user_accommodation',
                'tbl_user_souvenir',
                'tbl_user_additional_info',
                'tbl_user_roles',
            ]) {
                await dbConnection.query(`DELETE FROM ${table} WHERE user_id = ANY($1::uuid[])`, [userIds]);
            }
            await dbConnection.query(`UPDATE tbl_user_roles SET assigned_by = NULL WHERE assigned_by = ANY($1::uuid[])`, [userIds]);
            await dbConnection.query(`DELETE FROM tbl_users WHERE id = ANY($1::uuid[])`, [userIds]);
        }
        await dbConnection.query('COMMIT');

        req.flash('success', 'User deleted successfully!');
        return res.redirect('/users');
    } catch (e) {
        await dbConnection.query('ROLLBACK').catch(() => {});
        console.log(e);
        req.flash('failure', 'Failed to delete user');
        return res.redirect('/users');
    } finally {
        dbConnection.release();
    }
});
// router.post('/invite-bulk', async (req, res, next) => {
//     const { list } = req.body;
//     const dbConnection = await pool.connect();
//     try {
//         // var listC = Array.isArray(list) ? list : [list]
//         let listId = [];
//         let userIds = [];
//         console.log(list);


//         const listParse = JSON.parse(list);

//         if (listParse.length > 0) {
//             console.log(listParse);
//             for (let i = 0; i < listParse.length; i++) {
//                 const e = listParse[i];
//                 console.log(e);
//                 const user = await dbConnection.query(`
//                         SELECT * FROM tbl_users WHERE id = $1 AND type = $2
//                     `, [e, 'MAIN']);
//                 console.log(user.rows);
//                 var token = jwt.sign({ id: e }, process.env.SECRET_KEY);
//                 var data = user.rows[0];
//                 console.log(data);

//                 await sendMail([data.email], `${data.fullname} Toyota Dealer Convention 2026 Invitation`, data.fullname, `https://api.toyotadealerconvention.com/api/v1/authentication/update-login/${token}`);
//                 userIds.push(user.id);
//             }
//         } else {
//             console.log("sending to all not logged in users");
//             // const users = await dbConnection.query(`
//             //         SELECT * FROM tbl_users  WHERE type = $1 
//             //     `, ['MAIN']);

//             const users = await dbConnection.query(`
//                     SELECT distinct tu.* FROM tbl_users tu 
// left join tbl_user_program tup on tup.user_id = tu.id
// WHERE tu.type = 'MAIN' and tup.program_id = 'e9a4233d-b1fe-4cdc-bcbd-926ccc0acd35'
//                 `);

//             users.rows.forEach((e) => {
//                 var token = jwt.sign({ id: e.id }, process.env.SECRET_KEY);
//                 console.log('sending invitation for ' + e.email);

//                 sendMail([e.email], `${e.fullname} Toyota Dealer Convention 2026 Invitation`, e.fullname, `https://api.toyotadealerconvention.com/api/v1/authentication/update-login/${token}`);
//             });
//         }
//         return res.status(200).send({
//             status: true,
//             message: "Invitation to all users been sent successfully!",
//         });
//     } catch (e) {
//         console.log(e);
//         return res.status(500).send({
//             status: false,
//             message: 'Server failure!',
//         });
//     } finally {
//         dbConnection.release();
//     }
// });
router.post('/invite-bulk', async (req, res) => {
    const dbConnection = await pool.connect();

    try {
        let userIds = []; // menyimpan user yang emailnya berhasil dikirim
        const listParse = req.body.list ? JSON.parse(req.body.list) : [];
        let users;

        // ================================
        // Tentukan target user
        // ================================
        if (listParse.length > 0) {
            // Invite user terpilih
            users = await dbConnection.query(`
                SELECT * FROM tbl_users 
                WHERE id = ANY($1) AND type = 'MAIN'
            `, [listParse]);
        } else {
            users = await dbConnection.query(`
                SELECT DISTINCT tu.*
                FROM tbl_users tu
                LEFT JOIN tbl_user_program tup ON tup.user_id = tu.id
                WHERE tu.type = 'MAIN'
            `);
        }

        // ================================
        // Kirim email undangan
        // ================================
        for (const user of users.rows) {
            try {
                const token = signMagicToken(user.id);

                await sendMail(
                    [user.email],
                    `${user.fullname} Toyota Dealer Convention 2026 Invitation (TDC)`,
                    user.fullname,
                    `${process.env.API_URL}/api/v1/authentication/update-login/${token}`
                );
                // Simpan user yang berhasil dikirim email
                userIds.push(user.id);
            } catch (err) {
                console.error('Failed email:', user.email);
            }
        }

        // ================================
        // Update status is_invited jadi true (bulk)
        // ================================
        if (userIds.length > 0) {
            await dbConnection.query(`
                UPDATE tbl_users
                SET is_invited = TRUE,
                    updated_at = NOW()
                WHERE id = ANY($1)
            `, [userIds]);
        }

        return res.json({
            status: true,
            message: 'Invitation process completed',
            successCount: userIds.length
        });

    } catch (e) {
        console.error(e);
        return res.status(500).json({
            status: false,
            message: 'Server failure',
        });
    } finally {
        dbConnection.release();
    }
});
router.post('/invite-all-spouse', async (req, res, next) => {
    const dbConnection = await pool.connect();
    try {
        // const users = await dbConnection.query(`
        //     SELECT * FROM tbl_users
        //     WHERE type = $1 AND login = false
        // `, ['SPOUSE']);
        const users = await dbConnection.query(`
            SELECT
                s.*
            FROM
                tbl_users u
            LEFT JOIN
                tbl_users s
            ON
                s.parent_user=u.id::TEXT
            WHERE
                u.type = 'MAIN'
            AND 
                s.fullname IS NOT null and (u.confirmation_spouse != 'No' OR u.confirmation_spouse IS NULL)
            AND
                -- Spouses who already opened their magic link don't need it again.
                COALESCE(s.login, false) = false
        `);

        let invitedUserIds = []; // list UserID

        // ================================
        // Kirim email undangan
        // ================================
        for (const user of users.rows) {
            try {
                const token = signMagicToken(user.id);

                // Get main user for spouse
                const mainUser = await dbConnection.query(`
                    SELECT * FROM tbl_users WHERE id::TEXT = $1
                `, [user.parent_user]);

                if (mainUser.rowCount === 0) {
                    console.error('[INVITE-ALL-SPOUSE] Main user not found for spouse:', user.id);
                    continue;
                }

                const mainUserData = mainUser.rows[0];

                if (!user.email || user.email === '') {
                    // Spouse doesn't have email, send to main user
                    await sendSpouseWithoutMail(
                        [mainUserData.email],
                        `${user.fullname ?? ''} Toyota Dealer Convention 2026 Invitation (TDC)`,
                        mainUserData.fullname,
                        `${process.env.API_URL}/api/v1/authentication/update-login/${token}`
                    );
                    console.log('[INVITE-ALL-SPOUSE] Sent invitation to main user:', mainUserData.email, 'for spouse:', user.fullname);
                } else {
                    // Spouse has email, send directly to spouse
                    await sendSpouseMail(
                        [user.email],
                        `${user.fullname} Toyota Dealer Convention 2026 Invitation (TDC)`,
                        user.fullname,
                        mainUserData.fullname ?? '-',
                        `${process.env.API_URL}/api/v1/authentication/update-login/${token}`
                    );
                    console.log('[INVITE-ALL-SPOUSE] Sent invitation to spouse:', user.email);
                }

                // Simpan user yang berhasil dikirim email
                invitedUserIds.push(user.id);
            } catch (err) {
                console.error('[INVITE-ALL-SPOUSE] Failed to send email to', user.email, err);
            }
        }

        // ================================
        // Update status is_invited jadi true (bulk)
        // ================================
        if (invitedUserIds.length > 0) {
            await dbConnection.query(`
                UPDATE tbl_users
                SET is_invited = TRUE,
                    updated_at = NOW()
                WHERE id = ANY($1)
            `, [invitedUserIds]);
        }

        return res.status(200).send({
            status: true,
            message: `Invitation sent successfully to ${invitedUserIds.length} spouses who haven't logged in!`,
        });
    } catch (e) {
        console.error(e);
        return res.status(500).send({
            status: false,
            message: 'Server failure!',
        });
    } finally {
        dbConnection.release();
    }
});

// Export users to Excel
router.get('/export', async (req, res) => {
    const dbConnection = await pool.connect();
    try {
        // Get all programs first
        const programsResult = await dbConnection.query(`
            SELECT id, title_en, title_id
            FROM tbl_programs
            ORDER BY id ASC
        `);
        const programs = programsResult.rows;

        const query = `
            SELECT u.id, u.fullname, u.email, u.phone, u.city, u.meal_preferences, u.gender,
                u.company_name, u.company_branch, u."position", u."type",
                u.is_eligible_spouse, u.tdc_id,
                a.room_no, a.room_type, a.room_preferences, a.room_remark, a.check_in, a.check_out, u.login as has_login, u.last_login
            FROM tbl_users u
            LEFT JOIN tbl_user_accommodation a ON u.id = a.user_id
            WHERE u."type" = 'MAIN' OR u."type" = 'SPOUSE'
            GROUP BY u.id, u.fullname, u.email, u.phone, u.city, u.meal_preferences, u.gender,
                u.company_name, u.company_branch, u."position", u."type",
                u.is_eligible_spouse, u.tdc_id,
                a.room_no, a.room_type, a.room_preferences, a.room_remark, a.check_in, a.check_out, u.login, u.last_login
            ORDER BY u.id ASC
        `;
        const result = await dbConnection.query(query);

        // Get check-in status for each user-program combination
        const userIds = result.rows.map(u => u.id);
        const programCheckins = userIds.length > 0 ? await dbConnection.query(`
            SELECT up.user_id, up.program_id, up.checkin_date, up.venue_gate, up.venue_seat, p.title_en
            FROM tbl_user_program up
            JOIN tbl_programs p ON p.id = up.program_id
            WHERE up.user_id = ANY($1)
        `, [userIds]) : { rows: [] };

        // Create a map for quick lookup: user_id -> program_id -> checkin info
        const checkinMap = {};
        programCheckins.rows.forEach(row => {
            if (!checkinMap[row.user_id]) {
                checkinMap[row.user_id] = {};
            }
            checkinMap[row.user_id][row.program_id] = {
                hasCheckedIn: row.checkin_date !== null,
                venue_gate: row.venue_gate,
                venue_seat: row.venue_seat
            };
        });

        // Transform data to include program columns
        const transformedData = result.rows.map(user => {
            const row = {
                fullname: user.fullname,
                email: user.email,
                phone: user.phone,
                city: user.city,
                meal_preferences: user.meal_preferences,
                gender: user.gender,
                company_name: user.company_name,
                company_branch: user.company_branch,
                position: user.position,
                type: user.type,
                is_eligible_spouse: user.is_eligible_spouse,
                tdc_id: user.tdc_id,
                room_no: user.room_no,
                room_type: user.room_type,
                room_preferences: user.room_preferences,
                room_remark: user.room_remark,
                check_in: user.check_in,
                check_out: user.check_out,
                has_login: user.has_login,
                last_login: user.last_login
            };

            // Add program assignment columns (O if assigned, empty if not)
            programs.forEach(program => {
                const checkinInfo = checkinMap[user.id]?.[program.id];
                row[program.title_en] = checkinInfo ? 'O' : '';
            });

            return row;
        });

        // Create workbook and worksheet
        const workbook = xlsx.utils.book_new();
        const worksheet = xlsx.utils.json_to_sheet(transformedData);

        // Add worksheet to workbook
        xlsx.utils.book_append_sheet(workbook, worksheet, 'Users');

        // Generate Excel file
        const excelBuffer = xlsx.write(workbook, { type: 'buffer', bookType: 'xlsx' });

        // Set response headers
        res.setHeader('Content-Type', 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
        res.setHeader('Content-Disposition', 'attachment; filename=users.xlsx');

        // Send the file
        res.send(excelBuffer);
    } catch (error) {
        console.error('Export error:', error);
        req.flash('failure', 'Failed to export users');
        res.redirect('/users');
    } finally {
        await dbConnection.release();
    }
});

// Export users with magic login URLs
router.get('/export-magic-login', userController.exportUsersToExcel);

router.get('/logged-in-count', userController.getLoggedInUsersByType);

module.exports = router;
