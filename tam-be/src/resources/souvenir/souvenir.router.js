const routes = require('express').Router();
const { tokenValidation } = require('../../config/token_validation');
const { claim_souvenir } = require('./souvenir.controller');

routes.post('/claim', tokenValidation, claim_souvenir);

module.exports = routes;