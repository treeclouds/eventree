const { getFile } = require('../../config/get_file');
const { Readable } = require('stream');
module.exports = {
    getImage: async (req, res, next) => {
        const { key } = req.query;

        try {
            if (key) {
                var image = await getFile(key);
                res.setHeader('Content-Type', image.content || 'application/octet-stream');

                if (image.body instanceof Readable) {
                    image.body.pipe(res);
                } else {
                    return res.status(500).send('Error loading images');
                }
            } else {
                return res.status(500).send('Error loading images');
            }
        } catch (e) {
            return res.status(500).send('Error loading images');
        }
    },
};