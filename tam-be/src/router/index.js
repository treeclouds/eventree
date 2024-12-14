var express = require('express');
const { dashboardMiddleware } = require('../config/dashboard_middleware');
var router = express.Router();

router.get('/', dashboardMiddleware, (req, res) => {
    res.render('index', { user: req.user });
});

router.get('/program', dashboardMiddleware, (req, res) => {
    res.render('program/index', { user: req.user });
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