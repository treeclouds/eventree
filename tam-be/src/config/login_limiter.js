// Brute-force guard for the login endpoints.
//
// Counts failed logins per account (email or phone), not per IP: behind a
// proxy every request shares one IP, and at the event hundreds of participants
// log in from the same venue Wi-Fi. A successful login clears the counter.
//
// In-memory, so the limit is per Node process; good enough to stop password
// guessing against the default import password.

const MAX_FAILURES = parseInt(process.env.LOGIN_MAX_FAILURES, 10) || 10;
const WINDOW_MS = (parseInt(process.env.LOGIN_WINDOW_MINUTES, 10) || 15) * 60 * 1000;

const failures = new Map(); // key -> { count, resetAt }

const sweep = setInterval(() => {
    const now = Date.now();
    for (const [key, entry] of failures) {
        if (entry.resetAt <= now) failures.delete(key);
    }
}, 60 * 1000);
sweep.unref();

const keyFor = (value) => String(value || '').trim().toLowerCase();

const isBlocked = (key) => {
    const entry = failures.get(key);
    if (!entry) return false;
    if (entry.resetAt <= Date.now()) {
        failures.delete(key);
        return false;
    }
    return entry.count >= MAX_FAILURES;
};

const recordFailure = (key) => { // also used to pre-count attempts
    const now = Date.now();
    const entry = failures.get(key);
    if (!entry || entry.resetAt <= now) {
        failures.set(key, { count: 1, resetAt: now + WINDOW_MS });
    } else {
        entry.count += 1;
    }
};

const minutesLeft = (key) => {
    const entry = failures.get(key);
    return entry ? Math.max(1, Math.ceil((entry.resetAt - Date.now()) / 60000)) : 0;
};

/**
 * @param {object} opts
 * @param {string} opts.scope      counter namespace
 * @param {string} opts.field      body field holding the email/phone
 * @param {(res) => boolean} opts.succeeded  decides from the finished response
 * @param {(req, res, minutes) => void} opts.onBlocked  responds when locked out
 * @param {(req, res) => void} opts.onMissing  responds when the username is empty
 */
const loginLimiter = ({ scope, field, succeeded, onBlocked, onMissing }) => (req, res, next) => {
    const account = keyFor(req.body && req.body[field]);
    // An empty username would match users whose email or phone is '' and
    // would bypass the counter, so it is rejected outright.
    if (!account) return onMissing(req, res);
    // Separate counters per endpoint, so failed dashboard attempts by a
    // participant never lock them out of the app.
    const key = `${scope}:${account}`;

    if (isBlocked(key)) {
        return onBlocked(req, res, minutesLeft(key));
    }

    // Count the attempt up front: recording it only when the response
    // finishes lets the next request slip in before the counter moves.
    recordFailure(key);
    res.on('finish', () => {
        if (succeeded(res)) {
            failures.delete(key);
        } else if (res.statusCode >= 500) {
            // Our own failure, not a wrong password.
            const entry = failures.get(key);
            if (entry) entry.count = Math.max(0, entry.count - 1);
        }
    });
    next();
};

const blockedMessage = (minutes) =>
    `Too many failed login attempts. Try again in ${minutes} minute${minutes === 1 ? '' : 's'}.`;

// JSON API (/api/v1/authentication/login, /login-dashboard)
const apiLoginLimiter = (field) => loginLimiter({
    scope: `api-${field}`,
    field,
    succeeded: (res) => res.statusCode === 200,
    onBlocked: (req, res, minutes) => res.status(429).send({
        status: false,
        message: blockedMessage(minutes),
    }),
    onMissing: (req, res) => res.status(400).send({
        status: false,
        message: 'Email or phone is required',
    }),
});

// Dashboard form (/authentication/login): success redirects away from /login.
const dashboardLoginLimiter = loginLimiter({
    scope: 'dashboard',
    field: 'email_adm',
    succeeded: (res) => res.statusCode >= 300 && res.statusCode < 400
        && !String(res.getHeader('Location') || '').endsWith('/login'),
    onBlocked: (req, res, minutes) => {
        if (req.flash) req.flash('failure', blockedMessage(minutes));
        return res.redirect('/login');
    },
    onMissing: (req, res) => {
        if (req.flash) req.flash('failure', 'Invalid email or password');
        return res.redirect('/login');
    },
});

module.exports = {
    apiLoginLimiter,
    dashboardLoginLimiter,
    _reset: () => failures.clear(),
    MAX_FAILURES,
};
