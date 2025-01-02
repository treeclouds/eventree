const routes = require('express').Router();
const { getAvailable, getList, getDetail, submitAnswer } = require('./survey.controller');
const { tokenValidation } = require('../../config/token_validation');

routes.get('/available', tokenValidation, getAvailable);
routes.get('/list', tokenValidation, getList);
routes.get('/detail/:id', tokenValidation, getDetail);
routes.post('/answer/:id', tokenValidation, submitAnswer);

module.exports = routes;