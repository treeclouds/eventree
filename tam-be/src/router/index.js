var express = require('express');

var router = express.Router();

router.get('/', (req, res) => {
    console.log('user check : ', req.user);
    if (req.user) {
        res.render('index');
    } else {
        res.redirect('/login');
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