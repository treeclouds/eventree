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

            // Check if category already exists for this gallery
            const existingCategory = await connect.query(`
                SELECT id FROM tbl_news_gallery_category
                WHERE ng_id = $1 AND name = $2
            `, [galleryId, category]);

            let categoryId;
            if (existingCategory.rows.length > 0) {
                // Use existing category
                categoryId = existingCategory.rows[0].id;
            } else {
                // Create new category
                const categoryInsert = await connect.query(`
                    INSERT INTO tbl_news_gallery_category (ng_id, name)
                    VALUES ($1, $2)
                    RETURNING id
                `, [galleryId, category]);
                categoryId = categoryInsert.rows[0].id;
            }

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


router.post('/update/:id', async (req, res) => {
    // Set SSE headers
    res.setHeader('Content-Type', 'text/event-stream');
    res.setHeader('Cache-Control', 'no-cache');
    res.setHeader("Connection", "keep-alive");

    const connect = await pool.connect();
    try {
        const imagePath = 'news_gallery/';
        const { program_id, title_id, title_en, description_en, description_id } = req.body;
        let categories = req.body.categories;
        let category_id = req.body.category_id;
        let removed_existing = req.body.removed_existing;
        const { id } = req.params;

        // Normalize arrays
        if (!Array.isArray(categories)) {
            categories = [categories];
            category_id = [category_id];
        }
        if (!Array.isArray(removed_existing)) {
            removed_existing = [removed_existing];
        }

        await connect.query('BEGIN');

        // Send start event
        res.write(`data: ${JSON.stringify({ type: 'start', galleryId: id })}\n\n`);

        // Calculate total steps
        let totalFiles = 0;
        let completedSteps = 0;
        const fileCounts = {};

        // Count total files across all categories
        for (let categoryIndex = 0; categoryIndex < categories.length; categoryIndex++) {
            let imageFiles = req.files?.[`images${categoryIndex}`] || [];
            if (!Array.isArray(imageFiles)) {
                imageFiles = [imageFiles];
            }
            fileCounts[categoryIndex] = imageFiles.length;
            totalFiles += imageFiles.length;
        }

        // Calculate total steps (removals + main update + categories + files)
        let totalSteps = (removed_existing?.length || 0) + 1 + categories.length + totalFiles;

        // Handle removals
        if (removed_existing) {
            for (const e of removed_existing) {
                await connect.query(`
                    DELETE FROM tbl_news_gallery_category WHERE id = $1
                `, [e]);

                await connect.query(`
                    DELETE FROM tbl_news_gallery_image WHERE category_id = $1    
                `, [e]);

                completedSteps++;
                res.write(`data: ${JSON.stringify({
                    type: 'progress',
                    stage: 'removal',
                    itemId: e,
                    progress: Math.round((completedSteps / totalSteps) * 100)
                })}\n\n`);
            }
        }

        // Update main gallery entry
        await connect.query(`
            UPDATE tbl_news_gallery SET title_id = $1, title_en = $2, description_id = $3, description_en = $4, program_id = $5
            WHERE id = $6   
        `, [title_id, title_en, description_id, description_en, program_id, id]);

        completedSteps++;
        res.write(`data: ${JSON.stringify({
            type: 'progress',
            stage: 'main-update',
            progress: Math.round((completedSteps / totalSteps) * 100)
        })}\n\n`);

        // Process categories and images
        for (let categoryIndex = 0; categoryIndex < categories.length; categoryIndex++) {
            const category = categories[categoryIndex];
            const cId = category_id[categoryIndex];

            let categoryId = null;

            // Handle category update/insert
            if (cId && cId !== "undefined" && !cId.includes('null')) {
                await connect.query(`
                    UPDATE tbl_news_gallery_category SET name = $1 WHERE id = $2
                `, [category, cId]);
                categoryId = cId;
            } else {
                // Check if category already exists for this gallery
                const existingCategory = await connect.query(`
                    SELECT id FROM tbl_news_gallery_category
                    WHERE ng_id = $1 AND name = $2
                `, [id, category]);

                if (existingCategory.rows.length > 0) {
                    // Use existing category
                    categoryId = existingCategory.rows[0].id;
                } else {
                    // Create new category
                    const insert = await connect.query(`
                        INSERT INTO tbl_news_gallery_category(ng_id, name)
                        VALUES($1, $2)
                        RETURNING id
                    `, [id, category]);
                    categoryId = insert.rows[0].id;
                }
            }

            completedSteps++;
            res.write(`data: ${JSON.stringify({
                type: 'progress',
                stage: 'category-update',
                category,
                categoryIndex,
                progress: Math.round((completedSteps / totalSteps) * 100)
            })}\n\n`);

            // Handle file uploads
            if (req.files && req.files[`images${categoryIndex}`]) {
                let imageFiles = req.files[`images${categoryIndex}`];
                if (!Array.isArray(imageFiles)) {
                    imageFiles = [imageFiles];
                }

                for (let fileIndex = 0; fileIndex < imageFiles.length; fileIndex++) {
                    const file = imageFiles[fileIndex];

                    if (file) {
                        const randName = getRandFileName();
                        const extension = path.extname(file.name);
                        const imageName = imagePath + randName + extension;

                        // Upload with progress callback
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
                        `, [imageName, id, categoryId, category]);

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
            }
        }

        await connect.query('COMMIT');
        res.write(`data: ${JSON.stringify({ type: 'complete', galleryId: id })}\n\n`);
        res.end();

    } catch (error) {
        await connect.query('ROLLBACK');
        console.error(error);
        res.write(`data: ${JSON.stringify({ type: 'error', message: error.message })}\n\n`);
        res.end();
    } finally {
        await connect.release();
    }
});

router.post('/update/:id', async (req, res, next) => {
    const connect = await pool.connect();

    // Set up event handlers for the response
    res.on('error', (error) => {
        console.error('Response stream error:', error);
        res.end();
    });

    req.on('error', (error) => {
        console.error('Request stream error:', error);
        res.status(500).json({
            status: false,
            message: "Request stream error occurred",
            error: error.message
        });
    });

    try {
        const imagePath = 'news_gallery/';
        const { program_id, title_id, title_en, description_en, description_id } = req.body;

        // Input validation
        if (!program_id || !title_id || !title_en || !description_en || !description_id) {
            throw new Error('Missing required fields');
        }

        let categories = req.body.categories;
        let category_id = req.body.category_id;
        let removed_existing = req.body.removed_existing;
        const { id } = req.params;

        // Array normalization with error handling
        try {
            categories = Array.isArray(categories) ? categories : [categories].filter(Boolean);
            category_id = Array.isArray(category_id) ? category_id : [category_id].filter(Boolean);
            removed_existing = Array.isArray(removed_existing) ? removed_existing : [removed_existing].filter(Boolean);
        } catch (err) {
            throw new Error('Invalid array data provided');
        }

        // Handle removal of existing items with transaction
        if (removed_existing?.length) {
            await connect.query('BEGIN');
            try {
                for (const e of removed_existing) {
                    await connect.query(
                        'DELETE FROM tbl_news_gallery_category WHERE id = $1',
                        [e]
                    );
                    await connect.query(
                        'DELETE FROM tbl_news_gallery_image WHERE category_id = $1',
                        [e]
                    );
                }
                await connect.query('COMMIT');
            } catch (err) {
                await connect.query('ROLLBACK');
                throw new Error(`Failed to remove existing items: ${err.message}`);
            }
        }

        // Update main gallery entry
        await connect.query(`
            UPDATE tbl_news_gallery 
            SET title_id = $1, title_en = $2, description_id = $3, description_en = $4, program_id = $5
            WHERE id = $6
        `, [title_id, title_en, description_id, description_en, program_id, id]);

        // Process categories and images
        for (let i = 0; i < categories.length; i++) {
            const category = categories[i];
            const categoryId = category_id[i];

            let finalCategoryId;

            // Handle category update/insert with error checking
            try {
                if (categoryId && categoryId !== "undefined" && !categoryId.includes('null')) {
                    await connect.query(
                        'UPDATE tbl_news_gallery_category SET name = $1 WHERE id = $2',
                        [category, categoryId]
                    );
                    finalCategoryId = categoryId;
                } else {
                    const result = await connect.query(
                        'INSERT INTO tbl_news_gallery_category(ng_id, name) VALUES($1, $2) RETURNING id',
                        [id, category]
                    );
                    finalCategoryId = result.rows[0].id;
                }
            } catch (err) {
                throw new Error(`Failed to process category ${category}: ${err.message}`);
            }

            // Handle file uploads with progress tracking
            if (req.files && req.files[`images${i}`]) {
                let imageFiles = Array.isArray(req.files[`images${i}`])
                    ? req.files[`images${i}`]
                    : [req.files[`images${i}`]];

                const totalFiles = imageFiles.length;
                let completedFiles = 0;

                for (const file of imageFiles) {
                    try {
                        if (!file) continue;

                        const randName = getRandFileName();
                        const extension = path.extname(file.name);
                        const imageName = imagePath + randName + extension;

                        await uploadFile(file, imageName);

                        await connect.query(`
                            INSERT INTO tbl_news_gallery_image(image, ng_id, category_id, category)
                            VALUES($1, $2, $3, $4)
                        `, [imageName, id, finalCategoryId, category]);

                        completedFiles++;

                        // Send progress update
                        res.write(JSON.stringify({
                            type: 'progress',
                            progress: Math.round((completedFiles / totalFiles) * 100),
                            file: file.name,
                            category: category
                        }) + '\n');
                    } catch (err) {
                        throw new Error(`Failed to process file ${file.name}: ${err.message}`);
                    }
                }
            }
        }

        // Send completion response
        res.write(JSON.stringify({
            type: 'complete',
            status: true,
            message: "Upload completed successfully!",
            galleryId: id
        }));
        res.end();

    } catch (error) {
        console.error('Operation failed:', error);

        // Send error response
        const errorResponse = {
            status: false,
            message: error.message || "Server failure!",
            error: process.env.NODE_ENV === 'development' ? error.stack : undefined
        };

        // Check if headers have already been sent
        if (!res.headersSent) {
            res.status(500).json(errorResponse);
        } else {
            res.write(JSON.stringify({
                type: 'error',
                ...errorResponse
            }));
            res.end();
        }
    } finally {
        if (connect) {
            await connect.release();
        }
    }
});
router.get('/progress', (req, res) => {
    res.setHeader('Content-Type', 'text/event-stream');
    res.setHeader('Cache-Control', 'no-cache');
    res.setHeader('Connection', 'keep-open');
});

module.exports = router;