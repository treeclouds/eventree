// CSRF protection for the session-based dashboard.
//
// The dashboard authenticates with a session cookie, so a page on another site
// could make the admin's browser submit a form to it. The cookie is already
// SameSite=Lax (blocks cross-site POSTs in current browsers); this guard adds a
// server-side check that does not depend on browser defaults: a state-changing
// request must come from a page on this same host.
//
// Browsers always send Origin (or at least Referer) on cross-site POSTs, so a
// request whose Origin/Referer names another host is rejected. A request with
// neither header cannot come from a victim's browser page and is let through
// (scripts, tests, curl).
//
// The JSON API under BASE_URL is not cookie based (Bearer tokens), so it is not
// checked here.

const SAFE_METHODS = new Set(['GET', 'HEAD', 'OPTIONS']);

const hostOf = (value) => {
    try {
        return new URL(value).host.toLowerCase();
    } catch (e) {
        return null;
    }
};

const allowedHosts = (req) => {
    const hosts = new Set();
    const host = req.get('x-forwarded-host') || req.get('host');
    if (host) hosts.add(host.split(',')[0].trim().toLowerCase());
    String(process.env.DASHBOARD_ALLOWED_ORIGINS || '')
        .split(',')
        .map((origin) => hostOf(origin.trim()))
        .filter(Boolean)
        .forEach((h) => hosts.add(h));
    return hosts;
};

const csrfGuard = ({ skipPrefixes = [] } = {}) => (req, res, next) => {
    if (SAFE_METHODS.has(req.method)) return next();
    if (skipPrefixes.some((prefix) => prefix && req.path.startsWith(prefix))) return next();

    const origin = req.get('origin');
    const referer = req.get('referer');
    if (!origin && !referer) return next();

    // "Origin: null" comes from sandboxed frames and file:// pages: never trusted.
    const sourceHost = origin ? hostOf(origin) : hostOf(referer);
    if (sourceHost && allowedHosts(req).has(sourceHost)) return next();

    console.warn(`CSRF guard: blocked ${req.method} ${req.originalUrl} from ${origin || referer}`);
    if (req.accepts(['html', 'json']) === 'json' || req.xhr) {
        return res.status(403).json({ status: false, message: 'Cross-site request blocked' });
    }
    return res.status(403).send('Cross-site request blocked');
};

module.exports = { csrfGuard };
