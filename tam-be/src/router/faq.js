var express = require('express');
var router = express.Router();
const pool = require('../config/connect');

router.post('/create', async (req, res, next) => {
    const connect = await pool.connect();
    try {
        const { title, description } = req.body;

        await connect.query(`
            INSERT INTO tbl_faq (title, description) 
            VALUES ($1, $2)    
        `, [title, description]);

        req.flash('success', 'Faq successfully created!');
        return res.redirect('/faq');
    } catch (e) {
        req.flash('failure', 'Failed created!');
        return res.redirect('/faq');
    } finally {
        connect.release();
    }
});


module.exports = router;