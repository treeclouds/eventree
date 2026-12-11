var express = require('express');
var router = express.Router();
const pool = require('../config/connect');
const path = require('path');
const { getRandFileName } = require('../config/rand_filename');
const { uploadFile } = require('../config/upload_configuration')

var basePath = 'accommodation/';

router.post('/create', async (req, res, next) => {
    const connect = await pool.connect();
    try {
        let fileExName = null;
        const { name, address, latitude, longitude, check_in, check_out, notes, shuttle, information_id, information_en } = req.body;
        if (req.files) {
            const { images } = req.files;
            console.log(images.name);
            var filename = getRandFileName();

            var extension = await path.extname(images.name);
            fileExName = basePath + filename + extension;

            await uploadFile(images, fileExName);
        }

        await connect.query(`BEGIN`);

        const insert = await connect.query(`
            INSERT INTO tbl_accommodation(hotel_name, image, address, latitude, longitude, check_in, check_out)
            VALUES($1, $2, $3, $4, $5, $6, $7)  
            RETURNING id  
        `, [name, fileExName, address, latitude, longitude, check_in, check_out]);

        if (notes) {
            var notes_parse = JSON.parse(notes);
            for (let i = 0; i < notes_parse.length; i++) {
                const e = notes_parse[i];

                await connect.query(`
                    INSERT INTO tbl_accommodation_instruction(accommodation_id, title_id, title_en, description_id, description_en)
                    VALUES($1, $2, $3, $4, $5)    
                `, [
                    insert.rows[0].id,
                    e.titleId,
                    e.titleEn,
                    e.descriptionId,
                    e.descriptionEn
                ]);
            }
        }

if (shuttle) {
    var shuttle_parse = JSON.parse(shuttle);
    for (let i = 0; i < shuttle_parse.length; i++) {
        const e = shuttle_parse[i];
        await connect.query(`
            INSERT INTO tbl_accommodation_shuttle(date, title, time, shuttle_available, accommodation_id)
            VALUES($1, $2, $3, $4, $5)   
        `, [
            e.date,
            e.title,
            JSON.stringify(e.times), // Store times as JSON array
            e.shuttleAvailable,
            insert.rows[0].id
        ]);
    }
}

        if (information_en && information_id) {
            await connect.query(`
                INSERT INTO tbl_accommodation_information(accommodation_id, title_id, title_en)
                VALUES($1, $2, $3)
            `, [insert.rows[0].id, information_id, information_en]);
        }


        await connect.query(`COMMIT`);
        return res.status(200).send({
            status: true,
            message: 'Accommodation created successfully!'
        });
    } catch (e) {
        await connect.query('ROLLBACK').catch(() => {});
        console.log(e);
        return res.status(500).send({
            status: false,
            message: e.detail
        });
    } finally {
        await connect.release();
    }
});

router.post('/delete/:id', async (req, res, next) => {
    const connect = await pool.connect();
    try {
        const { id } = req.params;
        await connect.query(`BEGIN`);
        await connect.query(`
            DELETE FROM tbl_accommodation WHERE id::TEXT = $1    
        `, [id]);

        await connect.query(`
            DELETE FROM tbl_user_accommodation WHERE accommodation_id::TEXT = $1    
        `, [id]);

        await connect.query(`
            DELETE FROM tbl_accommodation_information WHERE accommodation_id = $1    
        `, [id]);

        await connect.query(`
            DELETE FROM tbl_accommodation_shuttle WHERE accommodation_id = $1    
        `, [id]);

        await connect.query(`
            DELETE FROM tbl_accommodation_instruction WHERE accommodation_id = $1    
        `, [id]);
        await connect.query(`COMMIT`);

        req.flash('success', 'Accommodation deleted successfully!');
        res.redirect('/accommodation');
    } catch (e) {
        await connect.query('ROLLBACK').catch(() => {});
        req.flash('failure', e.error);
        res.redirect('/accommodation');
    } finally {
        connect.release();
    }
});

router.post('/update/:id', async (req, res, next) => {
    const connect = await pool.connect();
    const { id } = req.params;
    try {
        const { name, address, latitude, longitude, check_in, check_out, notes, shuttle, information_en, information_id } = req.body;
        let fileExName = null;
        if (req.files) {
            const { images } = req.files;
            var filename = getRandFileName();
            var extension = await path.extname(images.name);
            fileExName = basePath + filename + extension;

            await uploadFile(images, fileExName);
        }

        await connect.query(`BEGIN`);

        await connect.query(`
            UPDATE tbl_accommodation SET hotel_name = $1, address = $2, latitude = $3, longitude = $4, check_in = $5, check_out = $6
            WHERE id = $7    
        `, [name, address, latitude, longitude, check_in, check_out, id]);

        if (fileExName) {
            await connect.query(`
                UPDATE tbl_accommodation SET image = $1
                WHERE id = $2
                `, [fileExName, id]);
        }



// Shuttle and notes are replaced only when the form actually sent them;
// a missing field (e.g. the edit page had not finished loading them) used
// to wipe every shuttle of the hotel.
if (shuttle !== undefined) {
    var shuttle_parse = JSON.parse(shuttle);
    await connect.query(`
        DELETE FROM tbl_accommodation_shuttle WHERE accommodation_id = $1
    `, [id]);
    for (let i = 0; i < shuttle_parse.length; i++) {
        const e = shuttle_parse[i];
        await connect.query(`
            INSERT INTO tbl_accommodation_shuttle(date, title, time, shuttle_available, accommodation_id)
            VALUES($1, $2, $3, $4, $5)
        `, [
            e.date,
            e.title,
            JSON.stringify(e.times || []),
            e.shuttleAvailable !== undefined ? e.shuttleAvailable : null,
            id
        ]);
    }
}

        if (notes !== undefined) {
            var notes_parse = JSON.parse(notes);
            await connect.query(`
                DELETE FROM tbl_accommodation_instruction WHERE accommodation_id = $1    
            `, [id]);
            for (let i = 0; i < notes_parse.length; i++) {
                const e = notes_parse[i];
                await connect.query(`
                INSERT INTO tbl_accommodation_instruction(title_id, title_en, description_id, description_en, accommodation_id)
                VALUES($1, $2, $3, $4, $5)  
            `, [
                    e.titleId,
                    e.titleEn,
                    e.descriptionId,
                    e.descriptionEn,
                    id
                ]);
            }
        }
        const checkInformation = await connect.query(`
            SELECT * FROM tbl_accommodation_information WHERE accommodation_id =  $1 
        `, [
            id
        ]);

        if (checkInformation.rowCount == 0) {
            await connect.query(`
                INSERT INTO tbl_accommodation_information(accommodation_id, title_id, title_en)
                VALUES($1, $2, $3)    
            `, [
                id,
                information_id,
                information_en
            ]);
        } else {
            await connect.query(`
                UPDATE tbl_accommodation_information SET title_id = $1, title_en = $2 WHERE id = $3
            `, [information_id, information_en, checkInformation.rows[0].id]);
        }

        await connect.query(`COMMIT`);

        // req.flash('success', 'Accommodation updated successfully!');
        // return res.redirect('/accommodation');

        return res.status(200).send({
            status: true,
            message: 'Accommodation updated successfully!',
        });
    } catch (e) {
        await connect.query('ROLLBACK').catch(() => {});
        console.log(e);
        return res.status(500).send({
            status: false,
            message: 'Update failure!',
        });
    } finally {
        await connect.release();
    }
});

router.get('/get-shuttle/:id', async (req, res, next) => {
    const { id } = req.params;
    const connect = await pool.connect();

    try {
        // Use TO_CHAR to get date as string directly from PostgreSQL, avoiding timezone conversion
        const result = await connect.query(`
            SELECT id, TO_CHAR(date, 'YYYY-MM-DD') as date, title, time as times, shuttle_available as "shuttleAvailable"
            FROM tbl_accommodation_shuttle
            WHERE accommodation_id = $1
            ORDER BY date
        `, [id]);

        // Parse JSON times if stored as JSON
        const shuttles = result.rows.map(row => {
            return {
                id: row.id,
                date: row.date,  // Already formatted as YYYY-MM-DD string from PostgreSQL
                title: row.title,
                times: typeof row.times === 'string' ? JSON.parse(row.times) : row.times,
                shuttleAvailable: row.shuttleAvailable
            };
        });

        return res.status(200).send({
            status: true,
            result: shuttles
        });
    } catch (e) {
        console.log(e);
        return res.status(500).send({
            status: false,
            message: e.message
        });
    } finally {
        await connect.release();
    }
});
router.get('/get-notes-instruction/:id', async (req, res, next) => {
    const connect = await pool.connect();
    const { id } = req.params;
    try {
        const data = await connect.query(`
            SELECT * FROM tbl_accommodation_instruction WHERE accommodation_id = $1  
        `, [id]);

        return res.status(200).send({
            status: true,
            message: 'SUCCESS',
            result: data.rows,
        });
    } catch (e) {
        console.log(e);
        return res.status(500).send({
            status: false,
            message: e.error,
        });
    } finally {
        connect.release();
    }
});

module.exports = router;