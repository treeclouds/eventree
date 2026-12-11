const wantsJson = (req) =>
    req.xhr || (req.headers.accept || '').includes('json') || req.is('application/json');

const deny = (req, res, status, message, redirectTo) => {
    if (wantsJson(req)) {
        return res.status(status).json({ status: false, message });
    }
    if (req.flash) req.flash('failure', message);
    return res.redirect(redirectTo);
};

// A dashboard user is a logged-in account with at least one permission.
// Participants (no role) must never reach dashboard pages or actions.
const isDashboardUser = (user) =>
    !!(user && user.id && Array.isArray(user.permissionsSlugs) && user.permissionsSlugs.length > 0);

const dashboardMiddleware = (req, res, next) => {
    if (!req.user) {
        // Not logged in yet: just show the login page. A "Login failure!"
        // toast here would greet everyone who simply opens the dashboard.
        if (wantsJson(req)) return deny(req, res, 401, 'Please login to access this page', '/login');
        return res.redirect('/login');
    }
    if (!isDashboardUser(req.user)) {
        // Drop the session of a participant that somehow holds one.
        return req.logout(() => deny(req, res, 403, 'You do not have permission to access the dashboard', '/login'));
    }
    return next();
};

// Dashboard user who is Super Admin or holds any of `permissionSlugs`.
const requireDashboardAccess = (permissionSlugs = []) => (req, res, next) => {
    dashboardMiddleware(req, res, () => {
        if (permissionSlugs.length === 0 || req.user.isSuperAdmin) {
            return next();
        }
        const allowed = permissionSlugs.some((slug) => req.user.permissionsSlugs.includes(slug));
        if (!allowed) {
            return deny(req, res, 403, 'You do not have permission to perform this action', '/');
        }
        return next();
    });
};

const requireSuperAdmin = (req, res, next) => {
    dashboardMiddleware(req, res, () => {
        if (!req.user.isSuperAdmin) {
            return deny(req, res, 403, 'You do not have permission to perform this action', '/');
        }
        return next();
    });
};

module.exports = { dashboardMiddleware, requireDashboardAccess, requireSuperAdmin, isDashboardUser };
