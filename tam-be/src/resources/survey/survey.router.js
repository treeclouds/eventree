const routes = require('express').Router();
const { getAvailable, getList, getDetail, submitAnswer, getSurveyProgress } = require('./survey.controller');
const { tokenValidation } = require('../../config/token_validation');

routes.get('/available', tokenValidation, getAvailable);
routes.get('/list', tokenValidation, getList);
routes.get('/detail/:id', tokenValidation, getDetail);
routes.post('/answer/:id', tokenValidation, submitAnswer);
routes.get('/progress', tokenValidation, getSurveyProgress);

module.exports = routes;