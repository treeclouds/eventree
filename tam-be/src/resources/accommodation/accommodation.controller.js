const pool = require('../../config/connect');

module.exports = {
    get: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            const { id } = req.user;

            const accommodation = await connect.query(`
                SELECT 
                    tbl_accommodation.hotel_name AS hotel_name,
                    tbl_accommodation.image AS accommodation_image,
                    tbl_accommodation.address AS accommodation_address, 
                    tbl_user_accommodation.room_no AS room_no,
                    tbl_user_accommodation.room_type AS room_type,
                    tbl_user_accommodation.room_preferences AS room_preferences,
                    tbl_user_accommodation.room_remark AS room_remark,
                    COALESCE(tbl_user_accommodation.check_in,tbl_accommodation.check_in::TEXT) AS checkin,
                    COALESCE(tbl_user_accommodation.check_out,tbl_accommodation.check_out::TEXT) AS checkout
                FROM 
                    tbl_user_accommodation
                LEFT JOIN
                    tbl_accommodation
                ON
                    tbl_accommodation.id=tbl_user_accommodation.accommodation_id
                WHERE user_id::TEXT = $1    
            `, [id]);

            return res.status(200).send({
                status: true,
                message: 'SUCCESS',
                result: {
                    thumbnail: accommodation.rowCount > 0 ? accommodation.rows[0].image : 'IMG_0004.jpeg',
                    data: accommodation.rows,
                    rows: accommodation.rowCount,
                }
            });
        } catch (e) {
            console.log(e);
            return res.status(500).send({
                status: false,
                message: 'Server failure!',
            });
        } finally {
            await connect.release();
        }
    },
};