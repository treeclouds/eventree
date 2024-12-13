var express = require('express');
var passport = require('passport');
var LocalStrategy = require('passport-local').Strategy;
var router = express.Router();
var pool = require('../config/connect');
const bcrypt = require('bcryptjs');

router.post('/login', (req, res, next) => {
    console.log('Incoming CSRF Token:', req.body._csrf);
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

    const connect = await pool.connect();
    try {
        // Use parameterized queries to prevent SQL injection
        const checkUsername = await connect.query(`
            SELECT * FROM tbl_users WHERE email = $1 OR phone = $2
        `, [email_adm, email_adm]);

        if (checkUsername.rowCount === 0) {
            return cb(null, false, { message: 'Incorrect Email / Phone.' });
        }

        // Check the password
        const compPassword = await bcrypt.compare(password_adm, checkUsername.rows[0].password);

        if (!compPassword) {
            return cb(null, false, { message: 'Incorrect password.' });
        }

        // Return the user object to serialize it
        return cb(null, checkUsername.rows[0]);

    } catch (e) {
        console.error('Error during authentication:', e);  // Log the error for debugging
        return cb(e);  // Pass error to callback
    } finally {
        connect.release();  // Release the connection back to the pool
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
        done(null, res.rows[0]);
    });
});


module.exports = router;