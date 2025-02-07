const express = require('express');
const router = express.Router();
const pool = require('../config/connect');

router.get('/', async (req, res) => {
    const connect = await pool.connect();
    try {
        const result = await connect.query(`
            SELECT 
                ts.name,
                SUM(CASE 
                    WHEN tus.claimed = true THEN 1 
                    ELSE 0 
                END) AS claimed,
                SUM(CASE 
                    WHEN tus.claimed = false THEN 1 
                    ELSE 0 
                END) AS not_claimed
            FROM tbl_user_souvenir tus
            LEFT JOIN tbl_souvenir ts 
                ON ts.id = tus.souvenir_id
            left join tbl_users tu on tu.id = tus.user_id 
            where tu."type" != 'PANITIA'
            GROUP BY ts.name
        `);

        res.render('souvenir_stats', { souvenirData: result.rows });
    } catch (error) {
        console.error('Error fetching souvenir stats:', error);
        res.status(500).send('Error fetching souvenir statistics');
    } finally {
        connect.release();
    }
});

module.exports = router;
