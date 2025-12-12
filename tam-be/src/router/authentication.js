var express = require('express');
var passport = require('passport');
var LocalStrategy = require('passport-local').Strategy;
var router = express.Router();
var pool = require('../config/connect');
const bcrypt = require('bcryptjs');
const { getUserPermissions, getUserRoles } = require('../config/role_helpers');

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
    try {
        const result = await pool.query('SELECT * FROM tbl_users WHERE email = $1 OR phone = $2', [email_adm, email_adm]);
        if (result.rowCount === 0) {
            return cb(null, false, { message: 'Invalid credentials' });
        }

        const user = result.rows[0];
        const isPasswordValid = await bcrypt.compare(password_adm, user.password);
        if (!isPasswordValid) {
            return cb(null, false, { message: 'Invalid credentials' });
        }

        return cb(null, user);
    } catch (err) {
        console.error('Error during authentication:', err);
        return cb(err);
    }
}));


passport.serializeUser(function (user, cb) {
    process.nextTick(function () {
        cb(null, user.id);
    });
});

passport.deserializeUser(function (id, cb) {
    process.nextTick(async function () {
        try {
            // Get user data
            const userRes = await pool.query('SELECT * FROM tbl_users WHERE id::TEXT = $1', [id]);
            if (userRes.rowCount === 0) {
                return cb(null, false);
            }

            const user = userRes.rows[0];

            // Load user permissions and roles
            try {
                const [permissions, userRoles] = await Promise.all([
                    getUserPermissions(id),
                    getUserRoles(id)
                ]);

                const permissionsSlugs = permissions.map(p => p.slug);

                // Check if user is Super Admin (has high-level permissions)
                const isSuperAdmin = permissionsSlugs.includes('edit-settings') ||
                                     permissionsSlugs.includes('manage-system-settings') ||
                                     permissionsSlugs.includes('delete-users');

                // Attach permissions and roles to user object
                user.permissions = permissions;
                user.permissionsSlugs = permissionsSlugs;
                user.isSuperAdmin = isSuperAdmin;
                user.roles = userRoles;

                // console.log('User permissions loaded:', {
                //     userId: id,
                //     permissionsCount: permissions.length,
                //     rolesCount: userRoles.length,
                //     isSuperAdmin: isSuperAdmin,
                //     roles: userRoles.map(r => r.name),
                //     permissionsSlugs: permissionsSlugs.slice(0, 5) + '...'
                // });

            } catch (permError) {
                console.error('Error loading user permissions:', permError);
                // Continue without permissions if there's an error
                user.permissions = [];
                user.permissionsSlugs = [];
                user.isSuperAdmin = false;
                user.roles = [];
            }

            cb(null, user);
        } catch (error) {
            console.error('Error during user deserialization:', error);
            cb(null, false);
        }
    });
});


module.exports = router;