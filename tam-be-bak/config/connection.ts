import { Pool } from 'pg';

// Create a pool of connections to the PostgreSQL database
const pool = new Pool({
    user: 'lutfi',        // replace with your DB username
    host: 'localhost',                 // replace with your DB host
    database: 'db_eventree',    // replace with your DB name
    password: 'P4ssw0rd', // replace with your DB password
    port: 5432,                        // default PostgreSQL port
});

// Function to query the database
export const query = async (text: string, params?: any[]) => {
    const res = await pool.query(text, params);
    return res.rows;
};
