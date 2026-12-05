var express = require('express');
var passport = require('passport');
var LocalStrategy = require('passport-local').Strategy;
var router = express.Router();
var pool = require('../config/connect');
const bcrypt = require('bcryptjs');
const { getUserPermissions, getUserRoles } = require('../config/role_helpers');
const { dashboardLoginLimiter } = require('../config/login_limiter');

router.post('/login', dashboardLoginLimiter, (req, res, next) => {
    passport.authenticate('local', (err, user, info) => {
        if (err) {
            return next(err);
        }
        if (!user) {
            // Set flash message for failed login
            req.flash('failure', info?.message || 'Invalid email or password');
            return res.redirect('/login');
        }

        // Check permissions BEFORE creating a session: participants (no role)
        // must not get a logged-in dashboard session at all.
        Promise.all([
            getUserPermissions(user.id),
            getUserRoles(user.id)
        ]).then(([permissions, userRoles]) => {
            const permissionsSlugs = permissions.map(p => p.slug);
            if (permissionsSlugs.length === 0) {
                req.flash('failure', 'You do not have permission to access the dashboard');
                return res.redirect('/login');
            }

            req.logIn(user, (err) => {
            if (err) {
                return next(err);
            }

            try {
                const isSuperAdmin = permissionsSlugs.includes('edit-settings') ||
                                     permissionsSlugs.includes('manage-system-settings') ||
                                     permissionsSlugs.includes('delete-users');

                // Attach permissions to user session
                req.user.permissions = permissions;
                req.user.permissionsSlugs = permissionsSlugs;
                req.user.isSuperAdmin = isSuperAdmin;
                req.user.roles = userRoles;

                // Determine redirect based on role
                if (isSuperAdmin) {
                    // Super Admin goes to dashboard/onboarding
                    return res.redirect('/');
                } else if (permissionsSlugs.length > 0) {
                    // User with permissions goes to first accessible page
                    // Check priority order for redirect
                    if (permissionsSlugs.includes('view-users')) {
                        return res.redirect('/users');
                    } else if (permissionsSlugs.includes('view-roles')) {
                        return res.redirect('/roles');
                    } else if (permissionsSlugs.includes('view-programs')) {
                        return res.redirect('/program');
                    } else if (permissionsSlugs.includes('view-manual-checkin')) {
                        return res.redirect('/manual-checkin');
                    } else if (permissionsSlugs.includes('view-surveys')) {
                        return res.redirect('/survey');
                    } else if (permissionsSlugs.includes('view-news-gallery')) {
                        return res.redirect('/news_gallery');
                    } else if (permissionsSlugs.includes('view-accommodation')) {
                        return res.redirect('/accommodation');
                    } else if (permissionsSlugs.includes('view-souvenir')) {
                        return res.redirect('/souvenir');
                    } else if (permissionsSlugs.includes('view-reports') ||
                               permissionsSlugs.includes('view-checkin-reports') ||
                               permissionsSlugs.includes('view-souvenir-reports') ||
                               permissionsSlugs.includes('view-confirm-spause-reports') ||
                               permissionsSlugs.includes('view-survey-reports')) {
                        return res.redirect('/report/checkin');
                    }
                }

                // Permissions exist but none maps to a page in the list above.
                return res.redirect('/');

            } catch (permError) {
                console.error('Error loading user permissions:', permError);
                req.flash('failure', 'Error loading permissions');
                return res.redirect('/login');
            }
            });
        }).catch((permError) => {
            console.error('Error loading user permissions:', permError);
            req.flash('failure', 'Error loading permissions');
            return res.redirect('/login');
        });
    })(req, res, next);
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