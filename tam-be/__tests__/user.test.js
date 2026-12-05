const mockSendSpouseMail = jest.fn().mockResolvedValue(true);
jest.mock('../src/config/mailgun_helpers', () => ({
  sendMail: jest.fn().mockResolvedValue(true),
  sendSpouseMail: (...args) => mockSendSpouseMail(...args),
  sendSpouseWithoutMail: jest.fn().mockResolvedValue(true),
}));

const bcrypt = require('bcryptjs');

describe('User Controller', () => {
  let userController;
  let mockPool;
  let mockConnect;
  let req, res, next;

  beforeEach(() => {
    ({ mockPool, mockConnection: mockConnect } = global.createMockPool());
    
    jest.resetModules();
    jest.doMock('../src/config/connect', () => mockPool);
    userController = require('../src/resources/user/user.controller');

    req = {
      body: {},
      params: {},
      user: { id: 1 },
      headers: { authorization: 'Bearer test-token' }
    };
    
    res = {
      status: jest.fn().mockReturnThis(),
      send: jest.fn().mockReturnThis()
    };
    
    next = jest.fn();
  });

  describe('addSpouse', () => {
    it('should add spouse successfully', async () => {
      req.body = {
        name: 'Jane Doe',
        email: 'jane@example.com',
        phone: '1234567890'
      };

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 0 }) // Email check
        .mockResolvedValueOnce({ rowCount: 0 }) // Phone check
        .mockResolvedValueOnce({ rowCount: 1, rows: [{ category: 'DEALER' }] }) // Parent category
        .mockResolvedValueOnce({ rowCount: 1, rows: [{ id: 2 }] }); // Insert

      await userController.addSpouse(req, res, next);

      // The category comes from the parent row in the DB, not from the token.
      expect(mockConnect.query.mock.calls[3][1]).toContain('DEALER');

      expect(res.status).toHaveBeenCalledWith(200);
      expect(res.send).toHaveBeenCalledWith({
        status: true,
        message: 'SUCCESS',
        spouse_id: 2
      });
      expect(mockConnect.release).toHaveBeenCalled();
    });

    it('should reject duplicate email', async () => {
      req.body = {
        name: 'Jane Doe',
        email: 'existing@example.com',
        phone: '1234567890'
      };

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 1, rows: [{ id: 5 }] }); // Email exists

      await userController.addSpouse(req, res, next);

      expect(res.status).toHaveBeenCalledWith(400);
      expect(res.send).toHaveBeenCalledWith({
        status: false,
        message: 'Email already taken'
      });
      expect(mockConnect.release).toHaveBeenCalled();
    });

    it('should reject duplicate phone', async () => {
      req.body = {
        name: 'Jane Doe',
        email: 'jane@example.com',
        phone: '9999999999'
      };

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 0 }) // Email check
        .mockResolvedValueOnce({ rowCount: 1, rows: [{ id: 5 }] }); // Phone exists

      await userController.addSpouse(req, res, next);

      expect(res.status).toHaveBeenCalledWith(400);
      expect(res.send).toHaveBeenCalledWith({
        status: false,
        message: 'Phone already taken'
      });
      expect(mockConnect.release).toHaveBeenCalled();
    });

    it('should prevent SQL injection in email/phone checks', async () => {
      req.body = {
        name: 'Jane Doe',
        email: "'; DROP TABLE tbl_users; --",
        phone: "'; DELETE FROM tbl_users; --"
      };

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 0 })
        .mockResolvedValueOnce({ rowCount: 0 });

      await userController.addSpouse(req, res, next);

      // Verify parameterized queries were used
      expect(mockConnect.query).toHaveBeenCalledWith(
        expect.stringContaining('$1'),
        [req.body.email]
      );
      expect(mockConnect.query).toHaveBeenCalledWith(
        expect.stringContaining('$1'),
        [req.body.phone]
      );
    });
  });

  describe('updateSpouseGender', () => {
    it('should update spouse gender successfully', async () => {
      req.params = { spouse_id: '123' };
      req.body = { gender: 'FEMALE' };

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 1 });

      await userController.updateSpouseGender(req, res, next);

      // Scoped to the caller's own spouse (IDOR fix).
      expect(mockConnect.query).toHaveBeenCalledWith(
        expect.stringContaining('WHERE id::TEXT = $2 AND parent_user::TEXT = $3'),
        ['FEMALE', '123', req.user.id]
      );
      expect(res.status).toHaveBeenCalledWith(200);
      expect(mockConnect.release).toHaveBeenCalled();
    });

    it('should prevent SQL injection in spouse_id', async () => {
      req.params = { spouse_id: "'; DROP TABLE tbl_users; --" };
      req.body = { gender: 'MALE' };

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 0 });

      await userController.updateSpouseGender(req, res, next);

      // Verify parameterized query
      expect(mockConnect.query).toHaveBeenCalledWith(
        expect.stringContaining('$2'),
        expect.arrayContaining([req.params.spouse_id])
      );
    });
  });

  describe('getUserProfile', () => {
    it('should return complete user profile', async () => {
      const mockUser = {
        id: 1,
        fullname: 'John Doe',
        email: 'john@example.com',
        total_survey_pending: 2
      };

      const mockSpouse = {
        id: 2,
        fullname: 'Jane Doe'
      };

      const mockAccommodation = {
        hotel_name: 'Grand Hotel',
        room_no: '101'
      };

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 1, rows: [mockUser] }) // User
        .mockResolvedValueOnce({ rowCount: 1, rows: [mockSpouse] }) // Spouse
        .mockResolvedValueOnce({ rowCount: 0, rows: [] }) // Additional info
        .mockResolvedValueOnce({ rowCount: 1, rows: [mockAccommodation] }); // Accommodation

      await userController.getUserProfile(req, res, next);

      expect(res.status).toHaveBeenCalledWith(200);
      expect(res.send).toHaveBeenCalledWith({
        status: false, // Note: This seems like a bug in original code
        message: 'SUCCESS',
        result: {
          user: mockUser,
          spouse: mockSpouse,
          additionalInformation: null,
          accommodation: mockAccommodation
        }
      });
      expect(mockConnect.release).toHaveBeenCalled();
    });

    it('should handle user with no spouse', async () => {
      const mockUser = {
        id: 1,
        fullname: 'John Doe',
        email: 'john@example.com'
      };

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 1, rows: [mockUser] })
        .mockResolvedValueOnce({ rowCount: 0, rows: [] }) // No spouse
        .mockResolvedValueOnce({ rowCount: 0, rows: [] })
        .mockResolvedValueOnce({ rowCount: 0, rows: [] });

      await userController.getUserProfile(req, res, next);

      expect(res.send).toHaveBeenCalledWith(
        expect.objectContaining({
          result: expect.objectContaining({
            spouse: null
          })
        })
      );
    });
  });

  describe('updateMealPreferences', () => {
    it('should update meal preferences successfully', async () => {
      req.body = { preference: 'Vegetarian' };

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 1 });

      await userController.updateMealPreferences(req, res, next);

      expect(mockConnect.query).toHaveBeenCalledWith(
        expect.stringContaining('UPDATE'),
        ['Vegetarian', 1]
      );
      expect(res.status).toHaveBeenCalledWith(200);
      expect(mockConnect.release).toHaveBeenCalled();
    });

    it('should prevent SQL injection', async () => {
      req.body = { preference: "'; DROP TABLE tbl_users; --" };

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 1 });

      await userController.updateMealPreferences(req, res, next);

      expect(mockConnect.query).toHaveBeenCalledWith(
        expect.stringContaining('$1'),
        [req.body.preference, 1]
      );
    });
  });

  describe('sendSpouseInvitation', () => {
    it('should send invitation to spouse with email', async () => {
      req.body = { spouse_id: '123' };

      const mockSpouse = {
        id: 123,
        fullname: 'Jane Doe',
        email: 'jane@example.com',
        parent_user: '1'
      };

      const mockMainUser = {
        id: 1,
        fullname: 'John Doe',
        email: 'john@example.com'
      };

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 1, rows: [mockSpouse] }) // Spouse check
        .mockResolvedValueOnce({ rowCount: 1, rows: [mockMainUser] }); // Main user

      await userController.sendSpouseInvitation(req, res, next);

      // Only the caller's own spouse may be looked up (IDOR fix).
      expect(mockConnect.query.mock.calls[0][0]).toContain('parent_user::TEXT = $2');
      expect(mockConnect.query.mock.calls[0][1]).toEqual(['123', req.user.id]);
      expect(mockSendSpouseMail).toHaveBeenCalled();

      expect(res.status).toHaveBeenCalledWith(200);
      expect(res.send).toHaveBeenCalledWith({
        status: true,
        message: expect.stringContaining('jane@example.com')
      });
      expect(mockConnect.release).toHaveBeenCalled();
    });

    it('should return error if spouse not found', async () => {
      req.body = { spouse_id: '999' };

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 0, rows: [] });

      await userController.sendSpouseInvitation(req, res, next);

      expect(res.status).toHaveBeenCalledWith(403);
      expect(res.send).toHaveBeenCalledWith({
        status: false,
        message: 'Spouse not found!'
      });
    });
  });

  describe('getLoggedInUsersByType', () => {
    it('should return count of logged in users by type', async () => {
      const mockCounts = {
        main: '15',
        spouse: '8'
      };

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 1, rows: [mockCounts] });

      await userController.getLoggedInUsersByType(req, res, next);

      expect(res.status).toHaveBeenCalledWith(200);
      expect(res.send).toHaveBeenCalledWith({
        status: true,
        message: 'SUCCESS',
        result: mockCounts
      });
      expect(mockConnect.release).toHaveBeenCalled();
    });
  });
});
