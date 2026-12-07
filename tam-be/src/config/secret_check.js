// Startup check for the signing secrets. Weak or shared secrets let anyone
// forge session cookies, auth tokens and magic links.
const WEAK_VALUES = new Set(['secret', 'secretkey', 'secret_key', 'changeme', 'password', '12345678', 'eventree']);
const MIN_LENGTH = 32;

const describeSecret = (name, value) => {
    if (!value) return `${name} is not set`;
    if (value.length < MIN_LENGTH) return `${name} is shorter than ${MIN_LENGTH} characters`;
    if (WEAK_VALUES.has(value.toLowerCase())) return `${name} is a well-known placeholder value`;
    return null;
};

const checkSecrets = (env = process.env) => {
    const problems = [];
    const sessionSecret = env.SESSION_SECRET || env.SECRET_KEY;
    const jwtSecret = env.JWT_SECRET || env.SECRET_KEY;

    const sessionProblem = describeSecret(env.SESSION_SECRET ? 'SESSION_SECRET' : 'SECRET_KEY (used as session secret)', sessionSecret);
    if (sessionProblem) problems.push(sessionProblem);
    const jwtProblem = describeSecret(env.JWT_SECRET ? 'JWT_SECRET' : 'SECRET_KEY (used as JWT secret)', jwtSecret);
    if (jwtProblem && jwtProblem !== sessionProblem) problems.push(jwtProblem);
    if (sessionSecret && sessionSecret === jwtSecret) {
        problems.push('session and JWT share one secret; set SESSION_SECRET and JWT_SECRET separately');
    }
    return problems;
};

const warnOnWeakSecrets = () => {
    const problems = checkSecrets();
    if (problems.length === 0) return;
    console.warn('==================== SECURITY WARNING ====================');
    problems.forEach((p) => console.warn(' - ' + p));
    console.warn(' Generate one with: node -e "console.log(require(\'crypto\').randomBytes(48).toString(\'base64\'))"');
    console.warn('==========================================================');
};

module.exports = { checkSecrets, warnOnWeakSecrets };
