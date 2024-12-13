var express = require('express');

var router = express.Router();

router.get('/', (req, res) => {
    if (req.user) {
        res.render('index');
    } else {
        res.redirect('/login');
    }
});

router.get('/login', (req, res) => {
    res.render('login/index', {
        csrfToken: req.csrfToken(),
    });
});

module.exports = router;