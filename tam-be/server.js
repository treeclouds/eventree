// const express = require('express');
// const path = require('path');
// const bodyParser = require('body-parser');
// const dotenv = require('dotenv');
// const fileUpload = require('express-fileupload');
// var csrf = require('csurf');
// var passport = require('passport');
// var session = require('express-session');
// const MemoryStore = require('memorystore')(session);
// var cookieParser = require('cookie-parser');


// dotenv.config({ path: "./.env" });

// const app = express();

// app.set('views', path.join(__dirname, 'views'));

// app.set('view engine', 'ejs');



// // Serve static files from the "public" directory
// app.use(cookieParser());
// app.use(express.static(path.join(__dirname, 'public')));
// app.use(express.json());
// app.use(bodyParser.json());
// app.use(fileUpload());
// app.use(bodyParser.urlencoded({ extended: true }));
// app.use(express.urlencoded({ extended: true }));



// app.use(session({
//     store: new MemoryStore({
//         checkPeriod: 86400000
//     }),
//     secret: process.env.SECRET_KEY,
//     resave: false,
//     saveUninitialized: false,
//     cookie: {
//         secure: process.env.NODE_ENV === 'production',
//     },
// }));
// const csrfProtection = csrf({ cookie: true });
// app.use(passport.initialize());
// app.use(passport.session());

// app.use(function (req, res, next) {
//     var msgs = req.session.messages || [];
//     res.locals.messages = msgs;

//     res.locals.hasMessages = !!msgs.length;
//     req.session.messages = [];
//     next();
// });
// // app.use(passport.authenticate('session'));


// var indexRouter = require('./src/router/index');
// var registrationRouter = require('./src/resources/registration/registration.router');
// var userRouter = require('./src/resources/user/user.router');
// var authenticationRouter = require('./src/resources/authentication/authenticaton.router');
// var programsRouter = require('./src/resources/programs/programs.router');
// var authenticationDashboardRouter = require('./src/router/authentication');

// // DASHBOARD ROUTER
// app.use('/', csrfProtection, indexRouter);
// app.use('/authentication', csrfProtection, authenticationDashboardRouter);

// // API ROUTER
// app.use(process.env.BASE_URL + '/registration', registrationRouter);
// app.use(process.env.BASE_URL + '/user', userRouter);
// app.use(process.env.BASE_URL + '/authentication', authenticationRouter);
// app.use(process.env.BASE_URL + '/programs', programsRouter);


// // Start the server
// app.listen(process.env.PORT, () => {
//     console.log(process.env.PORT);
// });

const express = require('express');
const path = require('path');
const bodyParser = require('body-parser');
const dotenv = require('dotenv');
const fileUpload = require('express-fileupload');
const csrf = require('csurf');
const passport = require('passport');
const session = require('express-session');
const MemoryStore = require('memorystore')(session);
const cookieParser = require('cookie-parser');

dotenv.config({ path: "./.env" });

const app = express();

app.set('views', path.join(__dirname, 'views'));
app.set('view engine', 'ejs');

app.use(cookieParser());
app.use(express.static(path.join(__dirname, 'public')));
app.use(express.json());
app.use(bodyParser.json());
app.use(fileUpload());
app.use(bodyParser.urlencoded({ extended: true }));
app.use(express.urlencoded({ extended: true }));

app.use(session({
    store: new MemoryStore({
        checkPeriod: 86400000
    }),
    secret: process.env.SECRET_KEY,
    resave: false,
    saveUninitialized: false,
    cookie: {
        secure: process.env.NODE_ENV === 'production',
        sameSite: 'strict'
    },
}));

const csrfProtection = csrf({ cookie: true });

app.use(passport.initialize());
app.use(passport.session());

app.use((req, res, next) => {
    res.locals.csrfToken = req.csrfToken(); // Make CSRF token available in all views
    next();
});

// Example error handling
app.use((err, req, res, next) => {
    if (err.code === 'EBADCSRFTOKEN') {
        console.error('CSRF Token Error:', err);
        return res.status(403).send('Invalid CSRF token');
    }
    next(err);
});

// Routers
var indexRouter = require('./src/router/index');
var authenticationDashboardRouter = require('./src/router/authentication');

// DASHBOARD ROUTER
app.use('/', csrfProtection, indexRouter);
app.use('/authentication', csrfProtection, authenticationDashboardRouter);

// API ROUTER
var registrationRouter = require('./src/resources/registration/registration.router');
var userRouter = require('./src/resources/user/user.router');
var authenticationRouter = require('./src/resources/authentication/authenticaton.router');
var programsRouter = require('./src/resources/programs/programs.router');

app.use(process.env.BASE_URL + '/registration', registrationRouter);
app.use(process.env.BASE_URL + '/user', userRouter);
app.use(process.env.BASE_URL + '/authentication', authenticationRouter);
app.use(process.env.BASE_URL + '/programs', programsRouter);

// Start the server
app.listen(process.env.PORT, () => {
    console.log('Server running on port', process.env.PORT);
});
