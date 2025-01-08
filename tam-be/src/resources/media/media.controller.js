const { getFile } = require('../../config/get_file');
const { Readable } = require('stream');

module.exports = {
    getImage: async (req, res) => {
        const { key } = req.query;
        if (!key || typeof key !== 'string' || !key.match(/^[a-zA-Z0-9\-_\/\.]+$/)) {
            return res.status(400).send('Invalid image key format');
        }

        try {
            const image = await getFile(key);

            if (!image || !image.body) {
                return res.status(404).send('Image not found');
            }

            // Set response headers
            res.setHeader('Content-Type', image.content || 'application/octet-stream');
            res.setHeader('Cache-Control', 'public, max-age=3600'); // Cache for 1 year

            if (!(image.body instanceof Readable)) {
                return res.status(500).send('Invalid image data');
            }

            // Handle streaming errors
            image.body.on('error', (error) => {
                console.error('Stream error:', error);
                if (!res.headersSent) {
                    return res.status(500).send('Error streaming image');
                }
            });

            // Clean up on finish
            res.on('finish', () => {
                image.body.destroy();
            });

            // Stream the image
            image.body.pipe(res);

        } catch (error) {
            console.error('Error in getImage:', error);

            // Handle specific error cases
            if (error.$metadata?.httpStatusCode === 403) {
                return res.status(403).send('Access denied');
            }
            console.log(error);
            if (error.$metadata?.httpStatusCode === 404) {
                return res.status(404).send('Image not found');
            }

            return res.status(500).send('Error loading image');
        }
    },
};

