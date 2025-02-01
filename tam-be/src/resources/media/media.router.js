const routes = require('express').Router();
const { getImage } = require('./media.controller')

routes.get('/', getImage);

module.exports = routes;