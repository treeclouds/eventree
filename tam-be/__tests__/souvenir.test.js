describe('Souvenir Controller - Race Condition Tests', () => {
  let souvenirController;
  let mockPool;
  let mockConnect;
  let req, res, next;

  beforeEach(() => {
    ({ mockPool, mockConnection: mockConnect } = global.createMockPool());
    
    jest.mock('../../src/config/connect', () => mockPool);
    jest.resetModules();
    souvenirController = require('../src/resources/souvenir/souvenir.controller');

    req = {
      body: {},
      params: {},
      user: { id: 1 }
    };
    
    res = {
      status: jest.fn().mockReturnThis(),
      send: jest.fn().mockReturnThis()
    };
    
    next = jest.fn();
  });

  describe('claim_souvenir', () => {
    it('should claim souvenir successfully with transaction', async () => {
      const mockUserSouvenir = {
        id: 1,
        souvenir_id: 10,
        claimed: false,
        location: 'Counter A'
      };

      const mockSouvenir = {
        id: 10,
        name: 'T-Shirt',
        total_claim: 50
      };

      const mockUser = {
        id: 1,
        fullname: 'John Doe',
        email: 'john@example.com',
        phone: '1234567890',
        company_name: 'ABC Corp'
      };

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 1 }) // BEGIN
        .mockResolvedValueOnce({ rowCount: 1, rows: [mockUserSouvenir] }) // Check souvenir with FOR UPDATE
        .mockResolvedValueOnce({ rowCount: 1, rows: [mockSouvenir] }) // Get souvenir with FOR UPDATE
        .mockResolvedValueOnce({ rowCount: 1 }) // Update user_souvenir
        .mockResolvedValueOnce({ rowCount: 1 }) // Update souvenir counter
        .mockResolvedValueOnce({ rowCount: 1, rows: [mockUser] }) // Get user info
        .mockResolvedValueOnce({ rowCount: 1 }); // COMMIT

      await souvenirController.claim_souvenir(req, res, next);

      expect(mockConnect.query).toHaveBeenCalledWith('BEGIN');
      expect(mockConnect.query).toHaveBeenCalledWith(
        expect.stringContaining('FOR UPDATE'),
        [1]
      );
      expect(mockConnect.query).toHaveBeenCalledWith(
        expect.stringContaining('UPDATE tbl_souvenir SET total_claim = total_claim + 1'),
        [mockSouvenir.id]
      );
      expect(mockConnect.query).toHaveBeenCalledWith('COMMIT');
      
      expect(res.status).toHaveBeenCalledWith(200);
      expect(res.send).toHaveBeenCalledWith({
        status: true,
        message: 'SUCCESS',
        result: {
          counter_location: 'Counter A',
          user: {
            fullname: 'John Doe',
            email: 'john@example.com',
            phone: '1234567890',
            company: 'ABC Corp'
          }
        }
      });
      expect(mockConnect.release).toHaveBeenCalled();
    });

    it('should prevent double claiming', async () => {
      const mockUserSouvenir = {
        id: 1,
        souvenir_id: 10,
        claimed: true, // Already claimed
        location: 'Counter A'
      };

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 1 }) // BEGIN
        .mockResolvedValueOnce({ rowCount: 1, rows: [mockUserSouvenir] }) // Check shows already claimed
        .mockResolvedValueOnce({ rowCount: 1 }); // ROLLBACK

      await souvenirController.claim_souvenir(req, res, next);

      expect(mockConnect.query).toHaveBeenCalledWith('ROLLBACK');
      expect(res.status).toHaveBeenCalledWith(400);
      expect(res.send).toHaveBeenCalledWith({
        status: false,
        message: 'Souvenir already claimed!'
      });
      expect(mockConnect.release).toHaveBeenCalled();
    });

    it('should return error if user not registered for souvenir', async () => {
      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 1 }) // BEGIN
        .mockResolvedValueOnce({ rowCount: 0, rows: [] }) // No souvenir found
        .mockResolvedValueOnce({ rowCount: 1 }); // ROLLBACK

      await souvenirController.claim_souvenir(req, res, next);

      expect(mockConnect.query).toHaveBeenCalledWith('ROLLBACK');
      expect(res.status).toHaveBeenCalledWith(403);
      expect(res.send).toHaveBeenCalledWith({
        status: false,
        message: 'You dont registered to any souvenir!'
      });
      expect(mockConnect.release).toHaveBeenCalled();
    });

    it('should rollback on database error', async () => {
      const mockUserSouvenir = {
        id: 1,
        souvenir_id: 10,
        claimed: false
      };

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 1 }) // BEGIN
        .mockResolvedValueOnce({ rowCount: 1, rows: [mockUserSouvenir] }) // Check souvenir
        .mockRejectedValueOnce(new Error('Database error')) // Error during update
        .mockResolvedValueOnce({ rowCount: 1 }); // ROLLBACK

      await souvenirController.claim_souvenir(req, res, next);

      expect(mockConnect.query).toHaveBeenCalledWith('ROLLBACK');
      expect(res.status).toHaveBeenCalledWith(500);
      expect(res.send).toHaveBeenCalledWith({
        status: false,
        message: 'Server failure!'
      });
      expect(mockConnect.release).toHaveBeenCalled();
    });

    it('should use atomic counter increment', async () => {
      const mockUserSouvenir = {
        id: 1,
        souvenir_id: 10,
        claimed: false,
        location: 'Counter A'
      };

      const mockSouvenir = {
        id: 10,
        name: 'T-Shirt',
        total_claim: 100
      };

      const mockUser = {
        id: 1,
        fullname: 'John Doe',
        email: 'john@example.com',
        phone: '1234567890',
        company_name: 'ABC Corp'
      };

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 1 }) // BEGIN
        .mockResolvedValueOnce({ rowCount: 1, rows: [mockUserSouvenir] })
        .mockResolvedValueOnce({ rowCount: 1, rows: [mockSouvenir] })
        .mockResolvedValueOnce({ rowCount: 1 }) // Update user_souvenir
        .mockResolvedValueOnce({ rowCount: 1 }) // Update souvenir counter
        .mockResolvedValueOnce({ rowCount: 1, rows: [mockUser] })
        .mockResolvedValueOnce({ rowCount: 1 }); // COMMIT

      await souvenirController.claim_souvenir(req, res, next);

      // Verify atomic increment query
      expect(mockConnect.query).toHaveBeenCalledWith(
        expect.stringContaining('total_claim = total_claim + 1'),
        [mockSouvenir.id]
      );
      
      // Verify NOT using post-increment (which was the bug)
      const callArgs = mockConnect.query.mock.calls;
      const updateCall = callArgs.find(call => 
        call[0] && call[0].includes('UPDATE tbl_souvenir')
      );
      
      // Should not pass the incremented value, should use SQL increment
      expect(updateCall[1]).not.toContain(101); // Would be wrong
      expect(updateCall[0]).toContain('total_claim + 1'); // Correct
    });

    it('should handle concurrent claims with row locking', async () => {
      // Simulating what happens when two users try to claim at the same time
      const mockUserSouvenir = {
        id: 1,
        souvenir_id: 10,
        claimed: false,
        location: 'Counter A'
      };

      const mockSouvenir = {
        id: 10,
        name: 'T-Shirt',
        total_claim: 50
      };

      const mockUser = {
        id: 1,
        fullname: 'John Doe',
        email: 'john@example.com',
        phone: '1234567890',
        company_name: 'ABC Corp'
      };

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 1 }) // BEGIN
        .mockResolvedValueOnce({ rowCount: 1, rows: [mockUserSouvenir] }) // FOR UPDATE locks row
        .mockResolvedValueOnce({ rowCount: 1, rows: [mockSouvenir] }) // FOR UPDATE locks souvenir
        .mockResolvedValueOnce({ rowCount: 1 })
        .mockResolvedValueOnce({ rowCount: 1 })
        .mockResolvedValueOnce({ rowCount: 1, rows: [mockUser] })
        .mockResolvedValueOnce({ rowCount: 1 }); // COMMIT

      await souvenirController.claim_souvenir(req, res, next);

      // Verify FOR UPDATE was used for row locking
      const calls = mockConnect.query.mock.calls;
      const userSouvenirQuery = calls.find(call => 
        call[0] && call[0].includes('tbl_user_souvenir') && call[0].includes('FOR UPDATE')
      );
      const souvenirQuery = calls.find(call => 
        call[0] && call[0].includes('tbl_souvenir') && call[0].includes('FOR UPDATE')
      );

      expect(userSouvenirQuery).toBeDefined();
      expect(souvenirQuery).toBeDefined();
      
      expect(res.status).toHaveBeenCalledWith(200);
    });
  });
});
