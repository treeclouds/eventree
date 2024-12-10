import { Pool } from 'pg';

export const db = new Pool({
    user: process.env.DB_USER || 'lutfi',
    host: process.env.DB_HOST || 'localhost',
    database: process.env.DB_NAME || 'db_eventree',
    password: process.env.DB_PASSWORD || 'P4ssw0rd',
    port: Number(process.env.DB_PORT) || 5432,
});