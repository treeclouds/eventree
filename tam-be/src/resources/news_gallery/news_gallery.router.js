const routes = require('express').Router();
const { tokenValidation } = require('../../config/token_validation');
const { get, detail, download } = require('./news_gallery.controller');

routes.get('/', tokenValidation, get);
routes.get('/detail/:id', tokenValidation, detail);
routes.get('/download', download);

module.exports = routes;