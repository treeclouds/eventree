const pool = require('../../config/connect');

module.exports = {
    get: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            const { id } = req.user;
            const { lang } = req.query;
            let information = ``;

            const user = await connect.query(`
                SELECT * FROM tbl_users WHERE id = $1    
            `, [id]);

            let where_query = ``;
            let queryParams = [];

            if (user.rows[0].type == 'PANITIA') {

            } else {
                where_query = `WHERE user_id = $1`;
                queryParams = [id];
            }

            if (lang == 'id') {
                information = `tbl_accommodation_information.title_id AS accommodation_information,`;
            } else {
                information = `tbl_accommodation_information.title_en AS accommodation_information,`;
            }


            if (user.rows[0].type == 'PANITIA') {
                const accommodation = await connect.query(`
                    SELECT 
                        tbl_accommodation.id AS id,
                        tbl_accommodation.hotel_name AS hotel_name,
                        tbl_accommodation.image AS accommodation_image,
                        tbl_accommodation.address AS accommodation_address
                    FROM 
                        tbl_accommodation
                `,);

                return res.status(200).send({
                    status: true,
                    message: 'SUCCESS',
                    result: {
                        thumbnail: accommodation.rowCount > 0 ? accommodation.rows[0].accommodation_image : 'IMG_0004.jpeg',
                        data: accommodation.rows,
                        rows: accommodation.rowCount,
                    }
                });
            }


            const accommodation = await connect.query(`
                SELECT 
                    tbl_accommodation.id AS id,
                    tbl_accommodation.hotel_name AS hotel_name,
                    tbl_accommodation.image AS accommodation_image,
                    tbl_accommodation.address AS accommodation_address, 
                    tbl_user_accommodation.room_no AS room_no,
                    tbl_user_accommodation.room_type AS room_type,
                    tbl_user_accommodation.room_preferences AS room_preferences,
                    tbl_user_accommodation.room_remark AS room_remark,
                    COALESCE(tbl_user_accommodation.check_in,tbl_accommodation.check_in) AS checkin,
                    ${information}
                    COALESCE(tbl_user_accommodation.check_out,tbl_accommodation.check_out) AS checkout
                FROM 
                    tbl_user_accommodation
                LEFT JOIN
                    tbl_accommodation
                ON
                    tbl_accommodation.id=tbl_user_accommodation.accommodation_id
                LEFT JOIN
                    tbl_accommodation_information
                ON 
                    tbl_accommodation_information.accommodation_id=tbl_accommodation.id
                ${where_query}
            `, queryParams);

            return res.status(200).send({
                status: true,
                message: 'SUCCESS',
                result: {
                    thumbnail: accommodation.rowCount > 0 ? accommodation.rows[0].accommodation_image : 'IMG_0004.jpeg',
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
            connect.release();
        }
    },
    detail: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            const { id } = req.user;
            const { id_accommodation } = req.params;
            const { lang } = req.query;
            let information = ``;
            let instruction_query = ``;
            let accommodation = null;

            const user = await connect.query(`
                SELECT * FROM tbl_users WHERE id = $1    
            `, [id]);


            if (lang == 'id') {
                instruction_query = `   tbl_accommodation_instruction.title_id AS title,
                    tbl_accommodation_instruction.description_id AS description`;
                information = `tbl_accommodation_information.title_id AS accommodation_information,`;
            } else {
                information = `tbl_accommodation_information.title_en AS accommodation_information,`;
                instruction_query = `   tbl_accommodation_instruction.title_en AS title,
                    tbl_accommodation_instruction.description_en AS description`;
            }

            if (user.rows[0].type == 'PANITIA') {
                accommodation = await connect.query(`
                    SELECT 
                        tbl_accommodation.hotel_name AS hotel_name,
                        tbl_accommodation.image AS image,
                        tbl_accommodation.address AS address,
                        tbl_accommodation.latitude AS latitude,
                        tbl_accommodation.longitude AS longitude,
                        ${information}
                        tbl_accommodation.check_in AS default_checkin,
                        tbl_accommodation.check_out AS default_checkout
                    FROM  
                        tbl_accommodation 
                    LEFT JOIN
                        tbl_accommodation_information
                    ON 
                        tbl_accommodation_information.accommodation_id=tbl_accommodation.id
                    WHERE tbl_accommodation.id = $1    
                    ORDER BY tbl_accommodation_information.created_at DESC
                `, [id_accommodation]);
            } else {
                accommodation = await connect.query(`
                    SELECT 
                        tbl_accommodation.hotel_name AS hotel_name,
                        tbl_accommodation.image AS image,
                        tbl_accommodation.address AS address,
                        tbl_accommodation.latitude AS latitude,
                        tbl_accommodation.longitude AS longitude,
                        ${information}
                        COALESCE(tbl_user_accommodation.check_in, tbl_accommodation.check_in) AS default_checkin,
                        COALESCE(tbl_user_accommodation.check_out, tbl_accommodation.check_out) AS default_checkout
                    FROM  
                        tbl_accommodation 
                    LEFT JOIN
                        tbl_user_accommodation
                    ON
                        tbl_user_accommodation.accommodation_id=tbl_accommodation.id
                     LEFT JOIN
                        tbl_accommodation_information
                    ON 
                        tbl_accommodation_information.accommodation_id=tbl_accommodation.id
                    WHERE tbl_accommodation.id = $1    
                    AND tbl_user_accommodation.user_id = $2
                    ORDER BY tbl_accommodation_information.created_at DESC
                `, [id_accommodation, id]);
            }



            const accommodationInstruction = await connect.query(`
                SELECT 
                    ${instruction_query}
                FROM 
                    tbl_accommodation_instruction 
                WHERE 
                    accommodation_id = $1    
                ORDER BY created_at DESC
            `, [id_accommodation]);

            const accommodationShuttle = await connect.query(`
                SELECT
                    s.id,
                    s.date,
                    s.title,
                    s.shuttle_available AS "shuttleAvailable",
                    (
                        SELECT json_agg(t.value ORDER BY t.value)
                        FROM json_array_elements_text(s."time"::json) AS t(value)
                    ) AS times
                FROM tbl_accommodation_shuttle s
                WHERE s.accommodation_id = $1
                ORDER BY s.date ASC, s.created_at ASC;

                `, [id_accommodation]);


            return res.status(200).send({
                status: true,
                message: "SUCCESS",
                data: {
                    accommodation: accommodation.rows[0] ?? null,
                    instruction: accommodationInstruction.rows,
                    shuttle: accommodationShuttle.rows,
                }
            });

        } catch (e) {
            console.log(e);
            return res.status(500).send({
                status: false,
                message: 'Server failure!',
            });
        } finally {
            connect.release();
        }
    },
};