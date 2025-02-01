const routes = require('express').Router();
const { create, list, addParticipantImportToPrograms, addRules, addParticipant, myProgram, checkinProgram, checkinUpnextProgram, detail } = require('./programs.controller');
const { tokenValidation } = require('../../config/token_validation');

routes.get('/list', tokenValidation, list);
routes.post('/', tokenValidation, create);
routes.get('/detail/:id', tokenValidation, detail);
routes.post('/add-participant-import/:id', tokenValidation, addParticipantImportToPrograms);
routes.post('/add-rules/:id', tokenValidation, addRules);
routes.post('/add-participant/:id', tokenValidation, addParticipant);
routes.get('/my-program', tokenValidation, myProgram);
routes.get('/check-in/:qr_result', tokenValidation, checkinProgram);
routes.get('/check-in-upnext/:qr_result', tokenValidation, checkinUpnextProgram);

module.exports = routes;