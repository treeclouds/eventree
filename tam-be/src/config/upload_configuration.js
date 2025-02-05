const { S3Client, PutObjectCommand } = require('@aws-sdk/client-s3');
const { Upload } = require('@aws-sdk/lib-storage');
const s3 = require('../config/s3_config');


module.exports = {
    uploadFile: (file, name, progressCallback) => {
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
    }
}