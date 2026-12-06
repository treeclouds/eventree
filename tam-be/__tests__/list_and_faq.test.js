// List fields that used to be comma separated, role SQL, and FAQ edit/delete.
const express = require('express');
const request = require('supertest');

const makeConnection = (handler = () => undefined) => {
  const calls = [];
  const query = jest.fn((sql, params) => {
    const text = typeof sql === 'string' ? sql.replace(/\s+/g, ' ').trim() : sql;
    calls.push([text, params]);
    const result = handler(text, params);
    if (result instanceof Error) return Promise.reject(result);
    return Promise.resolve(result || { rowCount: 1, rows: [] });
  });
  return { calls, query, release: jest.fn() };
};

const mountRouter = (routerPath, mount, conn, extraMocks = () => {}) => {
  jest.resetModules();
  jest.doMock('../src/config/connect', () => ({
    connect: jest.fn().mockResolvedValue(conn),
    query: (...args) => conn.query(...args),
  }));
  extraMocks();
  const router = require(routerPath);
  const app = express();
  app.use(express.json());
  app.use(express.urlencoded({ extended: false }));
  app.use((req, res, next) => {
    req.user = { id: 'admin', permissionsSlugs: ['edit-settings'], isSuperAdmin: true };
    req.flash = jest.fn();
    next();
  });
  app.use(mount, router);
  return app;
};

describe('list_input helpers', () => {
  const { linesToList, optionsToList, listToLines } = require('../src/config/list_input');

  it('keeps commas inside an item: one item per line', () => {
    expect(linesToList('Hadir 15 menit sebelum acara, lalu registrasi\r\n\n  Pakai dress code  '))
      .toEqual(['Hadir 15 menit sebelum acara, lalu registrasi', 'Pakai dress code']);
  });

  it('accepts arrays as they are', () => {
    expect(optionsToList(['Ya, tentu', ' Tidak ', ''])).toEqual(['Ya, tentu', 'Tidak']);
    expect(linesToList(undefined)).toEqual([]);
  });

  it('still splits a legacy comma string for survey options', () => {
    expect(optionsToList('Ya, Tidak')).toEqual(['Ya', 'Tidak']);
  });

  it('round-trips stored arrays through the textarea', () => {
    const stored = ['A, with comma', 'B'];
    expect(linesToList(listToLines(stored))).toEqual(stored);
  });
});

describe('survey options keep commas', () => {
  it('stores an option containing a comma as one option', async () => {
    const conn = makeConnection((sql) => (sql.startsWith('SELECT id FROM tbl_survey_question') ? { rows: [] } : (sql.startsWith('INSERT INTO tbl_survey_question') ? { rows: [{ id: 'q1' }] } : undefined)));
    const app = mountRouter('../src/router/survey', '/survey-dash', conn);

    await request(app).post('/survey-dash/update/s1').send({
      is_required: 'true', survey_code: 'S',
      question: JSON.stringify([{ questionID: 'Q', questionEN: 'Q', type: 'select_option', answerID: ['Ya, sangat', 'Tidak'], answerEN: ['Yes, very', 'No'] }]),
    });

    const insert = conn.calls.find(([sql]) => sql.startsWith('INSERT INTO tbl_survey_question'));
    expect(insert[1][4]).toEqual(['Ya, sangat', 'Tidak']);
    expect(insert[1][5]).toEqual(['Yes, very', 'No']);
  });
});

describe('program rules keep commas', () => {
  it('splits rules by line, not by comma', async () => {
    const conn = makeConnection();
    const helpers = {};
    const app = mountRouter('../src/router/programs', '/programs-dash', conn, () => {
      jest.doMock('../src/config/program_helpers', () => {
        const real = jest.requireActual('../src/config/program_helpers');
        helpers.updateMainProgram = jest.fn();
        helpers.upsertProgramDressCode = jest.fn();
        return {
          ...real,
          updateMainProgram: helpers.updateMainProgram,
          upsertProgramInformation: jest.fn(),
          handleQRCodeUpdate: jest.fn(),
          upsertProgramDressCode: helpers.upsertProgramDressCode,
          updateProgramRules: jest.fn(),
          updateProgramRundown: jest.fn(),
          handleFileUploads: jest.fn().mockResolvedValue({}),
        };
      });
    });

    await request(app).post('/programs-dash/update/p1').type('form').send({
      title_id: 't', title_en: 't',
      program_rules_id: 'Hadir 15 menit sebelum acara, tepat waktu\nDuduk sesuai nomor',
      program_rules_en: 'Arrive 15 minutes early, on time\nSit in your seat',
      dc_rules_id: 'Jas formal, tanpa dasi', dc_rules_en: 'Formal suit, no tie',
    });

    expect(helpers.updateMainProgram.mock.calls[0][1].program_rules).toEqual({
      id: ['Hadir 15 menit sebelum acara, tepat waktu', 'Duduk sesuai nomor'],
      en: ['Arrive 15 minutes early, on time', 'Sit in your seat'],
    });
    expect(helpers.upsertProgramDressCode.mock.calls[0][1].rules).toEqual({
      id: ['Jas formal, tanpa dasi'], en: ['Formal suit, no tie'],
    });
  });
});

describe('role helpers', () => {
  it('passes role and permission ids as bound arrays', async () => {
    jest.resetModules();
    const conn = makeConnection((sql) => (sql.includes('RETURNING id') ? { rows: [{ id: 'r1' }] } : undefined));
    jest.doMock('../src/config/connect', () => ({ connect: jest.fn().mockResolvedValue(conn) }));
    const { createRole, assignRolesToUser } = require('../src/config/role_helpers');
    const evil = "x'::uuid), ('r1'::uuid, (SELECT id FROM tbl_permissions LIMIT 1)) --";

    await createRole({ name: 'R', description: '' }, ['p1', evil]);
    await assignRolesToUser('u1', ['r1', evil], 'admin');

    const inserts = conn.calls.filter(([sql]) => sql.startsWith('INSERT INTO tbl_role_permissions') || sql.startsWith('INSERT INTO tbl_user_roles'));
    expect(inserts).toHaveLength(2);
    for (const [sql, params] of inserts) {
      expect(sql).not.toContain(evil);
      expect(sql).toContain('unnest');
      expect(params.flat()).toContain(evil);
    }
  });
});

describe('FAQ dashboard', () => {
  it('updates title and description', async () => {
    const conn = makeConnection();
    const app = mountRouter('../src/router/faq', '/faq-dash', conn);

    const res = await request(app).post('/faq-dash/update/f1').type('form').send({ title: ' Q ', description: ' A ' });

    expect(res.status).toBe(302);
    expect(res.headers.location).toBe('/faq');
    const update = conn.calls.find(([sql]) => sql.startsWith('UPDATE tbl_faq SET title'));
    expect(update[1]).toEqual(['Q', 'A', 'f1']);
  });

  it('refuses an empty update', async () => {
    const conn = makeConnection();
    const app = mountRouter('../src/router/faq', '/faq-dash', conn);

    const res = await request(app).post('/faq-dash/update/f1').type('form').send({ title: '', description: 'A' });

    expect(res.headers.location).toBe('/faq/edit/f1');
    expect(conn.calls).toHaveLength(0);
  });

  it('delete is a soft delete', async () => {
    const conn = makeConnection();
    const app = mountRouter('../src/router/faq', '/faq-dash', conn);

    await request(app).post('/faq-dash/delete/f1');

    const [sql, params] = conn.calls[0];
    expect(sql).toContain('SET deleted_at = NOW()');
    expect(sql).not.toContain('DELETE FROM');
    expect(params).toEqual(['f1']);
  });

  it('the app API hides deleted FAQs', async () => {
    jest.resetModules();
    const conn = makeConnection(() => ({ rows: [] }));
    jest.doMock('../src/config/connect', () => ({ connect: jest.fn().mockResolvedValue(conn) }));
    const controller = require('../src/resources/faq/faq.controller');
    const res = { status: jest.fn().mockReturnThis(), send: jest.fn().mockReturnThis() };

    await controller.get({}, res);

    expect(conn.calls[0][0]).toContain('deleted_at IS NULL');
  });
});
