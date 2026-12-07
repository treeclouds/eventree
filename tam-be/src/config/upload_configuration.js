const { DeleteObjectsCommand } = require('@aws-sdk/client-s3');
const { Upload } = require('@aws-sdk/lib-storage');
const s3 = require('../config/s3_config');
const jimp = require('jimp');
const path = require('path');

const uploadFile = (file, name, progressCallback) => {
    return new Promise((resolve, reject) => {
        const totalSize = file.data.length;
        let uploadedBytes = 0;

        const params = {
            Bucket: process.env.S3_BUCKET_NAME,
            Key: name,
            Body: file.data,
            ContentType: file.mimetype,
        };

        const upload = new Upload({
            client: s3,
            params: params
        });

        const uploadOptions = {
            partSize: 10 * 1024 * 1024,
            queueSize: 1
        };

        upload.on('httpUploadProgress', (progress) => {
            uploadedBytes = progress.loaded;
            const percentage = Math.round((uploadedBytes / totalSize) * 100);

            if (progressCallback) {
                progressCallback(percentage);
            }
        });

        upload.done(uploadOptions)
            .then(response => {
                console.log('Upload successful:', response);
                resolve(response);
            })
            .catch(error => {
                console.error('Error uploading file:', error);
                reject(error);
            });
    });
};

// Remove objects from the bucket. Only keys this app writes (news_gallery/...,
// thumbnails/..., souvenir/...) are deleted; full URLs or anything else are
// skipped, so a bad row can never point the delete at another object.
const DELETABLE_PREFIXES = ['news_gallery/', 'thumbnails/', 'souvenir/'];

const deleteFiles = async (keys) => {
    const objects = [...new Set((keys || []).filter((key) => typeof key === 'string'
        && !key.includes('..')
        && DELETABLE_PREFIXES.some((prefix) => key.startsWith(prefix))))]
        .map((Key) => ({ Key }));
    if (objects.length === 0) return 0;

    // DeleteObjects takes at most 1000 keys per call.
    for (let i = 0; i < objects.length; i += 1000) {
        await s3.send(new DeleteObjectsCommand({
            Bucket: process.env.S3_BUCKET_NAME,
            Delete: { Objects: objects.slice(i, i + 1000), Quiet: true },
        }));
    }
    return objects.length;
};

// Storage cleanup must never fail the request that triggered it.
const deleteFilesQuietly = (keys) => deleteFiles(keys).catch((error) => {
    console.error('Failed to delete files from storage:', error.message);
});

// Generate thumbnail from image buffer
const generateThumbnail = async (imageBuffer, originalName) => {
    try {
        const image = await jimp.read(imageBuffer);

        // Get image orientation
        const orientation = image.getWidth() > image.getHeight() ? 'landscape' : 'portrait';

        // Calculate dimensions maintaining aspect ratio
        let width, height;
        if (orientation === 'landscape') {
            width = 300;
            height = jimp.AUTO;
        } else {
            width = jimp.AUTO;
            height = 300;
        }

        // Resize and crop to center
        await image
            .resize(width, height)
            .cover(300, 300) // Ensure exact 300x300 dimensions
            .quality(80); // Compress to 80% quality

        // Generate thumbnail name
        const ext = path.extname(originalName);
        const nameWithoutExt = path.basename(originalName, ext);
        const thumbnailName = `thumbnails/${nameWithoutExt}_thumb.jpg`;

        // Get thumbnail buffer
        const thumbnailBuffer = await image.getBufferAsync(jimp.MIME_JPEG);

        return {
            buffer: thumbnailBuffer,
            name: thumbnailName
        };
    } catch (error) {
        console.error('Error generating thumbnail:', error);
        throw error;
    }
};

module.exports = {
    uploadFile,
    deleteFiles,
    deleteFilesQuietly,
    generateThumbnail,
    // Upload both original and thumbnail
    uploadWithThumbnail: async (file, name, progressCallback) => {
        try {
            // Enhanced progress callback with filename
            const enhancedProgressCallback = (percentage) => {
                if (progressCallback) {
                    progressCallback(percentage, file.name);
                }
            };

            // Upload original image
            const originalUpload = uploadFile(file, name, enhancedProgressCallback);

            // Generate thumbnail
            const thumbnail = await generateThumbnail(file.data, name);

            // Upload thumbnail
            const thumbnailUpload = uploadFile(
                {
                    data: thumbnail.buffer,
                    mimetype: 'image/jpeg',
                    name: thumbnail.name
                },
                thumbnail.name,
                null // No progress callback for thumbnail
            );

            // Wait for both uploads
            const [originalResult, thumbnailResult] = await Promise.all([
                originalUpload,
                thumbnailUpload
            ]);

            return {
                original: originalResult,
                thumbnail: thumbnail.name
            };
        } catch (error) {
            console.error('Error uploading with thumbnail:', error);
            throw error;
        }
    }
}