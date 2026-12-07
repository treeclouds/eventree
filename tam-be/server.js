const express = require('express');
require('./src/config/async_errors');
const { errorHandler } = require('./src/config/async_errors');
const { requireDashboardAccess } = require('./src/config/dashboard_middleware');
const path = require('path');
const bodyParser = require('body-parser');
const dotenv = require('dotenv');
const fileUpload = require('express-fileupload');
var passport = require('passport');
var session = require('express-session');
const pool = require('./src/config/connect');
const PgSession = require('connect-pg-simple')(session);
var cookieParser = require('cookie-parser');
const flash = require('connect-flash');
var cors = require('cors')
var morgan = require('morgan')



const app = express();

app.use(morgan('hit : '));

app.set('views', path.join(__dirname, 'views'));

app.set('view engine', 'ejs');

dotenv.config();
// { path: './.env' }
// Serve static files from the "public" directory
app.use(cors())
app.use(cookieParser());
app.use(express.static(path.join(__dirname, 'public')));
app.use(express.json());
app.use(bodyParser.json());
app.use(fileUpload());
app.use(bodyParser.urlencoded({ extended: false }));
app.use(express.urlencoded({ extended: false }));

app.use(session({
    store: new PgSession({
        pool: pool,
        tableName: 'session',
    }),
    // Separate from the JWT secret (see src/config/jwt.js).
    secret: process.env.SESSION_SECRET || process.env.SECRET_KEY,
    resave: false,
    saveUninitialized: false,
    cookie: {
        secure: false,
        httpOnly: true,
        sameSite: 'lax',
    },
}));
// Reject cross-site form posts to the cookie-based dashboard (JSON API excluded).
const { csrfGuard } = require('./src/config/csrf_guard');
app.use(csrfGuard({ skipPrefixes: [process.env.BASE_URL] }));
app.use(passport.initialize());
app.use(passport.session());
app.use(flash());

app.use(function (req, res, next) {
    var msgs = req.session.messages || [];
    res.locals.messages = msgs;
    res.locals.currentRoute = req.path;

    res.locals.hasMessages = !!msgs.length;
    req.session.messages = [];
    next();
});


// app.use(passport.authenticate('session'));


var indexRouter = require('./src/router/index');
// var registrationRouter = require('./src/resources/registration/registration.router');
var userRouter = require('./src/resources/user/user.router');
var authenticationRouter = require('./src/resources/authentication/authenticaton.router');
var programsRouter = require('./src/resources/programs/programs.router');
var authenticationDashboardRouter = require('./src/router/authentication');
var programDashboardRouter = require('./src/router/programs');
var surveyDashboardRouter = require('./src/router/survey');
var faqDashboardRouter = require('./src/router/faq');
var faqRouter = require('./src/resources/faq/faq.router');
var newsGallery = require('./src/router/news_gallery');
var userDashRouter = require('./src/router/user');
var mediaRouter = require('./src/resources/media/media.router');
var accommodationDashRouter = require('./src/router/accommodation');
var accommodaitonRouter = require('./src/resources/accommodation/accommodation.router');
var newsGalleryResourceReouter = require('./src/resources/news_gallery/news_gallery.router');
var surveyRouter = require('./src/resources/survey/survey.router');
var souvenirRouter = require('./src/resources/souvenir/souvenir.router');
var souvenirDashRouter = require('./src/router/souvenir');
var rolesRouter = require('./src/router/roles');

// DASHBOARD ROUTER
app.use('/', indexRouter);
app.use('/programs-dash', requireDashboardAccess(['create-programs', 'edit-programs', 'delete-programs', 'manage-program-participants', 'generate-qr-codes']), programDashboardRouter);
app.use('/survey-dash', requireDashboardAccess(['create-surveys', 'edit-surveys', 'delete-surveys']), surveyDashboardRouter);
app.use('/authentication', authenticationDashboardRouter);
app.use('/faq-dash', requireDashboardAccess(['edit-settings', 'create-programs', 'create-news-gallery']), faqDashboardRouter);
app.use('/news_gallery', requireDashboardAccess(['create-news-gallery', 'edit-news-gallery', 'delete-news-gallery']), newsGallery);
app.use('/user-dash', requireDashboardAccess(['view-users', 'create-users', 'edit-users', 'delete-users', 'manage-user-roles']), userDashRouter);
app.use('/accommodation-dash', requireDashboardAccess(['create-accommodation', 'edit-accommodation', 'delete-accommodation']), accommodationDashRouter);
app.use('/souvenir-dash', requireDashboardAccess(['create-souvenir', 'edit-souvenir', 'delete-souvenir']), souvenirDashRouter);
app.use('/roles', rolesRouter);

// MEDIA ROUTER
app.use('/media', mediaRouter);

// API ROUTER
// /registration is not used by the frontend and allowed anyone to create
// an account with any category (e.g. SUPERADMIN). Kept unmounted.
// app.use(process.env.BASE_URL + '/registration', registrationRouter);
app.use(process.env.BASE_URL + '/user', userRouter);
app.use(process.env.BASE_URL + '/authentication', authenticationRouter);
app.use(process.env.BASE_URL + '/programs', programsRouter);
app.use(process.env.BASE_URL + '/faq', faqRouter);
app.use(process.env.BASE_URL + '/accommodation', accommodaitonRouter);
app.use(process.env.BASE_URL + '/news_gallery', newsGalleryResourceReouter);
app.use(process.env.BASE_URL + '/survey', surveyRouter);
app.use(process.env.BASE_URL + '/souvenir', souvenirRouter);

app.use(errorHandler);

// Last resort: log instead of letting Node 15+ kill the process on a stray
// rejected promise (e.g. a background upload or email).
process.on('unhandledRejection', (reason) => {
    console.error('Unhandled promise rejection:', reason);
});

// Start the server
require('./src/config/secret_check').warnOnWeakSecrets();
app.listen(process.env.PORT, () => {
    console.log('port: ' + process.env.PORT);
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