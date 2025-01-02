const routes = require('express').Router();
const { tokenValidation } = require('../../config/token_validation');
const { get, detail } = require('./news_gallery.controller');

routes.get('/', tokenValidation, get);
routes.get('/detail/:id', tokenValidation, detail);

module.exports = routes;