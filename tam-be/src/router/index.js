var express = require('express');
const { dashboardMiddleware, requireSuperAdmin, requireDashboardAccess } = require('../config/dashboard_middleware');

// Page-level permissions, matching what the sidebar shows (Super Admin bypasses).
const REPORT_PERMS = ['view-reports', 'view-checkin-reports', 'view-souvenir-reports', 'view-confirm-spause-reports', 'view-survey-reports', 'view-table-checkin-reports', 'export-reports'];
const canUsers = requireDashboardAccess(['view-users', 'create-users', 'edit-users']);
const canPrograms = requireDashboardAccess(['view-programs', 'create-programs', 'edit-programs', 'manage-program-participants', 'generate-qr-codes']);
const canManualCheckin = requireDashboardAccess(['view-manual-checkin']);
const canSurveys = requireDashboardAccess(['view-surveys', 'create-surveys', 'edit-surveys']);
const canNewsGallery = requireDashboardAccess(['view-news-gallery', 'create-news-gallery', 'edit-news-gallery']);
const canAccommodation = requireDashboardAccess(['view-accommodation', 'create-accommodation', 'edit-accommodation']);
const canSouvenir = requireDashboardAccess(['view-souvenir', 'create-souvenir', 'edit-souvenir']);
const canFaq = requireDashboardAccess(['edit-settings', 'create-programs', 'create-news-gallery']);
const canCheckinReport = requireDashboardAccess(['view-reports', 'view-checkin-reports', 'view-table-checkin-reports', 'export-reports']);
const canSouvenirReport = requireDashboardAccess(['view-reports', 'view-souvenir-reports']);
const canSpouseReport = requireDashboardAccess(['view-reports', 'view-confirm-spause-reports']);
const canSurveyReport = requireDashboardAccess(['view-reports', 'view-survey-reports']);
var router = express.Router();
const pool = require('../config/connect');
const { makeProgramSurveysAvailable } = require('../config/survey_helpers');
const { getFile } = require('../config/get_file');
const { uploadFile } = require('../config/upload_configuration');
const { getRandFileName } = require('../config/rand_filename');
const path = require('path');
const exportToExcel = require('../utils/exportExcel');
const { generateQr } = require('../config/generate_qr');
const souvenirStatsRouter = require('./souvenir_stats');
const { getAllRoles, getUserRoles, getUserPermissions, assignRolesToUser } = require('../config/role_helpers');
const { listToLines } = require('../config/list_input');

router.post('/upload-file', requireSuperAdmin, async (req, res) => {
    const image = req.files && req.files.image;
    if (!image || Array.isArray(image)) {
        return res.status(400).send({
            status: false,
            message: 'A single image file is required'
        });
    }
    // Never use the client file name as the S3 key: it could overwrite any object.
    const key = 'uploads/' + getRandFileName() + path.extname(image.name).toLowerCase();
    await uploadFile(image, key);

    return res.status(200).send({
        key,
        status: true,
        message: 'SUCCESS'
    });
});

// router.post('/generate-qr', async (req, res, next) => {
//     try {
//         generateQr('test');
//         return res.status(200).send({
//             status: true,
//             message: 'GENERATED'
//         });
//     } catch (e) {

//     }
// });

router.get('/', dashboardMiddleware, async (req, res, next) => {
    // Only Super Admin can access dashboard
    if (!req.user.isSuperAdmin) {
        req.flash('failure', 'You do not have permission to access this page');
        return res.redirect('/login');
    }

    const connect = await pool.connect();
    try {
        const userProgram = await connect.query(`
            SELECT COUNT(tbl_user_program.id) AS total_user_program FROM tbl_user_program WHERE checkin_date IS NOT NULL    
        `);

        const userNotCheckin = await connect.query(`
            SELECT COUNT(tbl_user_program.id) AS total FROM tbl_user_program WHERE checkin_date IS NULL    
        `);

        const mealPreferences = await connect.query(`
            SELECT COUNT(tbl_users.id) AS total_meal_preferences FROM tbl_users WHERE meal_preferences IS NOT NULL    
        `);

        const souvenirRedemption = await connect.query(`
            SELECT COUNT(tbl_user_souvenir.id) AS total_claimed_souvenir FROM tbl_user_souvenir WHERE claimed = $1    
        `, [true]);

        const souvenirAvailable = await connect.query(`
                 SELECT COUNT(tbl_user_souvenir.id) AS total_unclaimed_souvenir FROM tbl_user_souvenir WHERE claimed = $1    
        `, [false]);

        const spouse = await connect.query(`
            SELECT COUNT(tbl_users.id) AS total FROM tbl_users WHERE type = $1 AND is_invited = TRUE
        `, ['SPOUSE']);

        const unconfirmedSpouse = await connect.query(`
            SELECT 
                COUNT(tbl_users.id) AS total
            FROM 
                tbl_users     
            LEFT JOIN
                tbl_users m_user
            ON
                m_user.parent_user=tbl_users.id::TEXT
            WHERE 
                m_user.id IS NULL
            AND 
                tbl_users.type != $1
        `, ['SPOUSE']);

        const mealPreferenceEmpty = await connect.query(`
            SELECT COUNT(id) AS total
            FROM tbl_users
            WHERE is_invited = TRUE
            AND (
                    meal_preferences IS NULL
                    OR meal_preferences NOT IN ('VEGAN', 'NON-VEGAN')
                );
        `);

        const loggedinUser = await connect.query(`
              SELECT
                    COUNT(*) FILTER (WHERE is_invited = TRUE AND login = TRUE) AS total
                FROM tbl_users;
        `);


        const notLoggedinUser = await connect.query(`
                      SELECT COUNT(id) AS total FROM tbl_users WHERE login = $1    
                `, [false]);

        const loggedInByType = await connect.query(`
            SELECT 
                SUM(CASE WHEN "type" = 'MAIN' THEN 1 ELSE 0 END) AS MAIN,
                SUM(CASE WHEN "type" = 'SPOUSE' THEN 1 ELSE 0 END) AS SPOUSE
            FROM tbl_users
            WHERE login = $1
        `, [true]);

        const mealPreferencesByType = await connect.query(`
            SELECT 
                SUM(CASE WHEN "meal_preferences" = 'VEGAN' THEN 1 ELSE 0 END) AS vegan,
                SUM(CASE WHEN "meal_preferences" = 'NON-VEGAN' THEN 1 ELSE 0 END) AS non_vegan
            FROM tbl_users WHERE is_invited = TRUE
        `);

        /**
         * Invite Summary
         */
        const inviteSummary = await connect.query(`
            SELECT
                COUNT(*) FILTER (WHERE is_invited = TRUE) AS total_invited,
                COUNT(*) FILTER (
                    WHERE is_invited = TRUE AND login = TRUE
                ) AS invited_logged_in
            FROM tbl_users;
        `);

        /**
         * Confirmation Summary
         */
        const confirmedLoggedIn = await connect.query(`
            SELECT COUNT(id) AS total
            FROM tbl_users
            WHERE login = TRUE
            AND is_confirmation = TRUE
        `);


        /**
         * User invited
         */

        const user_invited = await connect.query(`
            SELECT
                SUM(CASE WHEN type = 'MAIN' AND is_invited = TRUE THEN 1 ELSE 0 END) +
                SUM(CASE WHEN type = 'SPOUSE' AND is_invited = TRUE THEN 1 ELSE 0 END) AS total_users_with_program
            FROM tbl_users;
        `);

        /**
         * Main Participant & Spouse Statistics by BOD (position)
         */
        const mainSpouseStats = await connect.query(`
            SELECT
                -- Main Participant Stats
                COUNT(CASE WHEN u.type = 'MAIN' AND u.is_invited = TRUE THEN 1 END) AS main_invited,
                COUNT(CASE WHEN u.type = 'MAIN' AND u.category in ('VIP', 'VVIP') AND u.is_invited = TRUE THEN 1 END) AS main_invited_bod,
                COUNT(CASE WHEN u.type = 'MAIN' AND u.category not in ('VIP', 'VVIP') AND u.is_invited = TRUE THEN 1 END) AS main_invited_non_bod,
                COUNT(CASE WHEN u.type = 'MAIN' AND u.category not in ('VIP', 'VVIP') AND u.login = TRUE THEN 1 END) AS main_logged_in,
                COUNT(CASE WHEN u.type = 'MAIN' AND u.category not in ('VIP', 'VVIP') AND u.is_confirmation = TRUE THEN 1 END) AS main_confirmed_meal,
                COUNT(CASE WHEN u.type = 'MAIN' AND (u.is_confirmation = FALSE OR u.is_confirmation IS NULL) THEN 1 END) AS main_non_confirmed_meal,
                -- Spouse Stats (based on parent's position)
                COUNT(CASE WHEN u.type = 'SPOUSE' AND u.is_invited = TRUE THEN 1 END) AS spouse_invited,
                COUNT(CASE WHEN u.type = 'SPOUSE' AND p.category in ('VIP', 'VVIP') AND u.is_invited = TRUE THEN 1 END) AS spouse_invited_bod,
                COUNT(CASE WHEN u.type = 'SPOUSE' AND p.category not in ('VIP', 'VVIP') AND u.is_invited = TRUE THEN 1 END) AS spouse_invited_non_bod,
                COUNT(CASE WHEN u.type = 'SPOUSE' AND p.category not in ('VIP', 'VVIP') AND u.login = TRUE THEN 1 END) AS spouse_logged_in,
                COUNT(CASE WHEN u.type = 'SPOUSE' AND p.category not in ('VIP', 'VVIP') AND u.is_confirmation = TRUE THEN 1 END) AS spouse_confirmed_meal,
                COUNT(CASE WHEN u.type = 'SPOUSE' AND (u.is_confirmation = FALSE OR u.is_confirmation IS NULL) THEN 1 END) AS spouse_non_confirmed_meal
            FROM tbl_users u
            LEFT JOIN tbl_users p ON p.id::TEXT = u.parent_user::TEXT
        `);

        /**
         * Invite by type
         */
        const invitedByType = await connect.query(`
            SELECT type, COUNT(type) AS total
            FROM "tbl_users"
            WHERE is_invited = TRUE
            GROUP BY type;
        `);

        const invitedByTypeObj = invitedByType.rows.reduce((acc, row) => {
            acc[row.type] = parseInt(row.total, 10);
            return acc;
        }, {});


        res.render('index', {
            user: req.user, data: {
                check_in_total: userProgram.rows[0].total_user_program,
                not_check_in_total: userNotCheckin.rows[0].total,
                meal_preferences_total: mealPreferences.rows[0].total_meal_preferences,
                meal_preferences_empty_total: mealPreferenceEmpty.rows[0].total,
                souvenir_redemption_total: souvenirRedemption.rows[0].total_claimed_souvenir,
                souvenir_unclaimed_total: souvenirAvailable.rows[0].total_unclaimed_souvenir,
                spouse_total: spouse.rows[0].total,
                spouse_not_confirmed_total: unconfirmedSpouse.rows[0].total,
                loggedin_user: loggedinUser.rows[0].total ?? 0,
                not_loggedin_user: notLoggedinUser.rows[0].total ?? 0,
                logged_in_types: loggedInByType.rows[0],
                meal_preferences_types: mealPreferencesByType.rows[0],
                total_invited: inviteSummary.rows[0].total_invited ?? 0,
                invited_logged_in: inviteSummary.rows[0].invited_logged_in ?? 0,
                confirmed_logged_in: confirmedLoggedIn.rows[0].total ?? 0,
                users_with_program: user_invited.rows[0].total_users_with_program ?? 0,
                main_spouse_stats: mainSpouseStats.rows[0],
                invited_by_type: invitedByTypeObj
            }
        });
    } catch (e) {
        console.log(e);
        res.render('index', {
            user: req.user, data: {
                check_in_total: 0,
                meal_preferences_total: 0,
                souvenir_redemption_total: 0
            }
        });
    } finally {
        await connect.release();
    }
});

router.get('/users', canUsers, async (req, res) => {
    const connect = await pool.connect();
    try {
        const users = await connect.query(`
            SELECT * FROM tbl_users ORDER BY created_at DESC    
        `);
        res.render('master-users/index', { user: req.user, listUser: users.rows, successMessage: req.flash('success')[0] ?? null, failureMessage: req.flash('failure')[0] ?? null });
    } catch (e) {
        req.flash('failure', e);
        res.redirect('/');
    } finally {
        await connect.release();
    }
});

router.get('/users/edit/:id', canUsers, async (req, res) => {
    const connect = await pool.connect();
    try {
        const { id } = req.params;
        const user = await connect.query(`
            SELECT * FROM tbl_users WHERE id::TEXT = $1
        `, [id]);

        const users = await connect.query(`
            SELECT * FROM tbl_users ORDER BY created_at DESC
        `);

        const userAccommodation = await connect.query(`
            SELECT * FROM tbl_user_accommodation WHERE user_id::TEXT = $1    
        `, [id]);


        const accommodation = await connect.query(`
            SELECT * FROM tbl_accommodation ORDER BY created_at DESC    
        `);

        const userParent = await connect.query(`
            SELECT 
                tbl_users.* 
            FROM 
                tbl_users 
            LEFT JOIN
                tbl_users spouse
            ON
                spouse.parent_user::TEXT=tbl_users.id::TEXT
        `);

        const userSouvenir = await connect.query(`
            SELECT * FROM tbl_user_souvenir WHERE user_id = $1    
        `, [id]);

        const souvenirList = await connect.query(`
            SELECT * FROM tbl_souvenir
        `);

        // Get roles and permissions data
        const [allRoles, userRoles, userPermissions] = await Promise.all([
            getAllRoles(),
            getUserRoles(id),
            getUserPermissions(id)
        ]);

        res.render('master-users/forms', {
            user: req.user,
            listUser: users.rows,
            accommodation: accommodation.rows,
            userAccommodation: userAccommodation.rows[0] ?? null,
            userData: user.rows[0] ?? null,
            data: user.rows[0],
            parentUser: userParent.rows,
            userSouvenir: userSouvenir.rows[0] ?? null,
            souvenir: souvenirList.rows,
            allRoles: allRoles,
            userRoles: userRoles,
            userPermissions: userPermissions,
            is_edit: 1,
            successMessage: req.flash('success')[0] ?? null,
            failureMessage: req.flash('failure')[0] ?? null
        });
    } catch (e) {
        req.flash('failure', e);
        console.log(e);
        res.redirect('/');
    } finally {
        await connect.release();
    }
});

router.get('/users/add', canUsers, async (req, res) => {
    const connect = await pool.connect();
    try {
        const user = await connect.query(`
            SELECT 
                tbl_users.* 
            FROM 
                tbl_users 
            LEFT JOIN
                tbl_users spouse
            ON
                spouse.parent_user::TEXT=tbl_users.id::TEXT
            WHERE 
                tbl_users.type = 'MAIN' AND  spouse.id IS NULL
        `);

        const accommodation = await connect.query(`
            SELECT * FROM tbl_accommodation ORDER BY created_at DESC    
        `);

        const souvenirList = await connect.query(`
            SELECT * FROM tbl_souvenir
        `);

        // Get all roles for new user
        const allRoles = await getAllRoles();

        res.render('master-users/forms', {
            user: req.user,
            listUser: null,
            accommodation: accommodation.rows,
            parentUser: user.rows,
            is_edit: 0,
            userSouvenir: null,
            souvenir: souvenirList.rows,
            userData: null,
            userAccommodation: null,
            allRoles: allRoles,
            userRoles: [],
            userPermissions: [],
            successMessage: req.flash('success')[0] ?? null,
            failureMessage: req.flash('failure')[0] ?? null
        });
    } catch (e) {
        console.log(e);
        req.flash('failure', e);
        res.redirect('/');
    } finally {
        await connect.release();
    }
});

router.get('/program', canPrograms, async (req, res) => {
    const connect = await pool.connect();
    try {
        let program;
        const query = req.query;
        const page = parseInt(query.page) || 1;
        const limit = 5;
        const offset = (page - 1) * limit;
        if (query.search != null) {
            program = await connect.query(`
                SELECT 
                    tbl_programs.*,
                    TO_CHAR(tbl_programs.date, 'Dy, DD Mon YYYY') AS date_parsed,
                    COUNT(tbl_user_program.id) AS total_participant
                FROM 
                    tbl_programs   
                LEFT JOIN
                    tbl_user_program
                ON
                    tbl_user_program.program_id = tbl_programs.id
                WHERE 
                    tbl_programs.title ILIKE '%' || $1 || '%'
                GROUP BY 
                    tbl_programs.id
                ORDER BY
                    created_at DESC
            `,
                [`%${query.search}%`]);

            return res.json({ data: program.rows });
        } else {
            program = await connect.query(`
                SELECT 
                    tbl_programs.*,
                    TO_CHAR(tbl_programs.date, 'Dy, DD Mon YYYY') AS date_parsed,
                    COUNT(tbl_user_program.id) AS total_participant
                FROM 
                    tbl_programs   
                LEFT JOIN
                    tbl_user_program
                ON
                    tbl_user_program.program_id = tbl_programs.id
                GROUP BY 
                    tbl_programs.id
                ORDER BY 
                    created_at DESC
            `);
            return res.render('program/index', { user: req.user, program: program.rows, successMessage: req.flash('success')[0] ?? null, failureMessage: req.flash('failure')[0] ?? null });
        }
    } catch (e) {
        console.log(e);
    } finally {
        await connect.release();
    }
});


// Route Manual Check-In
router.get('/manual-checkin', canManualCheckin, async (req, res, next) => {
    const connect = await pool.connect();
    try {
        const manualCheckinUsers = await connect.query(`
            SELECT 
                up.id AS user_program_id,
                u.id AS user_id,
                u.fullname AS user_name,
                p.id AS program_id,
                p.title_en AS program_name,
                up.checkin_date,
                up.venue_gate,
                up.venue_seat,
                CASE 
                    WHEN up.checkin_date IS NULL THEN 'Awaiting Check-In'
                    ELSE 'Check-In'
                END AS checkin_status
            FROM tbl_user_program up
            JOIN tbl_users u ON u.id = up.user_id
            JOIN tbl_programs p ON p.id = up.program_id
            WHERE u.category = 'VIP' or u.category = 'VVIP'
            ORDER BY u.fullname, p.title_en
        `);

        // Kirim data ke view
        return res.render('manual_checkin/index', { 
            user: req.user,
            users: manualCheckinUsers.rows,
            successMessage: req.flash('success')[0] ?? null
        });
    } catch (e) {
        console.error(e);
        req.flash('failure', 'Gagal memuat data manual check-in');
        return res.redirect('/dashboard');
    } finally {
        await connect.release();
    }
});


router.post('/manual-checkin/checkin/:id', canManualCheckin, async (req, res) => {
    const { id } = req.params;
    const { checkin_date } = req.body;

    const connect = await pool.connect();
    try {
        await connect.query('BEGIN');

        // Ambil program_id dan user_id dari tbl_user_program
        const userProgram = await connect.query(`
            SELECT program_id, user_id 
            FROM tbl_user_program 
            WHERE id = $1
        `, [id]);

        if (userProgram.rowCount === 0) {
            await connect.query('ROLLBACK');
            return res.status(404).json({ success: false, message: 'User program not found' });
        }

        const { program_id: programId, user_id: userId } = userProgram.rows[0];

        // Update checkin_date
        await connect.query(`
            UPDATE tbl_user_program
            SET checkin_date = $1
            WHERE id = $2
        `, [checkin_date, id]);

        // Open the program's surveys (never re-open COMPLETED ones)
        await makeProgramSurveysAvailable(connect, userId, programId);

        await connect.query('COMMIT');

        return res.json({ success: true });
    } catch (err) {
        await connect.query('ROLLBACK');
        console.error(err);
        return res.json({ success: false, message: 'Failed to save check-in' });
    } finally {
        await connect.release();
    }
});

router.get('/getRules/:id', canPrograms, async (req, res) => {
    const { id } = req.params;
    const connect = await pool.connect();
    try {
        const rules = await connect.query(`
            SELECT * FROM tbl_program_rules WHERE program_id = $1
        `, [id]);
        return res.json({ data: rules.rows });
    } catch (e) {
        console.log(e);
        return res.status(500).json({ status: false, message: 'Server failure!' });
    } finally {
        await connect.release();
    }
});

router.get('/getRundown/:id', canPrograms, async (req, res, next) => {
    const { id } = req.params;
    const connect = await pool.connect();
    try {
        const rules = await connect.query(`
            SELECT * FROM tbl_program_rundown WHERE program_id = $1 ORDER BY start_time ASC NULLS LAST
        `, [id]);
        return res.json({ data: rules.rows });
    } catch (e) {
        console.log(e);
        return res.status(500).json({ status: false, message: 'Server failure!' });
    } finally {
        await connect.release();
    }
});

router.get('/getDresscodeRules/:id', canPrograms, async (req, res, next) => {
    const connect = await pool.connect();
    const { id } = req.params;
    try {
        const dressCodeRules = await connect.query(`
            SELECT * FROM tbl_program_dress_code_rules WHERE program_id = $1    
        `, [id]);

        return res.status(200).send({
            status: true,
            message: "SUCCESS",
            data: dressCodeRules.rows,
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
});

router.get('/program/editData/:id', canPrograms, async (req, res) => {
    const { id } = req.params;
    const connect = await pool.connect();
    try {
        const program = await connect.query(`
            SELECT * FROM tbl_programs WHERE id::TEXT = $1
        `, [id]);

        const rules = await connect.query(`
            SELECT * FROM tbl_program_rules WHERE program_id = $1
        `, [id]);

        const rundown = await connect.query(`
            SELECT * FROM tbl_program_rundown WHERE program_id = $1 ORDER BY start_time ASC NULLS LAST
        `, [id]);

        const dressCode = await connect.query(`
            SELECT * FROM tbl_program_dress_code WHERE program_id = $1`, [id]);

        const programInfo = await connect.query(`
                SELECT * FROM tbl_program_information WHERE program_id = $1    
            `, [id]);

        return res.render('program/forms', {
            user: req.user,
            program: program.rows[0] ?? null,
            rules: rules.rows,
            rundown: rundown.rows,
            dressCode: dressCode.rows[0] ?? null,
            info: programInfo.rows[0] ?? null,
            is_edit: 1,
            listToLines,
        });
    } catch (e) {
        console.log(e);
        res.redirect('/program');
    } finally {
        await connect.release();
    }
});

router.get('/program/add', canPrograms, (req, res) => {
    res.render('program/forms', { user: req.user, is_edit: 0, program: null, info: null, dressCode: null, listToLines });
});

router.get('/program/detail/:id', canPrograms, async (req, res) => {
    const connect = await pool.connect();
    try {
        const { id } = req.params;
        const detail = await connect.query(`
            SELECT 
                * 
            FROM 
                tbl_programs 
            WHERE 
                id = '${id}'    
        `);

        const userProgram = await connect.query(`
            SELECT * FROM 
                tbl_user_program
            LEFT JOIN
                tbl_users
            ON
                tbl_user_program.user_id=tbl_users.id
            WHERE tbl_user_program.program_id = $1
            ORDER BY tbl_user_program.created_at DESC
        `, [id]);

        const addUsersList = await connect.query(`
            SELECT * FROM tbl_users ORDER BY created_at DESC    
        `);

        res.render('program/detail', { detail: detail.rows[0], id, user: req.user, userProgram: userProgram.rows, addUsersList: addUsersList.rows, successMessage: req.flash('success')[0] ?? null, failureMessage: req.flash('failure')[0] ?? null });
    } catch (e) {
        console.log(e);
    } finally {
        await connect.release();
    }
});

router.get('/survey', canSurveys, async (req, res, next) => {
    const connect = await pool.connect();
    try {
        let params;

        params = await connect.query(`
                SELECT 
                    tbl_programs.title_id AS program_title_id,
                    tbl_programs.title_en AS program_title_en,
                    tbl_survey.*,
                    COUNT(tbl_survey_question.id) AS total_question
                FROM 
                    tbl_survey
                LEFT JOIN
                    tbl_survey_question
                ON 
                    tbl_survey_question.survey_id=tbl_survey.id AND tbl_survey_question.deleted_at IS NULL
                LEFT JOIN
                    tbl_programs
                ON
                    tbl_programs.id=tbl_survey.program_id
                GROUP BY tbl_survey.id, tbl_programs.id
            `,);

        res.render('survey/index', { user: req.user, survey: params.rows, successMessage: req.flash('success')[0] ?? null, failureMessage: req.flash('failure')[0] ?? null });

    } catch (e) {
        res.redirect('/');
    } finally {
        connect.release();
    }
});


router.get('/survey/add', canSurveys, async (req, res, next) => {
    const connect = await pool.connect();
    try {
        const programs = await connect.query(`
            SELECT 
                tbl_programs.* 
            FROM 
                tbl_programs 
            LEFT JOIN
                tbl_survey
            ON
                tbl_survey.program_id=tbl_programs.id
            WHERE 
                tbl_survey.id IS NULL
        `);
        res.render('survey/forms', { user: req.user, data: null, id: null, question: [], successMessage: req.flash('success')[0] ?? null, failureMessage: req.flash('failure')[0] ?? null, programs: programs.rows });
    } catch (e) {
        res.redirect('/');
    } finally {
        await connect.release();
    }
});

router.get('/survey/edit/:id', canSurveys, async (req, res, next) => {
    const { id } = req.params;
    const connect = await pool.connect();
    try {
        const data = await connect.query(`
            SELECT * FROM tbl_survey WHERE id = $1    
        `, [id]);

        const programs = await connect.query(`
            SELECT 
                tbl_programs.* 
            FROM 
                tbl_programs 
            LEFT JOIN
                tbl_survey
            ON
                tbl_survey.program_id=tbl_programs.id
            WHERE 
                tbl_survey.id = $1
        `, [id]);

        const question = await connect.query(`
            SELECT * FROM tbl_survey_question
            WHERE survey_id = $1 AND deleted_at IS NULL
            ORDER BY sort_order NULLS LAST, created_at, id
        `, [id]);

        return res.render('survey/forms', { user: req.user, data: data.rows[0] ?? null, id: id, programs: programs.rows, question: question.rows, successMessage: req.flash('success')[0] ?? null, failureMessage: req.flash('failure')[0] ?? null, });
    } catch (e) {
        req.flash('failure', e.error);
        return res.redirect('/survey/edit/' + id);
    } finally {
        await connect.release();
    }
});

router.get('/faq', canFaq, async (req, res, next) => {
    const connect = await pool.connect();
    try {
        let params;
        const query = req.query;
        const page = parseInt(query.page) || 1;
        const limit = 5;
        const offset = (page - 1) * limit;
        if (query.search != null) {
            params = await connect.query(`
                SELECT * FROM tbl_faq WHERE deleted_at IS NULL AND title ILIKE '%' || $1 || '%'
            `, [query.search]);

            return res.json({ data: params.rows });
        } else if (query.page >= 1) {
            params = await connect.query(`
                SELECT * FROM tbl_faq WHERE deleted_at IS NULL ORDER BY created_at DESC LIMIT $1 OFFSET $2
            `, [limit, offset]);

            return res.json({ data: params.rows });
        } else {
            var faq = await connect.query(`
                SELECT * FROM tbl_faq WHERE deleted_at IS NULL ORDER BY created_at DESC
            `);
            res.render('faq/index', { user: req.user, faq: faq.rows, successMessage: req.flash('success')[0] ?? null, failureMessage: req.flash('failure')[0] ?? null, });
        }

    } catch (e) {
        res.redirect('/');
    } finally {
        await connect.release();
    }
});

router.get('/faq/add', canFaq, async (req, res, next) => {

    try {
        res.render('faq/forms', { user: req.user, faq: null, failureMessage: req.flash('failure')[0] ?? null });
    } catch (e) {
        res.redirect('/');
    }
});

router.get('/faq/edit/:id', canFaq, async (req, res) => {
    const result = await pool.query(
        'SELECT * FROM tbl_faq WHERE id::TEXT = $1 AND deleted_at IS NULL',
        [req.params.id]
    );
    if (result.rowCount === 0) {
        req.flash('failure', 'FAQ not found');
        return res.redirect('/faq');
    }
    return res.render('faq/forms', { user: req.user, faq: result.rows[0], failureMessage: req.flash('failure')[0] ?? null });
});

router.get('/news_gallery', canNewsGallery, async (req, res, next) => {
    const connect = await pool.connect();
    try {
        const data = await connect.query(`
            SELECT 
                tbl_news_gallery.*,
                COUNT(tbl_news_gallery_image.id) AS total_image
            FROM 
                tbl_news_gallery 
            LEFT JOIN
                tbl_news_gallery_image
            ON  
                tbl_news_gallery_image.ng_id = tbl_news_gallery.id
            GROUP BY tbl_news_gallery.id
            ORDER BY 
                created_at DESC    
        `);


        return res.render('news_gallery/index', { user: req.user, data: data.rows, });
    } catch (e) {
        res.redirect('/');
    } finally {
        await connect.release();
    }
});

router.get('/news_gallery/edit/:id', canNewsGallery, async (req, res, next) => {
    const connect = await pool.connect();
    try {
        const { id } = req.params;
        const program = await connect.query(`
            SELECT * FROM tbl_programs    
        `);

        const newsGallery = await connect.query(`
            SELECT * FROM tbl_news_gallery WHERE id = $1    
        `, [id]);

        const newsGalleryImage = await connect.query(`
            SELECT * FROM tbl_news_gallery_image WHERE ng_id = $1    
        `, [id]);

        const newsGalleryCategory = await connect.query(`
            SELECT
                tbl_news_gallery_category.id as id,
                tbl_news_gallery_category.name as category,
                COALESCE(ARRAY_AGG(tbl_news_gallery_image.image) FILTER (WHERE tbl_news_gallery_image.image IS NOT NULL), ARRAY[]::text[]) AS image_list,
                COALESCE(ARRAY_AGG(tbl_news_gallery_image.thumbnail) FILTER (WHERE tbl_news_gallery_image.thumbnail IS NOT NULL), ARRAY[]::text[]) AS thumbnail_list,
                COALESCE(ARRAY_AGG(tbl_news_gallery_image.id) FILTER (WHERE tbl_news_gallery_image.id IS NOT NULL), ARRAY[]::uuid[]) AS image_id_list
             FROM
                tbl_news_gallery_category
            LEFT JOIN
                tbl_news_gallery_image
            ON
                tbl_news_gallery_image.category_id=tbl_news_gallery_category.id
            WHERE
                tbl_news_gallery_category.ng_id = $1
            GROUP BY
                tbl_news_gallery_category.id
        `, [id]);

        return res.render('news_gallery/forms', { user: req.user, program: program.rows, news_gallery: newsGallery.rows[0] ?? null, category: newsGalleryCategory.rows, gallery_image: newsGalleryImage.rows, id: id });
    } catch (e) {
        console.log(e);
        return res.redirect('/');
    } finally {
        await connect.release();
    }
});

router.get('/news_gallery/detail/:id', canNewsGallery, async (req, res, next) => {
    const connect = await pool.connect();
    try {
        const { id } = req.params;
        const data = await connect.query(`
            SELECT * FROM tbl_news_gallery WHERE id = $1        
        `, [id]);

        const image = await connect.query(`
            SELECT * FROM tbl_news_gallery_image WHERE ng_id = $1    
        `, [id]);

        res.render('news_gallery/detail', { data: data.rows[0] ?? null, image: image.rows, user: req.user });
    } catch (e) {
        res.redirect('/');
    } finally {
        await connect.release();
    }
});

router.get('/news_gallery/add', canNewsGallery, async (req, res, next) => {
    const connect = await pool.connect();
    try {
        const program = await connect.query(`
            SELECT * FROM tbl_programs ORDER BY created_at DESC
        `);
        res.render('news_gallery/forms', { user: req.user, program: program.rows, news_gallery: null, gallery_image: [], category: [], id: null });
    } catch (e) {
        res.redirect('/');
    } finally {
        await connect.release();
    }
});

router.get('/login', (req, res) => {
    if (!req.user) {
        const failureMsg = req.flash('failure');
        const errorMsg = req.flash('error');
        const messages = failureMsg[0] || errorMsg[0] || null;

        res.render('login/index', {
            messages: messages,
            hasMessages: messages !== null
        });
    } else {
        res.redirect('/');
    }
});

router.get('/invitation-mail', (req, res) => {
    res.render('partials/invitation_mail');
});

router.get('/accommodation', canAccommodation, async (req, res) => {
    const connect = await pool.connect();
    try {
        const data = await connect.query(`
            SELECT * FROM tbl_accommodation ORDER BY created_at DESC    
        `);
        return res.render('accommodation/index', { user: req.user, successMessage: req.flash('success')[0] ?? null, data: data.rows, });
    } catch (e) {
        req.flash('failure', e.error);
        return res.redirect('/');
    } finally {
        await connect.release();
    }
});

router.get('/accommodation/add', canAccommodation, async (req, res) => {
    const connect = await pool.connect();
    try {
        const data = await connect.query(`
            SELECT * FROM tbl_accommodation ORDER BY created_at DESC    
        `);
        return res.render('accommodation/forms', { user: req.user, data: null, info: null, id: null, successMessage: req.flash('success')[0] ?? null, data: data.rows, });
    } catch (e) {
        req.flash('failure', e.error);
        return res.redirect('/');
    } finally {
        await connect.release();
    }
});

router.get('/accommodation/edit/:id', canAccommodation, async (req, res, next) => {
    const connect = await pool.connect();
    try {
        const { id } = req.params;
        const accommodation = await connect.query(`
            SELECT * FROM tbl_accommodation WHERE id = $1    
        `, [id]);

        const accommodationInfo = await connect.query(`
            SELECT * FROM tbl_accommodation_information WHERE accommodation_id = $1    
            ORDER BY created_at DESC
        `, [id]);

        return res.render('accommodation/forms', { data: accommodation.rows[0] ?? null, info: accommodationInfo.rows[0] ?? null, id: id, user: req.user });
    } catch (e) {
        console.log(e);
        req.flash('failure', e.error);
        return res.redirect('/');
    } finally {
        await connect.release();
    }
});

router.get('/souvenir', canSouvenir, async (req, res, next) => {
    const connect = await pool.connect();
    try {
        const data = await connect.query(`
            SELECT * FROM tbl_souvenir ORDER BY created_at DESC    
        `);

        return res.render('souvenir/index', { user: req.user, data: data.rows });
    } catch (e) {
        req.flash('failure', e.error);
        return res.redirect('/');
    } finally {
        await connect.release();
    }
});

router.get('/souvenir/add', canSouvenir, async (req, res, next) => {
    try {
        return res.render('souvenir/forms', { user: req.user, souvenir: JSON.stringify([]), id: null });
    } catch (e) {
        req.flash('failure', e.error);
        return res.redirect('/');
    }
});

router.get('/souvenir/edit/:id', canSouvenir, async (req, res, next) => {
    const connect = await pool.connect();
    try {
        const { id } = req.params;
        const souvenir = await connect.query(`
            SELECT * FROM tbl_souvenir WHERE id = $1    
        `, [id]);

        return res.render('souvenir/forms', { user: req.user, souvenir: JSON.stringify(souvenir.rows[0]) ?? JSON.stringify([]), id: id });
    } catch (e) {
        console.log(e);
        req.flash('failure', e.error);
        return res.redirect('/');
    } finally {
        await connect.release();
    }
});

router.get('/report/checkin', canCheckinReport, async (req, res, next) => {
    const connect = await pool.connect();
    try {
        const data = await connect.query(`
            SELECT
                tbl_user_program.id AS id,
                TO_CHAR(tbl_user_program.checkin_date AT TIME ZONE 'Asia/Makassar', 'Dy, DD Mon YYYY HH24:MI') AS date,
                tbl_users.fullname AS user_fullname,
                tbl_programs.title_en AS program_name,
                tbl_user_program.venue_gate AS gate,
                tbl_user_program.venue_seat AS seat,
                tbl_users.category AS category,
                tbl_users.position_2 AS position,
                tbl_users.company_name AS company_name,
                tbl_users.company_branch AS company_branch
            FROM
                tbl_user_program
            LEFT JOIN
                tbl_users
            ON
                tbl_users.id = tbl_user_program.user_id
            LEFT JOIN
                tbl_programs
            ON
                tbl_programs.id = tbl_user_program.program_id
            WHERE
                tbl_user_program.checkin_date IS NOT NULL
        `);

        const chartDataQuery = await connect.query(`
            SELECT
                tp.id,
                tp.title_en,
                SUM(CASE WHEN tup.checkin_date IS NOT NULL THEN 1 ELSE 0 END) AS checked_in,
                SUM(case when tup.checkin_date is null then 1 else 0 end) as not_checked_in,
                Count(tup.*) as total
            FROM tbl_user_program tup
            LEFT JOIN tbl_programs tp ON tp.id = tup.program_id
            LEFT JOIN tbl_users u ON u.id = tup.user_id
            WHERE u.type != 'PANITIA'
            GROUP BY tp.id, tp.title_en
        `);

        const programs = await connect.query(`
            SELECT id, title_en FROM tbl_programs ORDER BY title_en ASC
        `);

        return res.render('report/checkin', {
            user: req.user,
            data: data.rows,
            chartData: chartDataQuery.rows,
            programs: programs.rows,
            successMessage: req.flash('success')[0] ?? null
        });
    } catch (e) {
        console.log(e);
        req.flash('failure', e.error);
        return res.redirect('/');
    } finally {
        connect.release();
    }
});

router.get('/report/checkin/check-data', canCheckinReport, async (req, res, next) => {
    const connect = await pool.connect();
    try {
        const { program_id } = req.query;

        let query = `
            SELECT COUNT(*) as total
            FROM tbl_user_program
            WHERE checkin_date IS NOT NULL
        `;

        let params = [];
        if (program_id) {
            query += ` AND program_id = $1`;
            params.push(program_id);
        }

        const result = await connect.query(query, params);
        const hasData = parseInt(result.rows[0].total) > 0;

        res.json({ hasData });
    } catch (e) {
        console.error(e);
        res.status(500).json({ error: 'Failed to check data' });
    } finally {
        connect.release();
    }
});

router.get('/report/checkin/data', canCheckinReport, async (req, res, next) => {
    const connect = await pool.connect();
    try {
        const { program_id } = req.query;

        // Data untuk tabel
        let query = `
            SELECT
                tbl_user_program.id AS id,
                TO_CHAR(tbl_user_program.checkin_date AT TIME ZONE 'Asia/Makassar', 'Dy, DD Mon YYYY HH24:MI') AS date,
                tbl_users.fullname AS user_fullname,
                tbl_programs.title_en AS program_name,
                tbl_user_program.venue_gate AS gate,
                tbl_user_program.venue_seat AS seat,
                tbl_users.category AS category,
                tbl_users.position_2 AS position,
                tbl_users.company_name AS company_name,
                tbl_users.company_branch AS company_branch
            FROM
                tbl_user_program
            LEFT JOIN
                tbl_users
            ON
                tbl_users.id = tbl_user_program.user_id
            LEFT JOIN
                tbl_programs
            ON
                tbl_programs.id = tbl_user_program.program_id
            WHERE
                tbl_user_program.checkin_date IS NOT NULL
        `;

        let params = [];
        if (program_id) {
            query += ` AND tbl_programs.id = $1`;
            params.push(program_id);
        }

        const dataResult = await connect.query(query, params);
        
        // Data untuk chart
        const chartDataResult = await connect.query(`
            SELECT
                tp.title_en,
                SUM(CASE WHEN tup.checkin_date IS NOT NULL THEN 1 ELSE 0 END) AS checked_in,
                SUM(CASE WHEN tup.checkin_date IS NULL THEN 1 ELSE 0 END) AS not_checked_in,
                COUNT(tup.*) AS total
            FROM tbl_user_program tup
            LEFT JOIN tbl_programs tp ON tp.id = tup.program_id
            LEFT JOIN tbl_users u ON u.id = tup.user_id
            WHERE u.type != 'PANITIA'
            GROUP BY tp.title_en
        `);
        
        res.json({
            data: dataResult.rows,
            chartData: chartDataResult.rows
        });
        
    } catch (e) {
        console.error(e);
        res.status(500).json({ error: 'Failed to fetch data' });
    } finally {
        connect.release();
    }
});

router.get('/report/subsurvey', canSurveyReport, async (req, res, next) => {
    const connect = await pool.connect();
    try {
        const reportSurvey = await connect.query(`
            SELECT 
                tbl_user_survey.id AS id,
                tbl_users.fullname AS fullname,
                tbl_user_survey.status AS survey_status,
                tbl_programs.title_en AS program_name,
                tbl_survey.is_required AS mandatory,
                submission.answered_at AS answer_at
            FROM 
                tbl_user_survey
            LEFT JOIN
                tbl_users
            ON
                tbl_users.id=tbl_user_survey.user_id
            LEFT JOIN 
                tbl_survey
            ON
                tbl_survey.id=tbl_user_survey.survey_id
            LEFT JOIN
                tbl_programs
            ON
                tbl_survey.program_id=tbl_programs.id
            -- One row per submission: joining every answer repeated each
            -- participant once per question.
            JOIN LATERAL (
                SELECT MIN(a.created_at) AS answered_at
                FROM tbl_survey_answer a
                WHERE a.survey_id = tbl_user_survey.survey_id
                  AND a.user_id = tbl_user_survey.user_id
            ) submission ON submission.answered_at IS NOT NULL
            WHERE 
                tbl_user_survey.status = 'COMPLETED'
            ORDER BY submission.answered_at DESC
        `);

        return res.render('report/survey', { user: req.user, data: reportSurvey.rows, });
    } catch (e) {
        console.log(e);
        return res.redirect('/');
    } finally {
        connect.release();
    }
});

router.post('/checkin/cancel/:id', requireDashboardAccess(['view-table-checkin-reports', 'view-reports', 'view-manual-checkin']), async (req, res, next) => {
    const connect = await pool.connect();
    try {
        const { id } = req.params;

        await connect.query('BEGIN');
        const userProgram = await connect.query(`
            UPDATE tbl_user_program SET checkin_date = NULL WHERE id = $1
            RETURNING user_id, program_id
        `, [id]);

        // Undo what check-in opened: surveys go back to PENDING unless the
        // participant already submitted them.
        if (userProgram.rowCount > 0) {
            await connect.query(`
                UPDATE tbl_user_survey
                SET status = 'PENDING', updated_at = NOW()
                FROM tbl_survey
                WHERE tbl_survey.id = tbl_user_survey.survey_id
                  AND tbl_user_survey.user_id = $1
                  AND tbl_survey.program_id = $2
                  AND tbl_user_survey.status = 'AVAILABLE'
            `, [userProgram.rows[0].user_id, userProgram.rows[0].program_id]);
        }
        await connect.query('COMMIT');

        req.flash('success', 'Checkin canceled successfully!');
        return res.redirect('/report/checkin');
    } catch (e) {
        await connect.query('ROLLBACK').catch(() => {});
        console.log(e);
        req.flash('failure', 'Failed to cancel check-in');
        return res.redirect('/report/checkin');
    } finally {
        connect.release();
    }
});

router.get('/report/svnr-redemption', canSouvenirReport, async (req, res, next) => {
    const connect = await pool.connect();
    try {
        const data = await connect.query(`
            SELECT 
                tbl_users.fullname AS user_fullname,
                tbl_souvenir.name AS souvenir_name,
                tbl_user_souvenir.location AS souvenir_location,
               TO_CHAR(tbl_user_souvenir.date, 'Dy, DD Mon YYYY HH:mm') AS souvenir_date
            FROM 
                tbl_user_souvenir 
            LEFT JOIN 
                tbl_users
            ON
                tbl_users.id=tbl_user_souvenir.user_id
            LEFT JOIN
                tbl_souvenir
            ON 
                tbl_souvenir.id=tbl_user_souvenir.souvenir_id
            WHERE 
                tbl_user_souvenir.claimed IS NOT NULL   
     
        `);

        // Get statistics for pie charts
        const stats = await connect.query(`
            SELECT 
                ts.name,
                SUM(CASE 
                    WHEN tus.claimed = true THEN 1 
                    ELSE 0 
                END) AS claimed,
                SUM(CASE 
                    WHEN tus.claimed = false THEN 1 
                    ELSE 0 
                END) AS not_claimed
            FROM tbl_user_souvenir tus
            LEFT JOIN tbl_souvenir ts 
                ON ts.id = tus.souvenir_id
            left join tbl_users tu on tu.id = tus.user_id 
            where tu."type" != 'PANITIA'
            GROUP BY ts.name
        `);

        return res.render('report/souvenir-redemption', { 
            user: req.user, 
            data: data.rows,
            souvenirStats: stats.rows,
            successMessage: req.flash('success')
        });
    } catch (e) {
        req.flash('failure', e.error);
        return res.redirect('/');
    } finally {
        connect.release();
    }
});

router.get('/report/svnr-redemption/data', canSouvenirReport, async (req, res, next) => {
    const connect = await pool.connect();
    try {
        // Data table
        const dataResult = await connect.query(`
            SELECT 
                tbl_users.fullname AS user_fullname,
                tbl_souvenir.name AS souvenir_name,
                tbl_user_souvenir.location AS souvenir_location,
                TO_CHAR(tbl_user_souvenir.date, 'Dy, DD Mon YYYY HH24:MI') AS souvenir_date
            FROM 
                tbl_user_souvenir 
            LEFT JOIN 
                tbl_users ON tbl_users.id = tbl_user_souvenir.user_id
            LEFT JOIN
                tbl_souvenir ON tbl_souvenir.id = tbl_user_souvenir.souvenir_id
            WHERE tbl_user_souvenir.claimed IS NOT NULL
        `);

        // Stats untuk chart
        const statsResult = await connect.query(`
            SELECT 
                ts.name,
                SUM(CASE WHEN tus.claimed = true THEN 1 ELSE 0 END) AS claimed,
                SUM(CASE WHEN tus.claimed = false THEN 1 ELSE 0 END) AS not_claimed
            FROM tbl_user_souvenir tus
            LEFT JOIN tbl_souvenir ts ON ts.id = tus.souvenir_id
            LEFT JOIN tbl_users tu ON tu.id = tus.user_id
            WHERE tu."type" != 'PANITIA'
            GROUP BY ts.name
        `);

        res.json({
            data: dataResult.rows,
            souvenirStats: statsResult.rows
        });

    } catch (e) {
        console.error(e);
        res.status(500).json({ error: 'Failed to fetch data' });
    } finally {
        connect.release();
    }
});


router.get('/report/confirm-spouse', canSpouseReport, async (req, res, next) => {
    const connect = await pool.connect();
    try {
        const data = await connect.query(`
            SELECT
                tbl_users.tdc_id,
                tbl_users.fullname AS main_fullname,
                tbl_users.email,
                tbl_users.is_confirmation AS main_meal_confirmation,
                s_user.fullname AS spouse_fullname,
                s_user.email AS spouse_email,
                tbl_users.confirmation_spouse,
                s_user.is_confirmation AS spouse_meal_confirmation
            FROM
                tbl_users
            LEFT JOIN
                tbl_users s_user
            ON
                 s_user.parent_user=tbl_users.id::TEXT
            WHERE
                 tbl_users.type = $1
            AND
                s_user.fullname IS NOT NULL
        `, ['MAIN']);
        return res.render('report/confirm-spouse', { user: req.user, data: data.rows });
    } catch (e) {
        req.flash('failure', e.error);
        return res.redirect('/');
    } finally {
        await connect.release();
    }
});

// Export Confirm Spouse Report
router.get('/report/confirm-spouse/export', canSpouseReport, async (req, res) => {
    const conn = await pool.connect();
    try {
        const { rows } = await conn.query(`
            SELECT
                tbl_users.tdc_id,
                tbl_users.fullname AS main_fullname,
                tbl_users.email,
                tbl_users.is_confirmation AS main_meal_confirmation,
                s_user.fullname AS spouse_fullname,
                s_user.email AS spouse_email,
                tbl_users.confirmation_spouse,
                s_user.is_confirmation AS spouse_meal_confirmation
            FROM
                tbl_users
            LEFT JOIN
                tbl_users s_user
            ON
                s_user.parent_user = tbl_users.id::TEXT
            WHERE
                tbl_users.type = 'MAIN'
            AND
                s_user.fullname IS NOT NULL
            ORDER BY tbl_users.fullname ASC
        `);

        if (!rows.length) {
            req.flash('failure', 'No confirm spouse data to export');
            return res.redirect('/report/confirm-spouse');
        }

        const exportRows = rows.map((item, index) => ({
            No: index + 1,
            'TDC ID': item.tdc_id || '',
            'Main User': item.main_fullname,
            'Main Email': item.email || '',
            'Main Meal Confirmation': item.main_meal_confirmation ? 'Confirmed' : 'Not Confirmed',
            'Confirmation Spouse': item.confirmation_spouse || 'Not Answered',
            'Spouse User': item.spouse_fullname,
            'Spouse Email': item.spouse_email || '',
            'Spouse Meal Confirmation': item.spouse_meal_confirmation ? 'Confirmed' : 'Not Confirmed'
        }));

        exportToExcel(res, {
            rows: exportRows,
            sheetName: 'Confirm Spouse',
            fileName: 'confirm_spouse.xlsx',
            header: [
                'No',
                'TDC ID',
                'Main User',
                'Main Email',
                'Main Meal Confirmation',
                'Confirmation Spouse',
                'Spouse User',
                'Spouse Email',
                'Spouse Meal Confirmation'
            ]
        });
    } catch (err) {
        console.error(err);
        req.flash('failure', 'Failed to export confirm spouse report');
        res.redirect('/report/confirm-spouse');
    } finally {
        conn.release();
    }
});


/**
 * Expoert Routers
 */

// Export Check-in Report
router.get('/report/checkin/export', canCheckinReport, async (req, res) => {
    const conn = await pool.connect();
    try {
        const { program_id } = req.query;

        // Gunakan query yang identik dengan endpoint /report/checkin/data
        let query = `
            SELECT
                TO_CHAR(tup.checkin_date AT TIME ZONE 'Asia/Makassar', 'Dy, DD Mon YYYY HH24:MI') AS checkin_date,
                u.fullname AS participant_name,
                tp.title_en AS program_name,
                tup.venue_gate AS gate,
                tup.venue_seat AS seat,
                u.category AS category,
                u.position_2 AS position,
                u.company_name AS company_name,
                u.company_branch AS company_branch
            FROM tbl_user_program tup
            LEFT JOIN tbl_users u ON u.id = tup.user_id
            LEFT JOIN tbl_programs tp ON tp.id = tup.program_id
        `;

        let params = [];
        if (program_id) {
            query += `WHERE tp.id = $1`;
            params.push(program_id);
        }

        query += ` ORDER BY tup.checkin_date ASC`; // urutan sama dengan frontend

        const { rows } = await conn.query(query, params);

        if (!rows.length) {
            req.flash('failure', 'No check-in data to export');
            return res.redirect('/report/checkin');
        }

        const exportRows = rows.map((item, index) => ({
            No: index + 1,
            Program: item.program_name,
            User: item.participant_name,
            'Check-in Date': item.checkin_date, // format sudah HH24:MI
            Gate: item.gate,
            Seat: item.seat,
            Category: item.category || '-',
            Position: item.position || '-',
            'Company Name': item.company_name || '-',
            'Company Branch': item.company_branch || '-'
        }));

        exportToExcel(res, {
            rows: exportRows,
            sheetName: 'Check-in Report',
            fileName: 'report_checkin.xlsx',
            header: [
                'No',
                'Program',
                'User',
                'Check-in Date',
                'Gate',
                'Seat',
                'Category',
                'Position',
                'Company Name',
                'Company Branch'
            ]
        });
    } catch (err) {
        console.error(err);
        req.flash('failure', 'Failed to export check-in report');
        res.redirect('/report/checkin');
    } finally {
        conn.release();
    }
});

router.get('/report/svnr-redemption/export', canSouvenirReport, async (req, res) => {
    const conn = await pool.connect();
    try {
        const { rows } = await conn.query(`
            SELECT 
                tbl_users.fullname AS user_name,
                tbl_souvenir.name AS souvenir_name,
                tbl_user_souvenir.location,
                TO_CHAR(tbl_user_souvenir.date, 'Dy, DD Mon YYYY HH:mm') AS redeemed_at
            FROM tbl_user_souvenir
            LEFT JOIN tbl_users ON tbl_users.id = tbl_user_souvenir.user_id
            LEFT JOIN tbl_souvenir ON tbl_souvenir.id = tbl_user_souvenir.souvenir_id
            WHERE tbl_user_souvenir.claimed IS NOT NULL
            ORDER BY tbl_user_souvenir.date ASC
        `);

        if (!rows.length) {
            req.flash('failure', 'No souvenir redemption data to export');
            return res.redirect('/report/svnr-redemption');
        }

        const exportRows = rows.map((item, index) => ({
            No: index + 1,
            Souvenir: item.souvenir_name,
            User: item.user_name,
            Location: item.location,
            'Sead/Gate': item.redeemed_at
        }));

        exportToExcel(res, {
            rows: exportRows,
            sheetName: 'Souvenir Redemption',
            fileName: 'souvenir_redemption.xlsx',
            header: [
                'No',
                'Souvenir',
                'User',
                'Location',
                'Sead/Gate'
            ]
        });
    } catch (err) {
        console.error(err);
        req.flash('failure', 'Failed to export souvenir redemption');
        res.redirect('/report/svnr-redemption');
    } finally {
        conn.release();
    }
});

// Export Survey Submission Report
router.get('/report/subsurvey/export', canSurveyReport, async (req, res) => {
    const conn = await pool.connect();
    try {
        const result = await conn.query(`
            SELECT 
                tbl_user_survey.id AS id,
                tbl_users.fullname AS fullname,
                tbl_user_survey.status AS survey_status,
                tbl_programs.title_en AS program_name,
                tbl_survey.is_required AS mandatory,
                submission.answered_at AS answer_at
            FROM 
                tbl_user_survey
            LEFT JOIN
                tbl_users
            ON
                tbl_users.id=tbl_user_survey.user_id
            LEFT JOIN 
                tbl_survey
            ON
                tbl_survey.id=tbl_user_survey.survey_id
            LEFT JOIN
                tbl_programs
            ON
                tbl_survey.program_id=tbl_programs.id
            -- One row per submission: joining every answer repeated each
            -- participant once per question.
            JOIN LATERAL (
                SELECT MIN(a.created_at) AS answered_at
                FROM tbl_survey_answer a
                WHERE a.survey_id = tbl_user_survey.survey_id
                  AND a.user_id = tbl_user_survey.user_id
            ) submission ON submission.answered_at IS NOT NULL
            WHERE 
                tbl_user_survey.status = 'COMPLETED'
            ORDER BY submission.answered_at DESC
        `);
        if (!result.rows.length) {
            req.flash('failure', 'No survey submission to export');
            return res.redirect('/report/subsurvey');
        }

        const rows = result.rows.map((r, i) => ({
            No: i + 1,
            'User Name': r.fullname,
            'Survey Status': r.survey_status,
            'Program': r.program_name,
            'Date': r.answer_at,
            'Mandatory': r.mandatory ? 'Yes' : 'No'
        }));

        exportToExcel(res, {
            rows,
            sheetName: 'Survey Submission',
            fileName: 'survey_submission.xlsx',
            header: [
                'No',
                'User Name',
                'Survey Status',
                'Program',
                'Date',
                'Mandatory'
            ]
        });
    } catch (err) {
        console.error(err);
        req.flash('failure', 'Failed to export survey report');
        res.redirect('/report/subsurvey');
    } finally {
        conn.release();
    }
});


router.use('/souvenir-stats', canSouvenirReport, souvenirStatsRouter);

module.exports = router;