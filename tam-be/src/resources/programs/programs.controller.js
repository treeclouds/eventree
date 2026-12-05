const pool = require('../../config/connect');
const { makeProgramSurveysAvailable } = require('../../config/survey_helpers');
const path = require('path');
const { getRandFileName } = require('../../config/rand_filename');
const { v4: uuidv4 } = require('uuid');


module.exports = {
    list: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            // Read-only query: no transaction needed (a failed BEGIN without
            // ROLLBACK used to return a broken connection to the pool).
            const data = await connect.query(`
                SELECT 
                    tbl_programs.*,
                    tbl_program_dress_code.title_en AS dress_code_en,
                    tbl_program_dress_code.title_id AS dress_code_id,
                    tbl_program_dress_code.image AS dress_code_image
                FROM 
                    tbl_programs 
                LEFT JOIN
                    tbl_program_dress_code
                ON  
                    tbl_program_dress_code.program_id=tbl_programs.id
                WHERE tbl_programs.deleted_at IS NULL  
            `);

            return res.status(200).send({
                status: true,
                message: 'SUCCESS',
                result: data.rows,
            });
        } catch (e) {
            console.log(e);
            return res.status(500).send({
                status: false,
                message: "Server failure!",
            });
        } finally {
            connect.release();
        }
    },
    create: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            var programPublic = 'public/program/';
            var settingPublic = 'public/setting_layout/';
            var dresscodePublic = 'public/dress_code/';
            const { title, description, address, venue, latitude, longitude, date, start_time, end_time, dresscode_desc } = req.body;

            let programImage = null;
            let settingImage = null;
            let dressCodeImage = null;

            if (req.files) {
                const { program, setting, dress_code } = req.files;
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
                if (dress_code) {
                    var randName = getRandFileName();
                    var extension = path.extname(dress_code.name);
                    dressCodeImage = randName + extension;
                    dress_code.mv(dresscodePublic + randName + extension);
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

            await connect.query(`
                INSERT INTO tbl_program_dress_code (program_id, value, image) 
                VALUES($1, $2, $3)    
            `, [
                insertProgram.rows[0].id,
                dresscode_desc,
                dressCodeImage
            ]);

            return res.status(200).send({
                status: true,
                message: "SUCCESS",
            });
        } catch (e) {

            return res.status(500).send({
                status: false,
                message: 'Server failure!',
            });
        } finally {
            connect.release();
        }
    },
    addParticipantImportToPrograms: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            const { id } = req.params;

            if (!req.files) {
                return res.status(403).send({
                    status: false,
                    message: "No file uploaded!",
                });
            }

            const check = await connect.query(`
                SELECT * FROM tbl_programs WHERE id = $1    
            `, [id]);

            if (check.rowCount == 0) {
                return res.status(403).send({
                    status: false,
                    message: 'Program not found!'
                });
            }

        } catch (e) {
            return res.status(500).send({
                status: false,
                message: "Server failure!",
            });
        } finally {
            connect.release();
        }
    },
    addRules: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            const { id } = req.params;
            const { value } = req.body;

            await connect.query(`
                INSERT INTO tbl_program_rules (program_id, value)
                VALUES($1, $2)    
            `, [
                id,
                value,
            ]);

            return res.status(200).send({
                status: true,
                message: 'SUCCESS'
            });
        } catch (e) {
            return res.status(500).send({
                status: false,
                message: 'Server failure!',
            });
        } finally {
            connect.release();
        }
    },
    addParticipant: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            const { id } = req.params;
            const { user_id, venue_gate, venue_seat } = req.body;

            const checkUser = await connect.query(`
                SELECT * FROM tbl_users WHERE id = $1    
            `, [user_id]);

            if (checkUser.rowCount == 0) {
                return res.status(403).send({
                    status: false,
                    message: "User not found!",
                });
            }

            const accessPass = uuidv4().substring(0, 5).toUpperCase();

            await connect.query(`
                INSERT INTO tbl_user_program (user_id, program_id, venue_gate, venue_seat, access_pass)
                VALUES($1, $2, $3, $4, $5)    
            `, [
                user_id,
                id,
                venue_gate,
                venue_seat,
                accessPass
            ]);

            return res.status(200).send({
                status: true,
                message: "SUCCESS",
            });
        } catch (e) {

            return res.status(500).send({
                status: false,
                message: 'Server failure!',
            });
        } finally {
            connect.release();
        }
    },
    myProgram: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            await connect.query('BEGIN');  // Start transaction

            const { id } = req.user;
            // lang is interpolated into a column name, so it must come from a whitelist.
            const lang = req.query.lang === 'id' ? 'id' : 'en';
            const page = Math.max(parseInt(req.query.page, 10) || 1, 1);
            const limit = Math.min(Math.max(parseInt(req.query.limit, 10) || 20, 1), 100);
            const offset = (page - 1) * limit;

            // Values are parameterized; only the whitelisted lang is interpolated.
            const baseQuery = `
              WITH ranked_programs AS (
    SELECT 
        tbl_programs.title_${lang} AS program_name,
        tbl_programs.description_${lang} AS program_description,
        tbl_programs.image AS program_image,
        tbl_programs.status_text as status_text,
        true AS status,
        TO_CHAR(tbl_programs.date, 'Dy, DD Mon YYYY') AS date,
        TO_CHAR(tbl_programs.start_time::time, 'HH24:MI') || ' - ' || 
        TO_CHAR(tbl_programs.end_time::time, 'HH24:MI') AS time,
        CONCAT(tbl_programs.address, ' - ', tbl_programs.venue) AS location,
        tbl_programs.date AS sort_date,
        tbl_programs.start_time AS sort_time,
        tbl_user_program.*,
        ROW_NUMBER() OVER (
            ORDER BY tbl_programs.date ASC, tbl_programs.start_time ASC
        ) AS rn_up_next
    FROM 
        tbl_user_program 
    LEFT JOIN
        tbl_programs
    ON
        tbl_programs.id = tbl_user_program.program_id
    WHERE       
        tbl_user_program.user_id = $1
)
SELECT
    program_name,
    program_description,
    program_image,
    status,
    status_text,
    date,
    time,
    location,
    *
FROM ranked_programs
-- Sort on the real date/time: "date" above is formatted text ('Thu, ...'),
-- which sorted alphabetically by weekday name.
ORDER BY sort_date ASC NULLS LAST, sort_time ASC NULLS LAST
LIMIT $2 OFFSET $3;
`;


            const countQuery = `
                SELECT COUNT(*) 
                FROM tbl_user_program 
                WHERE user_id = $1`;


            const [data, totalCount] = await Promise.all([
                connect.query(baseQuery, [id, limit, offset]),
                connect.query(countQuery, [id])
            ]);

            await connect.query('COMMIT');

            // Calculate pagination metadata
            const total = parseInt(totalCount.rows[0].count);
            const totalPages = Math.ceil(total / limit);

            return res.status(200).send({
                status: true,
                message: 'SUCCESS',
                result: data.rows,
                pagination: {
                    currentPage: parseInt(page),
                    totalPages,
                    totalItems: total,
                    itemsPerPage: parseInt(limit)
                }
            });
        } catch (e) {
            console.log(e);
            await connect.query('ROLLBACK');

            // Log error with context for debugging
            console.error('MyProgram Error:', {
                error: e.message,
                code: e.code,
                detail: e.detail,
                user: req.user?.id,
                query: req.query
            });

            // Handle specific database errors
            if (e.code === '40P01') { // deadlock detected
                return res.status(409).send({
                    status: false,
                    message: 'Please try again in a moment',
                });
            }

            if (e.code === '57014') { // query cancelled
                return res.status(503).send({
                    status: false,
                    message: 'Service temporarily unavailable',
                });
            }

            return res.status(500).send({
                status: false,
                message: 'Server failure!',
            });
        } finally {
            connect.release();
        }
    },
    checkinProgram: async (req, res) => {
        let connect;
        try {
            connect = await pool.connect();
            await connect.query('BEGIN');

            const { qr_result } = req.params;
            const { id } = req.user;
            // The app sends the program the participant is checking in to; the
            // access pass itself is never sent to the phone.
            const expectedProgramId = req.query.program_id ? String(req.query.program_id) : null;

            // No lock on the program row: every check-in for the venue used to
            // queue behind it. Only the user's own tbl_user_program row is locked.
            const checkResult = await connect.query(`
                SELECT id, is_closed FROM tbl_programs
                WHERE access_pass = $1 AND deleted_at IS NULL
            `, [qr_result]);

            if (checkResult.rowCount === 0) {
                await connect.query('ROLLBACK');
                return res.status(200).json({
                    status: false,
                    message: "Access pass not registered!"
                });
            }

            // A real QR, but of another program than the one on screen.
            if (expectedProgramId && String(checkResult.rows[0].id) !== expectedProgramId) {
                await connect.query('ROLLBACK');
                return res.status(200).json({
                    status: false,
                    message: "QR Code is not valid."
                });
            }

            // Check if program is closed
            if (checkResult.rows[0].is_closed) {
                await connect.query('ROLLBACK');
                return res.status(403).json({
                    status: false,
                    message: "Program is currently closed for check-in!"
                });
            }

            const programId = checkResult.rows[0].id;

            const userPrograms = await connect.query(`
                SELECT id FROM tbl_user_program 
                WHERE user_id = $1 AND program_id = $2
                FOR UPDATE
            `, [id, programId]);

            if (userPrograms.rowCount === 0) {
                await connect.query('ROLLBACK');
                return res.status(200).json({
                    status: false,
                    message: "You're not a participant of this program!"
                });
            }

            await connect.query(`
                UPDATE tbl_user_program
                -- Keep the first check-in time when the participant scans again.
                SET checkin_date = COALESCE(checkin_date, NOW())
                WHERE program_id = $1 AND user_id = $2
            `, [programId, id]);

            await makeProgramSurveysAvailable(connect, id, programId);

            await connect.query('COMMIT');

            return res.status(200).json({
                status: true,
                message: 'SUCCESS'
            });

        } catch (error) {
            if (connect) {
                await connect.query('ROLLBACK');
            }
            console.error('Error in checkinProgram:', error);
            return res.status(500).json({
                status: false,
                message: "An error occurred while processing your request"
            });
        } finally {
            if (connect) {
                connect.release();
            }
        }
    },
    checkinUpnextProgram: async (req, res) => {
        const connect = await pool.connect();
        try {
            await connect.query('BEGIN');

            const { qr_result } = req.params;
            const { id } = req.user;

            // 1. The scanned QR must be a real program; the user is checked in
            //    to their own next program that starts after the scanned one.
            const currentProgram = await connect.query(`
                SELECT id, date, start_time FROM tbl_programs
                WHERE access_pass = $1 AND deleted_at IS NULL
            `, [qr_result]);

            if (currentProgram.rowCount === 0) {
                await connect.query('ROLLBACK');
                return res.status(200).send({
                    status: false,
                    message: "Access pass not registered!"
                });
            }

            const current = currentProgram.rows[0];
            const checkResult = await connect.query(`
                SELECT p.id
                FROM tbl_programs p
                JOIN tbl_user_program up ON up.program_id = p.id AND up.user_id = $1
                WHERE p.deleted_at IS NULL
                  AND p.id <> $2
                  AND (p.date, COALESCE(p.start_time, '00:00'::timetz)) >
                      ($3::date, COALESCE($4::timetz, '00:00'::timetz))
                  AND COALESCE(p.is_closed, false) = false
                ORDER BY p.date ASC, p.start_time ASC NULLS LAST
                LIMIT 1
            `, [id, current.id, current.date, current.start_time]);

            if (checkResult.rowCount === 0) {
                await connect.query('ROLLBACK');
                return res.status(403).send({
                    status: false,
                    message: "No upcoming program found!"
                });
            }

            const programId = checkResult.rows[0].id;

            // 2. Check user program participation with row lock
            const userPrograms = await connect.query(`
                SELECT id FROM tbl_user_program 
                WHERE user_id = $1 AND program_id = $2
                FOR UPDATE
            `, [id, programId]);

            if (userPrograms.rowCount === 0) {
                await connect.query('ROLLBACK');
                return res.status(403).send({
                    status: false,
                    message: "You're not a participant of the next program!"
                });
            }

            // 3. Update check-in status
            await connect.query(`
                UPDATE tbl_user_program
                -- Keep the first check-in time when the participant scans again.
                SET checkin_date = COALESCE(checkin_date, NOW())
                WHERE program_id = $1 AND user_id = $2
            `, [programId, id]);

            // 4. Open the next program's surveys (never re-open COMPLETED ones)
            await makeProgramSurveysAvailable(connect, id, programId);

            await connect.query('COMMIT');

            return res.status(200).send({
                status: true,
                message: 'SUCCESS'
            });

        } catch (error) {
            await connect.query('ROLLBACK');

            // Log the error with more context
            console.error('Checkin Up Next Error:', {
                error: error.message,
                code: error.code,
                detail: error.detail,
                user: req.user?.id,
                qr: req.params?.qr_result
            });

            // If it's a deadlock, return a specific message
            if (error.code === '40P01') {
                return res.status(409).send({
                    status: false,
                    message: 'Please try again in a moment'
                });
            }

            return res.status(500).send({
                status: false,
                message: 'Server failure!'
            });
        } finally {
            connect.release();
        }
    },

    detail: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            const { id } = req.params;
            const { lang } = req.query;
            const { id: userId } = req.user;
            let query_td = ``;

            if (lang == 'id') {
                query_td = `
                    tbl_programs.title_id AS title,
                    tbl_programs.description_id AS description,
                    tbl_program_information.title_id AS information,
                `;
            } else {
                query_td = `
                tbl_programs.title_en AS title,
                tbl_programs.description_en AS description,
                tbl_program_information.title_en AS information,
            `;
            }

            const program = await connect.query(`
                SELECT 
                    ${query_td}
                    tbl_programs.address AS address,
                    tbl_programs.venue AS venue,
                    tbl_programs.latitude AS latitude,
                    tbl_programs.longitude AS longitude,
                    tbl_programs.date AS date,
                    tbl_programs.start_time AS start_time,
                    tbl_programs.end_time AS end_time,
                    tbl_programs.setting_layout AS setting_layout,
                    tbl_programs.image AS image, 
                    tbl_programs.header_image AS header_image, 
                    tbl_programs.created_at AS created_at,
                    tbl_programs.status_text AS status_text,
                    TO_CHAR(tbl_programs.date, 'Dy, DD Mon YYYY') AS date,
                    TO_CHAR(tbl_programs.start_time::time, 'HH24:MI') || ' - ' || TO_CHAR(tbl_programs.end_time::time, 'HH24:MI') AS time,
                    CONCAT(tbl_programs.address, ' - ', tbl_programs.venue) AS location,
                    tbl_user_program.venue_gate AS venue_gate,
                    tbl_user_program.venue_seat AS venue_seat,
                    tbl_user_program.checkin_date AS checkin_date
                FROM 
                    tbl_programs
                INNER JOIN
                    tbl_user_program
                ON 
                    tbl_user_program.program_id=tbl_programs.id
                    AND tbl_user_program.user_id = $2
                LEFT JOIN
                    tbl_program_information
                ON
                    tbl_program_information.program_id=tbl_programs.id
                WHERE 
                    tbl_programs.id::TEXT = $1  
            `, [id, userId]);

            const dressCode = await connect.query(`
                SELECT 
                   ${lang == 'id' ? 'tbl_program_dress_code.title_id' : ' tbl_program_dress_code.title_en'} AS title,
                    tbl_program_dress_code.image AS dress_code_image
                FROM tbl_program_dress_code 
                WHERE program_id = $1
            `, [id]);

            const dressCodeRules = await connect.query(`
                SELECT 
                   ${lang == 'id' ? 'tbl_program_dress_code.rules_id' : ' tbl_program_dress_code.rules_en'} AS rules
                FROM tbl_program_dress_code 
                WHERE program_id = $1
            `, [id]);

            const rules = await connect.query(`
                SELECT 
                   ${lang == 'id' ? 'rules_id' : 'rules_en'} AS rules
                FROM tbl_programs WHERE id = $1
            `, [id]);

            const rundown = await connect.query(`
                SELECT 
                    tbl_program_rundown.start_time AS time,
                    ${lang == 'id' ? 'tbl_program_rundown.activity_id' : 'tbl_program_rundown.activity_en'} AS activity 
                FROM 
                    tbl_program_rundown
                WHERE program_id = $1
                ORDER BY tbl_program_rundown.start_time ASC NULLS LAST
            `, [id]);



            return res.status(200).send({
                status: true,
                message: 'SUCCESS',
                data: program.rows[0] ?? null,
                dress_code: {
                    dress_code_image: dressCode.rows[0] ? dressCode.rows[0].dress_code_image : null,
                    title: dressCode.rows[0] ? dressCode.rows[0].title : null,
                    // A program without dress code used to throw here (500).
                    dress_rules: dressCodeRules.rows[0] ? dressCodeRules.rows[0].rules : null
                },
                rules: rules.rows[0] ? rules.rows[0].rules : null,
                rundown: rundown.rows,
            });
        } catch (e) {
            console.log(e);
            return res.status(500).send({
                status: false,
                message: "Server failure!",
            });
        } finally {
            await connect.release();
        }
    },
}