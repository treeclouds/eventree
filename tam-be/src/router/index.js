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
            SELECT * FROM tbl_programs   
            ORDER BY created_at DESC
        `);
        res.render('program/index', { user: req.user, program: program.rows, successMessage: req.flash('success') });
    } catch (e) {

    }
});

router.get('/program/add', dashboardMiddleware, (req, res) => {
    res.render('program/forms', { user: req.user });
});


router.get('/login', (req, res) => {
    if (!req.user) {
        res.render('login/index');
    } else {
        res.redirect('/');
    }
});

module.exports = router;