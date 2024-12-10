const routes = require('express').Router();
const { login, checkUsername } = require('./authentication.controller');

routes.post('/login', login);
routes.post('/check-username', checkUsername);

module.exports = routes;