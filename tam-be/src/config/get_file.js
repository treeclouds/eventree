// get_file.js
const { S3Client, GetObjectCommand } = require('@aws-sdk/client-s3');
const s3 = require('../config/s3_config');

const wait = (ms) => new Promise(resolve => setTimeout(resolve, ms));

module.exports = {
    getFile: async (fileKey, maxRetries = 3) => {
        for (let attempt = 1; attempt <= maxRetries; attempt++) {
            try {
                const command = new GetObjectCommand({ 
                    Bucket: process.env.S3_BUCKET_NAME, 
                    Key: fileKey 
                });
                
                const response = await s3.send(command);
                
                if (!response.Body || !response.ContentType) {
                    throw new Error('Invalid response from S3');
                }

                return {
                    body: response.Body,
                    content: response.ContentType,
                    filename: fileKey,
                };
            } catch (error) {
                console.error(`Attempt ${attempt} failed for ${fileKey}:`, error.message);
                
                if (attempt === maxRetries) {
                    throw error;
                }
                
                await wait(Math.pow(2, attempt) * 100);
            }
        }
    }
};

