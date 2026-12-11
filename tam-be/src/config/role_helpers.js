const pool = require('../config/connect');

module.exports = {
    // Get all roles with their permissions
    getAllRoles: async () => {
        const connect = await pool.connect();
        try {
            const query = `
                SELECT
                    r.id,
                    r.name,
                    r.description,
                    r.created_at,
                    COUNT(rp.permission_id) as permission_count
                FROM tbl_roles r
                LEFT JOIN tbl_role_permissions rp ON r.id = rp.role_id
                GROUP BY r.id, r.name, r.description, r.created_at
                ORDER BY r.created_at ASC
            `;
            const result = await connect.query(query);
            return result.rows;
        } finally {
            connect.release();
        }
    },

    // Get role by ID with permissions
    getRoleById: async (roleId) => {
        const connect = await pool.connect();
        try {
            // Get role details
            const roleQuery = 'SELECT * FROM tbl_roles WHERE id = $1';
            const roleResult = await connect.query(roleQuery, [roleId]);

            if (roleResult.rows.length === 0) return null;

            // Get role permissions
            const permissionsQuery = `
                SELECT p.*, rp.role_id IS NOT NULL as assigned
                FROM tbl_permissions p
                LEFT JOIN tbl_role_permissions rp ON p.id = rp.permission_id AND rp.role_id = $1
                ORDER BY p.group_name, p.name
            `;
            const permissionsResult = await connect.query(permissionsQuery, [roleId]);

            return {
                ...roleResult.rows[0],
                permissions: permissionsResult.rows
            };
        } finally {
            connect.release();
        }
    },

    // Get all permissions grouped by category
    getAllPermissions: async () => {
        const connect = await pool.connect();
        try {
            const query = `
                SELECT * FROM tbl_permissions
                ORDER BY group_name, name
            `;
            const result = await connect.query(query);
            return result.rows;
        } finally {
            connect.release();
        }
    },

    // Create new role
    createRole: async (roleData, permissionIds = []) => {
        const connect = await pool.connect();
        try {
            await connect.query('BEGIN');

            // Insert role
            const insertRoleQuery = `
                INSERT INTO tbl_roles (name, description)
                VALUES ($1, $2)
                RETURNING id
            `;
            const roleResult = await connect.query(insertRoleQuery, [roleData.name, roleData.description]);
            const roleId = roleResult.rows[0].id;

            // Assign permissions
            if (permissionIds.length > 0) {
                // Ids come from the form: pass them as a bound array, never as SQL text.
                await connect.query(`
                    INSERT INTO tbl_role_permissions (role_id, permission_id)
                    SELECT $1::uuid, pid FROM unnest($2::uuid[]) AS pid
                `, [roleId, permissionIds]);
            }

            await connect.query('COMMIT');
            return roleId;
        } catch (error) {
            await connect.query('ROLLBACK');
            throw error;
        } finally {
            connect.release();
        }
    },

    // Update role and permissions
    updateRole: async (roleId, roleData, permissionIds = []) => {
        const connect = await pool.connect();
        try {
            await connect.query('BEGIN');

            // Update role
            const updateRoleQuery = `
                UPDATE tbl_roles
                SET name = $1, description = $2, updated_at = CURRENT_TIMESTAMP
                WHERE id = $3
            `;
            await connect.query(updateRoleQuery, [roleData.name, roleData.description, roleId]);

            // Delete existing permissions
            await connect.query('DELETE FROM tbl_role_permissions WHERE role_id = $1', [roleId]);

            // Assign new permissions
            if (permissionIds.length > 0) {
                // Ids come from the form: pass them as a bound array, never as SQL text.
                await connect.query(`
                    INSERT INTO tbl_role_permissions (role_id, permission_id)
                    SELECT $1::uuid, pid FROM unnest($2::uuid[]) AS pid
                `, [roleId, permissionIds]);
            }

            await connect.query('COMMIT');
        } catch (error) {
            await connect.query('ROLLBACK');
            throw error;
        } finally {
            connect.release();
        }
    },

    // Delete role
    deleteRole: async (roleId) => {
        const connect = await pool.connect();
        try {
            // Check if role is assigned to any users
            const userRolesQuery = 'SELECT COUNT(*) as count FROM tbl_user_roles WHERE role_id = $1';
            const userRolesResult = await connect.query(userRolesQuery, [roleId]);

            if (parseInt(userRolesResult.rows[0].count) > 0) {
                throw new Error('Cannot delete role that is assigned to users');
            }

            // Delete role (cascades will handle permissions)
            await connect.query('DELETE FROM tbl_roles WHERE id = $1', [roleId]);
        } finally {
            connect.release();
        }
    },

    // Get user roles
    getUserRoles: async (userId) => {
        const connect = await pool.connect();
        try {
            const query = `
                SELECT r.*, ur.assigned_at
                FROM tbl_roles r
                JOIN tbl_user_roles ur ON r.id = ur.role_id
                WHERE ur.user_id = $1
            `;
            const result = await connect.query(query, [userId]);
            return result.rows;
        } finally {
            connect.release();
        }
    },

    // Assign roles to user
    assignRolesToUser: async (userId, roleIds, assignedBy) => {
        const connect = await pool.connect();
        try {
            await connect.query('BEGIN');

            // Delete existing user roles
            await connect.query('DELETE FROM tbl_user_roles WHERE user_id = $1', [userId]);

            // Assign new roles
            if (roleIds.length > 0) {
                // Ids come from the form: pass them as a bound array, never as SQL text.
                await connect.query(`
                    INSERT INTO tbl_user_roles (user_id, role_id, assigned_by)
                    SELECT $1::uuid, rid, $3::uuid FROM unnest($2::uuid[]) AS rid
                `, [userId, roleIds, assignedBy]);
            }

            await connect.query('COMMIT');
        } catch (error) {
            await connect.query('ROLLBACK');
            throw error;
        } finally {
            connect.release();
        }
    },

    // Check if user has permission
    hasPermission: async (userId, permissionSlug) => {
        const connect = await pool.connect();
        try {
            const query = `
                SELECT COUNT(*) as has_permission
                FROM tbl_user_roles ur
                JOIN tbl_role_permissions rp ON ur.role_id = rp.role_id
                JOIN tbl_permissions p ON rp.permission_id = p.id
                WHERE ur.user_id = $1 AND p.slug = $2
            `;
            const result = await connect.query(query, [userId, permissionSlug]);
            return parseInt(result.rows[0].has_permission) > 0;
        } finally {
            connect.release();
        }
    },

    // Get all user permissions
    getUserPermissions: async (userId) => {
        const connect = await pool.connect();
        try {
            const query = `
                SELECT DISTINCT p.*
                FROM tbl_user_roles ur
                JOIN tbl_role_permissions rp ON ur.role_id = rp.role_id
                JOIN tbl_permissions p ON rp.permission_id = p.id
                WHERE ur.user_id = $1
                ORDER BY p.group_name, p.name
            `;
            const result = await connect.query(query, [userId]);
            return result.rows;
        } finally {
            connect.release();
        }
    }
};