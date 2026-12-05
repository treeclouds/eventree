describe('Survey Controller', () => {
  let surveyController;
  let mockPool;
  let mockConnect;
  let req, res, next;

  beforeEach(() => {
    ({ mockPool, mockConnection: mockConnect } = global.createMockPool());
    
    jest.resetModules();
    jest.doMock('../src/config/connect', () => mockPool);
    surveyController = require('../src/resources/survey/survey.controller');

    req = {
      body: {},
      params: {},
      query: {},
      user: { id: 1 }
    };
    
    res = {
      status: jest.fn().mockReturnThis(),
      send: jest.fn().mockReturnThis()
    };
    
    next = jest.fn();
  });

  describe('getAvailable', () => {
    it('should return count of available surveys', async () => {
      mockConnect.query
        .mockResolvedValueOnce({ rows: [{ total: '5' }] });

      await surveyController.getAvailable(req, res, next);

      expect(res.status).toHaveBeenCalledWith(200);
      expect(res.send).toHaveBeenCalledWith({
        status: true,
        message: 'SUCCESS',
        count: '5',
        thumbnail: 'souvenir.jpeg'
      });
      expect(mockConnect.release).toHaveBeenCalled();
    });

    it('should handle database errors', async () => {
      mockConnect.query
        .mockRejectedValueOnce(new Error('DB Error'));

      await surveyController.getAvailable(req, res, next);

      expect(res.status).toHaveBeenCalledWith(500);
      expect(mockConnect.release).toHaveBeenCalled();
    });
  });

  describe('getList', () => {
    it('should return list of pending and available surveys', async () => {
      req.query = { lang: 'en' };

      const mockPending = [
        { id: 1, status: 'PENDING', program_name: 'Program 1' }
      ];

      const mockAvailable = [
        { id: 2, status: 'AVAILABLE', program_name: 'Program 2' },
        { id: 3, status: 'COMPLETED', program_name: 'Program 3' }
      ];

      mockConnect.query
        .mockResolvedValueOnce({ rows: mockPending })
        .mockResolvedValueOnce({ rows: mockAvailable });

      await surveyController.getList(req, res, next);

      expect(res.status).toHaveBeenCalledWith(200);
      expect(res.send).toHaveBeenCalledWith({
        status: true,
        message: 'SUCCESS',
        data: {
          pending: mockPending,
          available: mockAvailable
        }
      });
      expect(mockConnect.release).toHaveBeenCalled();
    });
  });

  describe('getDetail', () => {
    it('should return survey details with questions', async () => {
      req.params = { id: '1' };
      req.query = { lang: 'en' };

      const mockSurvey = {
        program_name: 'Test Program',
        program_image: 'image.jpg',
        is_mandatory: true
      };

      const mockUserSurvey = { status: 'AVAILABLE' };

      const mockQuestions = [
        {
          id: 1,
          question: 'How was the event?',
          options: ['Excellent', 'Good', 'Average'],
          type: 'select_option'
        },
        {
          id: 2,
          question: 'Any comments?',
          options: null,
          type: 'free_text'
        }
      ];

      mockConnect.query
        .mockResolvedValueOnce({ rows: [mockSurvey] })
        .mockResolvedValueOnce({ rowCount: 1, rows: [mockUserSurvey] })
        .mockResolvedValueOnce({ rows: mockQuestions });

      await surveyController.getDetail(req, res, next);

      expect(res.status).toHaveBeenCalledWith(200);
      expect(res.send).toHaveBeenCalledWith({
        status: true,
        message: 'SUCCESS',
        data: {
          survey: mockSurvey,
          question: mockQuestions,
          status: 'AVAILABLE'
        }
      });
      expect(mockConnect.release).toHaveBeenCalled();
    });
  });

  describe('submitAnswer - Transaction Handling', () => {
    // Answer queries by SQL text so the tests don't depend on call order.
    const routeQueries = ({ userSurvey = [{ id: 'us1', status: 'AVAILABLE' }], validQuestions = [], failInsert = false } = {}) => {
      mockConnect.query.mockImplementation((sql) => {
        if (sql.includes('FROM tbl_user_survey') && sql.includes('FOR UPDATE')) {
          return Promise.resolve({ rowCount: userSurvey.length, rows: userSurvey });
        }
        if (sql.includes('FROM tbl_survey_question')) {
          return Promise.resolve({ rowCount: validQuestions.length, rows: validQuestions });
        }
        if (sql.includes('INSERT INTO tbl_survey_answer') && failInsert) {
          return Promise.reject(new Error('Insert failed'));
        }
        return Promise.resolve({ rowCount: 1, rows: [] });
      });
    };
    const answerInserts = () => mockConnect.query.mock.calls.filter(([sql]) => sql.includes('INSERT INTO tbl_survey_answer'));

    it('should submit survey answers with transaction', async () => {
      req.params = { id: '1' };
      req.body = { answer: [{ id: 1, value: 'Excellent' }, { id: 2, value: 'Great event!' }] };
      routeQueries({ validQuestions: [{ id: 1 }, { id: 2 }] });

      await surveyController.submitAnswer(req, res, next);

      expect(mockConnect.query).toHaveBeenCalledWith('BEGIN');
      expect(answerInserts()).toHaveLength(2);
      expect(mockConnect.query).toHaveBeenCalledWith('COMMIT');
      expect(res.status).toHaveBeenCalledWith(200);
      expect(res.send).toHaveBeenCalledWith({ status: true, message: 'SUCCESS' });
      expect(mockConnect.release).toHaveBeenCalled();
    });

    it('should reject resubmitting a COMPLETED survey (409)', async () => {
      req.params = { id: '1' };
      req.body = { answer: [{ id: 1, value: 'Again' }] };
      routeQueries({ userSurvey: [{ id: 'us1', status: 'COMPLETED' }], validQuestions: [{ id: 1 }] });

      await surveyController.submitAnswer(req, res, next);

      expect(answerInserts()).toHaveLength(0);
      expect(mockConnect.query).toHaveBeenCalledWith('ROLLBACK');
      expect(res.status).toHaveBeenCalledWith(409);
      expect(mockConnect.release).toHaveBeenCalled();
    });

    it('should reject a survey that is not assigned to the user (403)', async () => {
      req.params = { id: '1' };
      req.body = { answer: [{ id: 1, value: 'x' }] };
      routeQueries({ userSurvey: [], validQuestions: [{ id: 1 }] });

      await surveyController.submitAnswer(req, res, next);

      expect(answerInserts()).toHaveLength(0);
      expect(res.status).toHaveBeenCalledWith(403);
    });

    it('should lock the user survey row before checking it', async () => {
      req.params = { id: '1' };
      req.body = { answer: [{ id: 1, value: 'x' }] };
      routeQueries({ validQuestions: [{ id: 1 }] });

      await surveyController.submitAnswer(req, res, next);

      const lock = mockConnect.query.mock.calls.find(([sql]) => sql.includes('tbl_user_survey') && sql.includes('FOR UPDATE'));
      expect(lock).toBeDefined();
      expect(lock[1]).toEqual(['1', req.user.id]);
    });

    it('should validate answer format', async () => {
      req.params = { id: '1' };
      req.body = { answer: 'invalid' };

      await surveyController.submitAnswer(req, res, next);

      expect(res.status).toHaveBeenCalledWith(400);
      expect(res.send).toHaveBeenCalledWith({ status: false, message: 'Invalid answer format' });
      expect(mockConnect.release).toHaveBeenCalled();
    });

    it('should rollback on invalid question IDs', async () => {
      req.params = { id: '1' };
      req.body = { answer: [{ id: 1, value: 'Answer 1' }, { id: 999, value: 'Answer 2' }] };
      routeQueries({ validQuestions: [{ id: 1 }] });

      await surveyController.submitAnswer(req, res, next);

      expect(mockConnect.query).toHaveBeenCalledWith('ROLLBACK');
      expect(res.status).toHaveBeenCalledWith(400);
      expect(res.send).toHaveBeenCalledWith({ status: false, message: 'Invalid question IDs provided' });
      expect(mockConnect.release).toHaveBeenCalled();
    });

    it('should rollback on empty answer values', async () => {
      req.params = { id: '1' };
      req.body = { answer: [{ id: 1, value: 'Valid answer' }, { id: 2, value: '   ' }] };
      routeQueries({ validQuestions: [{ id: 1 }, { id: 2 }] });

      await surveyController.submitAnswer(req, res, next);

      expect(mockConnect.query).toHaveBeenCalledWith('ROLLBACK');
      expect(mockConnect.query).not.toHaveBeenCalledWith('COMMIT');
      expect(res.status).toHaveBeenCalledWith(400);
      expect(res.send).toHaveBeenCalledWith({ status: false, message: expect.stringContaining('Answer required') });
    });

    it('should rollback on database error during insert', async () => {
      req.params = { id: '1' };
      req.body = { answer: [{ id: 1, value: 'Answer' }] };
      routeQueries({ validQuestions: [{ id: 1 }], failInsert: true });

      await surveyController.submitAnswer(req, res, next);

      expect(mockConnect.query).toHaveBeenCalledWith('ROLLBACK');
      expect(res.status).toHaveBeenCalledWith(500);
      expect(mockConnect.release).toHaveBeenCalled();
    });
  });

  describe('getSurveyProgress', () => {
    it('should return numeric progress and souvenir eligibility', async () => {
      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 1, rows: [{ claimed: false }] })
        .mockResolvedValueOnce({ rows: [{ total_mandatory: 5, total_completed: 5 }] });

      await surveyController.getSurveyProgress(req, res, next);

      expect(res.status).toHaveBeenCalledWith(200);
      expect(res.send).toHaveBeenCalledWith({
        status: true,
        message: 'SUCCESS',
        result: {
          total_mandatory: 5,
          total_completed: 5,
          status_completed: true,
          souvenir_claimed: false,
          souvenir_eligible: true
        }
      });
      // Only mandatory surveys are counted, as integers.
      const progressSql = mockConnect.query.mock.calls[1][0];
      expect(progressSql).toContain('is_required = TRUE');
      expect(progressSql).toContain('::int');
      expect(mockConnect.release).toHaveBeenCalled();
    });

    it('compares numbers, not strings (10 completed of 9 is complete)', async () => {
      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 0, rows: [] })
        .mockResolvedValueOnce({ rows: [{ total_mandatory: 9, total_completed: 10 }] });

      await surveyController.getSurveyProgress(req, res, next);

      expect(res.send).toHaveBeenCalledWith(expect.objectContaining({
        result: expect.objectContaining({ status_completed: true, souvenir_eligible: false })
      }));
    });

    it('should indicate incomplete surveys', async () => {
      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 0, rows: [] })
        .mockResolvedValueOnce({ rows: [{ total_mandatory: 5, total_completed: 3 }] });

      await surveyController.getSurveyProgress(req, res, next);

      expect(res.send).toHaveBeenCalledWith(expect.objectContaining({
        result: expect.objectContaining({ status_completed: false, souvenir_eligible: false })
      }));
    });
  });
});
