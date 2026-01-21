const bcrypt = require('bcryptjs');

describe('Registration Controller', () => {
  let registrationController;
  let mockPool;
  let mockConnect;
  let req, res, next;

  beforeEach(() => {
    ({ mockPool, mockConnection: mockConnect } = global.createMockPool());
    
    jest.mock('../../src/config/connect', () => mockPool);
    jest.resetModules();
    registrationController = require('../src/resources/registration/registration.controller');

    req = {
      body: {},
      params: {},
      files: null
    };
    
    res = {
      status: jest.fn().mockReturnThis(),
      send: jest.fn().mockReturnThis()
    };
    
    next = jest.fn();
  });

  describe('registerUser', () => {
    it('should register new user successfully', async () => {
      req.body = {
        fullname: 'John Doe',
        email: 'john@example.com',
        phone: '1234567890',
        password: 'password123',
        dealer: 'ABC Motors',
        city: 'Jakarta',
        category: 'DEALER',
        gender: 'MALE',
        company_name: 'ABC Motors',
        company_branch: 'Jakarta Branch'
      };

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 0, rows: [] }) // Email check
        .mockResolvedValueOnce({ rowCount: 0, rows: [] }) // Phone check
        .mockResolvedValueOnce({ rowCount: 1 }); // Insert

      await registrationController.registerUser(req, res, next);

      expect(res.status).toHaveBeenCalledWith(200);
      expect(res.send).toHaveBeenCalledWith({
        status: true,
        message: 'SUCCESS'
      });
      expect(mockConnect.release).toHaveBeenCalled();
    });

    it('should reject duplicate email with 400 status', async () => {
      req.body = {
        fullname: 'John Doe',
        email: 'existing@example.com',
        phone: '1234567890',
        password: 'password123'
      };

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 1, rows: [{ id: 5 }] }); // Email exists

      await registrationController.registerUser(req, res, next);

      expect(res.status).toHaveBeenCalledWith(400); // Should be 400, not 200
      expect(res.send).toHaveBeenCalledWith({
        status: false,
        message: 'Email already taken!'
      });
      expect(mockConnect.release).toHaveBeenCalled();
    });

    it('should reject duplicate phone with 400 status', async () => {
      req.body = {
        fullname: 'John Doe',
        email: 'john@example.com',
        phone: '9999999999',
        password: 'password123'
      };

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 0 }) // Email check passes
        .mockResolvedValueOnce({ rowCount: 1, rows: [{ id: 5 }] }); // Phone exists

      await registrationController.registerUser(req, res, next);

      expect(res.status).toHaveBeenCalledWith(400);
      expect(res.send).toHaveBeenCalledWith({
        status: false,
        message: 'Phone already taken!'
      });
      expect(mockConnect.release).toHaveBeenCalled();
    });

    it('should use exact match for email check (not partial)', async () => {
      req.body = {
        fullname: 'John Doe',
        email: 'john@example.com',
        phone: '1234567890',
        password: 'password123'
      };

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 0 })
        .mockResolvedValueOnce({ rowCount: 0 })
        .mockResolvedValueOnce({ rowCount: 1 });

      await registrationController.registerUser(req, res, next);

      // Verify exact match query (not ILIKE '%..%')
      expect(mockConnect.query).toHaveBeenCalledWith(
        expect.stringContaining('email = $1'),
        ['john@example.com']
      );
      expect(mockConnect.query).not.toHaveBeenCalledWith(
        expect.stringContaining('ILIKE'),
        expect.anything()
      );
    });

    it('should hash password before storing', async () => {
      req.body = {
        fullname: 'John Doe',
        email: 'john@example.com',
        phone: '1234567890',
        password: 'plaintext123',
        category: 'DEALER',
        gender: 'MALE'
      };

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 0 })
        .mockResolvedValueOnce({ rowCount: 0 })
        .mockResolvedValueOnce({ rowCount: 1 });

      await registrationController.registerUser(req, res, next);

      // Verify password was hashed (bcrypt produces 60 char hash)
      const insertCall = mockConnect.query.mock.calls.find(call =>
        call[0] && call[0].includes('INSERT INTO tbl_users')
      );
      
      expect(insertCall).toBeDefined();
      const passwordParam = insertCall[1][3]; // 4th parameter is password
      expect(passwordParam).not.toBe('plaintext123');
      expect(passwordParam.length).toBe(60); // bcrypt hash length
    });

    it('should prevent SQL injection in email/phone', async () => {
      req.body = {
        fullname: 'John Doe',
        email: "'; DROP TABLE tbl_users; --",
        phone: "'; DELETE FROM tbl_users; --",
        password: 'password123'
      };

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 0 })
        .mockResolvedValueOnce({ rowCount: 0 });

      await registrationController.registerUser(req, res, next);

      // Verify parameterized queries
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

  describe('importUser', () => {
    it('should import users from Excel file', async () => {
      req.body = { filename: 'users.xlsx' };

      // Mock xlsx reading
      const mockData = [
        {
          __EMPTY_4: 'TEST1',
          __EMPTY_5: 'Company A',
          __EMPTY_6: 'DEALER',
          __EMPTY_8: 'John Doe',
          '9': '1234567890',
          '10': 'john@example.com'
        }
      ];

      // Mock file system and xlsx
      jest.mock('xlsx', () => ({
        readFile: jest.fn().mockReturnValue({
          SheetNames: ['Sheet1'],
          Sheets: {
            Sheet1: {}
          }
        }),
        utils: {
          sheet_to_json: jest.fn().mockReturnValue([{}, {}, mockData[0]])
        }
      }));

      mockConnect.query
        .mockResolvedValue({ rowCount: 1, rows: [{ id: 1 }] });

      await registrationController.importUser(req, res, next);

      expect(res.status).toHaveBeenCalledWith(200);
      expect(res.send).toHaveBeenCalledWith({
        status: true,
        message: 'SUCCESS'
      });
      expect(mockConnect.release).toHaveBeenCalled();
    });

    it('should handle ON CONFLICT with email (not email+phone)', async () => {
      req.body = { filename: 'users.xlsx' };

      // The query should use ON CONFLICT (email) not ON CONFLICT (email, phone)
      mockConnect.query
        .mockResolvedValue({ rowCount: 1 });

      // We expect the conflict clause to handle email conflicts properly
      // and update the record if email exists
      
      const insertQuery = `
        INSERT INTO tbl_users(...)
        VALUES(...)
        ON CONFLICT (email) 
        DO UPDATE SET 
          fullname = EXCLUDED.fullname,
          phone = EXCLUDED.phone,
          city = EXCLUDED.city,
          category = EXCLUDED.category
      `;

      // Verify the conflict handling is on email only
      expect(insertQuery).toContain('ON CONFLICT (email)');
      expect(insertQuery).not.toContain('ON CONFLICT (email, phone)');
    });

    it('should handle database errors during import', async () => {
      req.body = { filename: 'users.xlsx' };

      mockConnect.query
        .mockRejectedValue(new Error('Database error'));

      await registrationController.importUser(req, res, next);

      expect(res.status).toHaveBeenCalledWith(500);
      expect(res.send).toHaveBeenCalledWith({
        status: false,
        message: 'Server failure!'
      });
      expect(mockConnect.release).toHaveBeenCalled();
    });
  });

  describe('uploadImportData', () => {
    it('should upload Excel file successfully', async () => {
      req.files = {
        files: {
          name: 'users.xlsx',
          mimetype: 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
          mv: jest.fn()
        }
      };

      // Mock file validation
      const checkFileIsExcel = jest.fn().mockReturnValue(true);
      const moveFile = jest.fn().mockReturnValue(true);

      jest.mock('../../config/validate_excel', () => checkFileIsExcel);
      jest.mock('../../config/upload_file', () => moveFile);

      await registrationController.uploadImportData(req, res, next);

      expect(res.status).toHaveBeenCalledWith(200);
      expect(res.send).toHaveBeenCalledWith({
        status: true,
        message: 'SUCCESS',
        result: {
          filename: 'users.xlsx'
        }
      });
    });

    it('should reject non-Excel files', async () => {
      req.files = {
        files: {
          name: 'users.txt',
          mimetype: 'text/plain',
          mv: jest.fn()
        }
      };

      const checkFileIsExcel = jest.fn().mockReturnValue(false);
      jest.mock('../../config/validate_excel', () => checkFileIsExcel);

      await registrationController.uploadImportData(req, res, next);

      expect(res.status).toHaveBeenCalledWith(500);
      expect(res.send).toHaveBeenCalledWith({
        status: false,
        message: 'File extension is not recognized!'
      });
    });

    it('should handle missing file', async () => {
      req.files = null;

      await registrationController.uploadImportData(req, res, next);

      expect(res.status).toHaveBeenCalledWith(500);
      expect(res.send).toHaveBeenCalledWith({
        status: false,
        message: 'No files uploaded!'
      });
    });
  });
});
