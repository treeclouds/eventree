var router = require('express').Router();
const pool = require('../config/connect');
const path = require('path');
const { uploadFile } = require('../config/upload_configuration');
const { getRandFileName } = require('../config/rand_filename');

router.post('/create', async (req, res, next) => {
    const connect = await pool.connect();
    try {
        const { title } = req.body;
        let souvenir = 'souvenir/';
        let souvenirImage = null;
        if (req.files) {
            const { image } = req.files;
            if (image) {
                var randName = getRandFileName();
                var extension = path.extname(image.name);
                souvenirImage = souvenir + randName + extension;
                await uploadFile(image, souvenirImage);
            }
        }

        await connect.query(`
            INSERT INTO tbl_souvenir(name, image, total_claim)  
            VALUES($1, $2, $3)  
        `, [title, souvenirImage, 0]);

        req.flash('success', 'SUCCESS');
        return res.redirect('/souvenir');
    } catch (e) {
        console.log(e);
        req.flash('failure', e.error);
        return res.redirect('/souvenir');
    } finally {
        await connect.release();
    }
});

router.post('/update/:id', async (req, res, next) => {
    const { id } = req.params;
    const connect = await pool.connect();
    try {
        const { title } = req.body;
        let souvenir = 'souvenir/';
        let souvenirImage = null;
        await connect.query(`
            UPDATE tbl_souvenir SET name = $1 WHERE id = $2    
        `, [title, id]);

        if (req.files) {
            const { image } = req.files;
            if (image) {
                var randName = getRandFileName();
                var extension = path.extname(image.name);
                souvenirImage = souvenir + randName + extension;
                await uploadFile(image, souvenirImage);
            }
            console.log(souvenirImage);
        }

        if (souvenirImage) {
            await connect.query(`
                UPDATE tbl_souvenir SET image = $1 WHERE id = $2    
            `, [souvenirImage, id]);
        }

        req.flash('success', 'Souvenir updated successfully!');
        return res.redirect('/souvenir');
    } catch (e) {
        req.flash('failure', e.error);
        return res.redirect('/souvenir/edit/' + id);
    } finally {
        await connect.release();
    }
});

router.post('/delete/:id', async (req, res, next) => {
    const connect = await pool.connect();
    try {
        const { id } = req.params;

        await connect.query('BEGIN');
        // Claims first, so a failure never leaves claims pointing at a deleted souvenir.
        await connect.query('DELETE FROM tbl_user_souvenir WHERE souvenir_id = $1', [id]);
        await connect.query('DELETE FROM tbl_souvenir WHERE id = $1', [id]);
        await connect.query('COMMIT');

        req.flash('success', 'Souvenir deleted successfully!');
        res.redirect('/souvenir');
    } catch (e) {
        await connect.query('ROLLBACK').catch(() => {});
        req.flash('failure', e.message);
        res.redirect('/souvenir');
    } finally {
        connect.release();
    }
});

module.exports = router