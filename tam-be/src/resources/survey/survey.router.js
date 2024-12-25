const routes = require('express').Router();
const { getAvailable } = require('./survey.controller');
const { tokenValidation } = require('../../config/token_validation');

routes.get('/available', tokenValidation, getAvailable);

module.exports = routes;