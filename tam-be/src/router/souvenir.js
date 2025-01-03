var router = require('express').Router;
const pool = require('../config/connect');

router.post('/create', async (req, res, next) => {
    const connect = await pool.connect();
    try{
        
    } catch (e) {
        return res.status(500).send({
            status:false,
            message:"Server failure!",
        });
    } finally {
        await connect.release();
    }
});

module.exports = router