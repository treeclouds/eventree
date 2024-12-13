const express = require('express');
const path = require('path');
const bodyParser = require('body-parser');
const dotenv = require('dotenv');
const fileUpload = require('express-fileupload');

dotenv.config({ path: "./.env" });

const app = express();

// Set the views directory (default is './views')
app.set('views', path.join(__dirname, 'views'));

// Set the view engine to EJS
app.set('view engine', 'ejs');

// Serve static files from the "public" directory
app.use(express.static(path.join(__dirname, 'public')));
app.use(express.json());
app.use(bodyParser.json());
app.use(fileUpload());
app.use(bodyParser.urlencoded({ extended: true }));

var indexRouter = require('./src/router/index');
var registrationRouter = require('./src/resources/registration/registration.router');
var userRouter = require('./src/resources/user/user.router');
var authenticationRouter = require('./src/resources/authentication/authenticaton.router');
var programsRouter = require('./src/resources/programs/programs.router');

app.use('/', indexRouter);
app.use(process.env.BASE_URL + '/registration', registrationRouter);
app.use(process.env.BASE_URL + '/user', userRouter);
app.use(process.env.BASE_URL + '/authentication', authenticationRouter);
app.use(process.env.BASE_URL + '/programs', programsRouter);

// Start the server
app.listen(process.env.PORT, () => {
    console.log(process.env.PORT);
});
