var express = require('express');
const { dashboardMiddleware } = require('../config/dashboard_middleware');
var router = express.Router();
const pool = require('../config/connect');

router.get('/', dashboardMiddleware, (req, res) => {
    res.render('index', { user: req.user });
});

router.get('/program', dashboardMiddleware, async (req, res) => {
    const connect = await pool.connect(); 
    try {
        const query = req.query;
        let program;
        if(query.search != null) {
            program = await connect.query(`
                SELECT 
                    tbl_programs.*,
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
                    COUNT(tbl_user_program.id) AS total_participant
                FROM 
                    tbl_programs   
                LEFT JOIN
                    tbl_user_program
                ON
                    tbl_user_program.program_id=tbl_programs.id
                GROUP BY tbl_programs.id
                ORDER BY
                    created_at 
                DESC
            `);
            return res.render('program/index', { user: req.user, program: program.rows, successMessage: req.flash('success')[0] });
        }
    } catch (e) {
        console.log(e);
    }
});

router.get('/program/add', dashboardMiddleware, (req, res) => {
    res.render('program/forms', { user: req.user });
});

router.get('/program/detail/:id', dashboardMiddleware, async (req, res) => {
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

        res.render('program/detail', { detail: detail.rows[0], id, user: req.user, user: userProgram.rows, addUsersList: addUsersList.rows, successMessage: req.flash('success')[0] ?? null, failureMessage: req.flash('failure')[0] ?? null });
    } catch (e) {
        console.log(e);
    }
});

router.get('/survey', dashboardMiddleware, async (req, res, next) => {
    const connect = await pool.connect();
    try {
        const data = await connect.query(`
            SELECT 
                tbl_survey.*,
                COUNT(tbl_survey_question.id) AS total_question
            FROM 
                tbl_survey
            LEFT JOIN
                tbl_survey_question
            ON 
                tbl_survey_question.survey_id=tbl_survey.id
            GROUP BY tbl_survey.id
        `);
        res.render('survey/index', { user: req.user, survey: data.rows, successMessage: req.flash('success')[0] ?? null, failureMessage: req.flash('failure')[0] ?? null });
    } catch (e) {
        console.log(e);
    }
});

router.get('/survey/add', dashboardMiddleware, async (req, res, next) => {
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
        res.render('survey/forms', { user: req.user, successMessage: req.flash('success')[0] ?? null, failureMessage: req.flash('failure')[0] ?? null, programs: programs.rows });
    } catch (e) {
        console.log(e);
    }
});

router.get('/faq', dashboardMiddleware, async (req, res, next) => {
    const connect = await pool.connect();
    try {
        var faq = await connect.query(`
            SELECT * FROM tbl_faq ORDER BY created_at DESC    
        `);
        res.render('faq/index', { user: req.user, faq: faq.rows, successMessage: req.flash('success')[0] ?? null, failureMessage: req.flash('failure')[0] ?? null, });
    } catch (e) {

    }
});

router.get('/faq/add', dashboardMiddleware, async (req, res, next) => {

    try {
        res.render('faq/forms', { user: req.user });
    } catch (e) {

    }
});

router.get('/news_gallery', dashboardMiddleware, async (req, res, next) => {
    try {
        res.render('news_gallery/index', { user: req.user });
    } catch (e) {
        console.log(e);
    }
});

router.get('/news_gallery/add', dashboardMiddleware, async (req, res, next) => {
    try {
        res.render('news_gallery/forms', { user: req.user });
    } catch (e) {
        console.log(e);
    }
});

router.get('/login', (req, res) => {
    if (!req.user) {
        res.render('login/index');
    } else {
        res.redirect('/');
    }
});

module.exports = router;