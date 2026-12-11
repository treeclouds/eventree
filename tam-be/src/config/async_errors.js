// Express 4 does not catch rejected promises from async handlers; on Node 15+
// an unhandled rejection kills the whole process. This patches every route
// and middleware layer so a rejection is passed to next(err) instead, which
// the error handler in server.js turns into a 500 response.
const Layer = require('express/lib/router/layer');

const originalHandle = Layer.prototype.handle_request;

Layer.prototype.handle_request = function handleRequest(req, res, next) {
    const fn = this.handle;
    if (fn.length > 3) {
        return originalHandle.call(this, req, res, next);
    }
    try {
        const result = fn(req, res, next);
        if (result && typeof result.catch === 'function') {
            result.catch(next);
        }
    } catch (err) {
        next(err);
    }
};

const errorHandler = (err, req, res, next) => {
    console.error(`[${req.method} ${req.originalUrl}]`, err);
    if (res.headersSent) {
        return next(err);
    }
    const status = err.status || err.statusCode || 500;
    const wantsJson = req.xhr || (req.headers.accept || '').includes('json')
        || req.originalUrl.startsWith(process.env.BASE_URL || '/api/v1');
    if (wantsJson) {
        return res.status(status).json({ status: false, message: status === 500 ? 'Server failure!' : err.message });
    }
    return res.status(status).send(status === 500 ? 'Server failure' : err.message);
};

module.exports = { errorHandler };
