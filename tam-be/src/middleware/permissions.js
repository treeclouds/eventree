const { hasPermission, getUserPermissions } = require('../config/role_helpers');

// Middleware to check if user has specific permission
const requirePermission = (permissionSlug) => {
    return async (req, res, next) => {
        try {
            // Check if user is logged in
            if (!req.user || !req.user.id) {
                if (req.xhr || req.headers.accept?.indexOf('json') > -1) {
                    return res.status(401).json({
                        status: false,
                        message: 'Authentication required'
                    });
                }
                req.flash('failure', 'Please login to access this page');
                return res.redirect('/login');
            }

            // Check permission
            const hasUserPermission = await hasPermission(req.user.id, permissionSlug);

            if (!hasUserPermission) {
                if (req.xhr || req.headers.accept?.indexOf('json') > -1) {
                    return res.status(403).json({
                        status: false,
                        message: 'Insufficient permissions'
                    });
                }
                req.flash('failure', 'You do not have permission to access this page');
                return res.redirect('/dashboard');
            }

            next();
        } catch (error) {
            console.error('Permission check error:', error);
            if (req.xhr || req.headers.accept?.indexOf('json') > -1) {
                return res.status(500).json({
                    status: false,
                    message: 'Error checking permissions'
                });
            }
            req.flash('failure', 'Error checking permissions');
            return res.redirect('/dashboard');
        }
    };
};

// Middleware to check if user has ANY of the specified permissions
const requireAnyPermission = (permissionSlugs) => {
    return async (req, res, next) => {
        try {
            if (!req.user || !req.user.id) {
                if (req.xhr || req.headers.accept?.indexOf('json') > -1) {
                    return res.status(401).json({
                        status: false,
                        message: 'Authentication required'
                    });
                }
                req.flash('failure', 'Please login to access this page');
                return res.redirect('/login');
            }

            // Check each permission until we find one the user has
            for (const permissionSlug of permissionSlugs) {
                const hasUserPermission = await hasPermission(req.user.id, permissionSlug);
                if (hasUserPermission) {
                    return next();
                }
            }

            // User doesn't have any of the required permissions
            if (req.xhr || req.headers.accept?.indexOf('json') > -1) {
                return res.status(403).json({
                    status: false,
                    message: 'Insufficient permissions'
                });
            }
            req.flash('failure', 'You do not have permission to access this page');
            return res.redirect('/dashboard');
        } catch (error) {
            console.error('Permission check error:', error);
            if (req.xhr || req.headers.accept?.indexOf('json') > -1) {
                return res.status(500).json({
                    status: false,
                    message: 'Error checking permissions'
                });
            }
            req.flash('failure', 'Error checking permissions');
            return res.redirect('/dashboard');
        }
    };
};

// Middleware to check if user has ALL of the specified permissions
const requireAllPermissions = (permissionSlugs) => {
    return async (req, res, next) => {
        try {
            if (!req.user || !req.user.id) {
                if (req.xhr || req.headers.accept?.indexOf('json') > -1) {
                    return res.status(401).json({
                        status: false,
                        message: 'Authentication required'
                    });
                }
                req.flash('failure', 'Please login to access this page');
                return res.redirect('/login');
            }

            // Check all permissions
            for (const permissionSlug of permissionSlugs) {
                const hasUserPermission = await hasPermission(req.user.id, permissionSlug);
                if (!hasUserPermission) {
                    if (req.xhr || req.headers.accept?.indexOf('json') > -1) {
                        return res.status(403).json({
                            status: false,
                            message: 'Insufficient permissions'
                        });
                    }
                    req.flash('failure', 'You do not have permission to access this page');
                    return res.redirect('/dashboard');
                }
            }

            next();
        } catch (error) {
            console.error('Permission check error:', error);
            if (req.xhr || req.headers.accept?.indexOf('json') > -1) {
                return res.status(500).json({
                    status: false,
                    message: 'Error checking permissions'
                });
            }
            req.flash('failure', 'Error checking permissions');
            return res.redirect('/dashboard');
        }
    };
};

// Middleware to add user permissions to request object
const attachUserPermissions = async (req, res, next) => {
    try {
        if (req.user && req.user.id) {
            req.user.permissions = await getUserPermissions(req.user.id);
            req.user.permissionsSlugs = req.user.permissions.map(p => p.slug);

            // Check if user is Super Admin (has high-level permissions)
            req.user.isSuperAdmin = req.user.permissionsSlugs.includes('edit-settings') ||
                                 req.user.permissionsSlugs.includes('manage-system-settings') ||
                                 req.user.permissionsSlugs.includes('delete-users');
        }
        next();
    } catch (error) {
        console.error('Error attaching user permissions:', error);
        next(); // Continue even if there's an error
    }
};

// Helper function to check permission in templates
const canUser = (req, permissionSlug) => {
    return req.user && req.user.permissionsSlugs && req.user.permissionsSlugs.includes(permissionSlug);
};

// Helper function to check if user has ANY of the permissions
const canUserAny = (req, permissionSlugs) => {
    if (!req.user || !req.user.permissionsSlugs) return false;
    return permissionSlugs.some(slug => req.user.permissionsSlugs.includes(slug));
};

// Helper function to check if user is Super Admin
const isSuperAdmin = (req) => {
    if (!req.user || !req.user.permissionsSlugs) return false;
    // Super Admin has all permissions, so check for high-level admin permissions
    return req.user.permissionsSlugs.includes('edit-settings') ||
           req.user.permissionsSlugs.includes('manage-system-settings') ||
           req.user.permissionsSlugs.includes('delete-users');
};

module.exports = {
    requirePermission,
    requireAnyPermission,
    requireAllPermissions,
    attachUserPermissions,
    canUser,
    canUserAny,
    isSuperAdmin
};