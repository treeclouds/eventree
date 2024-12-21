const { S3Client, PutObjectCommand } = require('@aws-sdk/client-s3');
const s3 = require('../config/s3_config');


module.exports = {
    uploadFile: async (file, name) => {
        console.log(file.data);
        console.log(file.mimetype);
        const params = {
            Bucket: process.env.S3_BUCKET_NAME,
            Key: name,
            Body: file.data,
            ContentType: file.mimetype,
        };

        try {
            const command = new PutObjectCommand(params);
            const response = await s3.send(command);
            console.log('File uploaded successfully:', response);
            return response;
        } catch (error) {
            console.error('Error uploading file:', error);
            throw error;
        }
    }
}