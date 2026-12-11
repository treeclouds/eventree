// Brute-force guard on the login endpoints.
const express = require('express');
const request = require('supertest');

const buildApp = () => {
  jest.resetModules();
  const { apiLoginLimiter, dashboardLoginLimiter, MAX_FAILURES } = require('../src/config/login_limiter');
  const app = express();
  app.use(express.json());
  app.use(express.urlencoded({ extended: false }));
  app.use((req, res, next) => { req.flash = jest.fn(); next(); });
  // Fake API login: password "right" succeeds.
  app.post('/api/login', apiLoginLimiter('username'), (req, res) => (
    req.body.password === 'right'
      ? res.status(200).send({ status: true })
      : res.status(401).send({ status: false })
  ));
  // Fake dashboard login: success redirects to '/', failure back to '/login'.
  app.post('/dash/login', dashboardLoginLimiter, (req, res) => (
    res.redirect(req.body.password_adm === 'right' ? '/' : '/login')
  ));
  return { app, MAX_FAILURES };
};

describe('login limiter', () => {
  it('locks an account after too many failed API logins', async () => {
    const { app, MAX_FAILURES } = buildApp();
    for (let i = 0; i < MAX_FAILURES; i++) {
      const r = await request(app).post('/api/login').send({ username: 'a@b.c', password: 'wrong' });
      expect(r.status).toBe(401);
    }

    const locked = await request(app).post('/api/login').send({ username: 'A@B.C ', password: 'right' });
    expect(locked.status).toBe(429);

    // Other accounts are not affected.
    const other = await request(app).post('/api/login').send({ username: 'x@y.z', password: 'right' });
    expect(other.status).toBe(200);
  });

  it('a successful login clears the counter', async () => {
    const { app, MAX_FAILURES } = buildApp();
    for (let i = 0; i < MAX_FAILURES - 1; i++) {
      await request(app).post('/api/login').send({ username: 'a@b.c', password: 'wrong' });
    }
    expect((await request(app).post('/api/login').send({ username: 'a@b.c', password: 'right' })).status).toBe(200);
    expect((await request(app).post('/api/login').send({ username: 'a@b.c', password: 'wrong' })).status).toBe(401);
  });

  it('rejects an empty username instead of skipping the counter', async () => {
    const { app } = buildApp();
    const r = await request(app).post('/api/login').send({ username: '', password: 'x' });
    expect(r.status).toBe(400);
  });

  it('dashboard: failed redirects count, the lock redirects to /login', async () => {
    const { app, MAX_FAILURES } = buildApp();
    for (let i = 0; i < MAX_FAILURES; i++) {
      await request(app).post('/dash/login').type('form').send({ email_adm: 'admin@x.y', password_adm: 'wrong' });
    }
    const locked = await request(app).post('/dash/login').type('form').send({ email_adm: 'admin@x.y', password_adm: 'right' });
    expect(locked.status).toBe(302);
    expect(locked.headers.location).toBe('/login');

    // The API counter is separate: the same person can still use the app.
    const api = await request(app).post('/api/login').send({ username: 'admin@x.y', password: 'right' });
    expect(api.status).toBe(200);
  });
});
