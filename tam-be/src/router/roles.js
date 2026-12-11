var express = require('express');
var router = express.Router();
const {
    getAllRoles,
    getRoleById,
    getAllPermissions,
    createRole,
    updateRole,
    deleteRole,
    getUserRoles,
    assignRolesToUser
} = require('../config/role_helpers');
const { requirePermission, requireAnyPermission } = require('../middleware/permissions');

// Middleware to attach user permissions
router.use(require('../middleware/permissions').attachUserPermissions);

// ROLE MANAGEMENT ROUTES

// List all roles
router.get('/', requirePermission('view-roles'), async (req, res, next) => {
    try {
        const roles = await getAllRoles();
        res.render('roles/index', {
            title: 'Roles Management',
            user: req.user,
            roles: roles,
            can: {
                create: req.user.permissionsSlugs.includes('create-roles'),
                edit: req.user.permissionsSlugs.includes('edit-roles'),
                delete: req.user.permissionsSlugs.includes('delete-roles')
            }
        });
    } catch (error) {
        console.error('Error loading roles:', error);
        req.flash('failure', 'Error loading roles');
        res.redirect('/dashboard');
    }
});

// Create role form
router.get('/create', requirePermission('create-roles'), async (req, res, next) => {
    try {
        const permissions = await getAllPermissions();
        // Group permissions by category
        const groupedPermissions = {};
        permissions.forEach(perm => {
            if (!groupedPermissions[perm.group_name]) {
                groupedPermissions[perm.group_name] = [];
            }
            groupedPermissions[perm.group_name].push(perm);
        });

        res.render('roles/forms', {
            title: 'Create Role',
            user: req.user,
            is_edit: false,
            role: null,
            groupedPermissions: groupedPermissions
        });
    } catch (error) {
        console.error('Error loading role form:', error);
        req.flash('failure', 'Error loading role form');
        res.redirect('/roles');
    }
});

// Edit role form
router.get('/edit/:id', requirePermission('edit-roles'), async (req, res, next) => {
    try {
        const roleId = req.params.id;
        const role = await getRoleById(roleId);

        if (!role) {
            req.flash('failure', 'Role not found');
            return res.redirect('/roles');
        }

        // Group permissions by category
        const groupedPermissions = {};
        role.permissions.forEach(perm => {
            if (!groupedPermissions[perm.group_name]) {
                groupedPermissions[perm.group_name] = [];
            }
            groupedPermissions[perm.group_name].push(perm);
        });

        res.render('roles/forms', {
            title: 'Edit Role',
            user: req.user,
            is_edit: true,
            role: role,
            groupedPermissions: groupedPermissions
        });
    } catch (error) {
        console.error('Error loading role form:', error);
        req.flash('failure', 'Error loading role form');
        res.redirect('/roles');
    }
});

// Create role
router.post('/create', requirePermission('create-roles'), async (req, res, next) => {
    try {
        const { name, description, permissions } = req.body;

        if (!name) {
            req.flash('failure', 'Role name is required');
            return res.redirect('/roles/create');
        }

        const roleData = {
            name: name.trim(),
            description: description ? description.trim() : null
        };

        const permissionIds = permissions ? (Array.isArray(permissions) ? permissions : [permissions]) : [];
        await createRole(roleData, permissionIds);

        req.flash('success', 'Role created successfully!');
        res.redirect('/roles');
    } catch (error) {
        console.error('Error creating role:', error);
        req.flash('failure', error.message || 'Error creating role');
        res.redirect('/roles/create');
    }
});

// Update role
router.post('/update/:id', requirePermission('edit-roles'), async (req, res, next) => {
    try {
        const roleId = req.params.id;
        const { name, description, permissions } = req.body;

        if (!name) {
            req.flash('failure', 'Role name is required');
            return res.redirect(`/roles/edit/${roleId}`);
        }

        const roleData = {
            name: name.trim(),
            description: description ? description.trim() : null
        };

        const permissionIds = permissions ? (Array.isArray(permissions) ? permissions : [permissions]) : [];
        await updateRole(roleId, roleData, permissionIds);

        req.flash('success', 'Role updated successfully!');
        res.redirect('/roles');
    } catch (error) {
        console.error('Error updating role:', error);
        req.flash('failure', error.message || 'Error updating role');
        res.redirect(`/roles/edit/${req.params.id}`);
    }
});

// Delete role
router.post('/delete/:id', requirePermission('delete-roles'), async (req, res, next) => {
    try {
        const roleId = req.params.id;
        await deleteRole(roleId);
        req.flash('success', 'Role deleted successfully!');
        res.redirect('/roles');
    } catch (error) {
        console.error('Error deleting role:', error);
        req.flash('failure', error.message || 'Error deleting role');
        res.redirect('/roles');
    }
});

// USER ROLE ASSIGNMENT ROUTES

// User roles management form
router.get('/user-roles/:userId', requirePermission('manage-user-roles'), async (req, res, next) => {
    try {
        const userId = req.params.userId;
        const [userRoles, allRoles] = await Promise.all([
            getUserRoles(userId),
            getAllRoles()
        ]);

        res.render('roles/user-roles', {
            title: 'Manage User Roles',
            user: req.user,
            targetUserId: userId,
            userRoles: userRoles,
            allRoles: allRoles
        });
    } catch (error) {
        console.error('Error loading user roles:', error);
        req.flash('failure', 'Error loading user roles');
        res.redirect('/users');
    }
});

// Assign roles to user
router.post('/user-roles/:userId', requirePermission('manage-user-roles'), async (req, res, next) => {
    try {
        const userId = req.params.userId;
        const { roles } = req.body;

        const roleIds = roles ? (Array.isArray(roles) ? roles : [roles]) : [];
        await assignRolesToUser(userId, roleIds, req.user.id);

        req.flash('success', 'User roles updated successfully!');
        res.redirect('/users');
    } catch (error) {
        console.error('Error updating user roles:', error);
        req.flash('failure', error.message || 'Error updating user roles');
        res.redirect(`/roles/user-roles/${req.params.userId}`);
    }
});

// API endpoint to check permission (for AJAX requests)
router.get('/api/check/:permissionSlug', async (req, res, next) => {
    try {
        if (!req.user || !req.user.id) {
            return res.json({
                status: false,
                message: 'Not authenticated'
            });
        }

        const hasPermission = await require('../config/role_helpers').hasPermission(
            req.user.id,
            req.params.permissionSlug
        );

        res.json({
            status: true,
            hasPermission: hasPermission
        });
    } catch (error) {
        console.error('Error checking permission:', error);
        res.json({
            status: false,
            message: 'Error checking permission'
        });
    }
});

module.exports = router;