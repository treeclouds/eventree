const routes = require('express').Router();
const { tokenValidation } = require('../../config/token_validation');
const { get } = require('./accommodation.controller');

routes.get('/', tokenValidation, get);
routes.get('/detail/:id')

module.exports = routes;