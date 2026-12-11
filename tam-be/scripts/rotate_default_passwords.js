#!/usr/bin/env node
// Finds accounts that still use one of the old shared default passwords
// ("12345678", "P4ssw0rd") and replaces them with a random password.
//
// Participants sign in with magic links only, so they are not affected.
// Accounts with a dashboard role (or category ADMIN/SUPERADMIN) are only
// reported, never changed, so no admin is locked out: give them a new
// password by hand.
//
// Dry run (default):  node scripts/rotate_default_passwords.js
// Apply:              node scripts/rotate_default_passwords.js --apply
const bcrypt = require('bcryptjs');
const pool = require('../src/config/connect');
const { randomPasswordHash } = require('../src/config/password');

const DEFAULT_PASSWORDS = ['12345678', 'P4ssw0rd'];
const apply = process.argv.includes('--apply');

const usesDefaultPassword = async (hash) => {
    if (!hash) return false;
    for (const candidate of DEFAULT_PASSWORDS) {
        try {
            if (await bcrypt.compare(candidate, hash)) return true;
        } catch (e) {
            return false; // not a bcrypt hash
        }
    }
    return false;
};

(async () => {
    const users = await pool.query(`
        SELECT u.id, u.email, u.category, u.password,
               EXISTS (SELECT 1 FROM tbl_user_roles ur WHERE ur.user_id = u.id) AS has_role
        FROM tbl_users u
    `);

    const participants = [];
    const admins = [];
    for (const user of users.rows) {
        if (!(await usesDefaultPassword(user.password))) continue;
        const isAdmin = user.has_role || ['ADMIN', 'SUPERADMIN'].includes(user.category);
        (isAdmin ? admins : participants).push(user);
    }

    console.log(`Checked ${users.rowCount} accounts.`);
    console.log(`Participants with a default password: ${participants.length}`);
    console.log(`Admin accounts with a default password (not changed): ${admins.length}`);
    admins.forEach((u) => console.log(`  - admin id=${u.id} email=${u.email}`));

    if (!apply) {
        console.log('Dry run. Re-run with --apply to replace the participant passwords.');
        return;
    }

    const client = await pool.connect();
    try {
        await client.query('BEGIN');
        for (const user of participants) {
            await client.query('UPDATE tbl_users SET password = $1 WHERE id = $2', [await randomPasswordHash(), user.id]);
        }
        await client.query('COMMIT');
        console.log(`Replaced ${participants.length} participant passwords.`);
    } catch (e) {
        await client.query('ROLLBACK');
        throw e;
    } finally {
        client.release();
    }
})()
    .catch((e) => {
        console.error(e);
        process.exitCode = 1;
    })
    .finally(() => pool.end());
