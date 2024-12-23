const QRCode = require('qrcode');
const fs = require('fs');
const { uploadFile } = require('../config/upload_configuration');

module.exports = {
    generateQr: async (data, id) => {
        var path = 'qr.png';
        const options = {
            errorCorrectionLevel: 'H', // High error correction
            type: 'image/png',
            quality: 1, // Image quality (for PNG/JPEG)
            margin: 1, // Margin in the QR code
            color: {
                dark: '#000000', // Dark dots color
                light: '#ffffff', // Light background color
            },
        };
        QRCode.toFile(path, data, options, (err) => {
            if (err) {
                console.error('Error generating custom QR Code', err);
                return;
            }
            console.log('Custom QR Code saved to ' + path);
        });

        const fileBuffer = fs.readFileSync(path);
        var file = {
            data: fileBuffer,
            mimetype: 'image/png',
        };
        console.log(id + '.png');
        uploadFile(file, 'programQR/' + id + '.png');
        fs.unlinkSync(path);
        return 'programQR/' + id + '.png';
    },
};