const routes = require('express').Router();
const { getUserLists, addSpouse, updateSpouseGender, getUserProfile, updateMealPreferences } = require('./user.controller');
const { tokenValidation } = require('../../config/token_validation');

routes.get('/profile', tokenValidation, getUserProfile);
routes.get('/', getUserLists);
routes.post('/update-meal-preferences', tokenValidation, updateMealPreferences);
routes.post('/add-spouse', tokenValidation, addSpouse);
routes.put('/spouse/:spouse_id', tokenValidation, updateSpouseGender);

module.exports = routes;