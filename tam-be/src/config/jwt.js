const jwt = require('jsonwebtoken');

// JWT_SECRET falls back to SECRET_KEY so tokens and magic links already sent
// keep working. Setting a separate JWT_SECRET in prod invalidates every
// token and magic link issued before the change.
const getJwtSecret = () => process.env.JWT_SECRET || process.env.SECRET_KEY;

// Token for API sessions (login). Carries only the user id and expires.
const signAuthToken = (userId) => jwt.sign(
    { id: userId },
    getJwtSecret(),
    { expiresIn: process.env.JWT_EXPIRES_IN || '30d' }
);

// Token embedded in magic-login links sent by email/WhatsApp. It is
// exchanged for an expiring auth token at /authentication/update-login.
const signMagicToken = (userId) => jwt.sign({ id: userId }, getJwtSecret());

const verifyToken = (token) => jwt.verify(token, getJwtSecret());

const SENSITIVE_USER_FIELDS = ['password'];

const sanitizeUser = (user) => {
    if (!user) return user;
    const clean = { ...user };
    SENSITIVE_USER_FIELDS.forEach((field) => delete clean[field]);
    return clean;
};

module.exports = { getJwtSecret, signAuthToken, signMagicToken, verifyToken, sanitizeUser };
