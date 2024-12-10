const routes = require('express').Router();
const { registerUser } = require('./registration.controller');

routes.post('/', registerUser);

module.exports = routes;
