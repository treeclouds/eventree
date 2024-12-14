var express = require('express');
var passport = require('passport');
var LocalStrategy = require('passport-local').Strategy;
var router = express.Router();
var pool = require('../config/connect');
const bcrypt = require('bcryptjs');
var csrf = require('csurf');
const csrfProtection = csrf({ cookie: false });

router.post('/login', csrfProtection, (req, res, next) => {
    console.log('Request Headers:', req.headers);
    console.log('Request Body:', req.body);
    console.log('Session:', req.session);
    console.log('Incoming CSRF Token:', req.body._csrf);
    passport.authenticate('local', {
        successRedirect: '/',
        failureRedirect: '/login',
        failureMessage: true,
    })(req, res, next)
});

router.post('/logout', csrfProtection, function (req, res, next) {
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



// passport.use(new LocalStrategy({
//     usernameField: 'email_adm', // Updated to match form field name
//     passwordField: 'password_adm',
// }, async (email_adm, password_adm, cb) => {

//     const connect = await pool.connect();
//     try {
//         const checkUsername = await connect.query(`
//             SELECT * FROM tbl_users WHERE email = '${email_adm}'
//             OR phone = '${email_adm}'    
//         `);

//         if (checkUsername.rowCount == 0) {
//             return cb(null, false, { message: 'Incorrect Email / Phone.' });
//         }

//         const compPassword = await bcrypt.compare(password_adm, checkUsername.rows[0].password);

//         if (!compPassword) {
//             return cb(null, false, { message: 'Incorrect password.' });
//         }

//         return cb(null, checkUsername);
//     } catch (e) {
//         return cb(e);
//     }
// }));


passport.serializeUser(function (user, cb) {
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