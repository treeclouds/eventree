const routes = require('express').Router();
const { registerUser, importUser } = require('./registration.controller');

routes.post('/', registerUser);
routes.post('/import-user', importUser);

module.exports = routes;
