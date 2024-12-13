var express = require('express');

var router = express.Router();

router.get('/', (req, res) => {
    if (req.user) {
        res.render('index', {
            csrfToken: req.csrfToken(),
        });
    } else {
        res.redirect('/login');
    }
});

router.get('/login', (req, res) => {
    console.log(req);
    if (!req.user) {
        res.render('login/index', {
            csrfToken: req.csrfToken(),
        });
    } else {
        res.redirect('/');
    }
});

module.exports = router;