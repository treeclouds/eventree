const bcrypt = require('bcryptjs');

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
        var passBcrypted = await bcrypt.hash('12345678', 10);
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
            SET check_in = EXCLUDED.check_in, check_out = EXCLUDED.check_out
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
                        room_remark = EXCLUDED.room_remark,
                        check_in = EXCLUDED.check_in,
                        check_out = EXCLUDED.check_out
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

        // Insert or update souvenir
        const result = await connect.query(`
            WITH deleted AS (
                DELETE FROM tbl_user_souvenir
                WHERE user_id = $2
                RETURNING *
            ), inserted_souvenir AS (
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
        `, [
            e[souvenirIndex],
            userId,
            e[dateIndex] ?? null,
            e[timeIndex] ?? null,
            e[locationIndex]
        ]);
    },

    processPrograms: async (connect, mainUser, e, programMap) => {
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
                    .then(async (existingProgram) => {
                        if (existingProgram.rowCount === 0) {

                            await connect.query(`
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
                        } else {
                            await connect.query(`
                                UPDATE tbl_user_program SET 
                                venue_gate = $1,
                                venue_seat = $2
                                WHERE 
                                    id = $3
                            `, [gate, seat, existingProgram.rows[0].id]);
                        }
                        return existingProgram;
                    })
                    .then(async (result) => {
                        const surveyCheck = await connect.query(`
                        SELECT * FROM tbl_survey WHERE program_id = $1    
                    `, [programId]);

                        if (surveyCheck.rowCount > 0) {
                            var mandatory = false;
                            if (surveyCheck.rows[0].code && e[64].includes(surveyCheck.rows[0].code)) {
                                mandatory = true;
                            }
                            await connect.query(`
                            INSERT INTO tbl_user_survey(survey_id, user_id, status, is_required)
                            VALUES($1, $2, $3, $4)
                            ON CONFLICT (survey_id, user_id) 
                            DO UPDATE SET 
                            is_required = EXCLUDED.is_required
                            RETURNING id
                        `, [surveyCheck.rows[0].id, mainUser, 'PENDING', mandatory]);
                        }
                        console.log(`Program insertion/check result:`, result.rows);
                        return result;
                    })
                    .catch(error => {
                        console.error(`Error processing program:`, error);
                        throw error;
                    });
            } else {
                return connect.query(
                    'SELECT id FROM tbl_user_program WHERE user_id = $1 AND program_id = $2',
                    [mainUser, programId]
                )
                    .then(async (existingProgram) => {
                        if (existingProgram.rowCount > 0) {
                            await connect.query(`
                                DELETE FROM tbl_user_program WHERE id = $1    
                            `, [existingProgram.rows[0].id]);
                        }

                        return existingProgram;
                    });
            }

        });
    }
}