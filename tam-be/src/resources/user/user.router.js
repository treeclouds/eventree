const routes = require('express').Router();
const { getUserLists } = require('./user.controller');

routes.get('/', getUserLists);

module.exports = routes;