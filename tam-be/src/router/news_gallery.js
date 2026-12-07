var express = require('express');
var router = express.Router();
const pool = require('../config/connect');
const { uploadWithThumbnail, deleteFilesQuietly } = require('../config/upload_configuration');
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

                const progressCallback = (percentage, fileName = file.name) => {
                    res.write(`data: ${JSON.stringify({
                        type: 'upload-progress',
                        category,
                        categoryIndex,
                        fileIndex,
                        fileName: fileName,
                        progress: percentage
                    })}\n\n`);
                };

                // Upload both original and thumbnail
                const uploadResult = await uploadWithThumbnail(file, imageName, progressCallback);
                const thumbnailPath = uploadResult.thumbnail;

                await connect.query(`
                    INSERT INTO tbl_news_gallery_image(image, thumbnail, ng_id, category_id, category)
                    VALUES($1, $2, $3, $4, $5)
                `, [imageName, thumbnailPath, galleryId, categoryId, category]);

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

// Update route with image deletion and replacement support
router.post('/update/:id', async (req, res, next) => {
    const connect = await pool.connect();
    // All DB changes of one update run in a single transaction: if an upload or
    // query fails half-way, deleted images and categories come back.
    let inTransaction = false;
    // Storage keys: removed from S3 only after COMMIT (staleKeys), or, when the
    // update fails, the files uploaded during it (uploadedKeys).
    const staleKeys = [];
    const uploadedKeys = [];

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

        await connect.query('BEGIN');
        inTransaction = true;

        // Handle deletion of specific images
        console.log('req.body.deleted_images:', req.body.deleted_images);
        console.log('typeof req.body.deleted_images:', typeof req.body.deleted_images);

        // Collect all image IDs to delete
        let imagesToDelete = [];

        // Check for deleted_images from the form data
        if (req.body.deleted_images) {
            let deletedImagesList;

            // Try to parse as JSON if it's a string
            if (typeof req.body.deleted_images === 'string') {
                try {
                    deletedImagesList = JSON.parse(req.body.deleted_images);
                    console.log('Successfully parsed deleted_images JSON');
                } catch (e) {
                    console.error('Failed to parse deleted_images JSON:', e);
                    deletedImagesList = [req.body.deleted_images];
                }
            } else {
                // Handle as array or single value
                deletedImagesList = Array.isArray(req.body.deleted_images)
                    ? req.body.deleted_images
                    : [req.body.deleted_images];
            }

            imagesToDelete.push(...deletedImagesList);
        }

        // Also check for individual delete_image_* fields in the request body
        Object.keys(req.body).forEach(key => {
            if (key.startsWith('delete_image_')) {
                const imageId = req.body[key];
                if (imageId && !imagesToDelete.includes(imageId.toString())) {
                    imagesToDelete.push(imageId.toString());
                }
            }
        });

        console.log('Final images to delete:', imagesToDelete);

        // Process deletions
        for (const imageId of imagesToDelete) {
            if (imageId) {
                console.log('Deleting image with ID:', imageId);

                try {
                    // First, get the image info before deletion
                    const imageInfo = await connect.query(
                        'SELECT image, thumbnail FROM tbl_news_gallery_image WHERE id = $1',
                        [imageId]
                    );

                    console.log('Found image to delete:', imageInfo.rows.length);

                    // Delete the specific image from database
                    const deleteResult = await connect.query(
                        'DELETE FROM tbl_news_gallery_image WHERE id = $1 AND ng_id = $2',
                        [imageId, id]
                    );
                    if (deleteResult.rowCount > 0 && imageInfo.rows.length > 0) {
                        staleKeys.push(imageInfo.rows[0].image, imageInfo.rows[0].thumbnail);
                    }

                    console.log(`Delete result: ${deleteResult.rowCount} rows deleted`);

                    if (imageInfo.rows.length > 0) {
                        console.log(`Deleted image paths:`, {
                            image: imageInfo.rows[0].image,
                            thumbnail: imageInfo.rows[0].thumbnail
                        });
                    }
                } catch (error) {
                    // A failed statement aborts the transaction: stop here and roll back.
                    throw new Error(`Failed to delete image ${imageId}: ${error.message}`);
                }
            }
        }

        // Handle removal of existing categories (inside the update transaction)
        if (removed_existing?.length) {
            try {
                for (const e of removed_existing) {
                    const removed = await connect.query(
                        'DELETE FROM tbl_news_gallery_image WHERE category_id = $1 AND ng_id = $2 RETURNING image, thumbnail',
                        [e, id]
                    );
                    removed.rows.forEach((row) => staleKeys.push(row.image, row.thumbnail));
                    await connect.query(
                        'DELETE FROM tbl_news_gallery_category WHERE id = $1',
                        [e]
                    );
                }
            } catch (err) {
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

                        // Upload with thumbnail
                        const uploadResult = await uploadWithThumbnail(file, imageName);
                        uploadedKeys.push(imageName, uploadResult.thumbnail);

                        await connect.query(`
                            INSERT INTO tbl_news_gallery_image(image, thumbnail, ng_id, category_id, category)
                            VALUES($1, $2, $3, $4, $5)
                        `, [imageName, uploadResult.thumbnail, id, finalCategoryId, category]);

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

            // Handle image replacements
            for (let j = 0; true; j++) {
                const replaceFileKey = `replace_image_${i}_${j}`;
                const imageIdKey = `image_id_${i}_${j}`;

                console.log(`Checking for replacement: ${replaceFileKey}, ${imageIdKey}`);
                console.log(`Files available:`, req.files ? Object.keys(req.files) : 'No files');
                console.log(`Body keys with image_id:`, Object.keys(req.body).filter(key => key.startsWith('image_id_')));

                // Check if we have both the replacement file and the image ID
                if (req.files && req.files[replaceFileKey] && req.body[imageIdKey]) {
                    const replaceFile = req.files[replaceFileKey];
                    const imageId = req.body[imageIdKey];

                    console.log(`Processing replacement for imageId=${imageId}, file=${replaceFile.name}`);

                    try {
                        // Get the original image info
                        const originalImageQuery = await connect.query(
                            'SELECT image, thumbnail FROM tbl_news_gallery_image WHERE id = $1',
                            [imageId]
                        );

                        if (originalImageQuery.rows.length > 0) {
                            const originalPath = originalImageQuery.rows[0].image;
                            const extension = path.extname(replaceFile.name);
                            const randName = getRandFileName();
                            const imageName = imagePath + randName + extension;

                            console.log(`Replacing image: old=${originalPath}, new=${imageName}`);

                            // Upload new image with thumbnail
                            const uploadResult = await uploadWithThumbnail(replaceFile, imageName);
                            uploadedKeys.push(imageName, uploadResult.thumbnail);
                            staleKeys.push(originalPath, originalImageQuery.rows[0].thumbnail);

                            // Update database with new image paths
                            const updateResult = await connect.query(
                                'UPDATE tbl_news_gallery_image SET image = $1, thumbnail = $2 WHERE id = $3',
                                [imageName, uploadResult.thumbnail, imageId]
                            );

                            console.log(`Update result: ${updateResult.rowCount} rows updated`);
                            console.log(`New thumbnail path: ${uploadResult.thumbnail}`);
                        } else {
                            console.error(`No image found with ID: ${imageId}`);
                        }
                    } catch (err) {
                        throw new Error(`Failed to replace image ${replaceFile.name}: ${err.message}`);
                    }
                } else {
                    // If we don't have either the image ID or we've reached the end of the list
                    if (!req.body[imageIdKey]) {
                        // No image ID means we've reached the end
                        break;
                    }
                    // If we have an image ID but no file and there are no files at all,
                    // and this is likely the last item, break to prevent infinite loop
                    if (!req.files && j > 10) {
                        // Safety break to prevent infinite loops
                        break;
                    }
                }
            }
        }

        await connect.query('COMMIT');
        inTransaction = false;

        // The rows are gone for good now: remove their files from storage.
        await deleteFilesQuietly(staleKeys);

        // Send final success response
        res.write(JSON.stringify({
            type: 'complete',
            status: true,
            message: "Update completed successfully!",
            galleryId: id
        }));
        res.end();

    } catch (error) {
        console.error('Operation failed:', error);
        if (inTransaction) {
            try {
                await connect.query('ROLLBACK');
            } catch (rollbackError) {
                console.error('Rollback failed:', rollbackError);
            }
        }
        // Nothing points at the files uploaded during the failed update.
        await deleteFilesQuietly(uploadedKeys);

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

module.exports = router;