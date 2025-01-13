const routes = require('express').Router();
const { login, checkUsername, loginAdmin } = require('./authentication.controller');

routes.post('/login', login);
routes.post('/check-email-phone', checkUsername);
routes.post('/login-dashboard', loginAdmin);

module.exports = routes;