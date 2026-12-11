const routes = require('express').Router();
const { getUserLists, addSpouse, updateSpouseGender, getUserProfile, updateMealPreferences, sendSpouseInvitation, validateUserToken, getHomeOthers, updateSpouseConfirmation } = require('./user.controller');
const { tokenValidation } = require('../../config/token_validation');

routes.get('/validate-token', validateUserToken);
routes.get('/profile', tokenValidation, getUserProfile);
// GET / (all users) was public and leaked password hashes; not used by the frontend.
routes.post('/update-meal-preferences', tokenValidation, updateMealPreferences);
routes.post('/add-spouse', tokenValidation, addSpouse);
routes.put('/spouse/:spouse_id', tokenValidation, updateSpouseGender);
routes.post('/invite-spouse', tokenValidation, sendSpouseInvitation);
routes.post('/update-spouse-confirmation', tokenValidation, updateSpouseConfirmation);
routes.get('/home-others', tokenValidation, getHomeOthers);

module.exports = routes;