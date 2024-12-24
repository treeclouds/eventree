var express = require('express');
var router = express.Router();
const pool = require('../config/connect');
const { uploadFile } = require('../config/upload_configuration');
const { getRandFileName } = require('../config/rand_filename');
const path = require('path');


router.post('/create', async (req, res, next) => {
    const connect = await pool.connect();
    try {
        const imagePath = 'news_gallery/';
        const { title_id, title_en, description_id, description_en, program_id } = req.body;
        let upload = [];
        const { images } = req.files;

        const insert = await connect.query(`
            INSERT INTO tbl_news_gallery (title_id, title_en, description_id, description_en,program_id) 
            VALUES($1, $2, $3, $4, $5)   
            RETURNING id
        `, [title_id, title_en, description_id, description_en, program_id]);

        if (images.length > 1) {
            upload = images;
        } else {
            upload = [images];
        }

        upload.forEach(async (e) => {
            var randName = getRandFileName();
            var extension = path.extname(e.name);
            var imageName = imagePath + randName + extension;
            uploadFile(e, imageName);

            await connect.query(`
                INSERT INTO tbl_news_gallery_image(image, ng_id)
                VALUES($1, $2)    
            `, [imageName, insert.rows[0].id]);
            console.log(e);
        });

        return res.status(200).send({
            status: true,
            message: "Data successfully created!"
        });
    } catch (e) {
        console.log(e);
        return res.status(500).send({
            status: false,
            message: "Server failure!",
        });
    } finally {
        await connect.release();
    }
});

router.post('/delete/:id', async (req, res, next) => {
    const connect = await pool.connect();
    try {
        const { id } = req.params;

        await connect.query(`
            DELETE FROM tbl_news_gallery WHERE id = $1    
        `, [id]);

        await connect.query(`
            DELETE FROM tbl_news_gallery_image WHERE ng_id = $1    
        `, [id]);

        req.flash('success');
        return res.redirect('/news_gallery');
    } catch (e) {
        req.flash('failure', e.error);
        return res.redirect('/news_gallery');
    } finally {
        await connect.release();
    }
});

module.exports = router;