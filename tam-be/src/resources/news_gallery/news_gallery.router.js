const routes = require('express').Router();
const { tokenValidation } = require('../../config/token_validation');
const { get } = require('./news_gallery.controller');

routes.get('/', tokenValidation, get);

module.exports = routes;