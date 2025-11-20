describe('Survey Controller', () => {
  let surveyController;
  let mockPool;
  let mockConnect;
  let req, res, next;

  beforeEach(() => {
    ({ mockPool, mockConnection: mockConnect } = global.createMockPool());
    
    jest.mock('../../src/config/connect', () => mockPool);
    jest.resetModules();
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
    it('should submit survey answers with transaction', async () => {
      req.params = { id: '1' };
      req.body = {
        answer: [
          { id: 1, value: 'Excellent' },
          { id: 2, value: 'Great event!' }
        ]
      };

      const mockQuestions = {
        rowCount: 2,
        rows: [{ id: 1 }, { id: 2 }]
      };

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 1 }) // BEGIN
        .mockResolvedValueOnce(mockQuestions) // Validate questions
        .mockResolvedValueOnce({ rowCount: 1 }) // Insert answer 1
        .mockResolvedValueOnce({ rowCount: 1 }) // Insert answer 2
        .mockResolvedValueOnce({ rowCount: 1 }) // Update user_survey
        .mockResolvedValueOnce({ rowCount: 1 }); // COMMIT

      await surveyController.submitAnswer(req, res, next);

      expect(mockConnect.query).toHaveBeenCalledWith('BEGIN');
      expect(mockConnect.query).toHaveBeenCalledWith('COMMIT');
      expect(res.status).toHaveBeenCalledWith(200);
      expect(res.send).toHaveBeenCalledWith({
        status: true,
        message: 'SUCCESS'
      });
      expect(mockConnect.release).toHaveBeenCalled();
    });

    it('should validate answer format', async () => {
      req.params = { id: '1' };
      req.body = { answer: 'invalid' }; // Not an array

      await surveyController.submitAnswer(req, res, next);

      expect(res.status).toHaveBeenCalledWith(400);
      expect(res.send).toHaveBeenCalledWith({
        status: false,
        message: 'Invalid answer format'
      });
      expect(mockConnect.release).toHaveBeenCalled();
    });

    it('should rollback on invalid question IDs', async () => {
      req.params = { id: '1' };
      req.body = {
        answer: [
          { id: 1, value: 'Answer 1' },
          { id: 999, value: 'Answer 2' } // Invalid question ID
        ]
      };

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 1 }) // BEGIN
        .mockResolvedValueOnce({ rowCount: 1, rows: [{ id: 1 }] }) // Only 1 valid question
        .mockResolvedValueOnce({ rowCount: 1 }); // ROLLBACK

      await surveyController.submitAnswer(req, res, next);

      expect(mockConnect.query).toHaveBeenCalledWith('BEGIN');
      expect(mockConnect.query).toHaveBeenCalledWith('ROLLBACK');
      expect(res.status).toHaveBeenCalledWith(400);
      expect(res.send).toHaveBeenCalledWith({
        status: false,
        message: 'Invalid question IDs provided'
      });
      expect(mockConnect.release).toHaveBeenCalled();
    });

    it('should rollback on empty answer values', async () => {
      req.params = { id: '1' };
      req.body = {
        answer: [
          { id: 1, value: 'Valid answer' },
          { id: 2, value: '   ' } // Empty/whitespace answer
        ]
      };

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 1 }) // BEGIN
        .mockResolvedValueOnce({ rowCount: 2, rows: [{ id: 1 }, { id: 2 }] }) // Valid questions
        .mockResolvedValueOnce({ rowCount: 1 }) // Insert first answer
        .mockResolvedValueOnce({ rowCount: 1 }); // ROLLBACK

      await surveyController.submitAnswer(req, res, next);

      expect(mockConnect.query).toHaveBeenCalledWith('ROLLBACK');
      expect(res.status).toHaveBeenCalledWith(400);
      expect(res.send).toHaveBeenCalledWith({
        status: false,
        message: expect.stringContaining('Answer required')
      });
    });

    it('should rollback on database error during insert', async () => {
      req.params = { id: '1' };
      req.body = {
        answer: [
          { id: 1, value: 'Answer' }
        ]
      };

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 1 }) // BEGIN
        .mockResolvedValueOnce({ rowCount: 1, rows: [{ id: 1 }] }) // Valid question
        .mockRejectedValueOnce(new Error('Insert failed')) // Insert error
        .mockResolvedValueOnce({ rowCount: 1 }); // ROLLBACK

      await surveyController.submitAnswer(req, res, next);

      expect(mockConnect.query).toHaveBeenCalledWith('ROLLBACK');
      expect(res.status).toHaveBeenCalledWith(500);
      expect(mockConnect.release).toHaveBeenCalled();
    });
  });

  describe('getSurveyProgress', () => {
    it('should return survey progress and souvenir eligibility', async () => {
      const mockSouvenir = {
        claimed: false
      };

      const mockMandatory = { total_survey: '5' };
      const mockCompleted = { total_survey: '5' };

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 1, rows: [mockSouvenir] })
        .mockResolvedValueOnce({ rows: [mockMandatory] })
        .mockResolvedValueOnce({ rows: [mockCompleted] });

      await surveyController.getSurveyProgress(req, res, next);

      expect(res.status).toHaveBeenCalledWith(200);
      expect(res.send).toHaveBeenCalledWith({
        status: true,
        message: 'SUCCESS',
        result: {
          total_mandatory: '5',
          total_completed: '5',
          status_completed: true,
          souvenir_claimed: false,
          souvenir_eligible: true
        }
      });
      expect(mockConnect.release).toHaveBeenCalled();
    });

    it('should indicate incomplete surveys', async () => {
      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 0, rows: [] }) // No souvenir
        .mockResolvedValueOnce({ rows: [{ total_survey: '5' }] }) // 5 mandatory
        .mockResolvedValueOnce({ rows: [{ total_survey: '3' }] }); // 3 completed

      await surveyController.getSurveyProgress(req, res, next);

      expect(res.send).toHaveBeenCalledWith(
        expect.objectContaining({
          result: expect.objectContaining({
            status_completed: false,
            souvenir_eligible: false
          })
        })
      );
    });
  });
});
