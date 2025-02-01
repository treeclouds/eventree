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
        let imageUpload = [];

        // Start transaction
        await connect.query('BEGIN');

        const insert = await connect.query(`
            INSERT INTO tbl_news_gallery (title_id, title_en, description_id, description_en, program_id) 
            VALUES($1, $2, $3, $4, $5)   
            RETURNING id
        `, [title_id, title_en, description_id, description_en, program_id]);

        const galleryId = insert.rows[0].id;
        if (req.files) {
            const { images } = req.files;
            imageUpload = images;
        }

        // Normalize images to array
        const upload = Array.isArray(imageUpload) ? imageUpload : [imageUpload];
        const totalFiles = upload.length;
        let completedFiles = 0;

        // Process files sequentially to avoid overwhelming S3
        for (const file of upload) {
            try {
                const randName = getRandFileName();
                const extension = path.extname(file.name);
                const imageName = imagePath + randName + extension;

                // Upload to S3
                await uploadFile(file, imageName);

                // Insert image record
                await connect.query(`
                    INSERT INTO tbl_news_gallery_image(image, ng_id)
                    VALUES($1, $2)    
                `, [imageName, galleryId]);

                completedFiles++;

                // Send progress update
                res.write(JSON.stringify({
                    type: 'progress',
                    progress: Math.round((completedFiles / totalFiles) * 100),
                    file: file.name
                }) + '\n');
            } catch (error) {
                throw new Error(`Failed to upload ${file.name}: ${error.message}`);
            }
        }

        await connect.query('COMMIT');

        // Send completion message
        res.write(JSON.stringify({
            type: 'complete',
            status: true,
            message: "Upload completed successfully!",
            galleryId
        }));
        res.end();

    } catch (error) {
        await connect.query('ROLLBACK');
        console.error(error);
        res.write(JSON.stringify({
            type: 'error',
            status: false,
            message: error.message
        }));
        res.end();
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

router.post('/update/:id', async (req, res, next) => {
    const connect = await pool.connect();
    try {
        const imagePath = 'news_gallery/';
        const { program_id, title_id, title_en, description_en, description_id, deleted_images } = req.body;
        const { id } = req.params;
        let upload = [];
        if (req.files) {
            const { images } = req.files;
            if (images.length > 1) {
                upload = images;
            } else {
                upload = [images];
            }
        }

        await connect.query(`
            UPDATE tbl_news_gallery SET title_id = $1, title_en = $2, description_id = $3, description_en = $4, program_id = $5
            WHERE id = $6   
        `, [title_id, title_en, description_id, description_en, program_id, id]);
        console.log(deleted_images);
        var deleted_parse = JSON.parse(deleted_images);

        for (let i = 0; i < deleted_parse.length; i++) {
            const e = deleted_parse[i];
            console.log(e);
            await connect.query(`
                DELETE FROM tbl_news_gallery_image WHERE id = $1    
            `, [e]);
        }

        for (let i = 0; i < upload.length; i++) {
            const e = upload[i];
            var randName = getRandFileName();
            var extension = path.extname(e.name);
            var imageName = imagePath + randName + extension;
            uploadFile(e, imageName);

            await connect.query(`
                INSERT INTO tbl_news_gallery_image(image, ng_id)
                VALUES($1, $2)    
            `, [imageName, id]);
        }

        return res.status(200).send({
            status: true,
            message: 'Data successfully updated!',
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

module.exports = router;