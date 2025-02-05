var express = require('express');
var router = express.Router();
const pool = require('../config/connect');
const { uploadFile } = require('../config/upload_configuration');
const { getRandFileName } = require('../config/rand_filename');
const path = require('path');

router.post('/create', async (req, res) => {
    res.setHeader('Content-Type', 'text/event-stream');
    res.setHeader('Cache-Control', 'no-cache');
    res.setHeader("Connection", "keep-alive");

    const connect = await pool.connect();
    try {
        const imagePath = 'news_gallery/';
        const { title_id, title_en, description_id, description_en, program_id } = req.body;
        let categories = req.body.categories;

        if (!Array.isArray(categories)) {
            categories = [categories];
        }

        await connect.query('BEGIN');

        const insert = await connect.query(`
            INSERT INTO tbl_news_gallery (title_id, title_en, description_id, description_en, program_id) 
            VALUES($1, $2, $3, $4, $5)   
            RETURNING id
        `, [title_id, title_en, description_id, description_en, program_id]);

        const galleryId = insert.rows[0].id;
        res.write(`data: ${JSON.stringify({ type: 'start', galleryId })}\n\n`);

        let totalFiles = 0;
        let completedSteps = 0;

        const fileCounts = {};

        for (let categoryIndex = 0; categoryIndex < categories.length; categoryIndex++) {
            console.log('images' + categoryIndex);
            let imageFiles = req.files['images' + categoryIndex];
            console.log()
            if (!Array.isArray(imageFiles)) {
                imageFiles = [imageFiles];
            }
            fileCounts[categoryIndex] = imageFiles.length;
            totalFiles += imageFiles.length;
        }

        let totalSteps = categories.length + totalFiles;

        for (let categoryIndex = 0; categoryIndex < categories.length; categoryIndex++) {
            const category = categories[categoryIndex];
            let imageFiles = req.files['images' + categoryIndex];

            const categoryInsert = await connect.query(`
                INSERT INTO tbl_news_gallery_category (ng_id, name)
                VALUES ($1, $2)    
                RETURNING id
            `, [galleryId, category]);

            const categoryId = categoryInsert.rows[0].id;

            completedSteps++;
            res.write(`data: ${JSON.stringify({
                type: 'progress',
                stage: 'category-insert',
                category,
                categoryIndex,
                progress: Math.round((completedSteps / totalSteps) * 100)
            })}\n\n`);

            if (!Array.isArray(imageFiles)) {
                imageFiles = [imageFiles];
            }

            for (let fileIndex = 0; fileIndex < imageFiles.length; fileIndex++) {
                const file = imageFiles[fileIndex];
                const randName = getRandFileName();
                console.log(file);
                const extension = path.extname(file.name);
                const imageName = `${imagePath}${randName}${extension}`;

                const progressCallback = (percentage) => {
                    res.write(`data: ${JSON.stringify({
                        type: 'upload-progress',
                        category,
                        categoryIndex,
                        fileIndex,
                        fileName: file.name,
                        progress: percentage
                    })}\n\n`);
                };

                await uploadFile(file, imageName, progressCallback);

                await connect.query(`
                    INSERT INTO tbl_news_gallery_image(image, ng_id, category_id, category)
                    VALUES($1, $2, $3, $4)    
                `, [imageName, galleryId, categoryId, category]);

                completedSteps++;
                res.write(`data: ${JSON.stringify({
                    type: 'progress',
                    stage: 'file-upload',
                    category,
                    categoryIndex,
                    fileIndex,
                    fileName: file.name,
                    progress: Math.round((completedSteps / totalSteps) * 100)
                })}\n\n`);
            }
        }

        await connect.query('COMMIT');
        res.write(`data: ${JSON.stringify({ type: 'complete', galleryId })}\n\n`);
        res.end();

    } catch (error) {
        await connect.query('ROLLBACK');
        console.error(error);
        res.write(`data: ${JSON.stringify({ type: 'error', message: error.message })}\n\n`);
        res.end();
    } finally {
        connect.release();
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
        const { program_id, title_id, title_en, description_en, description_id, } = req.body;
        let categories = req.body.categories;
        let category_id = req.body.category_id;
        let removed_existing = req.body.removed_existing;
        const { id } = req.params;
        let upload = [];
        console.log(removed_existing);

        if (!Array.isArray(categories)) {
            categories = [categories];
            category_id = [category_id];
        }
        if (!Array.isArray(removed_existing)) {
            removed_existing = [removed_existing];
        }

        console.log(categories);
        console.log(category_id);
        console.log(removed_existing);

        if (removed_existing) {
            for (let i = 0; i < removed_existing.length; i++) {
                const e = removed_existing[i];
                await connect.query(`
                DELETE FROM tbl_news_gallery_category WHERE id = $1
            `, [e]);

                await connect.query(`
                DELETE FROM tbl_news_gallery_image WHERE category_id = $1    
            `, [e]);
            }
        }

        await connect.query(`
            UPDATE tbl_news_gallery SET title_id = $1, title_en = $2, description_id = $3, description_en = $4, program_id = $5
            WHERE id = $6   
        `, [title_id, title_en, description_id, description_en, program_id, id]);

        for (let i = 0; i < categories.length; i++) {
            const c = categories[i];
            const cId = category_id[i];

            let categoryId = null;
            console.log(cId);
            if (cId && cId !== "undefined" && !cId.includes('null')) {
                await connect.query(`
                    UPDATE tbl_news_gallery_category SET name = $1 WHERE id = $2    
                `, [c, cId]);
                categoryId = cId;
            } else {
                const insert = await connect.query(`
                    INSERT INTO tbl_news_gallery_category(ng_id, name)
                    VALUES($1, $2)    
                    RETURNING id
                `, [id, c]);
                categoryId = insert.rows[0].id;
            }
            let completedFiles = 0;

            if (req.files) {
                let imageFiles = req.files[`images${i}`];
                let totalFiles = 0;
                if (!Array.isArray(imageFiles)) {
                    imageFiles = [imageFiles];
                    totalFiles = imageFiles.length;
                }
                totalFiles = imageFiles.length;
                if (categoryId) {
                    await connect.query(`
                        DELETE FROM tbl_news_gallery_image WHERE category_id = $1    
                    `, [categoryId]);
                }
                for (const file of imageFiles) {
                    try {
                        if (file) {
                            const randName = getRandFileName();
                            const extension = path.extname(file.name);
                            const imageName = imagePath + randName + extension;

                            await uploadFile(file, imageName);

                            await connect.query(`
                        INSERT INTO tbl_news_gallery_image(image, ng_id, category_id, category)
                        VALUES($1, $2, $3, $4)    
                    `, [imageName, id, categoryId, c]);

                            completedFiles++;

                            res.write(JSON.stringify({
                                type: 'progress',
                                progress: Math.round((completedFiles / totalFiles) * 100),
                                file: file.name
                            }) + '\n');
                        }
                    } catch (e) {
                        throw new Error(`Failed to upload ${file.name}: ${e.message}`);
                    }
                }
            }
        }
        // console.log(deleted_images);
        // var deleted_parse = JSON.parse(deleted_images);


        // for (let i = 0; i < deleted_parse.length; i++) {
        //     const e = deleted_parse[i];
        //     console.log(e);
        //     await connect.query(`
        //         DELETE FROM tbl_news_gallery_image WHERE id = $1    
        //     `, [e]);
        // }

        // for (let i = 0; i < upload.length; i++) {
        //     const e = upload[i];
        //     var randName = getRandFileName();
        //     var extension = path.extname(e.name);
        //     var imageName = imagePath + randName + extension;
        //     uploadFile(e, imageName);

        //     await connect.query(`
        //         INSERT INTO tbl_news_gallery_image(image, ng_id)
        //         VALUES($1, $2)    
        //     `, [imageName, id]);
        // }
        res.write(JSON.stringify({
            type: 'complete',
            status: true,
            message: "Upload completed successfully!",
            galleryId: id
        }));
        res.end();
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

router.get('/progress', (req, res) => {
    res.setHeader('Content-Type', 'text/event-stream');
    res.setHeader('Cache-Control', 'no-cache');
    res.setHeader('Connection', 'keep-open');
});

module.exports = router;