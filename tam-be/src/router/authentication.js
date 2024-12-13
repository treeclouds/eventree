var express = require('express');
var passport = require('passport');
var LocalStrategy = require('passport-local').Strategy;
var router = express.Router();
var pool = require('../config/connect');
const bcrypt = require('bcryptjs');

router.post('/login', (req, res, next) => {
    passport.authenticate('local', (err, user, info) => {
        if (err) {
            return next(err);  // Handle any error that occurred
        }

        if (!user) {
            // If user is not found, handle failure case
            console.log('Login failed: ', info);
            return res.redirect('/login');
        }

        req.logIn(user, (err) => {
            if (err) {
                return next(err);  // Handle login error
            }

            // Successfully logged in
            console.log('User logged in:', user);
            return res.redirect('/');  // Redirect to home or dashboard
        });
    })(req, res, next)
});

router.post('/logout', function (req, res, next) {
    req.logout(function (err) {
        if (err) { return next(err); }
        res.redirect('/');
    });
});


passport.use(new LocalStrategy({
    usernameField: 'email_adm', // Updated to match form field name
    passwordField: 'password_adm',
}, async (email_adm, password_adm, cb) => {

    const connect = await pool.connect();
    try {
        const checkUsername = await connect.query(`
            SELECT * FROM tbl_users WHERE email = '${email_adm}'
            OR phone = '${email_adm}'    
        `);

        if (checkUsername.rowCount == 0) {
            return cb(null, false, { message: 'Incorrect Email / Phone.' });
        }

        const compPassword = await bcrypt.compare(password_adm, checkUsername.rows[0].password);

        if (!compPassword) {
            return cb(null, false, { message: 'Incorrect password.' });
        }

        return cb(null, checkUsername);
    } catch (e) {
        return cb(e);
    }
}));


passport.serializeUser(function (user, cb) {
    process.nextTick(function () {
        cb(null, user);
    });
});

passport.deserializeUser(function (user, cb) {
    process.nextTick(function () {
        return cb(null, user);
    });
});


module.exports = router;