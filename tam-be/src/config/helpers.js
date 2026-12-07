const xlsx = require('xlsx');
const { randomPasswordHash } = require('./password');

module.exports = {
    splitId: (data) => {
        var result = '';
        var id = data.split(" ");
        for (let i = 0; i < id.length; i++) {
            const d = id[i].charAt(0);
            result += d;
        }

        return result;
    },
    generateImportRequest: async (data) => {
        // var id = module.exports.splitId(data.__EMPTY_5);
        var id = data.__EMPTY_5 ?? 'TEST';
        var name = data.__EMPTY_8 ?? '';
        var company_name = data.__EMPTY_5 ?? '';
        var category = data.__EMPTY_6 ?? '';
        var email = data['10'] ?? '';
        var phone = data['9'] ?? '';
        var company_branch = data.__EMPTY_15 ?? '';
        var passBcrypted = await randomPasswordHash();
        var position = data.__EMPTY_7;
        var gender = data['6'];

        var fields = [
            name,
            email,
            phone,
            passBcrypted,
            '',
            null,
            null,
            category,
            gender,
            company_name,
            company_branch,
            position,
            'MAIN',
            true
        ];

        return fields;
    },

    generateRandomEmail: (length) => {
        let result = '';
        const characters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
        const charactersLength = characters.length;
        let counter = 0;
        while (counter < length) {
            result += characters.charAt(Math.floor(Math.random() * charactersLength));
            counter += 1;
        }
        return result + '@g.toyotadealerconvention.com';
    },
    // Reads the participant import workbook (the format used by "Import User"):
    // - within the first 5 rows, columns 8..12 hold the access_pass of the 5 programs;
    // - row 3, column 13 holds the access_pass of the spouse program;
    // - participant rows start at row 5 (index 4), one array per row.
    readImportWorkbook: (workbook) => {
        let listProgram = [];
        let spouseAccessPass = null;
        let listUser = [];

        for (const sheetName of workbook.SheetNames) {
            const data = xlsx.utils.sheet_to_json(workbook.Sheets[sheetName], { header: 1 });

            if (listProgram.length !== 5) {
                spouseAccessPass = data[2]?.[13] ?? null;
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
            }

            listUser = listUser.concat(data.slice(4).filter((row) => row && row.length > 0));
        }

        if (listProgram.length !== 5) {
            throw new Error('Could not find valid program list in Excel file');
        }

        return { listProgram, listUser, spouseAccessPass };
    },

    // access_pass -> program id, in file column order. A program missing from
    // the DB keeps its slot (id null) so the columns of the programs after it
    // still line up with processPrograms' column table.
    buildProgramMap: (listProgram, programQueries) => new Map(
        listProgram.map((program, index) => [program, programQueries[index]?.rows[0]?.id ?? null])
    ),

    processMainUser: async (connect, e, passBcrypted) => {
        if (!e[4] || e[4].length <= 1) return null;

        // Check existing user by TDC ID
        const checkTdcId = await connect.query(
            'SELECT id FROM tbl_users WHERE tdc_id = $1',
            [e[4]]
        );

        // Prepare user data
        const userData = [
            e[5],     // fullname
            e[26],    // email
            e[25],    // phone
            passBcrypted,
            e[23],    // category
            e[24],    // gender
            e[16],    // company name
            e[19],    // company branch
            e[20],    // position
            e[51] == 'Yes' ? true : false, // Is eligible spouse
            e[4]      // tdc_id
        ];

        let userId;
        if (checkTdcId.rowCount === 0) {
            // Insert new user
            const result = await connect.query(`
                INSERT INTO tbl_users(
                    fullname, email, phone, password, city, 
                    meal_preferences, category, gender, 
                    company_name, company_branch, position, 
                    type, is_eligible_spouse, login, tdc_id
                ) VALUES($1, $2, $3, $4, '', null, $5, $6, $7, $8, $9, 'MAIN', $10, false, $11)
                RETURNING id
            `, userData);
            userId = result.rows[0].id;
        } else {
            // Update existing user
            userId = checkTdcId.rows[0].id;
            const updateUser = [
                e[5],     // fullname
                e[25],    // phone
                e[26],    // email
                e[23],    // category
                e[24],    // gender
                e[16],    // company name
                e[19],    // company branch
                e[20],    // position
                e[51] == 'Yes' ? true : false, // Is eligible spouse
            ];
            await connect.query(`
                UPDATE tbl_users 
                SET 
                    fullname = $1, 
                    phone = $2, 
                    email = $3, 
                    category = $4, 
                    gender = $5, 
                    company_name = $6, 
                    company_branch = $7, 
                    position = $8,
                    is_eligible_spouse = $9
                WHERE id = $10
            `, [...updateUser, userId]);
        }

        return userId;
    },

    processSpouse: async (connect, e, mainUser, passBcrypted, spouseProgram) => {
        if (!e[52]) return null;
        if (e[52] == '') return null;

        // Fetch main user details for comparison
        const mainUserDetails = await connect.query(
            'SELECT email, phone FROM tbl_users WHERE id = $1',
            [mainUser]
        );

        // Determine email and phone, set to null if matching main user
        const email = mainUserDetails.rows[0].email === e[54] ? null : e[54];
        const phone = mainUserDetails.rows[0].phone === e[53] ? null : e[53];
        const fullname = e[52];

        // Check for existing spouse by parent user and name
        const existingSpouse = await connect.query(
            'SELECT id FROM tbl_users WHERE parent_user = $1 AND fullname = $2',
            [mainUser, fullname]
        );

        const spouseData = [
            fullname,
            email,
            phone,
            mainUser,
            'SPOUSE',
            passBcrypted
        ];

        let spouseId;
        if (existingSpouse.rowCount > 0) {
            // Update existing spouse
            spouseId = existingSpouse.rows[0].id;
            await connect.query(`
                UPDATE tbl_users 
                SET 
                    fullname = COALESCE($4, fullname),
                    email = COALESCE($1, email), 
                    phone = COALESCE($2, phone)
                WHERE id = $3
            `, [email, phone, spouseId, fullname]);
        } else {
            // Insert new spouse
            const result = await connect.query(`
                INSERT INTO tbl_users(
                    fullname, email, phone, parent_user, type, password
                ) VALUES($1, $2, $3, $4, $5, $6)
                ON CONFLICT (fullname, parent_user) DO UPDATE SET 
                    fullname = EXCLUDED.fullname,
                    email = EXCLUDED.email, 
                    phone = EXCLUDED.phone
                RETURNING id
            `, spouseData);
            spouseId = result.rows[0].id;
        }

        // Process spouse-specific data
        await Promise.all([
            module.exports.processAccommodation(connect, e, spouseId),
            module.exports.processSouvenir(connect, e, spouseId, 'spouse'),
            module.exports.processSpouseProgram(connect, spouseProgram, spouseId)
        ]);

        return spouseId;
    },

    processSpouseProgram: async (connect, spouseProgram, userId) => {
        if (!spouseProgram) return;

        // Check and insert user program
        const existingProgram = await connect.query(
            'SELECT id FROM tbl_user_program WHERE user_id = $1 AND program_id = $2',
            [userId, spouseProgram.id]
        );

        if (existingProgram.rowCount === 0) {
            await connect.query(`
                INSERT INTO tbl_user_program(user_id, program_id)
                VALUES($1, $2)
            `, [userId, spouseProgram.id]);
        }

        // Check and insert survey
        const surveyCheck = await connect.query(
            'SELECT id FROM tbl_survey WHERE program_id = $1',
            [spouseProgram.id]
        );

        if (surveyCheck.rowCount > 0) {
            await connect.query(`
                INSERT INTO tbl_user_survey(survey_id, user_id, status)
                VALUES($1, $2, 'PENDING')
                ON CONFLICT (survey_id, user_id) DO NOTHING
            `, [surveyCheck.rows[0].id, userId]);
        }
    },

    processAccommodation: async (connect, e, userId) => {
        if (!e[37]) return;

        // Parse dates safely
        const parseDate = (dateStr) => {
            try {
                const date = new Date(dateStr);
                return isNaN(date.getTime()) ? null : date.toISOString().split('T')[0];
            } catch {
                return null;
            }
        };

        const checkIn = parseDate(e[40]);
        const checkOut = parseDate(e[41]);

        // Insert or update accommodation
        const accommodationResult = await connect.query(`
            INSERT INTO tbl_accommodation(hotel_name, check_in, check_out)
            VALUES($1, $2::date, $3::date)
            ON CONFLICT (hotel_name) DO UPDATE
            -- One row per hotel, many guests: keep the earliest check-in and the
            -- latest check-out instead of whatever the last Excel row had.
            SET check_in = LEAST(tbl_accommodation.check_in, EXCLUDED.check_in),
                check_out = GREATEST(tbl_accommodation.check_out, EXCLUDED.check_out)
            RETURNING id
        `, [e[37], checkIn, checkOut]);

        const accommodationId = accommodationResult.rows[0].id;

        const checkAccommodationUser = await connect.query(`
                SELECT * FROM tbl_user_accommodation WHERE user_id = $1    
            `, [userId]);

        if (checkAccommodationUser.rowCount == 0) {
            await connect.query(`
                    INSERT INTO tbl_user_accommodation(
                        accommodation_id, room_no, room_type, 
                        room_remark, check_in, check_out, user_id
                    ) VALUES ($1, $2, $3, $4, $5::date, $6::date, $7)
                    ON CONFLICT (accommodation_id, user_id) DO UPDATE 
                    SET 
                        room_no = EXCLUDED.room_no,
                        room_type = EXCLUDED.room_type,
                        room_remark = EXCLUDED.room_remark
                `, [
                accommodationId,
                e[38],
                e[39],
                e[42],
                checkIn,
                checkOut,
                userId
            ]);
        }
    },

    processSouvenir: async (connect, e, userId, type = 'main') => {
        const souvenirIndex = type === 'main' ? 43 : 55;
        const dateIndex = type === 'main' ? 45 : 57;
        const timeIndex = type === 'main' ? 46 : 58;
        const locationIndex = type === 'main' ? 44 : 56;

        if (!e[souvenirIndex]) return;

        const souvenir = await connect.query(`
            INSERT INTO tbl_souvenir(name, image, total_claim)
            VALUES($1, null, 0)
            ON CONFLICT (name) DO UPDATE SET name = EXCLUDED.name
            RETURNING id
        `, [e[souvenirIndex]]);
        const souvenirId = souvenir.rows[0].id;

        // Update the existing assignment in place: deleting and re-inserting
        // it with claimed=false reset every claim on each re-import.
        const existing = await connect.query(`
            SELECT id FROM tbl_user_souvenir WHERE user_id = $1 ORDER BY claimed DESC NULLS LAST, created_at ASC
        `, [userId]);

        if (existing.rowCount > 0) {
            await connect.query(`
                UPDATE tbl_user_souvenir SET
                    souvenir_id = $1,
                    date = $2,
                    start_time = $3,
                    location = $4,
                    updated_at = NOW()
                WHERE id = $5
            `, [souvenirId, e[dateIndex] ?? null, e[timeIndex] ?? null, e[locationIndex], existing.rows[0].id]);
        } else {
            await connect.query(`
                INSERT INTO tbl_user_souvenir(
                    user_id, souvenir_id, date, start_time,
                    end_time, location, claimed
                ) VALUES($1, $2, $3, $4, null, $5, false)
            `, [userId, souvenirId, e[dateIndex] ?? null, e[timeIndex] ?? null, e[locationIndex]]);
        }
    },

    // Awaited sequentially: this used to return an array of un-awaited
    // promises, so queries could run after COMMIT and errors crashed the server.
    // onlyProgramId: when set (per-program import), the other programs in the
    // file are left untouched.
    processPrograms: async (connect, mainUser, e, programMap, onlyProgramId = null) => {
        const programData = [
            { seatIndex: null, gate: null, participant: 8 },
            { seatIndex: 27, gate: null, participant: 9 },
            { seatIndex: null, gate: null, participant: 10 },
            { seatIndex: 29, gate: 28, participant: 11 },
            { seatIndex: 31, gate: 30, participant: 12 }
        ];

        const programNames = Array.from(programMap.keys());
        for (let index = 0; index < programNames.length; index++) {
            const programId = programMap.get(programNames[index]);
            const data = programData[index];

            if (!programId) continue;
            if (onlyProgramId && String(programId) !== String(onlyProgramId)) continue;

            if (!data) {
                console.warn(`No program data found for index ${index}`);
                continue;
            }

            const seat = data.seatIndex ? e[data.seatIndex] : null;
            const gate = data.gate ? e[data.gate] : null;
            const isParticipant = e[data.participant] === 'O';

            const existingProgram = await connect.query(
                'SELECT id, checkin_date FROM tbl_user_program WHERE user_id = $1 AND program_id = $2',
                [mainUser, programId]
            );

            if (!isParticipant) {
                // Never drop a row that already holds a check-in.
                if (existingProgram.rowCount > 0 && !existingProgram.rows[0].checkin_date) {
                    await connect.query(`
                        DELETE FROM tbl_user_program WHERE id = $1
                    `, [existingProgram.rows[0].id]);
                } else if (existingProgram.rowCount > 0) {
                    console.warn(`Import: keeping checked-in program ${programId} for user ${mainUser}`);
                }
                continue;
            }

            if (existingProgram.rowCount === 0) {
                await connect.query(`
                    INSERT INTO tbl_user_program(user_id, program_id, venue_gate, venue_seat, checkin_date)
                    VALUES($1, $2, $3, $4, null)
                `, [mainUser, programId, gate, seat]);
            } else {
                await connect.query(`
                    UPDATE tbl_user_program SET venue_gate = $1, venue_seat = $2 WHERE id = $3
                `, [gate, seat, existingProgram.rows[0].id]);
            }

            const surveyCheck = await connect.query(`
                SELECT * FROM tbl_survey WHERE program_id = $1
            `, [programId]);

            if (surveyCheck.rowCount > 0) {
                const mandatory = !!(e[64] && surveyCheck.rows[0].code && e[64].includes(surveyCheck.rows[0].code));
                // Requires the unique index on tbl_user_survey(survey_id, user_id).
                await connect.query(`
                    INSERT INTO tbl_user_survey(survey_id, user_id, status, is_required)
                    VALUES($1, $2, $3, $4)
                    ON CONFLICT (survey_id, user_id)
                    DO UPDATE SET is_required = EXCLUDED.is_required
                `, [surveyCheck.rows[0].id, mainUser, 'PENDING', mandatory]);
            }
        }
    }
}