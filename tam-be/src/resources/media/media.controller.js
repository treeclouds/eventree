const { getFile } = require('../../config/get_file');
const { Readable } = require('stream');
module.exports = {
    getImage: async (req, res, next) => {
        const { key } = req.query;

        if (key) {
            var image = await getFile(key);
            res.setHeader('Content-Type', image.content || 'application/octet-stream');


            if (image.body instanceof Readable) {
                image.body.pipe(res);
            } else {
                res.status(500).send('Error loading images');
            }
        } else {
            res.status(500).send('Error loading images');
        }
    },
};