const { S3Client, GetObjectCommand } = require('@aws-sdk/client-s3');
const fs = require('fs');
const { get } = require('http');

const s3 = require('../config/s3_config');

module.exports = {
    getFile: async (fileKey) => {
        try {
            const command = new GetObjectCommand({ Bucket: process.env.S3_BUCKET_NAME, Key: fileKey });
            const { Body, ContentType } = await s3.send(command);

            return {
                body: Body,
                content: ContentType,
                filename: fileKey,
            };
        } catch (error) {
            console.error('Error fetching file:', error.message);
        }
    }
}
