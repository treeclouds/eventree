const routes = require('express').Router();
const { registerUser, importUser, uploadImportData } = require('./registration.controller');

routes.post('/', registerUser);
routes.post('/upload-import-data', uploadImportData);
routes.post('/import-user', importUser);

module.exports = routes;
