const pool = require('../../config/connect');
const bcrypt = require('bcryptjs');
const { randomPasswordHash } = require('../../config/password');
const jwt = require('jsonwebtoken');
const { signMagicToken, verifyToken, sanitizeUser } = require('../../config/jwt');
const ejs = require('ejs');
const { sendMail, sendSpouseMail, sendSpouseWithoutMail } = require('../../config/mailer');

module.exports = {
    validateUserToken: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            let token = '';
            token = await req.headers.authorization.split(" ")[1];

            const decodeToken = verifyToken(token);
            if (decodeToken.id) {
                // req.user = decodeToken;

                return res.status(200).send({
                    status: true,
                    message: "SUCCESS",
                });
            } else {
                return res.status(401).send({
                    status: false,
                    message: 'Innvalid Token Credentials!',
                });
            }

        } catch (e) {
            return res.status(401).send({
                status: false,
                message: 'Invalid Token Credentials!',
            });
        } finally {
            connect.release();
        }
    },
    getUserLists: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            const data = await connect.query(`
                SELECT id, fullname, category, type FROM tbl_users
            `);

            return res.status(200).send({
                status: true,
                message: 'SUCCESS',
                result: data.rows,
            });
        } catch (e) {
            return res.status(500).send({
                status: false,
                message: "Server failure",
            });
        } finally {
            connect.release();
        }
    },
    addSpouse: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            const { name, email, phone } = req.body;
            const { id } = req.user;

            const emailCheck = await connect.query(`
                SELECT * FROM tbl_users WHERE email = $1
            `, [email]);

            const phoneCheck = await connect.query(`
                SELECT * FROM tbl_users WHERE phone = $1    
            `, [phone]);

            if (emailCheck.rowCount > 0) {
                return res.status(400).send({
                    status: false,
                    message: 'Email already taken'
                });
            }

            if (phoneCheck.rowCount > 0) {
                return res.status(400).send({
                    status: false,
                    message: 'Phone already taken'
                });
            }

            const parentUser = await connect.query(`
                SELECT category FROM tbl_users WHERE id = $1
            `, [id]);

            if (parentUser.rowCount == 0) {
                return res.status(404).send({
                    status: false,
                    message: 'User not found'
                });
            }

            var passBcrypted = await randomPasswordHash();

            const insertSpouse = await connect.query(`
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
                name,
                email,
                phone,
                passBcrypted,
                null,
                null,
                id,
                parentUser.rows[0].category,
                null,
                null,
                null,
                null,
                'SPOUSE',
                false
            ]);

            return res.status(200).send({
                status: true,
                message: 'SUCCESS',
                spouse_id: insertSpouse.rows[0].id ?? null,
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
    updateSpouseGender: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            const { spouse_id } = req.params;
            const { gender } = req.body;
            const { id } = req.user;

            // Only the spouse that belongs to the logged-in user may be updated.
            const updated = await connect.query(`
                UPDATE tbl_users SET gender = $1 WHERE id::TEXT = $2 AND parent_user::TEXT = $3
            `, [gender, spouse_id, id]);

            if (updated.rowCount == 0) {
                return res.status(404).send({
                    status: false,
                    message: 'Spouse not found!',
                });
            }

            return res.status(200).send({
                status: true,
                message: 'SUCCESS',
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
    getUserProfile: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            const { id } = req.user;

            const user = await connect.query(`
                SELECT 
                    tbl_users.*,
                    COUNT(survey_pending.id) AS total_survey_pending
                FROM 
                    tbl_users
                LEFT JOIN
                    (SELECT * FROM tbl_user_survey ) survey_pending
                ON
                    survey_pending.user_id=tbl_users.id
                WHERE tbl_users.id = $1  
                GROUP BY tbl_users.id
            `, [id]);

            const spouse = await connect.query(`
                SELECT * FROM tbl_users WHERE parent_user = $1 
            `, [id]);

            const additionalInformation = await connect.query(`
                SELECT * FROM tbl_user_additional_info WHERE user_id::TEXT = $1    
            `, [id]);

            const accommodation = await connect.query(`
                    SELECT 
                        tbl_accommodation.hotel_name AS hotel_name,
                        tbl_accommodation.address AS hotel_address,
                        tbl_accommodation.image AS hotel_image,
                        tbl_user_accommodation.* 
                    FROM 
                        tbl_user_accommodation 
                    LEFT JOIN
                        tbl_accommodation
                    ON
                        tbl_accommodation.id=tbl_user_accommodation.accommodation_id
                    WHERE 
                        user_id::TEXT = $1    
                `, [id]);

            return res.status(200).send({
                status: false,
                message: 'SUCCESS',
                result: {
                    user: sanitizeUser(user.rows[0]) ?? null,
                    spouse: sanitizeUser(spouse.rows[0]) ?? null,
                    additionalInformation: additionalInformation.rows[0] ?? null,
                    accommodation: accommodation.rows[0] ?? null,
                }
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
    },
    updateMealPreferences: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            const { id } = req.user;
            const { preference } = req.body;

            await connect.query(`
                UPDATE
                    tbl_users
                SET
                    meal_preferences = $1,
                    is_confirmation = TRUE
                WHERE id::TEXT = $2
            `, [preference, id]);

            return res.status(200).send({
                status: true,
                message: 'SUCCESS',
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
    sendSpouseInvitation: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            const { spouse_id } = req.body;
            const { id } = req.user;

            // Only the logged-in user's own spouse may be invited.
            const checkSpouse = await connect.query(`
                SELECT * FROM tbl_users WHERE id::TEXT = $1 AND parent_user::TEXT = $2
            `, [spouse_id, id]);

            if (checkSpouse.rowCount == 0) {
                return res.status(403).send({
                    status: false,
                    message: "Spouse not found!",
                });
            }

            const mainUser = await connect.query(`
                SELECT * FROM tbl_users WHERE id::TEXT = $1    
            `, [checkSpouse.rows[0].parent_user]);

            var data = mainUser.rows[0];


            if (mainUser.rowCount == 0) {
                return res.status(403).send({
                    status: false,
                    message: "Main User not found!",
                });
            }

            var token = signMagicToken(checkSpouse.rows[0].id);

            if (!checkSpouse.rows[0].email) {
                // Send Email to main USER

                await sendSpouseWithoutMail([data.email], `${checkSpouse.rows[0].fullname ?? ''} Toyota Dealer Convention 2026 Invitation (TDC)`, data.fullname, `${process.env.API_URL}/api/v1/authentication/update-login/${token}`, checkSpouse.rows[0].fullname ?? '');

                return res.status(200).send({
                    status: true,
                    message: "Email has been sent to " + data.email
                });
            }


            // var html = await ejs.renderFile('views/partials/to_spouse.ejs', {
            //     fullname: checkSpouse.rows[0] ? checkSpouse.rows[0].fullname : 'N/A',
            //     main_fullname: mainUser.rows[0] ? mainUser.rows[0].fullname : 'N/A',
            //     token: `https://api.toyotadealerconvention.com/api/v1/authentication/update-login/${token}`
            // });

            await sendSpouseMail([checkSpouse.rows[0].email], `${data.fullname} Toyota Dealer Convention 2026 Invitation (TDC)`, checkSpouse.rows[0].fullname, data.fullname ?? '-', `${process.env.API_URL}/api/v1/authentication/update-login/${token}`);

            return res.status(200).send({
                status: true,
                message: "Email has been sent to " + checkSpouse.rows[0].email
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
    updateSpouseConfirmation: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            const { spouse_id, confirmation_spouse } = req.body;
            const { id } = req.user;

            const checkSpouse = await connect.query(`
                SELECT * FROM tbl_users WHERE id::TEXT = $1 AND parent_user::TEXT = $2
            `, [spouse_id, id]);

            if (checkSpouse.rowCount == 0) {
                return res.status(403).send({
                    status: false,
                    message: "Spouse not found or does not belong to you!",
                });
            }

            await connect.query(`
                UPDATE tbl_users
                SET confirmation_spouse = $1
                WHERE id::TEXT = $2
            `, [confirmation_spouse, id]);

            return res.status(200).send({
                status: true,
                message: "Spouse confirmation updated successfully",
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
    getHomeOthers: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            const { id } = req.user;
            const { lang } = req.query;

            return res.status(200).send({
                status: true,
                message: 'success',
                result: [
                    {
                        title: lang == 'id' ? 'Berita & Galeri' : 'News & Gallery',
                        thumbnail: 'news.jpeg'
                    },
                    {
                        title: lang == 'id' ? 'Pertanyaan yang Sering Diajukan' : 'Frequently Asked Question',
                        thumbnail: 'news.jpeg'
                    },

                ]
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
    getLoggedInUsersByType: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            const data = await connect.query(`
                SELECT 
                    SUM(CASE WHEN "type" = 'MAIN' THEN 1 ELSE 0 END) AS MAIN,
                    SUM(CASE WHEN "type" = 'SPOUSE' THEN 1 ELSE 0 END) AS SPOUSE
                FROM tbl_users
                WHERE login = True
            `);

            return res.status(200).send({
                status: true,
                message: 'SUCCESS',
                result: data.rows[0],
            });
        } catch (e) {
            console.log(e);
            return res.status(500).send({
                status: false,
                message: 'Failed to get logged in users count',
            });
        } finally {
            connect.release();
        }
    },
    exportUsersToExcel: async (req, res, next) => {
        const connect = await pool.connect();
        const XLSX = require('xlsx');
        
        try {
            // Get users data
            const data = await connect.query(`
                SELECT id, tdc_id, fullname, email, company_branch
                FROM tbl_users 
                WHERE deleted_at IS NULL
                ORDER BY fullname ASC
            `);

            const users = data.rows;

            // Create workbook and worksheet
            const workbook = XLSX.utils.book_new();
            
            // Transform data to include magic login URL
            const excelData = users.map(user => {
                // Generate JWT token
                const token = signMagicToken(user.id);
                
                return {
                    tdc_id: user.tdc_id || '',
                    fullname: user.fullname || '',
                    email: user.email || '',
                    company_branch: user.company_branch || '',
                    magic_login_url: `${process.env.API_URL}/api/v1/authentication/update-login/${token}`
                };
            });

            // Convert to worksheet
            const worksheet = XLSX.utils.json_to_sheet(excelData);

            // Set column widths
            const colWidths = [
                { wch: 15 },  // tdc_id
                { wch: 30 },  // fullname
                { wch: 30 },  // email
                { wch: 70 }   // magic_login_url
            ];
            worksheet['!cols'] = colWidths;

            // Add worksheet to workbook
            XLSX.utils.book_append_sheet(workbook, worksheet, 'Users');

            // Generate buffer
            const buffer = XLSX.write(workbook, { type: 'buffer', bookType: 'xlsx' });

            // Set headers for file download
            res.setHeader('Content-Type', 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
            res.setHeader('Content-Disposition', 'attachment; filename=users_magic_login.xlsx');
            
            // Send the file
            return res.send(buffer);

        } catch (e) {
            console.error('Error exporting users to Excel:', e);
            return res.status(500).send({
                status: false,
                message: 'Failed to export users to Excel',
                error: e.message
            });
        } finally {
            connect.release();
        }
    },
}