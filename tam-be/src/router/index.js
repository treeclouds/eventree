var express = require('express');

var router = express.Router();
var csrf = require('csurf');
const csrfProtection = csrf({ cookie: false });

router.get('/', csrfProtection, (req, res) => {
    if (req.user) {
        res.render('index', { csrfToken: req.csrfToken() });
    } else {
        res.redirect('/login');
    }
});

router.get('/login', csrfProtection, (req, res) => {
    if (!req.user) {
        res.render('login/index', { csrfToken: req.csrfToken() });
    } else {
        res.redirect('/');
    }
});

module.exports = router;