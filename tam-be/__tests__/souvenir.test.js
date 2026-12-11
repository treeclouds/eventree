describe('Souvenir Controller - claim_souvenir', () => {
  let souvenirController;
  let mockPool;
  let mockConnect;
  let req, res, next;

  const mockUser = {
    id: 1,
    fullname: 'John Doe',
    email: 'john@example.com',
    phone: '1234567890',
    company_name: 'ABC Corp'
  };

  // Answer queries by their SQL text, so the tests don't depend on call order.
  const routeQueries = (userSouvenirRows) => {
    mockConnect.query.mockImplementation((sql) => {
      if (sql.includes('FROM') && sql.includes('tbl_user_souvenir') && sql.includes('FOR UPDATE')) {
        return Promise.resolve({ rowCount: userSouvenirRows.length, rows: userSouvenirRows });
      }
      if (sql.includes('SELECT * FROM tbl_users')) {
        return Promise.resolve({ rowCount: 1, rows: [mockUser] });
      }
      return Promise.resolve({ rowCount: 1, rows: [] });
    });
  };

  const counterUpdates = () => mockConnect.query.mock.calls
    .filter(([sql]) => sql.includes('UPDATE tbl_souvenir') && sql.includes('total_claim'));

  beforeEach(() => {
    ({ mockPool, mockConnection: mockConnect } = global.createMockPool());
    jest.resetModules();
    jest.doMock('../src/config/connect', () => mockPool);
    souvenirController = require('../src/resources/souvenir/souvenir.controller');

    req = { body: {}, params: {}, user: { id: 1 } };
    res = { status: jest.fn().mockReturnThis(), send: jest.fn().mockReturnThis() };
    next = jest.fn();
  });

  it('first claim marks it claimed and increases the counter once, atomically', async () => {
    routeQueries([{ id: 1, souvenir_id: 10, claimed: false, location: 'Counter A' }]);

    await souvenirController.claim_souvenir(req, res, next);

    expect(mockConnect.query).toHaveBeenCalledWith('BEGIN');
    expect(mockConnect.query).toHaveBeenCalledWith(expect.stringContaining('FOR UPDATE'), [1]);
    expect(counterUpdates()).toHaveLength(1);
    expect(counterUpdates()[0][0]).toContain('total_claim = COALESCE(total_claim, 0) + 1');
    expect(counterUpdates()[0][1]).toEqual([10]);
    expect(mockConnect.query).toHaveBeenCalledWith('COMMIT');
    expect(res.status).toHaveBeenCalledWith(200);
    expect(res.send).toHaveBeenCalledWith(expect.objectContaining({
      status: true,
      result: expect.objectContaining({
        counter_location: 'Counter A',
        user: { fullname: 'John Doe', email: 'john@example.com', phone: '1234567890', company: 'ABC Corp' }
      })
    }));
    expect(mockConnect.release).toHaveBeenCalled();
  });

  it('claiming again returns the claim details but does not increase the counter', async () => {
    routeQueries([{ id: 1, souvenir_id: 10, claimed: true, location: 'Counter A' }]);

    await souvenirController.claim_souvenir(req, res, next);

    expect(counterUpdates()).toHaveLength(0);
    expect(res.status).toHaveBeenCalledWith(200);
    expect(res.send).toHaveBeenCalledWith(expect.objectContaining({ status: true }));
  });

  it('returns 403 if the user has no souvenir', async () => {
    routeQueries([]);

    await souvenirController.claim_souvenir(req, res, next);

    expect(mockConnect.query).toHaveBeenCalledWith('ROLLBACK');
    expect(res.status).toHaveBeenCalledWith(403);
    expect(mockConnect.release).toHaveBeenCalled();
  });

  it('rolls back on database error', async () => {
    mockConnect.query.mockImplementation((sql) => {
      if (sql.includes('FOR UPDATE')) {
        return Promise.resolve({ rowCount: 1, rows: [{ id: 1, souvenir_id: 10, claimed: false }] });
      }
      if (sql.includes('UPDATE tbl_user_souvenir')) {
        return Promise.reject(new Error('Database error'));
      }
      return Promise.resolve({ rowCount: 1, rows: [] });
    });

    await souvenirController.claim_souvenir(req, res, next);

    expect(mockConnect.query).toHaveBeenCalledWith('ROLLBACK');
    expect(res.status).toHaveBeenCalledWith(500);
    expect(mockConnect.release).toHaveBeenCalled();
  });
});
