const pool = require("../../config/connect");

module.exports = {
    claim_souvenir: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            const { id } = req.user;

            const checkSouvenir = await connect.query(`
                SELECT 
                    * 
                FROM 
                    tbl_user_souvenir    
                WHERE 
                    user_id = $1
            `, [id]);

            if (checkSouvenir.rowCount > 0) {

                if (checkSouvenir.rows[0].claimed) {
                    return res.status(403).send({
                        status: false,
                        message: "Souvenir already claimed!",
                    });
                }
                const souvenir = await connect.query(`
                    SELECT * FROM tbl_souvenir WHERE id = $1    
                `, [checkSouvenir.rows[0].souvenir_id]);

                await connect.query(`
                    UPDATE tbl_user_souvenir SET claimed = $1 WHERE id = $2    
                `, [
                    true,
                    checkSouvenir.rows[0].id
                ]);

                await connect.query(`
                    UPDATE tbl_souvenir SET total_claim = $1 WHERE id = $2    
                `, [
                    souvenir.rows[0].total_claim++,
                    souvenir.rows[0].id
                ]);

                return res.status(200).send({
                    status: true,
                    message: 'SUCCESS',
                });
            } else {
                return res.status(403).send({
                    status: false,
                    message: 'You dont registered to any souvenir!',
                });
            }
        } catch (e) {
            return res.status(500).send({
                status: false,
                message: 'Server failure!',
            });
        } finally {
            await connect.release();
        }
    },
}