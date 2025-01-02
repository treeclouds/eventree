const routes = require('express').Router();
const { tokenValidation } = require('../../config/token_validation');
const { get, detail } = require('./accommodation.controller');

routes.get('/', tokenValidation, get);
routes.get('/detail/:id_accommodation', tokenValidation, detail);

module.exports = routes;