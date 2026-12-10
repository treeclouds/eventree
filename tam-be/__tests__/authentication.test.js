const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');
const { signAuthToken, signMagicToken } = require('../src/config/jwt');

describe('Authentication Controller', () => {
  let authController;
  let mockPool;
  let mockConnect;
  let req, res, next;

  beforeEach(() => {
    // Create fresh mocks for each test
    ({ mockPool, mockConnection: mockConnect } = global.createMockPool());
    
    // Mock the pool module
    jest.resetModules();
    
    jest.doMock('../src/config/connect', () => mockPool);
    authController = require('../src/resources/authentication/authentication.controller');

    // Setup request, response, and next mocks
    req = {
      body: {},
      params: {},
      user: {}
    };
    
    res = {
      status: jest.fn().mockReturnThis(),
      send: jest.fn().mockReturnThis(),
      redirect: jest.fn().mockReturnThis()
    };
    
    next = jest.fn();
  });

  describe('login', () => {
    it('should login successfully with valid credentials', async () => {
      const username = 'test@example.com';
      const password = 'password123';
      const hashedPassword = await bcrypt.hash(password, 10);
      
      req.body = { username, password };
      
      const mockUser = {
        id: 1,
        email: username,
        password: hashedPassword,
        fullname: 'Test User'
      };

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 1, rows: [mockUser] }); // User found

      await authController.login(req, res, next);

      expect(mockConnect.query).toHaveBeenCalledWith(
        expect.stringContaining('SELECT * FROM tbl_users WHERE email = $1 OR phone = $1'),
        [username]
      );
      expect(res.status).toHaveBeenCalledWith(200);
      expect(res.send).toHaveBeenCalledWith(
        expect.objectContaining({
          status: true,
          message: 'success',
          token: expect.any(String),
          // The password hash is never returned.
          user: { id: 1, email: username, fullname: 'Test User' }
        })
      );
      // The token carries only the user id and expires.
      const sent = res.send.mock.calls[0][0];
      const payload = jwt.decode(sent.token);
      expect(Object.keys(payload).sort()).toEqual(['exp', 'iat', 'id']);
      expect(payload.id).toBe(1);
      expect(mockConnect.release).toHaveBeenCalled();
    });

    it('should fail with invalid username', async () => {
      req.body = { username: 'nonexistent@example.com', password: 'password123' };
      
      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 0, rows: [] }); // User not found

      await authController.login(req, res, next);

      expect(res.status).toHaveBeenCalledWith(403);
      expect(res.send).toHaveBeenCalledWith({
        status: false,
        message: 'Email or Phone is not registered!'
      });
      expect(mockConnect.release).toHaveBeenCalled();
    });

    it('should fail with invalid password', async () => {
      const username = 'test@example.com';
      const correctPassword = 'password123';
      const wrongPassword = 'wrongpassword';
      const hashedPassword = await bcrypt.hash(correctPassword, 10);
      
      req.body = { username, password: wrongPassword };
      
      const mockUser = {
        id: 1,
        email: username,
        password: hashedPassword
      };

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 1, rows: [mockUser] });

      await authController.login(req, res, next);

      expect(res.status).toHaveBeenCalledWith(401);
      expect(res.send).toHaveBeenCalledWith({
        status: false,
        message: 'Password you entered is wrong!'
      });
      expect(mockConnect.release).toHaveBeenCalled();
    });

    it('should prevent SQL injection attempts', async () => {
      const maliciousInput = "'; DROP TABLE tbl_users; --";
      req.body = { username: maliciousInput, password: 'password' };
      
      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 0, rows: [] });

      await authController.login(req, res, next);

      // Verify parameterized query was used
      expect(mockConnect.query).toHaveBeenCalledWith(
        expect.stringContaining('$1'),
        [maliciousInput]
      );
      expect(mockConnect.release).toHaveBeenCalled();
    });

    it('should handle database errors gracefully', async () => {
      req.body = { username: 'test@example.com', password: 'password123' };
      
      mockConnect.query
        .mockRejectedValueOnce(new Error('Database connection failed'));

      await authController.login(req, res, next);

      expect(res.status).toHaveBeenCalledWith(500);
      expect(res.send).toHaveBeenCalledWith({
        status: false,
        message: 'Server failure!'
      });
      expect(mockConnect.release).toHaveBeenCalled();
    });
  });

  describe('loginAdmin', () => {
    it('should allow admin login with valid credentials', async () => {
      const email = 'admin@example.com';
      const password = 'adminpass';
      const hashedPassword = await bcrypt.hash(password, 10);
      
      req.body = { email, password };
      
      const mockAdmin = {
        id: 1,
        email,
        password: hashedPassword,
        category: 'ADMIN'
      };

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 1, rows: [mockAdmin] });

      await authController.loginAdmin(req, res, next);

      expect(res.status).toHaveBeenCalledWith(200);
      expect(res.send).toHaveBeenCalledWith(
        expect.objectContaining({
          status: true,
          message: 'success',
          token: expect.any(String)
        })
      );
      expect(mockConnect.release).toHaveBeenCalled();
    });

    it('should allow superadmin login', async () => {
      const email = 'superadmin@example.com';
      const password = 'superpass';
      const hashedPassword = await bcrypt.hash(password, 10);
      
      req.body = { email, password };
      
      const mockSuperAdmin = {
        id: 2,
        email,
        password: hashedPassword,
        category: 'SUPERADMIN'
      };

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 1, rows: [mockSuperAdmin] });

      await authController.loginAdmin(req, res, next);

      expect(res.status).toHaveBeenCalledWith(200);
      expect(mockConnect.release).toHaveBeenCalled();
    });

    it('should reject non-admin users', async () => {
      const email = 'user@example.com';
      const password = 'userpass';
      const hashedPassword = await bcrypt.hash(password, 10);
      
      req.body = { email, password };
      
      const mockUser = {
        id: 3,
        email,
        password: hashedPassword,
        category: 'USER'
      };

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 1, rows: [mockUser] });

      await authController.loginAdmin(req, res, next);

      expect(res.status).toHaveBeenCalledWith(403);
      expect(res.send).toHaveBeenCalledWith({
        status: false,
        message: 'Not allowed to access this route!'
      });
      expect(mockConnect.release).toHaveBeenCalled();
    });
  });

  describe('checkUsername', () => {
    it('should return success if username exists', async () => {
      req.body = { username: 'existing@example.com' };
      
      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 1, rows: [{ id: 1 }] });

      await authController.checkUsername(req, res, next);

      expect(res.status).toHaveBeenCalledWith(200);
      expect(res.send).toHaveBeenCalledWith({
        status: true,
        message: 'SUCCESS'
      });
      expect(mockConnect.release).toHaveBeenCalled();
    });

    it('should return error if username does not exist', async () => {
      req.body = { username: 'nonexistent@example.com' };
      
      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 0, rows: [] });

      await authController.checkUsername(req, res, next);

      expect(res.status).toHaveBeenCalledWith(403);
      expect(res.send).toHaveBeenCalledWith({
        status: false,
        message: 'Username not registered!'
      });
      expect(mockConnect.release).toHaveBeenCalled();
    });
  });

  describe('updateLogin', () => {
    it('should update login status and redirect with valid token', async () => {
      const userId = 123;
      const token = jwt.sign({ id: userId }, process.env.SECRET_KEY);
      
      req.params = { token };
      
      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 1 });

      await authController.updateLogin(req, res, next);

      expect(mockConnect.query).toHaveBeenCalledWith(
        expect.stringContaining('UPDATE tbl_users'),
        [true, userId]
      );
      // Lands on the user's one permanent link token.
      const redirectUrl = res.redirect.mock.calls[0][0];
      expect(redirectUrl).toContain('/login/magic/');
      const sessionToken = redirectUrl.split('/login/magic/')[1];
      expect(sessionToken).toBe(signMagicToken(userId));
      const payload = jwt.verify(sessionToken, process.env.SECRET_KEY);
      expect(payload.id).toBe(String(userId));
      expect(payload.exp).toBeUndefined();
      expect(mockConnect.release).toHaveBeenCalled();
    });

    it('never upgrades an expiring session token to a permanent one', async () => {
      const token = signAuthToken('u1');
      req.params = { token };
      mockConnect.query.mockResolvedValueOnce({ rowCount: 1 });

      await authController.updateLogin(req, res, next);

      expect(res.redirect.mock.calls[0][0].split('/login/magic/')[1]).toBe(token);
    });

    it('signs the same magic link whenever it is generated, valid forever', () => {
      jest.useFakeTimers();
      try {
        jest.setSystemTime(new Date('2026-01-01'));
        const first = signMagicToken('u1');
        jest.setSystemTime(new Date('2126-01-01'));
        expect(signMagicToken('u1')).toBe(first);
        expect(signMagicToken('u2')).not.toBe(first);
        expect(jwt.verify(first, process.env.SECRET_KEY)).toEqual({ id: 'u1' });
      } finally {
        jest.useRealTimers();
      }
    });

    it('should handle invalid token', async () => {
      req.params = { token: 'invalid-token' };

      await authController.updateLogin(req, res, next);

      expect(res.status).toHaveBeenCalledWith(500);
      expect(res.send).toHaveBeenCalledWith({
        status: false,
        message: 'Not authorized'
      });
      expect(mockConnect.release).toHaveBeenCalled();
    });
  });
});
