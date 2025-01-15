const routes = require('express').Router();
const { login, checkUsername, loginAdmin, updateLogin } = require('./authentication.controller');

routes.post('/login', login);
routes.post('/check-email-phone', checkUsername);
routes.post('/login-dashboard', loginAdmin);
routes.get('/update-login/:token', updateLogin);

module.exports = routes;