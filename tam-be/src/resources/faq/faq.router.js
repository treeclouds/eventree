const routes = require('express').Router();
const { get } = require('./faq.controller');

routes.get('/', get);

module.exports = routes;