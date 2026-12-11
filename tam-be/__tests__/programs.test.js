describe('Programs Controller', () => {
  let programsController;
  let mockPool;
  let mockConnect;
  let req, res, next;

  beforeEach(() => {
    ({ mockPool, mockConnection: mockConnect } = global.createMockPool());
    
    jest.resetModules();
    jest.doMock('../src/config/connect', () => mockPool);
    programsController = require('../src/resources/programs/programs.controller');

    req = {
      body: {},
      params: {},
      query: {},
      user: { id: 1 },
      files: null
    };
    
    res = {
      status: jest.fn().mockReturnThis(),
      send: jest.fn().mockReturnThis(),
      json: jest.fn().mockReturnThis()
    };
    
    next = jest.fn();
  });

  describe('list', () => {
    it('should return list of programs with dress codes', async () => {
      const mockPrograms = [
        {
          id: 1,
          title: 'Opening Ceremony',
          dress_code_en: 'Formal',
          dress_code_image: 'formal.jpg'
        },
        {
          id: 2,
          title: 'Gala Dinner',
          dress_code_en: 'Black Tie',
          dress_code_image: 'blacktie.jpg'
        }
      ];

      // Read-only: no BEGIN/COMMIT around the SELECT.
      mockConnect.query.mockResolvedValueOnce({ rows: mockPrograms });

      await programsController.list(req, res, next);

      expect(mockConnect.query).not.toHaveBeenCalledWith('BEGIN');

      expect(res.status).toHaveBeenCalledWith(200);
      expect(res.send).toHaveBeenCalledWith({
        status: true,
        message: 'SUCCESS',
        result: mockPrograms
      });
      expect(mockConnect.release).toHaveBeenCalled();
    });
  });

  describe('myProgram', () => {
    it('should return user programs with pagination', async () => {
      req.query = { lang: 'en', page: 1, limit: 20 };

      const mockPrograms = [
        {
          program_name: 'Opening Ceremony',
          program_description: 'Welcome event',
          date: 'Mon, 20 Nov 2025',
          time: '09:00 - 11:00',
          location: 'Main Hall',
          status: true
        }
      ];

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 1 }) // BEGIN
        .mockResolvedValueOnce({ rows: mockPrograms }) // Programs query
        .mockResolvedValueOnce({ rows: [{ count: '5' }] }) // Count query
        .mockResolvedValueOnce({ rowCount: 1 }); // COMMIT

      await programsController.myProgram(req, res, next);

      expect(res.status).toHaveBeenCalledWith(200);
      expect(res.send).toHaveBeenCalledWith({
        status: true,
        message: 'SUCCESS',
        result: mockPrograms,
        pagination: {
          currentPage: 1,
          totalPages: 1,
          totalItems: 5,
          itemsPerPage: 20
        }
      });
      expect(mockConnect.release).toHaveBeenCalled();
    });

    it('should handle database deadlock gracefully', async () => {
      req.query = { lang: 'en' };

      const deadlockError = new Error('Deadlock detected');
      deadlockError.code = '40P01';

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 1 }) // BEGIN
        .mockRejectedValueOnce(deadlockError) // Deadlock error
        .mockResolvedValueOnce({ rowCount: 1 }); // ROLLBACK

      await programsController.myProgram(req, res, next);

      expect(mockConnect.query).toHaveBeenCalledWith('ROLLBACK');
      expect(res.status).toHaveBeenCalledWith(409);
      expect(res.send).toHaveBeenCalledWith({
        status: false,
        message: 'Please try again in a moment'
      });
      expect(mockConnect.release).toHaveBeenCalled();
    });
  });

  describe('myProgram - injection and ordering', () => {
    const programSql = () => mockConnect.query.mock.calls.find(([sql]) => sql.includes('ranked_programs'))[0];

    beforeEach(() => {
      mockConnect.query.mockImplementation((sql) => Promise.resolve(
        sql.includes('COUNT(*)') ? { rows: [{ count: '0' }] } : { rowCount: 0, rows: [] }
      ));
    });

    it('only allows id/en in the lang column name', async () => {
      req.query = { lang: "en AS x,(SELECT pg_sleep(3)) AS y,tbl_programs.title_en" };

      await programsController.myProgram(req, res, next);

      expect(programSql()).toContain('tbl_programs.title_en AS program_name');
      expect(programSql()).not.toContain('pg_sleep');
      expect(res.status).toHaveBeenCalledWith(200);
    });

    it('does not send the venue access pass to the phone', async () => {
      req.query = { lang: 'en' };

      await programsController.myProgram(req, res, next);

      expect(programSql()).not.toContain('tbl_programs.access_pass');
    });

    it('sorts by the real date and time, not the formatted text', async () => {
      req.query = { lang: 'id' };

      await programsController.myProgram(req, res, next);

      expect(programSql()).toContain('tbl_programs.title_id AS program_name');
      expect(programSql()).toContain('ORDER BY sort_date ASC NULLS LAST, sort_time ASC NULLS LAST');
    });
  });

  describe('checkinProgram', () => {
    const route = ({ program = [{ id: 10, is_closed: false }], participant = [{ id: 5 }] } = {}) => {
      mockConnect.query.mockImplementation((sql) => {
        if (sql.includes('FROM tbl_programs') && sql.includes('access_pass')) {
          return Promise.resolve({ rowCount: program.length, rows: program });
        }
        if (sql.includes('FROM tbl_user_program')) {
          return Promise.resolve({ rowCount: participant.length, rows: participant });
        }
        return Promise.resolve({ rowCount: 1, rows: [] });
      });
    };

    it('checks in and opens only surveys that are not COMPLETED', async () => {
      req.params = { qr_result: 'PASS123' };
      route();

      await programsController.checkinProgram(req, res);

      const surveyUpdate = mockConnect.query.mock.calls.find(([sql]) => sql.includes('UPDATE tbl_user_survey'));
      expect(surveyUpdate[0]).toContain("status = 'AVAILABLE'");
      expect(surveyUpdate[0]).toContain("IS DISTINCT FROM 'COMPLETED'");
      expect(surveyUpdate[1]).toEqual([1, 10]);
      expect(mockConnect.query).toHaveBeenCalledWith('COMMIT');
      expect(res.json).toHaveBeenCalledWith({ status: true, message: 'SUCCESS' });
      expect(mockConnect.release).toHaveBeenCalled();
    });

    it('rejects an unknown access pass', async () => {
      req.params = { qr_result: 'NOPE' };
      route({ program: [] });

      await programsController.checkinProgram(req, res);

      expect(mockConnect.query).toHaveBeenCalledWith('ROLLBACK');
      expect(res.json).toHaveBeenCalledWith({ status: false, message: 'Access pass not registered!' });
      expect(mockConnect.release).toHaveBeenCalled();
    });

    it('rejects a QR of another program than the one on screen', async () => {
      req.params = { qr_result: 'PASS123' };
      req.query = { program_id: '99' };
      route();

      await programsController.checkinProgram(req, res);

      expect(res.json).toHaveBeenCalledWith({ status: false, message: 'QR Code is not valid.' });
      expect(mockConnect.query.mock.calls.some(([sql]) => sql.includes('SET checkin_date'))).toBe(false);
    });

    it('accepts the QR of the program on screen, keeps the first check-in time and does not lock the program row', async () => {
      req.params = { qr_result: 'PASS123' };
      req.query = { program_id: '10' };
      route();

      await programsController.checkinProgram(req, res);

      const programSql = mockConnect.query.mock.calls.find(([sql]) => sql.includes('FROM tbl_programs'))[0];
      expect(programSql).not.toContain('FOR UPDATE');
      const checkin = mockConnect.query.mock.calls.find(([sql]) => sql.includes('SET checkin_date'))[0];
      expect(checkin).toContain('COALESCE(checkin_date, NOW())');
      expect(res.json).toHaveBeenCalledWith({ status: true, message: 'SUCCESS' });
    });

    it('rejects a closed program', async () => {
      req.params = { qr_result: 'PASS123' };
      route({ program: [{ id: 10, is_closed: true }] });

      await programsController.checkinProgram(req, res);

      expect(res.status).toHaveBeenCalledWith(403);
    });

    it('rejects users who are not participants', async () => {
      req.params = { qr_result: 'PASS123' };
      route({ participant: [] });

      await programsController.checkinProgram(req, res);

      expect(res.json).toHaveBeenCalledWith({ status: false, message: "You're not a participant of this program!" });
      expect(mockConnect.query).not.toHaveBeenCalledWith(expect.stringContaining('UPDATE tbl_user_survey'), expect.anything());
    });
  });

  describe('checkinUpnextProgram', () => {
    it('requires the scanned QR to be a real program', async () => {
      req.params = { qr_result: 'NOPE' };
      mockConnect.query.mockImplementation((sql) => Promise.resolve(
        sql.includes('access_pass = $1') ? { rowCount: 0, rows: [] } : { rowCount: 1, rows: [] }
      ));

      await programsController.checkinUpnextProgram(req, res);

      expect(res.send).toHaveBeenCalledWith({ status: false, message: 'Access pass not registered!' });
      expect(mockConnect.query).not.toHaveBeenCalledWith(expect.stringContaining('UPDATE tbl_user_program'), expect.anything());
    });

    it("checks in to the user's next program after the scanned one", async () => {
      req.params = { qr_result: 'PASS123' };
      mockConnect.query.mockImplementation((sql) => {
        if (sql.includes('access_pass = $1')) return Promise.resolve({ rowCount: 1, rows: [{ id: 10, date: '2026-05-01', start_time: '09:00+07' }] });
        if (sql.includes('JOIN tbl_user_program')) return Promise.resolve({ rowCount: 1, rows: [{ id: 11 }] });
        if (sql.includes('FROM tbl_user_program')) return Promise.resolve({ rowCount: 1, rows: [{ id: 99 }] });
        return Promise.resolve({ rowCount: 1, rows: [] });
      });

      await programsController.checkinUpnextProgram(req, res);

      const next = mockConnect.query.mock.calls.find(([sql]) => sql.includes('JOIN tbl_user_program'));
      expect(next[1]).toEqual([1, 10, '2026-05-01', '09:00+07']);
      const checkin = mockConnect.query.mock.calls.find(([sql]) => sql.includes('UPDATE tbl_user_program'));
      expect(checkin[1]).toEqual([11, 1]);
      expect(res.send).toHaveBeenCalledWith({ status: true, message: 'SUCCESS' });
    });
  });

  describe('addParticipant', () => {
    it('should add participant to program', async () => {
      req.params = { id: '10' };
      req.body = {
        user_id: '1',
        venue_gate: 'A',
        venue_seat: '101'
      };

      const mockUser = { id: 1, fullname: 'John Doe' };

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 1, rows: [mockUser] }) // Check user
        .mockResolvedValueOnce({ rowCount: 1 }); // Insert

      await programsController.addParticipant(req, res, next);

      expect(mockConnect.query).toHaveBeenCalledWith(
        expect.stringContaining('INSERT INTO tbl_user_program'),
        expect.arrayContaining(['1', '10', 'A', '101', expect.any(String)])
      );
      expect(res.status).toHaveBeenCalledWith(200);
      expect(mockConnect.release).toHaveBeenCalled();
    });

    it('should prevent SQL injection in user_id', async () => {
      req.params = { id: '10' };
      req.body = {
        user_id: "'; DROP TABLE tbl_users; --",
        venue_gate: 'A',
        venue_seat: '101'
      };

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 0, rows: [] }); // User not found

      await programsController.addParticipant(req, res, next);

      // Verify parameterized query was used
      expect(mockConnect.query).toHaveBeenCalledWith(
        expect.stringContaining('$1'),
        [req.body.user_id]
      );
      expect(res.status).toHaveBeenCalledWith(403);
    });
  });

  describe('detail', () => {
    it('should return program details with dress code and rundown', async () => {
      req.params = { id: '1' };
      req.query = { lang: 'en' };

      const mockProgram = {
        title: 'Opening Ceremony',
        description: 'Welcome event',
        venue: 'Main Hall',
        date: 'Mon, 20 Nov 2025'
      };

      const mockDressCode = {
        title: 'Formal',
        dress_code_image: 'formal.jpg'
      };

      const mockDressCodeRules = {
        rules: 'No jeans, no sneakers'
      };

      const mockRules = {
        rules: 'Please arrive 30 minutes early'
      };

      const mockRundown = [
        { time: '09:00', activity: 'Registration' },
        { time: '10:00', activity: 'Opening Speech' }
      ];

      mockConnect.query
        .mockResolvedValueOnce({ rows: [mockProgram] })
        .mockResolvedValueOnce({ rows: [mockDressCode] })
        .mockResolvedValueOnce({ rows: [mockDressCodeRules] })
        .mockResolvedValueOnce({ rows: [mockRules] })
        .mockResolvedValueOnce({ rows: mockRundown });

      await programsController.detail(req, res, next);

      expect(res.status).toHaveBeenCalledWith(200);
      expect(res.send).toHaveBeenCalledWith({
        status: true,
        message: 'SUCCESS',
        data: mockProgram,
        dress_code: {
          dress_code_image: 'formal.jpg',
          title: 'Formal',
          dress_rules: 'No jeans, no sneakers'
        },
        rules: 'Please arrive 30 minutes early',
        rundown: mockRundown
      });
      expect(mockConnect.release).toHaveBeenCalled();
    });

    it('returns null dress rules instead of a 500 when there is no dress code', async () => {
      req.params = { id: '1' };
      req.query = { lang: 'en' };

      mockConnect.query
        .mockResolvedValueOnce({ rows: [{ title: 'Gala' }] })
        .mockResolvedValueOnce({ rows: [] })
        .mockResolvedValueOnce({ rows: [] })
        .mockResolvedValueOnce({ rows: [{ rules: null }] })
        .mockResolvedValueOnce({ rows: [] });

      await programsController.detail(req, res, next);

      expect(res.status).toHaveBeenCalledWith(200);
      expect(res.send).toHaveBeenCalledWith(expect.objectContaining({
        dress_code: { dress_code_image: null, title: null, dress_rules: null }
      }));
      const rundownSql = mockConnect.query.mock.calls[4][0];
      expect(rundownSql).toContain('ORDER BY tbl_program_rundown.start_time');
    });
  });
});
