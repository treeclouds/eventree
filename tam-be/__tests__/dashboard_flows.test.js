// Dashboard routers: survey editing, check-in cancel/manual, deletes (phase 3 + 4).
const express = require('express');
const request = require('supertest');

const buildApp = (routerPath, mount, mockConnection, user = { id: 'admin', permissionsSlugs: ['edit-settings'], isSuperAdmin: true }) => {
  jest.resetModules();
  jest.doMock('../src/config/connect', () => ({
    connect: jest.fn().mockResolvedValue(mockConnection),
    query: (...args) => mockConnection.query(...args),
  }));
  jest.doMock('../src/config/mailgun_helpers', () => ({
    sendMail: jest.fn(), sendSpouseMail: jest.fn(), sendSpouseWithoutMail: jest.fn(), sendProgramReminderMail: jest.fn(),
  }));
  const router = require(routerPath);
  const app = express();
  app.use(express.json());
  app.use(express.urlencoded({ extended: false }));
  app.use((req, res, next) => {
    req.user = user;
    req.flash = jest.fn();
    next();
  });
  app.use(mount, router);
  return app;
};

// A pg client mock that answers by SQL text and records every call.
const makeConnection = (handler = () => undefined) => {
  const calls = [];
  return {
    calls,
    release: jest.fn(),
    query: jest.fn((sql, params) => {
      calls.push([typeof sql === 'string' ? sql.replace(/\s+/g, ' ').trim() : sql, params]);
      const result = handler(typeof sql === 'string' ? sql.replace(/\s+/g, ' ').trim() : sql, params);
      if (result instanceof Error) return Promise.reject(result);
      return Promise.resolve(result || { rowCount: 1, rows: [] });
    }),
  };
};
const sqlCalls = (conn, text) => conn.calls.filter(([sql]) => typeof sql === 'string' && sql.includes(text));

describe('survey dashboard: update keeps question ids', () => {
  const surveyBody = (questions) => ({
    finished_message_id: 'x', finished_message_en: 'x', finished_description_id: 'x', finished_description_en: 'x',
    is_required: 'true', survey_code: 'S1', question: JSON.stringify(questions),
  });

  it('updates existing questions in place, inserts new ones and soft-deletes removed ones in one transaction', async () => {
    const conn = makeConnection((sql) => {
      if (sql.startsWith('SELECT id FROM tbl_survey_question')) return { rows: [{ id: 'qA' }, { id: 'qB' }] };
      if (sql.startsWith('INSERT INTO tbl_survey_question')) return { rows: [{ id: 'qNew' }] };
      return undefined;
    });
    const app = buildApp('../src/router/survey', '/survey-dash', conn);

    const res = await request(app).post('/survey-dash/update/s1').send(surveyBody([
      { id: 'qB', questionID: 'B', questionEN: 'B', type: 'free_text', answerID: '', answerEN: '' },
      { questionID: 'New', questionEN: 'New', type: 'select_option', answerID: 'Ya, Tidak', answerEN: 'Yes, No' },
    ]));

    expect(res.status).toBe(200);
    expect(conn.calls[0][0]).toBe('BEGIN');
    expect(sqlCalls(conn, 'DELETE FROM tbl_survey_question')).toHaveLength(0);

    const update = sqlCalls(conn, 'UPDATE tbl_survey_question SET question_id');
    expect(update).toHaveLength(1);
    expect(update[0][1]).toEqual(['B', 'B', 'free_text', [], [], 0, 'qB', 's1']);

    const insert = sqlCalls(conn, 'INSERT INTO tbl_survey_question');
    expect(insert[0][1]).toEqual(['s1', 'New', 'New', 'select_option', ['Ya', 'Tidak'], ['Yes', 'No'], 1]);

    const softDelete = sqlCalls(conn, 'SET deleted_at = NOW()');
    expect(softDelete[0][1]).toEqual(['s1', ['qB', 'qNew']]);

    expect(conn.calls[conn.calls.length - 1][0]).toBe('COMMIT');
    expect(conn.release).toHaveBeenCalled();
  });

  it('rolls back and reports failure when a query fails', async () => {
    const conn = makeConnection((sql) => {
      if (sql.startsWith('SELECT id FROM tbl_survey_question')) return { rows: [] };
      if (sql.startsWith('INSERT INTO tbl_survey_question')) return new Error('boom');
      return undefined;
    });
    jest.spyOn(console, 'log').mockImplementation(() => {});
    const app = buildApp('../src/router/survey', '/survey-dash', conn);

    const res = await request(app).post('/survey-dash/update/s1').send(surveyBody([
      { questionID: 'A', questionEN: 'A', type: 'free_text', answerID: '', answerEN: '' },
    ]));

    expect(res.status).toBe(500);
    expect(res.body.status).toBe(false);
    expect(conn.calls.map(([sql]) => sql)).toContain('ROLLBACK');
    expect(conn.calls.map(([sql]) => sql)).not.toContain('COMMIT');
  });

  it('saves is_required=false when the checkbox is unchecked', async () => {
    const conn = makeConnection((sql) => (sql.startsWith('SELECT id FROM tbl_survey_question') ? { rows: [] } : undefined));
    const app = buildApp('../src/router/survey', '/survey-dash', conn);
    const body = surveyBody([]);
    delete body.is_required;

    await request(app).post('/survey-dash/update/s1').send(body);

    const surveyUpdate = sqlCalls(conn, 'UPDATE tbl_survey SET');
    expect(surveyUpdate[0][1][4]).toBe(false);
  });
});

describe('programs dashboard: delete program', () => {
  it('deletes the program and all its survey data in one transaction', async () => {
    const conn = makeConnection();
    const app = buildApp('../src/router/programs', '/programs-dash', conn);

    const res = await request(app).post('/programs-dash/delete-program/p1');

    expect(res.status).toBe(302);
    const sqls = conn.calls.map(([sql]) => sql);
    expect(sqls[0]).toBe('BEGIN');
    expect(sqls[sqls.length - 1]).toBe('COMMIT');
    for (const table of ['tbl_survey_answer', 'tbl_survey_question', 'tbl_user_survey', 'tbl_survey', 'tbl_user_program', 'tbl_program_information', 'tbl_programs']) {
      expect(sqls.some((sql) => sql.startsWith(`DELETE FROM ${table} `))).toBe(true);
    }
    expect(sqls.some((sql) => sql.includes('UPDATE FROM'))).toBe(false);
    // Children before the program row.
    expect(sqls.findIndex((sql) => sql.startsWith('DELETE FROM tbl_survey_answer')))
      .toBeLessThan(sqls.findIndex((sql) => sql.startsWith('DELETE FROM tbl_programs')));
  });
});

describe('user dashboard: delete user', () => {
  it('deletes the user, the spouse and related rows in one transaction', async () => {
    const conn = makeConnection((sql) => (sql.startsWith('SELECT id FROM tbl_users') ? { rows: [{ id: 'u1' }, { id: 'spouse1' }] } : undefined));
    const app = buildApp('../src/router/user', '/user-dash', conn);

    const res = await request(app).post('/user-dash/delete-user/u1');

    expect(res.status).toBe(302);
    const sqls = conn.calls.map(([sql]) => sql);
    expect(sqls[0]).toBe('BEGIN');
    expect(sqls[sqls.length - 1]).toBe('COMMIT');
    for (const table of ['tbl_survey_answer', 'tbl_user_survey', 'tbl_user_program', 'tbl_user_accommodation', 'tbl_user_souvenir', 'tbl_user_additional_info', 'tbl_user_roles']) {
      const call = conn.calls.find(([sql]) => sql.startsWith(`DELETE FROM ${table} `));
      expect(call[1]).toEqual([['u1', 'spouse1']]);
    }
    expect(conn.release).toHaveBeenCalled();
  });
});

describe('index router: check-in cancel and manual check-in', () => {
  const user = { id: 'admin', permissionsSlugs: ['view-reports'], isSuperAdmin: false };

  it('cancel is POST only and resets AVAILABLE surveys to PENDING, never COMPLETED ones', async () => {
    const conn = makeConnection((sql) => (sql.startsWith('UPDATE tbl_user_program') ? { rowCount: 1, rows: [{ user_id: 'u1', program_id: 'p1' }] } : undefined));
    const app = buildApp('../src/router/index', '/', conn, user);

    const viaGet = await request(app).get('/checkin/cancel/up1');
    expect(viaGet.status).toBe(404);

    const res = await request(app).post('/checkin/cancel/up1');
    expect(res.status).toBe(302);
    const reset = sqlCalls(conn, 'UPDATE tbl_user_survey');
    expect(reset[0][0]).toContain("SET status = 'PENDING'");
    expect(reset[0][0]).toContain("tbl_user_survey.status = 'AVAILABLE'");
    expect(reset[0][1]).toEqual(['u1', 'p1']);
  });

  it('manual check-in does not reopen COMPLETED surveys', async () => {
    const conn = makeConnection((sql) => (sql.startsWith('SELECT program_id, user_id') ? { rowCount: 1, rows: [{ program_id: 'p1', user_id: 'u1' }] } : undefined));
    const app = buildApp('../src/router/index', '/', conn, { id: 'admin', permissionsSlugs: ['edit-settings'], isSuperAdmin: true });

    const res = await request(app).post('/manual-checkin/checkin/up1').send({ checkin_date: '2026-05-01T09:00:00Z' });

    expect(res.body).toEqual({ success: true });
    const open = sqlCalls(conn, 'UPDATE tbl_user_survey');
    expect(open[0][0]).toContain("IS DISTINCT FROM 'COMPLETED'");
  });

  it('survey report returns one row per submission', async () => {
    const conn = makeConnection(() => ({ rows: [] }));
    const app = buildApp('../src/router/index', '/', conn, { id: 'admin', permissionsSlugs: ['view-survey-reports'], isSuperAdmin: false });
    app.set('views', require('path').join(__dirname, '..', 'views'));
    app.set('view engine', 'ejs');

    await request(app).get('/report/subsurvey');

    const reportSql = conn.calls.find(([sql]) => sql.includes('FROM tbl_user_survey'))[0];
    expect(reportSql).toContain('JOIN LATERAL');
    expect(reportSql).toContain('MIN(a.created_at)');
  });
});

describe('news gallery dashboard: update', () => {
  const body = {
    program_id: 'p1', title_id: 't', title_en: 't', description_id: 'd', description_en: 'd',
    categories: 'Day 1', category_id: 'c1', deleted_images: JSON.stringify(['img1']),
  };

  it('rolls back deleted images when a later step fails', async () => {
    jest.spyOn(console, 'log').mockImplementation(() => {});
    jest.spyOn(console, 'error').mockImplementation(() => {});
    const conn = makeConnection((sql) => (sql.startsWith('UPDATE tbl_news_gallery_category') ? new Error('boom') : undefined));
    const app = buildApp('../src/router/news_gallery', '/news_gallery', conn);

    const res = await request(app).post('/news_gallery/update/g1').send(body);

    const sqls = conn.calls.map(([sql]) => sql);
    expect(sqls.indexOf('BEGIN')).toBeLessThan(sqls.findIndex((sql) => sql.startsWith('DELETE FROM tbl_news_gallery_image')));
    expect(sqls).toContain('ROLLBACK');
    expect(sqls).not.toContain('COMMIT');
    expect(res.status).toBe(500);
    expect(conn.release).toHaveBeenCalled();
  });

  it('commits everything once at the end', async () => {
    jest.spyOn(console, 'log').mockImplementation(() => {});
    const conn = makeConnection();
    const app = buildApp('../src/router/news_gallery', '/news_gallery', conn);

    const res = await request(app).post('/news_gallery/update/g1').send(body);

    const sqls = conn.calls.map(([sql]) => sql);
    expect(sqls.filter((sql) => sql === 'BEGIN')).toHaveLength(1);
    expect(sqls.filter((sql) => sql === 'COMMIT')).toHaveLength(1);
    expect(sqls[sqls.length - 1]).toBe('COMMIT');
    expect(res.text).toContain('"type":"complete"');
  });
});
