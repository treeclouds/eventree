import { db } from '../utils/connect';

export default defineEventHandler(async (event) => {
    const { rows } = await db.query('SELECT * FROM tbl_users');
    return { users: rows };
});