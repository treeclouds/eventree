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

        // Skip header rows - check if TDC ID is exactly a header label
        const tdcId = e[4];
        const fullname = e[5];
        if (typeof tdcId === 'string') {
            const trimmed = tdcId.trim();
            if (trimmed === 'TDC ID' || trimmed === 'TDC ID *' ||
                (fullname && typeof fullname === 'string' &&
                 (fullname.trim() === 'Fullname' || fullname.trim() === 'Fullname *' ||
                  fullname.trim() === 'Name'))) {
                console.log(`Skipping header row with TDC ID: ${tdcId}`);
                return null;
            }
        }

        // Check existing user by TDC ID
        const checkTdcId = await connect.query(
            'SELECT id FROM tbl_users WHERE tdc_id = $1',
            [tdcId]
        );

        // Prepare user data
        const userData = [
            fullname,  // fullname
            e[26],     // email
            e[25],     // phone
            passBcrypted,
            e[23],     // category
            e[24],     // gender
            e[16],     // company name
            e[19],     // company branch
            e[20],     // position
            e[51] == 'Yes' ? true : false, // Is eligible spouse
            tdcId      // tdc_id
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

    processSpouse: async (connect, e, mainUser, passBcrypted, programMap) => {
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
                RETURNING id
            `, spouseData);
            spouseId = result.rows[0].id;
        }

        // Process spouse-specific data (accommodation, souvenir, programs)
        await Promise.all([
            module.exports.processAccommodation(connect, e, spouseId),
            module.exports.processSouvenir(connect, e, spouseId, 'spouse'),
            module.exports.processSpousePrograms(connect, spouseId, e, programMap)
        ]);

        return spouseId;
    },

    processSpousePrograms: async (connect, spouseId, e, programMap) => {
        if (!programMap || programMap.size === 0) return;

        console.log('Processing spouse programs for spouseId:', spouseId);
        console.log('Spouse program data from columns 60-64:', e[60], e[61], e[62], e[63], e[64]);

        // Program data for spouse - uses COLUMNS 60-64 for spouse participant status
        // This allows spouse to have different programs than main user
        const spouseProgramData = [
            { seatIndex: null, gate: null, participant: 60 },  // Spouse Prog 1
            { seatIndex: null, gate: null, participant: 61 },  // Spouse Prog 2
            { seatIndex: null, gate: null, participant: 62 },  // Spouse Prog 3
            { seatIndex: null, gate: null, participant: 63 },  // Spouse Prog 4
            { seatIndex: null, gate: null, participant: 64 }   // Spouse Prog 5
        ];

        for (const [programName, programId] of programMap.entries()) {
            const index = Array.from(programMap.keys()).indexOf(programName);
            const data = spouseProgramData[index];

            if (!data) continue;

            const isParticipant = e[data.participant] === 'O';
            console.log(`Spouse program ${programName} (index ${index}, col ${data.participant}): ${isParticipant ? 'PARTICIPANT' : 'NOT PARTICIPANT'}`);

            if (isParticipant) {
                // Check if spouse already has this program
                const existingProgram = await connect.query(
                    'SELECT id FROM tbl_user_program WHERE user_id = $1 AND program_id = $2',
                    [spouseId, programId]
                );

                if (existingProgram.rowCount === 0) {
                    await connect.query(`
                        INSERT INTO tbl_user_program(user_id, program_id)
                        VALUES($1, $2)
                    `, [spouseId, programId]);
                    console.log(`  -> Added program ${programName} for spouse`);
                } else {
                    console.log(`  -> Spouse already has program ${programName}`);
                }
            } else {
                // Remove program if spouse is not a participant
                const existingProgram = await connect.query(
                    'SELECT id FROM tbl_user_program WHERE user_id = $1 AND program_id = $2',
                    [spouseId, programId]
                );

                if (existingProgram.rowCount > 0) {
                    await connect.query(`
                        DELETE FROM tbl_user_program WHERE id = $1
                    `, [existingProgram.rows[0].id]);
                    console.log(`  -> Removed program ${programName} for spouse`);
                }
            }
        }
    },

    processAccommodation: async (connect, e, userId) => {
        if (!e[37]) return;

        const hotelName = e[37];

        // Skip if hotel name is exactly a header label (not just containing the word)
        if (typeof hotelName === 'string') {
            const trimmed = hotelName.trim();
            if (trimmed === 'Hotel Name' || trimmed === 'Hotel' ||
                trimmed === 'Hotel Name *' || trimmed.startsWith('Hotel') && trimmed.length < 10) {
                console.log(`Skipping row with header text in hotel: ${hotelName}`);
                return;
            }
        }

        // Parse dates safely
        const parseDate = (dateStr) => {
            if (!dateStr || typeof dateStr !== 'string') return null;
            const trimmed = dateStr.trim();
            // Skip header text patterns
            if (trimmed === 'Check-In Date' || trimmed === 'Check-Out Date' ||
                trimmed === 'Check In' || trimmed === 'Check Out' ||
                trimmed.startsWith('Date') || trimmed === 'Check-In' || trimmed === 'Check-Out') {
                return null;
            }
            try {
                const date = new Date(trimmed);
                return isNaN(date.getTime()) ? null : date.toISOString().split('T')[0];
            } catch {
                return null;
            }
        };

        const checkIn = parseDate(e[40]);
        const checkOut = parseDate(e[41]);

        // Check if accommodation already exists
        const existingAccommodation = await connect.query(`
            SELECT id FROM tbl_accommodation WHERE hotel_name = $1
        `, [hotelName]);

        let accommodationId;
        if (existingAccommodation.rowCount > 0) {
            accommodationId = existingAccommodation.rows[0].id;
            // Update dates if provided
            if (checkIn || checkOut) {
                await connect.query(`
                    UPDATE tbl_accommodation
                    SET check_in = COALESCE($2::date, check_in),
                        check_out = COALESCE($3::date, check_out)
                    WHERE id = $1
                `, [accommodationId, checkIn, checkOut]);
            }
        } else {
            // Insert new accommodation
            const result = await connect.query(`
                INSERT INTO tbl_accommodation(hotel_name, check_in, check_out)
                VALUES($1, $2::date, $3::date)
                RETURNING id
            `, [hotelName, checkIn, checkOut]);
            accommodationId = result.rows[0].id;
        }

        // Check if user already has accommodation
        const checkAccommodationUser = await connect.query(`
            SELECT * FROM tbl_user_accommodation WHERE user_id = $1
        `, [userId]);

        if (checkAccommodationUser.rowCount == 0) {
            await connect.query(`
                INSERT INTO tbl_user_accommodation(
                    accommodation_id, room_no, room_type,
                    room_remark, check_in, check_out, user_id
                ) VALUES ($1, $2, $3, $4, $5::date, $6::date, $7)
            `, [
                accommodationId,
                e[38],
                e[39],
                e[42],
                checkIn,
                checkOut,
                userId
            ]);
        } else {
            // Update existing accommodation
            await connect.query(`
                UPDATE tbl_user_accommodation
                SET accommodation_id = $1,
                    room_no = $2,
                    room_type = $3,
                    room_remark = $4,
                    check_in = COALESCE($5::date, check_in),
                    check_out = COALESCE($6::date, check_out)
                WHERE user_id = $7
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

        // Skip if souvenir name is exactly a header label
        const souvenirName = e[souvenirIndex];
        if (typeof souvenirName === 'string') {
            const trimmed = souvenirName.trim();
            if (trimmed === 'Souvenir Name' || trimmed === 'Souvenir' ||
                trimmed === 'Name' || trimmed === 'Spouse Souvenir') {
                console.log(`Skipping row with header text in souvenir: ${souvenirName}`);
                return;
            }
        }

        // Get date and time values
        const dateValue = e[dateIndex];
        const timeValue = e[timeIndex];

        // Validate date - skip if it's exactly a header label
        if (dateValue && typeof dateValue === 'string') {
            const trimmed = dateValue.trim();
            if (trimmed === 'Souvenir Date' || trimmed === 'Date' || trimmed === 'Spouse Souv. Date') {
                console.log(`Skipping row with invalid date value: ${dateValue}`);
                return;
            }
        }

        // Validate time - skip if it's exactly a header label or looks like date format
        let parsedTime = null;
        if (timeValue && typeof timeValue === 'string') {
            const trimmed = timeValue.trim();
            // Skip header labels
            if (trimmed === 'Souvenir Time' || trimmed === 'Time' || trimmed === 'Spouse Souv. Time') {
                console.log(`Skipping row with header text in time: ${timeValue}`);
                return;
            }
            // Skip if time value is actually a date (e.g., "2026-03-15")
            if (trimmed.match(/^\d{4}-\d{2}-\d{2}$/)) {
                console.log(`Skipping row with date in time column: ${timeValue}`);
                return;
            }
            parsedTime = trimmed;
        }

        // Parse date safely
        let parsedDate = null;
        if (dateValue) {
            try {
                const date = new Date(dateValue);
                if (!isNaN(date.getTime())) {
                    parsedDate = date.toISOString().split('T')[0];
                }
            } catch (err) {
                console.log(`Invalid date format: ${dateValue}`);
            }
        }

        // Delete existing user souvenir first
        await connect.query(`
            DELETE FROM tbl_user_souvenir WHERE user_id = $1
        `, [userId]);

        // Check if souvenir exists
        const existingSouvenir = await connect.query(`
            SELECT id FROM tbl_souvenir WHERE name = $1
        `, [souvenirName]);

        let souvenirId;
        if (existingSouvenir.rowCount > 0) {
            souvenirId = existingSouvenir.rows[0].id;
        } else {
            // Insert new souvenir
            const newSouvenir = await connect.query(`
                INSERT INTO tbl_souvenir(name, image, total_claim)
                VALUES($1, null, 0)
                RETURNING id
            `, [souvenirName]);
            souvenirId = newSouvenir.rows[0].id;
        }

        // Insert user souvenir (only if we have valid data)
        await connect.query(`
            INSERT INTO tbl_user_souvenir(
                user_id, souvenir_id, date, start_time,
                end_time, location, claimed
            )
            VALUES($1, $2, $3::date, $4::time, null, $5, false)
        `, [
            userId,
            souvenirId,
            parsedDate,
            parsedTime,
            e[locationIndex] ?? null
        ]);
    },

    processPrograms: async (connect, mainUser, e, programMap) => {
        console.log('Processing programs for user:', mainUser);
        console.log('Program Map:', programMap);

        const programData = [
            { seatIndex: null, gate: null, participant: 8 },
            { seatIndex: 27, gate: null, participant: 9 },
            { seatIndex: null, gate: null, participant: 10 },
            { seatIndex: 29, gate: 28, participant: 11 },
            { seatIndex: 31, gate: 30, participant: 12 }
        ];

        const promises = [];

        for (const [programName, programId] of programMap.entries()) {
            console.log(`Processing program: ${programName} with ID: ${programId}`);

            const index = Array.from(programMap.keys()).indexOf(programName);
            const data = programData[index];

            if (!data) {
                console.warn(`No program data found for index ${index}`);
                continue;
            }

            const seat = data.seatIndex ? e[data.seatIndex] : null;
            const gate = data.gate ? e[data.gate] : null;
            const isParticipant = e[data.participant] === 'O';

            console.log(`Inserting program with seat: ${seat}, gate: ${gate}`);

            if (isParticipant) {
                const promise = (async () => {
                    try {
                        // Check existing program
                        const existingProgram = await connect.query(
                            'SELECT id FROM tbl_user_program WHERE user_id = $1 AND program_id = $2',
                            [mainUser, programId]
                        );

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

                        // Process survey
                        const surveyCheck = await connect.query(`
                            SELECT * FROM tbl_survey WHERE program_id = $1
                        `, [programId]);

                        if (surveyCheck.rowCount > 0) {
                            var mandatory = false;
                            if (e[64] && surveyCheck.rows[0].code && e[64].includes(surveyCheck.rows[0].code)) {
                                mandatory = true;
                            }

                            // Check if user survey already exists
                            const existingUserSurvey = await connect.query(`
                                SELECT id FROM tbl_user_survey
                                WHERE survey_id = $1 AND user_id = $2
                            `, [surveyCheck.rows[0].id, mainUser]);

                            if (existingUserSurvey.rowCount === 0) {
                                await connect.query(`
                                    INSERT INTO tbl_user_survey(survey_id, user_id, status, is_required)
                                    VALUES($1, $2, $3, $4)
                                `, [surveyCheck.rows[0].id, mainUser, 'PENDING', mandatory]);
                            } else {
                                await connect.query(`
                                    UPDATE tbl_user_survey
                                    SET is_required = $1
                                    WHERE id = $2
                                `, [mandatory, existingUserSurvey.rows[0].id]);
                            }
                        }
                    } catch (error) {
                        console.error(`Error processing program ${programName}:`, error.message);
                        throw error; // Re-throw to trigger transaction rollback
                    }
                })();
                promises.push(promise);
            } else {
                // Not a participant - remove if exists
                const promise = (async () => {
                    try {
                        const existingProgram = await connect.query(
                            'SELECT id FROM tbl_user_program WHERE user_id = $1 AND program_id = $2',
                            [mainUser, programId]
                        );

                        if (existingProgram.rowCount > 0) {
                            await connect.query(`
                                DELETE FROM tbl_user_program WHERE id = $1
                            `, [existingProgram.rows[0].id]);
                        }
                    } catch (error) {
                        console.error(`Error removing program ${programName}:`, error.message);
                        throw error;
                    }
                })();
                promises.push(promise);
            }
        }

        // Wait for all promises to complete
        await Promise.all(promises);
    }
}