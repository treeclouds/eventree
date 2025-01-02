const routes = require('express').Router();
const { getAvailable, getList } = require('./survey.controller');
const { tokenValidation } = require('../../config/token_validation');

routes.get('/available', tokenValidation, getAvailable);
routes.get('/list', tokenValidation, getList);

module.exports = routes;