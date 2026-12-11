const routes = require('express').Router();
const { login, checkUsername, loginAdmin, updateLogin } = require('./authentication.controller');
const { apiLoginLimiter } = require('../../config/login_limiter');

routes.post('/login', apiLoginLimiter('username'), login);
routes.post('/check-email-phone', checkUsername);
routes.post('/login-dashboard', apiLoginLimiter('email'), loginAdmin);
routes.get('/update-login/:token', updateLogin);

module.exports = routes;