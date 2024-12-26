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
        const { name, address, latitude, longitude, check_in, check_out } = req.body;
        if (req.files) {
            const { images } = req.files;
            var filename = getRandFileName();
            var extension = await path.extname(images.name);
            fileExName = basePath + filename + extension;

            uploadFile(images, fileExName);
        }

        await connect.query(`
            INSERT INTO tbl_accommodation(hotel_name, image, address, latitude, longitude, check_in, check_out)
            VALUES($1, $2, $3, $4, $5, $6, $7)    
        `, [name, fileExName, address, latitude, longitude, check_in, check_out]);

        req.flash('succes', 'Accommodation created successfully!');
        res.redirect('/accommodation');
    } catch (e) {

        req.flash('failure', e.error);
        res.redirect('/accommodation');
        // return res.status(500).send({
        //     status: false,
        //     message: 'Server failure!',
        // });
    } finally {
        await connect.release();
    }
});

router.post('/delete/:id', async (req, res, next) => {
    const connect = await pool.connect();
    try {
        const { id } = req.params;

        await connect.query(`
            DELETE FROM tbl_accommodation WHERE id::TEXT = $1    
        `, [id]);

        await connect.query(`
            DELETE FROM tbl_user_accommodation WHERE accommodation_id::TEXT = $1    
        `, [id]);

        req.flash('success', 'Accommodation deleted successfully!');
        res.redirect('/accommodation');
    } catch (e) {
        req.flash('failure', e.error);
        res.redirect('/accommodation');
    }
});

router.post('/update/:id', async (req, res, next) => {
    const connect = await pool.connect();
    const { id } = req.params;
    try {
        const { name, address, latitude, longitude, check_in, check_out } = req.body;
        let fileExName = null;
        if (req.files) {
            const { images } = req.files;
            var filename = getRandFileName();
            var extension = await path.extname(images.name);
            fileExName = basePath + filename + extension;

            uploadFile(images, fileExName);
        }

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

        req.flash('success', 'Accommodation updated successfully!');
        return res.redirect('/accommodation');
    } catch (e) {
        req.flash('failure', e.error);
        return res.redirect('/accommodation/edit/' + id);
    } finally {
        await connect.release();
    }
});

module.exports = router;