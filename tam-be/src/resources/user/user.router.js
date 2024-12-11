const routes = require('express').Router();
const { getUserLists, addSpouse, updateSpouseGender, getUserProfile } = require('./user.controller');
const { tokenValidation } = require('../../config/token_validation');

routes.get('/profile', tokenValidation, getUserProfile);
routes.get('/', getUserLists);
routes.post('/add-spouse', tokenValidation, addSpouse);
routes.put('/spouse/:spouse_id', tokenValidation, updateSpouseGender);

module.exports = routes;