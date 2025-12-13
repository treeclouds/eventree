const QRCode = require('qrcode');
const fs = require('fs');
const { getRandFileName } = require('../config/rand_filename');
const { uploadFile } = require('../config/upload_configuration');
const Jimp = require('jimp');

module.exports = {
    generateQr: async (data, id) => {
        var rand = await getRandFileName();
        var path = rand + '.png';
        const options = {
            errorCorrectionLevel: 'H', // High error correction
            type: 'image/png',
            quality: 1, // Image quality (for PNG/JPEG)
            margin: 1, // Margin in the QR code
            width: 800, // QR code width/height in pixels
            color: {
                dark: '#000000', // Dark dots color
                light: '#ffffff', // Light background color
            },
        };
        await QRCode.toFile('./public/' + path, data, options, (err) => {
            if (err) {
                console.error('Error generating custom QR Code', err);
                return;
            }
            console.log('Custom QR Code saved to ' + path);
        });


        return {
            key: 'programQR/' + path,
            name: path,
        };
    },

    // New function to generate QR code with text
    generateQrWithText: async (accessPass, programId, title='') => {
        try {
            const rand = await getRandFileName();
            const fileName = `qr_${programId}_${rand}.png`;
            const qrPath = `./public/${fileName}`;

            // Generate QR code first
            const qrOptions = {
                errorCorrectionLevel: 'H',
                type: 'png',
                quality: 1,
                margin: 1,
                width: 800,
                color: {
                    dark: '#000000',
                    light: '#ffffff'
                }
            };

            await QRCode.toFile(qrPath, accessPass, qrOptions);

            // Load QR code image with Jimp
            const qrImage = await Jimp.read(qrPath);

            // Create a new canvas with extra space for text
            const canvasWidth = qrImage.bitmap.width;
            const canvasHeight = qrImage.bitmap.height + 60; // 60 pixels for text
            const canvas = new Jimp(canvasWidth, canvasHeight, 0xFFFFFFFF); // White background

            // Paste QR code on top
            canvas.composite(qrImage, 0, 0);

            // Load a font for text
            const font = await Jimp.loadFont(Jimp.FONT_SANS_32_BLACK);

            // Add text at bottom center
            const textWidth = Jimp.measureText(font, title);
            const textX = Math.max(0, (canvasWidth - textWidth) / 2);
            const textY = qrImage.bitmap.height + 15; // 15 pixels from the bottom of QR

            canvas.print(font, textX, textY, title);

            // Save the final image
            await canvas.writeAsync(qrPath);

            return {
                key: 'programQR/' + fileName,
                name: fileName,
            };
        } catch (error) {
            console.error('Error generating QR code with text:', error);
            throw new Error('Failed to generate QR code with text');
        }
    },
};