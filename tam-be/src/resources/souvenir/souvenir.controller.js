const pool = require("../../config/connect");

module.exports = {
    claim_souvenir: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            const { id } = req.user;

            await connect.query('BEGIN');

            // Lock the user souvenir row to prevent race conditions
            const checkSouvenir = await connect.query(`
                SELECT 
                    * 
                FROM 
                    tbl_user_souvenir    
                WHERE 
                    user_id = $1
                FOR UPDATE
            `, [id]);

            if (checkSouvenir.rowCount === 0) {
                await connect.query('ROLLBACK');
                return res.status(403).send({
                    status: false,
                    message: 'You dont registered to any souvenir!',
                });
            }

            // Check if already claimed
            // if (checkSouvenir.rows[0].claimed) {
            //     await connect.query('ROLLBACK');
            //     return res.status(400).send({
            //         status: false,
            //         message: 'Souvenir already claimed!',
            //     });
            // }

            // Lock the souvenir row
            const souvenir = await connect.query(`
                SELECT * FROM tbl_souvenir WHERE id = $1 FOR UPDATE    
            `, [checkSouvenir.rows[0].souvenir_id]);

            // Update user souvenir claim status
            await connect.query(`
                UPDATE tbl_user_souvenir SET claimed = $1 WHERE id = $2    
            `, [true, checkSouvenir.rows[0].id]);

            // Increment total claim counter atomically
            await connect.query(`
                UPDATE tbl_souvenir SET total_claim = total_claim + 1 WHERE id = $1    
            `, [souvenir.rows[0].id]);

            // Get user info
            const user = await connect.query(`
                SELECT * FROM tbl_users WHERE id = $1    
            `, [id]);

            await connect.query('COMMIT');

            return res.status(200).send({
                status: true,
                message: 'SUCCESS',
                result: {
                    counter_location: checkSouvenir.rows[0].location || null,
                    start_time: checkSouvenir.rows[0].start_time || null,
                    end_time: checkSouvenir.rows[0].end_time || null,
                    table_no: checkSouvenir.rows[0].table_no || null,
                    date: checkSouvenir.rows[0].date || null,
                    user: {
                        fullname: user.rows[0].fullname,
                        email: user.rows[0].email,
                        phone: user.rows[0].phone,
                        company: user.rows[0].company_name,
                    }
                }
            });
        } catch (e) {
            await connect.query('ROLLBACK').catch(() => {});
            console.error('Error in claim_souvenir:', e);
            return res.status(500).send({
                status: false,
                message: 'Server failure!',
            });
        } finally {
            await connect.release();
        }
    },
}