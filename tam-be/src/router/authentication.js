var express = require('express');
var passport = require('passport');
var LocalStrategy = require('passport-local').Strategy;
var router = express.Router();
var pool = require('../config/connect');
const bcrypt = require('bcryptjs');

router.post('/login', (req, res, next) => {
    passport.authenticate('local', {
        successRedirect: '/',
        failureRedirect: '/login',
        failureMessage: true,
    })(req, res, next)
});

router.post('/logout', function (req, res, next) {
    req.logout(function (err) {
        if (err) { return next(err); }
        res.redirect('/');
    });
});

passport.use(new LocalStrategy({
    usernameField: 'email_adm', // Matches the form input name
    passwordField: 'password_adm', // Matches the form input name
}, async (email_adm, password_adm, cb) => {
    console.log('LocalStrategy invoked');
    console.log('Email:', email_adm);
    console.log('Password:', password_adm);

    try {
        const result = await pool.query('SELECT * FROM tbl_users WHERE email = $1 OR phone = $2', [email_adm, email_adm]);
        if (result.rowCount === 0) {
            console.log('No user found');
            return cb(null, false, { message: 'Invalid credentials' });
        }

        const user = result.rows[0];
        const isPasswordValid = await bcrypt.compare(password_adm, user.password);
        if (!isPasswordValid) {
            console.log('Invalid password');
            return cb(null, false, { message: 'Invalid credentials' });
        }

        console.log('User authenticated:', user);
        return cb(null, user);
    } catch (err) {
        console.error('Error during authentication:', err);
        return cb(err);
    }
}));


passport.serializeUser(function (user, cb) {
    console.log('Serializing user:', user);
    process.nextTick(function () {
        cb(null, user.id);
    });
});

passport.deserializeUser(function (id, cb) {
    process.nextTick(async function () {
        const res = await pool.query('SELECT * FROM tbl_users WHERE id = $1', [id]);
        cb(null, res.rows[0]);
    });
});


module.exports = router;