const express = require('express');
const path = require('path');
const bodyParser = require('body-parser');
const dotenv = require('dotenv');
const fileUpload = require('express-fileupload');
var csrf = require('csurf');
var passport = require('passport');
var session = require('express-session');
const pool = require('./src/config/connect');
const PgSession = require('connect-pg-simple')(session);
var cookieParser = require('cookie-parser');


require('dotenv').config();

const app = express();

app.set('views', path.join(__dirname, 'views'));

app.set('view engine', 'ejs');



// Serve static files from the "public" directory
app.use(cookieParser());
app.use(express.static(path.join(__dirname, 'public')));
app.use(express.json());
app.use(bodyParser.json());
app.use(fileUpload());
app.use(bodyParser.urlencoded({ extended: true }));
app.use(express.urlencoded({ extended: true }));

app.use(session({
    store: new PgSession({
        pool: pool,
        tableName: 'session',
    }),
    secret: process.env.SECRET_KEY,
    resave: false,
    saveUninitialized: false,
    cookie: {
        secure: process.env.NODE_ENV === 'production',
        httpOnly: true,
        sameSite: process.env.NODE_ENV === 'production' ? 'None' : 'Lax'
    },
}));
app.use(passport.initialize());
app.use(passport.session());
const csrfProtection = csrf({ cookie: false });
app.use(passport.authenticate('session'));
app.use(csrfProtection);
app.use(function (req, res, next) {
    var msgs = req.session.messages || [];
    res.locals.messages = msgs;

    res.locals.hasMessages = !!msgs.length;
    req.session.messages = [];
    next();
});

app.use(function (req, res, next) {
    res.locals.csrfToken = req.csrfToken();

    next();
});
// app.use(passport.authenticate('session'));


var indexRouter = require('./src/router/index');
var registrationRouter = require('./src/resources/registration/registration.router');
var userRouter = require('./src/resources/user/user.router');
var authenticationRouter = require('./src/resources/authentication/authenticaton.router');
var programsRouter = require('./src/resources/programs/programs.router');
var authenticationDashboardRouter = require('./src/router/authentication');

app.use((req, res, next) => {
    console.log('Environment:', process.env.NODE_ENV);
    console.log('Session Cookie:', req.session.cookie);
    console.log('CSRF Token from Request:', req.body._csrf || req.headers['x-csrf-token']);
    console.log('Generated CSRF Token:', req.csrfToken());
    next();
});

// DASHBOARD ROUTER
app.use('/', indexRouter);
app.use('/authentication', authenticationDashboardRouter);

// API ROUTER
app.use(process.env.BASE_URL + '/registration', registrationRouter);
app.use(process.env.BASE_URL + '/user', userRouter);
app.use(process.env.BASE_URL + '/authentication', authenticationRouter);
app.use(process.env.BASE_URL + '/programs', programsRouter);


// Start the server
app.listen(process.env.PORT, () => {
    console.log(process.env.PORT);
});


// const express = require('express');
// const session = require('express-session');
// const csrf = require('csurf');
// const app = express();

// app.use(session({
//     secret: process.env.SECRET_KEY,
//     resave: false,
//     saveUninitialized: false,
//     store: new MemoryStore(),
//     cookie: {
//         secure: process.env.NODE_ENV === 'production',
//         sameSite: 'strict',
//     },
// }));

// const csrfProtection = csrf({ cookie: false });
// app.use(csrfProtection);

// app.get('/', (req, res) => {
//     res.send(`CSRF Token: ${req.csrfToken()}`);
// });

// app.listen(process.env.PORT, () => console.log('Server running on port 3000'));