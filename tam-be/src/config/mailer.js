// Sends the app's four transactional emails through the provider chosen in
// .env: MAIL_PROVIDER=brevo or MAIL_PROVIDER=mailgun (default).
//
// Each email is a template stored at the provider, filled with the same
// variables whichever provider sends it:
//   participant_new      fullname, token
//   spouse_new           fullname, main_fullname, token
//   spouse_without_mail  main_name, token
//   reminder_program     fullname, token, program_name
// `token` is the full magic-login URL. The HTML for the Brevo versions is in
// views/email/brevo/.
//
// Sending is fire-and-forget, as before: the helpers return at once and a
// failure is only logged, so a bulk invite is never held up by the provider.

const TEMPLATES = ['participant_new', 'spouse_new', 'spouse_without_mail', 'reminder_program'];

// participant_new -> BREVO_TEMPLATE_PARTICIPANT_NEW
const brevoTemplateEnv = (template) => `BREVO_TEMPLATE_${template.toUpperCase()}`;

const getProvider = () => (process.env.MAIL_PROVIDER || 'mailgun').trim().toLowerCase();

const getSender = () => ({
    name: process.env.MAIL_FROM_NAME || 'No Reply',
    email: process.env.MAIL_FROM_EMAIL || 'tdc2026@mg.toyotadealerconvention.com',
});

const toList = (to) => (Array.isArray(to) ? to : [to]).filter(Boolean);

const sendWithBrevo = async ({ to, subject, template, variables }) => {
    const apiKey = process.env.BREVO_API_KEY;
    if (!apiKey) throw new Error('BREVO_API_KEY is not set');
    const templateId = Number(process.env[brevoTemplateEnv(template)]);
    if (!Number.isInteger(templateId) || templateId <= 0) {
        throw new Error(`${brevoTemplateEnv(template)} is not set to a Brevo template id`);
    }

    const response = await fetch(process.env.BREVO_API_URL || 'https://api.brevo.com/v3/smtp/email', {
        method: 'POST',
        headers: { 'api-key': apiKey, 'content-type': 'application/json', accept: 'application/json' },
        body: JSON.stringify({
            sender: getSender(),
            to: to.map((email) => ({ email })),
            subject,
            templateId,
            params: variables,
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
        console.error(`[mail] ${provider} failed ${message.template} to ${to.join(', ') || '-'}: ${error.message}`);
        return { ok: false, provider, error };
    }
};

const dispatch = (message) => {
    deliver(message);
};

module.exports = {
    sendMail: async (to, subject, name, token) =>
        dispatch({ to, subject, template: 'participant_new', variables: { fullname: name, token } }),

    sendSpouseMail: async (to, subject, name, main_name, token) =>
        dispatch({ to, subject, template: 'spouse_new', variables: { fullname: name, main_fullname: main_name, token } }),

    sendSpouseWithoutMail: async (to, subject, main_name, token) =>
        dispatch({ to, subject, template: 'spouse_without_mail', variables: { main_name, token } }),

    sendProgramReminderMail: async (to, subject, name, token, program_name) =>
        dispatch({ to, subject, template: 'reminder_program', variables: { fullname: name, token, program_name } }),

    deliver,
    TEMPLATES,
    brevoTemplateEnv,
};
