// Access control, tokens, async errors and SSRF (phase 1 + 2 fixes).
const jwt = require('jsonwebtoken');
const express = require('express');
const request = require('supertest');

const makeRes = () => ({
  status: jest.fn().mockReturnThis(),
  json: jest.fn().mockReturnThis(),
  send: jest.fn().mockReturnThis(),
  redirect: jest.fn().mockReturnThis(),
});

describe('dashboard middleware', () => {
  const { dashboardMiddleware, requireDashboardAccess, requireSuperAdmin } = require('../src/config/dashboard_middleware');

  const makeReq = (user) => ({
    user,
    headers: { accept: 'application/json' },
    is: () => false,
    flash: jest.fn(),
    logout: jest.fn((cb) => cb()),
  });

  it('rejects requests without a session (401)', () => {
    const req = makeReq(undefined);
    const res = makeRes();
    const next = jest.fn();

    dashboardMiddleware(req, res, next);

    expect(next).not.toHaveBeenCalled();
    expect(res.status).toHaveBeenCalledWith(401);
  });

  it('sends a logged-out page visit to /login without a failure toast', () => {
    const req = { ...makeReq(undefined), headers: { accept: 'text/html' } };
    const res = makeRes();
    const next = jest.fn();

    dashboardMiddleware(req, res, next);

    expect(next).not.toHaveBeenCalled();
    expect(res.redirect).toHaveBeenCalledWith('/login');
    expect(req.flash).not.toHaveBeenCalled();
  });

  it('rejects and logs out a participant session (no permissions)', () => {
    const req = makeReq({ id: 'u1', permissionsSlugs: [] });
    const res = makeRes();
    const next = jest.fn();

    dashboardMiddleware(req, res, next);

    expect(next).not.toHaveBeenCalled();
    expect(req.logout).toHaveBeenCalled();
    expect(res.status).toHaveBeenCalledWith(403);
  });

  it('lets a user through with one of the module permissions', () => {
    const req = makeReq({ id: 'u1', permissionsSlugs: ['create-news-gallery'] });
    const next = jest.fn();

    requireDashboardAccess(['create-news-gallery', 'edit-news-gallery'])(req, makeRes(), next);

    expect(next).toHaveBeenCalled();
  });

  it('blocks a user without any of the module permissions', () => {
    const req = makeReq({ id: 'u1', permissionsSlugs: ['view-news-gallery'] });
    const res = makeRes();
    const next = jest.fn();

    requireDashboardAccess(['create-surveys', 'edit-surveys'])(req, res, next);

    expect(next).not.toHaveBeenCalled();
    expect(res.status).toHaveBeenCalledWith(403);
  });

  it('lets Super Admin through every module', () => {
    const req = makeReq({ id: 'u1', permissionsSlugs: ['edit-settings'], isSuperAdmin: true });
    const next = jest.fn();

    requireDashboardAccess(['create-souvenir'])(req, makeRes(), next);
    requireSuperAdmin(req, makeRes(), next);

    expect(next).toHaveBeenCalledTimes(2);
  });

  it('keeps non-Super Admins out of Super Admin routes', () => {
    const req = makeReq({ id: 'u1', permissionsSlugs: ['view-users'], isSuperAdmin: false });
    const res = makeRes();
    const next = jest.fn();

    requireSuperAdmin(req, res, next);

    expect(next).not.toHaveBeenCalled();
    expect(res.status).toHaveBeenCalledWith(403);
  });
});

describe('tokenValidation', () => {
  const { tokenValidation } = require('../src/config/token_validation');
  const run = (token) => {
    const req = { headers: { authorization: `Bearer ${token}` } };
    const res = makeRes();
    const next = jest.fn();
    return tokenValidation(req, res, next).then(() => ({ req, res, next }));
  };

  it('accepts a valid token and trusts only the id', async () => {
    const token = jwt.sign({ id: 'u1', category: 'SUPERADMIN', password: 'hash' }, process.env.SECRET_KEY);
    const { req, next } = await run(token);

    expect(next).toHaveBeenCalled();
    expect(req.user).toEqual({ id: 'u1' });
  });

  it('rejects an expired token', async () => {
    const token = jwt.sign({ id: 'u1', exp: Math.floor(Date.now() / 1000) - 60 }, process.env.SECRET_KEY);
    const { res, next } = await run(token);

    expect(next).not.toHaveBeenCalled();
    expect(res.status).toHaveBeenCalledWith(401);
  });

  it('rejects a token signed with another secret', async () => {
    const token = jwt.sign({ id: 'u1' }, 'not-the-secret');
    const { res, next } = await run(token);

    expect(next).not.toHaveBeenCalled();
    expect(res.status).toHaveBeenCalledWith(401);
  });
});

describe('jwt helpers', () => {
  const { signAuthToken, sanitizeUser } = require('../src/config/jwt');

  it('auth tokens carry only id and expire', () => {
    const payload = jwt.decode(signAuthToken('u1'));
    expect(Object.keys(payload).sort()).toEqual(['exp', 'iat', 'id']);
  });

  it('sanitizeUser drops the password hash', () => {
    expect(sanitizeUser({ id: 1, email: 'a@b.c', password: 'hash' })).toEqual({ id: 1, email: 'a@b.c' });
  });
});

describe('async error handling', () => {
  require('../src/config/async_errors');
  const { errorHandler } = require('../src/config/async_errors');

  it('turns a rejected async handler into a 500 instead of crashing', async () => {
    const app = express();
    app.get('/boom', async () => { throw new Error('boom'); });
    app.get('/ok', (req, res) => res.send('ok'));
    app.use(errorHandler);
    jest.spyOn(console, 'error').mockImplementation(() => {});

    const boom = await request(app).get('/boom').set('Accept', 'application/json');
    const ok = await request(app).get('/ok');

    expect(boom.status).toBe(500);
    expect(boom.body).toEqual({ status: false, message: 'Server failure!' });
    expect(ok.status).toBe(200);
  });
});

describe('news gallery download (SSRF)', () => {
  let controller;
  let mockAxiosGet;

  beforeEach(() => {
    jest.resetModules();
    mockAxiosGet = jest.fn().mockResolvedValue({ headers: { 'content-type': 'image/jpeg' }, data: Buffer.from('x') });
    jest.doMock('axios', () => ({ get: mockAxiosGet }));
    jest.doMock('../src/config/connect', () => ({ connect: jest.fn() }));
    controller = require('../src/resources/news_gallery/news_gallery.controller');
  });

  it.each([
    'https://d2sohzqkgkge3s.cloudfront.net.evil.com/a.jpg',
    'https://d2sohzqkgkge3s.cloudfront.net@evil.com/a.jpg',
    'http://d2sohzqkgkge3s.cloudfront.net/a.jpg',
    'https://d2sohzqkgkge3s.cloudfront.net:8443/a.jpg',
  ])('refuses %s', async (url) => {
    const res = makeRes();
    res.setHeader = jest.fn();

    await controller.download({ query: { url } }, res);

    expect(res.status).toHaveBeenCalledWith(403);
    expect(mockAxiosGet).not.toHaveBeenCalled();
  });

  it('downloads from the CDN host', async () => {
    const res = makeRes();
    res.setHeader = jest.fn();

    await controller.download({ query: { url: 'https://d2sohzqkgkge3s.cloudfront.net/news/a.jpg' } }, res);

    expect(mockAxiosGet).toHaveBeenCalledWith('https://d2sohzqkgkge3s.cloudfront.net/news/a.jpg', expect.objectContaining({ maxRedirects: 0 }));
    expect(res.setHeader).toHaveBeenCalledWith('Content-Disposition', 'attachment; filename="a.jpg"');
  });
});

describe('news gallery detail (SQL injection)', () => {
  it('passes category as a bind parameter', async () => {
    jest.resetModules();
    const mockConnection = { query: jest.fn().mockResolvedValue({ rows: [{ total_images: '0' }] }), release: jest.fn() };
    jest.doMock('../src/config/connect', () => ({ connect: jest.fn().mockResolvedValue(mockConnection) }));
    const controller = require('../src/resources/news_gallery/news_gallery.controller');
    const category = "a' OR 1=1--";

    await controller.detail({ params: { id: 'g1' }, query: { category } }, makeRes());

    for (const [sql, params] of mockConnection.query.mock.calls) {
      expect(sql).not.toContain(category);
      if (sql.includes('category =')) {
        expect(params).toContain(category);
      }
    }
    expect(mockConnection.release).toHaveBeenCalled();
  });
});

describe('user API', () => {
  it('meal preference is parameterized', async () => {
    jest.resetModules();
    const mockConnection = { query: jest.fn().mockResolvedValue({ rowCount: 1 }), release: jest.fn() };
    jest.doMock('../src/config/connect', () => ({ connect: jest.fn().mockResolvedValue(mockConnection) }));
    const controller = require('../src/resources/user/user.controller');
    const preference = "x', category='SUPERADMIN";

    await controller.updateMealPreferences({ user: { id: 'u1' }, body: { preference } }, makeRes());

    const [sql, params] = mockConnection.query.mock.calls[0];
    expect(sql).not.toContain(preference);
    expect(params).toEqual([preference, 'u1']);
  });
});
