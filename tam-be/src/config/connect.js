const Pool = require('pg').Pool

const pool = new Pool({
    user: process.env.DB_USER || 'p0sgr3s',
    host: process.env.DB_HOST || 'localhost',
    database: process.env.DB_NAME || 'db_eventree',
    password: process.env.DB_PASSWORD || 'P4ssw0rd',
    port: 5432,
})


module.exports = pool;
