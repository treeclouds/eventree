const { S3Client } = require('@aws-sdk/client-s3');
const https = require('https');

const httpsAgent = new https.Agent({
    rejectUnauthorized: false,
});

const s3 = new S3Client({
    endpoint: process.env.S3_ENDPOINT,
    credentials: {
        accessKeyId: process.env.S3_ACCESS_KEY_ID,
        secretAccessKey: process.env.S3_SECRET_ACCESS_KEY,
    },
    region: process.env.S3_REGION,
    sslEnabled: true,
    requestHandler: new (require('@aws-sdk/node-http-handler').NodeHttpHandler)({
        httpsAgent,
    }),
});

module.exports = s3