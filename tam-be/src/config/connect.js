const Pool = require('pg').Pool

const pool = new Pool({
    user: 'postgres',
    host: 'localhost',
    database: 'event',
    password: 'P4ssw0rd',
    port: 5432,
})


module.exports = pool;
