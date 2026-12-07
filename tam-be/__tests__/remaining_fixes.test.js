// CSRF guard, secret check, default passwords, souvenir delete transaction,
// S3 cleanup of gallery images, and the per-program participant import.
const express = require('express');
const request = require('supertest');
const xlsx = require('xlsx');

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
    req.user = { id: 'admin', permissionsSlugs: [], isSuperAdmin: true };
    req.flash = jest.fn();
    next();
  });
  app.use(mount, router);
  return app;
};

describe('csrfGuard', () => {
  const { csrfGuard } = require('../src/config/csrf_guard');
  const app = express();
  app.use(csrfGuard({ skipPrefixes: ['/api/v1'] }));
  app.post('/souvenir/delete/1', (req, res) => res.send('deleted'));
  app.post('/api/v1/survey/submit', (req, res) => res.send('api'));
  app.get('/souvenir', (req, res) => res.send('list'));

  it('blocks a dashboard POST coming from another site', async () => {
    const res = await request(app).post('/souvenir/delete/1').set('Origin', 'https://evil.example');
    expect(res.status).toBe(403);
  });

  it('blocks a look-alike host and a null origin', async () => {
    const lookAlike = await request(app).post('/souvenir/delete/1')
      .set('Host', 'dash.example.com').set('Origin', 'https://dash.example.com.evil.io');
    expect(lookAlike.status).toBe(403);
    const nullOrigin = await request(app).post('/souvenir/delete/1').set('Origin', 'null');
    expect(nullOrigin.status).toBe(403);
  });

  it('allows a POST from the dashboard itself (Origin or Referer)', async () => {
    const byOrigin = await request(app).post('/souvenir/delete/1')
      .set('Host', 'dash.example.com').set('Origin', 'https://dash.example.com');
    expect(byOrigin.status).toBe(200);
    const byReferer = await request(app).post('/souvenir/delete/1')
      .set('Host', 'dash.example.com').set('Referer', 'https://dash.example.com/souvenir');
    expect(byReferer.status).toBe(200);
  });

  it('leaves GET requests and the token-based API alone', async () => {
    expect((await request(app).get('/souvenir').set('Origin', 'https://evil.example')).status).toBe(200);
    expect((await request(app).post('/api/v1/survey/submit').set('Origin', 'https://app.example')).status).toBe(200);
  });
});

describe('secret check', () => {
  const { checkSecrets } = require('../src/config/secret_check');

  it('flags a short shared secret', () => {
    const problems = checkSecrets({ SECRET_KEY: 'secret' });
    expect(problems.join(' ')).toMatch(/shorter than 32/);
    expect(problems.join(' ')).toMatch(/share one secret/);
  });

  it('accepts long, separate secrets', () => {
    expect(checkSecrets({
      SESSION_SECRET: 'a'.repeat(40),
      JWT_SECRET: 'b'.repeat(40),
    })).toEqual([]);
  });
});

describe('default passwords', () => {
  it('new accounts get a random password, not 12345678 / P4ssw0rd', async () => {
    const bcrypt = require('bcryptjs');
    const { randomPasswordHash } = require('../src/config/password');
    const a = await randomPasswordHash();
    const b = await randomPasswordHash();
    expect(a).not.toBe(b);
    expect(await bcrypt.compare('12345678', a)).toBe(false);
    expect(await bcrypt.compare('P4ssw0rd', a)).toBe(false);
  });
});

describe('souvenir delete', () => {
  it('deletes claims and the souvenir in one transaction', async () => {
    const conn = makeConnection();
    const app = mountRouter('../src/router/souvenir', '/souvenir-dash', conn);
    const res = await request(app).post('/souvenir-dash/delete/7');
    expect(res.status).toBe(302);
    const sql = conn.calls.map(([text]) => text);
    expect(sql).toEqual([
      'BEGIN',
      'DELETE FROM tbl_user_souvenir WHERE souvenir_id = $1',
      'DELETE FROM tbl_souvenir WHERE id = $1',
      'COMMIT',
    ]);
    expect(conn.release).toHaveBeenCalled();
  });

  it('rolls back when a delete fails', async () => {
    const conn = makeConnection((text) => (text.startsWith('DELETE FROM tbl_souvenir') ? new Error('boom') : undefined));
    const app = mountRouter('../src/router/souvenir', '/souvenir-dash', conn);
    await request(app).post('/souvenir-dash/delete/7');
    const sql = conn.calls.map(([text]) => text);
    expect(sql).toContain('ROLLBACK');
    expect(sql).not.toContain('COMMIT');
  });
});

describe('storage cleanup', () => {
  const loadUploadConfig = (send) => {
    jest.resetModules();
    jest.doMock('../src/config/s3_config', () => ({ send }));
    return require('../src/config/upload_configuration');
  };

  it('deletes only keys the app writes', async () => {
    const send = jest.fn().mockResolvedValue({});
    const { deleteFiles } = loadUploadConfig(send);
    const count = await deleteFiles([
      'news_gallery/a.jpg', 'thumbnails/a_thumb.jpg', 'news_gallery/a.jpg',
      'https://cdn.example/news_gallery/b.jpg', 'news_gallery/../secret', 'other/c.jpg', null,
    ]);
    expect(count).toBe(2);
    expect(send).toHaveBeenCalledTimes(1);
    expect(send.mock.calls[0][0].input.Delete.Objects).toEqual([
      { Key: 'news_gallery/a.jpg' }, { Key: 'thumbnails/a_thumb.jpg' },
    ]);
  });

  it('never throws from the quiet variant', async () => {
    const { deleteFilesQuietly } = loadUploadConfig(jest.fn().mockRejectedValue(new Error('s3 down')));
    jest.spyOn(console, 'error').mockImplementation(() => {});
    await expect(deleteFilesQuietly(['news_gallery/a.jpg'])).resolves.toBeUndefined();
  });

  it('gallery update removes deleted images from S3 after COMMIT', async () => {
    const order = [];
    const deleteFilesQuietly = jest.fn(async (keys) => { order.push(['s3', keys]); });
    const conn = makeConnection((text) => {
      order.push(['sql', text]);
      if (text.startsWith('SELECT image, thumbnail FROM tbl_news_gallery_image WHERE id')) {
        return { rowCount: 1, rows: [{ image: 'news_gallery/old.jpg', thumbnail: 'thumbnails/old_thumb.jpg' }] };
      }
      return undefined;
    });
    const app = mountRouter('../src/router/news_gallery', '/news_gallery', conn, () => {
      jest.doMock('../src/config/upload_configuration', () => ({ uploadWithThumbnail: jest.fn(), deleteFilesQuietly }));
    });
    jest.spyOn(console, 'log').mockImplementation(() => {});
    const res = await request(app).post('/news_gallery/update/5').send({
      program_id: '1', title_id: 'a', title_en: 'a', description_id: 'a', description_en: 'a',
      deleted_images: JSON.stringify(['11']),
    });
    expect(res.status).toBe(200);
    const commitAt = order.findIndex(([kind, text]) => kind === 'sql' && text === 'COMMIT');
    const s3At = order.findIndex(([kind, keys]) => kind === 's3' && keys.includes('news_gallery/old.jpg'));
    expect(commitAt).toBeGreaterThan(-1);
    expect(s3At).toBeGreaterThan(commitAt);
    expect(order[s3At][1]).toEqual(['news_gallery/old.jpg', 'thumbnails/old_thumb.jpg']);
  });

  it('gallery update keeps S3 files when it rolls back', async () => {
    const deleteFilesQuietly = jest.fn(async () => {});
    const conn = makeConnection((text) => {
      if (text.startsWith('SELECT image, thumbnail')) {
        return { rowCount: 1, rows: [{ image: 'news_gallery/old.jpg', thumbnail: 'thumbnails/old_thumb.jpg' }] };
      }
      if (text.startsWith('UPDATE tbl_news_gallery SET')) return new Error('db down');
      return undefined;
    });
    const app = mountRouter('../src/router/news_gallery', '/news_gallery', conn, () => {
      jest.doMock('../src/config/upload_configuration', () => ({ uploadWithThumbnail: jest.fn(), deleteFilesQuietly }));
    });
    jest.spyOn(console, 'log').mockImplementation(() => {});
    jest.spyOn(console, 'error').mockImplementation(() => {});
    await request(app).post('/news_gallery/update/5').send({
      program_id: '1', title_id: 'a', title_en: 'a', description_id: 'a', description_en: 'a',
      deleted_images: JSON.stringify(['11']),
    });
    const removed = deleteFilesQuietly.mock.calls.flatMap(([keys]) => keys);
    expect(removed).not.toContain('news_gallery/old.jpg');
  });
});

describe('import workbook', () => {
  const buildWorkbook = () => {
    const header = ['TDC Participant List'];
    header[8] = 'PASS-A'; header[9] = 'PASS-B'; header[10] = 'PASS-C'; header[11] = 'PASS-D'; header[12] = 'PASS-E';
    const row2 = []; row2[13] = 'PASS-SPOUSE';
    const participant = [];
    participant[4] = 'TDC-1'; participant[5] = 'Budi'; participant[8] = 'O'; participant[11] = 'O';
    participant[28] = 'Gate 3'; participant[29] = 'Seat 12';
    const rows = [header, [], row2, [], participant];
    const wb = xlsx.utils.book_new();
    xlsx.utils.book_append_sheet(wb, xlsx.utils.aoa_to_sheet(rows), 'Sheet1');
    return wb;
  };

  it('reads programs, spouse program and participant rows', () => {
    const { readImportWorkbook } = require('../src/config/helpers');
    const { listProgram, listUser, spouseAccessPass } = readImportWorkbook(buildWorkbook());
    expect(listProgram).toEqual(['PASS-A', 'PASS-B', 'PASS-C', 'PASS-D', 'PASS-E']);
    expect(spouseAccessPass).toBe('PASS-SPOUSE');
    expect(listUser).toHaveLength(1);
    expect(listUser[0][5]).toBe('Budi');
  });

  it('keeps column slots when a program is missing from the DB', () => {
    const { buildProgramMap } = require('../src/config/helpers');
    const map = buildProgramMap(['A', 'B', 'C'], [{ rows: [{ id: 1 }] }, { rows: [] }, { rows: [{ id: 3 }] }]);
    expect([...map.entries()]).toEqual([['A', 1], ['B', null], ['C', 3]]);
  });

  it('per-program import touches only that program', async () => {
    const { processPrograms } = require('../src/config/helpers');
    const conn = makeConnection((text) => {
      if (text.startsWith('SELECT id, checkin_date')) return { rowCount: 0, rows: [] };
      if (text.startsWith('SELECT * FROM tbl_survey')) return { rowCount: 0, rows: [] };
      return undefined;
    });
    const row = [];
    row[8] = 'O'; row[11] = 'O'; row[28] = 'Gate 3'; row[29] = 'Seat 12';
    const programMap = new Map([['A', 1], ['B', 2], ['C', 3], ['D', 4], ['E', 5]]);
    await processPrograms(conn, 'user-1', row, programMap, 4);
    const inserts = conn.calls.filter(([text]) => text.startsWith('INSERT INTO tbl_user_program'));
    expect(inserts).toHaveLength(1);
    expect(inserts[0][1]).toEqual(['user-1', 4, 'Gate 3', 'Seat 12']);
    expect(conn.calls.some(([text]) => text.startsWith('DELETE'))).toBe(false);
  });

  it('rejects a file whose header does not list the program', async () => {
    const conn = makeConnection((text) => {
      if (text.startsWith('SELECT id, title FROM tbl_programs')) return { rowCount: 1, rows: [{ id: 99, title: 'Gala' }] };
      if (text.startsWith('SELECT id FROM tbl_programs WHERE access_pass')) return { rowCount: 1, rows: [{ id: 1 }] };
      return undefined;
    });
    const wb = buildWorkbook();
    const buffer = xlsx.write(wb, { type: 'buffer', bookType: 'xlsx' });
    const fileUpload = require('express-fileupload');
    jest.resetModules();
    jest.doMock('../src/config/connect', () => ({ connect: jest.fn().mockResolvedValue(conn), query: conn.query }));
    jest.doMock('../src/config/upload_file', () => jest.fn().mockResolvedValue());
    jest.doMock('xlsx', () => ({ ...jest.requireActual('xlsx'), readFile: () => wb }));
    const router = require('../src/router/programs');
    const app = express();
    app.use(fileUpload());
    const flash = jest.fn();
    app.use((req, res, next) => { req.user = { id: 'admin', isSuperAdmin: true }; req.flash = flash; next(); });
    app.use('/programs-dash', router);
    const res = await request(app).post('/programs-dash/import-participant/99')
      .attach('file', buffer, { filename: 'peserta.xlsx', contentType: 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet' });
    expect(res.status).toBe(302);
    expect(flash).toHaveBeenCalledWith('failure', expect.stringMatching(/not one of the programs/));
    expect(conn.calls.some(([text]) => text === 'BEGIN')).toBe(false);
  });
});
