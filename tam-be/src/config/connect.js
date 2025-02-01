const Pool = require('pg').Pool;
const dotenv = require('dotenv');
dotenv.config();

const pool = new Pool({
    user: process.env.DB_USER,
    host: process.env.DB_HOST,
    database: process.env.DB_NAME,
    password: `${process.env.DB_PASSWORD}`,
    port: 5432,
    idleTimeoutMillis: 60000,
    connectionTimeoutMillis: 10000,
    max: 20
});

// Handle pool errors
pool.on('error', (err, client) => {
    console.error('Unexpected error on idle client', err);
});

// Handle pool connection issues
pool.on('connect', () => {
    console.log('Database connected successfully');
});

// Add query logging middleware
const originalQuery = pool.query;
pool.query = (...args) => {
    console.log('Executing query:', args[0]);
    return originalQuery.apply(pool, args);
};

module.exports = pool;
