const routes = require('express').Router();
const { create, list, addParticipantImportToPrograms, addRules, addParticipant, myProgram, checkinProgram, checkinUpnextProgram, detail } = require('./programs.controller');
const { tokenValidation } = require('../../config/token_validation');

routes.get('/list', tokenValidation, list);
// Old admin endpoints (create, add-rules, add-participant, add-participant-import)
// were callable with any participant token. Admin work goes through /programs-dash.
routes.get('/detail/:id', tokenValidation, detail);
routes.get('/my-program', tokenValidation, myProgram);
routes.get('/check-in/:qr_result', tokenValidation, checkinProgram);
routes.get('/check-in-upnext/:qr_result', tokenValidation, checkinUpnextProgram);

module.exports = routes;