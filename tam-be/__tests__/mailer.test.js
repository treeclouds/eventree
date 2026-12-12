const fs = require('fs');
const path = require('path');

const MAIL_ENV = [
  'MAIL_PROVIDER', 'MAIL_FROM_NAME', 'MAIL_FROM_EMAIL', 'BREVO_API_KEY', 'BREVO_API_URL',
  'BREVO_TEMPLATE_PARTICIPANT_NEW', 'BREVO_TEMPLATE_SPOUSE_NEW',
  'BREVO_TEMPLATE_SPOUSE_WITHOUT_MAIL', 'BREVO_TEMPLATE_REMINDER_PROGRAM',
  'MAIL_TOKEN', 'MAILGUN_DOMAIN', 'MAILGUN_API_URL',
];

describe('mailer', () => {
  let mailer;
  let mockCreate;
  let mockClient;
  const saved = {};

  beforeEach(() => {
    MAIL_ENV.forEach((k) => { saved[k] = process.env[k]; delete process.env[k]; });
    jest.resetModules();
    mockCreate = jest.fn().mockResolvedValue({ id: 'mg-1' });
    mockClient = jest.fn(() => ({ messages: { create: mockCreate } }));
    jest.doMock('mailgun.js', () => jest.fn().mockImplementation(() => ({ client: mockClient })));
    global.fetch = jest.fn().mockResolvedValue({ ok: true, status: 201, text: async () => '{"messageId":"<b-1>"}' });
    jest.spyOn(console, 'log').mockImplementation(() => {});
    jest.spyOn(console, 'error').mockImplementation(() => {});
    mailer = require('../src/config/mailer');
  });

  afterEach(() => {
    MAIL_ENV.forEach((k) => { if (saved[k] === undefined) delete process.env[k]; else process.env[k] = saved[k]; });
    delete global.fetch;
    jest.restoreAllMocks();
  });

  const useBrevo = () => {
    process.env.MAIL_PROVIDER = 'brevo';
    process.env.BREVO_API_KEY = 'brevo-key';
    process.env.MAIL_FROM_NAME = 'TDC';
    process.env.MAIL_FROM_EMAIL = 'noreply@example.com';
    process.env.BREVO_TEMPLATE_PARTICIPANT_NEW = '11';
    process.env.BREVO_TEMPLATE_SPOUSE_NEW = '12';
    process.env.BREVO_TEMPLATE_SPOUSE_WITHOUT_MAIL = '13';
    process.env.BREVO_TEMPLATE_REMINDER_PROGRAM = '14';
  };

  it('sends through Brevo with the template id and the same variables', async () => {
    useBrevo();
    const res = await mailer.deliver({
      to: ['siti@example.com'], subject: 'Invitation', template: 'spouse_new',
      variables: { fullname: 'Siti', main_fullname: 'Iqbal', token: 'https://api/x' },
    });

    expect(res.ok).toBe(true);
    const [url, init] = global.fetch.mock.calls[0];
    expect(url).toBe('https://api.brevo.com/v3/smtp/email');
    expect(init.headers['api-key']).toBe('brevo-key');
    expect(JSON.parse(init.body)).toEqual({
      sender: { name: 'TDC', email: 'noreply@example.com' },
      to: [{ email: 'siti@example.com' }],
      subject: 'Invitation',
      templateId: 12,
      params: { fullname: 'Siti', main_fullname: 'Iqbal', token: 'https://api/x' },
    });
    expect(mockCreate).not.toHaveBeenCalled();
  });

  it('maps each helper to its template and variables', async () => {
    useBrevo();
    mailer.sendMail(['a@x.com'], 's1', 'Iqbal', 'L1');
    mailer.sendSpouseWithoutMail(['a@x.com'], 's2', 'Iqbal', 'L2');
    mailer.sendProgramReminderMail(['a@x.com'], 's3', 'Iqbal', 'L3', 'Gala');
    await new Promise((r) => setImmediate(r));

    const bodies = global.fetch.mock.calls.map(([, init]) => JSON.parse(init.body));
    expect(bodies.map((b) => [b.templateId, b.params])).toEqual([
      [11, { fullname: 'Iqbal', token: 'L1' }],
      [13, { main_name: 'Iqbal', fullname: '', token: 'L2', whatsapp_url: 'https://wa.me/?text=Ini%20tautan%20login%20Toyota%20Dealer%20Convention%202026%20untuk%20Anda%3A%20L2' }],
      [14, { fullname: 'Iqbal', token: 'L3', program_name: 'Gala' }],
    ]);
  });

  it('sends the spouse name and a WhatsApp share link for a spouse without email', async () => {
    useBrevo();
    mailer.sendSpouseWithoutMail(['iqbal@x.com'], 's', 'Iqbal', 'https://api/login/abc?x=1&y=2', 'Siti');
    await new Promise((r) => setImmediate(r));

    const { params } = JSON.parse(global.fetch.mock.calls[0][1].body);
    expect(params).toMatchObject({ main_name: 'Iqbal', fullname: 'Siti', token: 'https://api/login/abc?x=1&y=2' });
    const shared = new URL(params.whatsapp_url);
    expect(shared.origin).toBe('https://wa.me');
    expect(shared.searchParams.get('text'))
      .toBe('Halo Siti, ini tautan login Toyota Dealer Convention 2026 untuk Anda: https://api/login/abc?x=1&y=2');
  });

  it('helpers return at once and never throw when the provider fails', async () => {
    useBrevo();
    global.fetch.mockResolvedValue({ ok: false, status: 401, text: async () => '{"message":"Key not found"}' });

    await expect(mailer.sendMail(['a@x.com'], 's', 'n', 't')).resolves.toBeUndefined();
    await new Promise((r) => setImmediate(r));
    expect(console.error).toHaveBeenCalledWith(expect.stringContaining('Brevo responded 401'));
  });

  it('sends the app\'s own HTML through Brevo when no template id is set', async () => {
    useBrevo();
    delete process.env.BREVO_TEMPLATE_PARTICIPANT_NEW;
    const res = await mailer.deliver({
      to: 'a@x.com', subject: 'Invitation', template: 'participant_new',
      variables: { fullname: 'Siti <script>', token: 'https://api/v1/authentication/update-login/abc' },
    });

    expect(res.ok).toBe(true);
    const body = JSON.parse(global.fetch.mock.calls[0][1].body);
    expect(body).not.toHaveProperty('templateId');
    expect(body).not.toHaveProperty('params');
    expect(body.subject).toBe('Invitation');
    expect(body.htmlContent).toContain('href="https://api/v1/authentication/update-login/abc"');
    expect(body.htmlContent).toContain('Siti &lt;script&gt;');
    expect(body.htmlContent).not.toMatch(/params\./);
  });

  it('logs the network cause behind a bare "fetch failed"', async () => {
    useBrevo();
    const err = new TypeError('fetch failed');
    err.cause = Object.assign(new Error('getaddrinfo ENOTFOUND api.brevo.com'), { code: 'ENOTFOUND' });
    global.fetch.mockRejectedValue(err);
    const res = await mailer.deliver({ to: 'a@x.com', subject: 's', template: 'participant_new', variables: {} });

    expect(res.ok).toBe(false);
    expect(console.error).toHaveBeenCalledWith(expect.stringContaining('fetch failed (ENOTFOUND: getaddrinfo ENOTFOUND api.brevo.com)'));
  });

  it('rejects a Brevo template id that is not a number', async () => {
    useBrevo();
    process.env.BREVO_TEMPLATE_REMINDER_PROGRAM = 'reminder';
    const res = await mailer.deliver({ to: 'a@x.com', subject: 's', template: 'reminder_program', variables: {} });

    expect(res.ok).toBe(false);
    expect(res.error.message).toContain('BREVO_TEMPLATE_REMINDER_PROGRAM');
    expect(global.fetch).not.toHaveBeenCalled();
  });

  it('defaults to Mailgun with the configured domain and no click tracking', async () => {
    process.env.MAIL_TOKEN = 'mg-key';
    process.env.MAILGUN_DOMAIN = 'mail.example.com';
    process.env.MAIL_FROM_EMAIL = 'noreply@mail.example.com';
    const res = await mailer.deliver({
      to: ['a@x.com'], subject: 's', template: 'participant_new', variables: { fullname: 'Iqbal', token: 'L' },
    });

    expect(res).toMatchObject({ ok: true, provider: 'mailgun' });
    expect(mockClient).toHaveBeenCalledWith({ username: 'api', key: 'mg-key', url: 'https://api.mailgun.net' });
    const [domain, msg] = mockCreate.mock.calls[0];
    expect(domain).toBe('mail.example.com');
    expect(msg).toMatchObject({
      from: 'No Reply <noreply@mail.example.com>', to: ['a@x.com'], template: 'participant_new', 'o:tracking-clicks': 'no',
    });
    expect(JSON.parse(msg['h:X-Mailgun-Variables'])).toEqual({ fullname: 'Iqbal', token: 'L' });
    expect(global.fetch).not.toHaveBeenCalled();
  });

  it('reports an unknown provider or a missing key instead of sending', async () => {
    process.env.MAIL_PROVIDER = 'sendgrid';
    expect((await mailer.deliver({ to: 'a@x.com', template: 'participant_new', variables: {} })).error.message)
      .toContain('not supported');

    process.env.MAIL_PROVIDER = 'mailgun';
    expect((await mailer.deliver({ to: 'a@x.com', template: 'participant_new', variables: {} })).error.message)
      .toContain('MAIL_TOKEN');
    expect(mockCreate).not.toHaveBeenCalled();
  });

  it('ships a Brevo template for every email, using only its own variables', () => {
    const vars = {
      participant_new: ['fullname', 'token'],
      spouse_new: ['fullname', 'main_fullname', 'token'],
      spouse_without_mail: ['fullname', 'main_name', 'token', 'whatsapp_url'],
      reminder_program: ['fullname', 'program_name', 'token'],
    };
    expect(Object.keys(vars).sort()).toEqual([...mailer.TEMPLATES].sort());
    for (const [template, expected] of Object.entries(vars)) {
      const html = fs.readFileSync(path.join(__dirname, '../views/email/brevo', `${template}.html`), 'utf8');
      const used = [...new Set([...html.matchAll(/\{\{\s*params\.(\w+)\s*\}\}/g)].map((m) => m[1]))].sort();
      expect([template, used]).toEqual([template, [...expected].sort()]);
    }
  });
});
