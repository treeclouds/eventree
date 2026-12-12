// Sends the app's four transactional emails through the provider chosen in
// .env: MAIL_PROVIDER=brevo or MAIL_PROVIDER=mailgun (default).
//
// Each email is a template stored at the provider, filled with the same
// variables whichever provider sends it:
//   participant_new      fullname, token
//   spouse_new           fullname, main_fullname, token
//   spouse_without_mail  main_name, fullname (the spouse), token, whatsapp_url
//   reminder_program     fullname, token, program_name
// `token` is the full magic-login URL. The HTML for the Brevo versions is in
// views/email/brevo/. With Brevo, an email whose BREVO_TEMPLATE_* is empty is
// sent as that HTML file, filled in here, so no template is needed in Brevo.
//
// Sending is fire-and-forget, as before: the helpers return at once and a
// failure is only logged, so a bulk invite is never held up by the provider.

const fs = require('fs');
const path = require('path');

const TEMPLATES = ['participant_new', 'spouse_new', 'spouse_without_mail', 'reminder_program'];

// participant_new -> BREVO_TEMPLATE_PARTICIPANT_NEW
const brevoTemplateEnv = (template) => `BREVO_TEMPLATE_${template.toUpperCase()}`;

const getProvider = () => (process.env.MAIL_PROVIDER || 'mailgun').trim().toLowerCase();

const getSender = () => ({
    name: process.env.MAIL_FROM_NAME || 'No Reply',
    email: process.env.MAIL_FROM_EMAIL || 'tdc2026@mg.toyotadealerconvention.com',
});

const toList = (to) => (Array.isArray(to) ? to : [to]).filter(Boolean);

const BREVO_HTML_DIR = path.join(__dirname, '../../views/email/brevo');
const htmlCache = new Map();

const escapeHtml = (value) => String(value ?? '')
    .replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;')
    .replace(/"/g, '&quot;').replace(/'/g, '&#39;');

// Fills `{{ params.name }}` in views/email/brevo/<template>.html, escaping the
// values so a name cannot inject HTML. Unknown variables become empty.
const renderBrevoHtml = (template, variables) => {
    if (!htmlCache.has(template)) {
        htmlCache.set(template, fs.readFileSync(path.join(BREVO_HTML_DIR, `${template}.html`), 'utf8'));
    }
    return htmlCache.get(template).replace(/\{\{\s*params\.(\w+)\s*\}\}/g, (_, name) => escapeHtml(variables[name]));
};

const sendWithBrevo = async ({ to, subject, template, variables }) => {
    const apiKey = process.env.BREVO_API_KEY;
    if (!apiKey) throw new Error('BREVO_API_KEY is not set');

    // A template id in .env sends the template stored in Brevo; otherwise the
    // app sends its own copy of the HTML.
    const rawId = (process.env[brevoTemplateEnv(template)] || '').trim();
    let content;
    if (rawId) {
        const templateId = Number(rawId);
        if (!Number.isInteger(templateId) || templateId <= 0) {
            throw new Error(`${brevoTemplateEnv(template)} must be a Brevo template id, got "${rawId}"`);
        }
        content = { templateId, params: variables };
    } else {
        content = { htmlContent: renderBrevoHtml(template, variables) };
    }

    const response = await fetch(process.env.BREVO_API_URL || 'https://api.brevo.com/v3/smtp/email', {
        method: 'POST',
        headers: { 'api-key': apiKey, 'content-type': 'application/json', accept: 'application/json' },
        body: JSON.stringify({
            sender: getSender(),
            to: to.map((email) => ({ email })),
            subject,
            ...content,
        }),
    });
    const body = await response.text();
    if (!response.ok) throw new Error(`Brevo responded ${response.status}: ${body.slice(0, 300)}`);
    return body ? JSON.parse(body) : {};
};

const sendWithMailgun = async ({ to, subject, template, variables }) => {
    const key = process.env.MAIL_TOKEN;
    if (!key) throw new Error('MAIL_TOKEN is not set');
    const Mailgun = require('mailgun.js');
    const formData = require('form-data');
    const mg = new Mailgun(formData).client({
        username: 'api',
        key,
        url: process.env.MAILGUN_API_URL || 'https://api.mailgun.net',
    });
    const sender = getSender();
    return mg.messages.create(process.env.MAILGUN_DOMAIN || 'mg.toyotadealerconvention.com', {
        from: `${sender.name} <${sender.email}>`,
        to,
        subject,
        template,
        // Keep the magic link exactly as sent: no per-email tracking redirect.
        'o:tracking-clicks': 'no',
        'h:X-Mailgun-Variables': JSON.stringify(variables),
    });
};

const PROVIDERS = { brevo: sendWithBrevo, mailgun: sendWithMailgun };

// Sends one email and resolves to { ok, provider, result | error }. Never rejects.
const deliver = async (message) => {
    const provider = getProvider();
    const to = toList(message.to);
    try {
        const send = PROVIDERS[provider];
        if (!send) throw new Error(`MAIL_PROVIDER "${provider}" is not supported (use brevo or mailgun)`);
        if (!TEMPLATES.includes(message.template)) throw new Error(`unknown template "${message.template}"`);
        if (to.length === 0) throw new Error('no recipient');
        const result = await send({ ...message, to });
        console.log(`[mail] ${provider} sent ${message.template} to ${to.join(', ')}`);
        return { ok: true, provider, result };
    } catch (error) {
        // fetch() hides network errors (DNS, TLS, refused) behind "fetch failed": show the cause.
        const cause = error.cause ? ` (${[error.cause.code, error.cause.message].filter(Boolean).join(': ')})` : '';
        console.error(`[mail] ${provider} failed ${message.template} to ${to.join(', ') || '-'}: ${error.message}${cause}`);
        return { ok: false, provider, error };
    }
};

// wa.me link that opens WhatsApp with the spouse's login link ready to send.
const whatsappShareUrl = (spouseName, link) => {
    const greeting = spouseName ? `Halo ${spouseName}, ini` : 'Ini';
    const text = `${greeting} tautan login Toyota Dealer Convention 2026 untuk Anda: ${link}`;
    return `https://wa.me/?text=${encodeURIComponent(text)}`;
};

const dispatch = (message) => {
    deliver(message);
};

module.exports = {
    sendMail: async (to, subject, name, token) =>
        dispatch({ to, subject, template: 'participant_new', variables: { fullname: name, token } }),

    sendSpouseMail: async (to, subject, name, main_name, token) =>
        dispatch({ to, subject, template: 'spouse_new', variables: { fullname: name, main_fullname: main_name, token } }),

    // Sent to the main participant when their spouse has no email.
    sendSpouseWithoutMail: async (to, subject, main_name, token, spouse_name = '') =>
        dispatch({
            to,
            subject,
            template: 'spouse_without_mail',
            variables: { main_name, fullname: spouse_name, token, whatsapp_url: whatsappShareUrl(spouse_name, token) },
        }),

    sendProgramReminderMail: async (to, subject, name, token, program_name) =>
        dispatch({ to, subject, template: 'reminder_program', variables: { fullname: name, token, program_name } }),

    deliver,
    whatsappShareUrl,
    renderBrevoHtml,
    TEMPLATES,
    brevoTemplateEnv,
};
