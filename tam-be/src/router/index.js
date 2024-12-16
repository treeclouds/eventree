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
        const program = await connect.query(`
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
        res.render('program/index', { user: req.user, program: program.rows, successMessage: req.flash('success') });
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
        `, [id]);

        res.render('program/detail', { detail: detail.rows[0], id, user: req.user, user: userProgram.rows, successMessage: req.flash('success')[0] ?? null, failureMessage: req.flash('failure')[0] ?? null });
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