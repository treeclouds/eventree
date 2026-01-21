describe('Programs Controller', () => {
  let programsController;
  let mockPool;
  let mockConnect;
  let req, res, next;

  beforeEach(() => {
    ({ mockPool, mockConnection: mockConnect } = global.createMockPool());
    
    jest.mock('../../src/config/connect', () => mockPool);
    jest.resetModules();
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
      send: jest.fn().mockReturnThis()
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

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 1 }) // BEGIN
        .mockResolvedValueOnce({ rows: mockPrograms }) // SELECT
        .mockResolvedValueOnce({ rowCount: 1 }); // COMMIT

      await programsController.list(req, res, next);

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

  describe('checkinProgram', () => {
    it('should checkin user to program successfully', async () => {
      req.params = { qr_result: 'ABC123' };

      const mockProgram = { id: 10 };
      const mockUserProgram = { id: 100 };
      const mockSurvey = { id: 50 };

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 1 }) // BEGIN
        .mockResolvedValueOnce({ rowCount: 1, rows: [mockProgram] }) // Check access pass with FOR UPDATE
        .mockResolvedValueOnce({ rowCount: 1, rows: [mockUserProgram] }) // Check user program with FOR UPDATE
        .mockResolvedValueOnce({ rowCount: 1 }) // Update checkin
        .mockResolvedValueOnce({ rowCount: 1, rows: [mockSurvey] }) // Check survey with FOR UPDATE
        .mockResolvedValueOnce({ rowCount: 1 }) // Update survey status
        .mockResolvedValueOnce({ rowCount: 1 }); // COMMIT

      await programsController.checkinProgram(req, res);

      expect(mockConnect.query).toHaveBeenCalledWith('BEGIN');
      expect(mockConnect.query).toHaveBeenCalledWith('COMMIT');
      expect(res.status).toHaveBeenCalledWith(200);
      expect(res.send).toHaveBeenCalledWith({
        status: true,
        message: 'SUCCESS'
      });
    });

    it('should reject invalid access pass', async () => {
      req.params = { qr_result: 'INVALID' };

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 1 }) // BEGIN
        .mockResolvedValueOnce({ rowCount: 0, rows: [] }) // Invalid access pass
        .mockResolvedValueOnce({ rowCount: 1 }); // ROLLBACK

      await programsController.checkinProgram(req, res);

      expect(mockConnect.query).toHaveBeenCalledWith('ROLLBACK');
      expect(res.status).toHaveBeenCalledWith(403);
      expect(res.send).toHaveBeenCalledWith({
        status: false,
        message: 'Access pass not registered!'
      });
    });

    it('should reject non-participant users', async () => {
      req.params = { qr_result: 'ABC123' };

      const mockProgram = { id: 10 };

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 1 }) // BEGIN
        .mockResolvedValueOnce({ rowCount: 1, rows: [mockProgram] }) // Valid access pass
        .mockResolvedValueOnce({ rowCount: 0, rows: [] }) // User not in program
        .mockResolvedValueOnce({ rowCount: 1 }); // ROLLBACK

      await programsController.checkinProgram(req, res);

      expect(mockConnect.query).toHaveBeenCalledWith('ROLLBACK');
      expect(res.status).toHaveBeenCalledWith(403);
      expect(res.send).toHaveBeenCalledWith({
        status: false,
        message: "You're not a participant of this program!"
      });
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
  });
});
