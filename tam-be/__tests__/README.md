# Test Suite Documentation

## Overview

Comprehensive test suite for the Toyota Dealer Convention backend application. Tests cover all controllers and verify security fixes including SQL injection prevention, transaction handling, and race condition mitigation.

## Installation

Install test dependencies:

```bash
npm install --save-dev jest supertest @types/jest
```

## Running Tests

```bash
# Run all tests
npm test

# Run tests in watch mode (auto-rerun on file changes)
npm run test:watch

# Run tests with coverage report
npm run test:coverage

# Run tests with verbose output
npm run test:verbose

# Run specific test file
npm test -- authentication.test.js

# Run tests matching a pattern
npm test -- --testNamePattern="login"
```

## Test Structure

```
__tests__/
├── setup.js                 # Global test configuration
├── authentication.test.js   # Authentication controller tests
├── user.test.js            # User management tests
├── survey.test.js          # Survey submission tests (with transactions)
├── souvenir.test.js        # Souvenir claiming tests (race conditions)
├── programs.test.js        # Program management tests
├── registration.test.js    # User registration tests
└── additional.test.js      # Accommodation, FAQ, News Gallery tests
```

## Test Coverage

### Authentication Tests (authentication.test.js)
- ✅ Login with valid credentials
- ✅ Login with invalid username/password
- ✅ SQL injection prevention
- ✅ Admin/Superadmin authentication
- ✅ Token validation
- ✅ Magic login link

### User Management Tests (user.test.js)
- ✅ Add spouse with validation
- ✅ Update spouse gender
- ✅ Get user profile with relations
- ✅ Update meal preferences
- ✅ Send spouse invitation
- ✅ SQL injection prevention in all operations

### Survey Tests (survey.test.js)
- ✅ Get available surveys
- ✅ Get survey list (pending/completed)
- ✅ Get survey details with questions
- ✅ **Submit answers with transaction wrapping**
- ✅ **Rollback on invalid questions**
- ✅ **Rollback on empty answers**
- ✅ **Rollback on database errors**
- ✅ Survey progress tracking

### Souvenir Tests (souvenir.test.js)
- ✅ **Claim souvenir with transaction and row locking**
- ✅ **Prevent double claiming**
- ✅ **Atomic counter increment (race condition fix)**
- ✅ **Handle concurrent claims with FOR UPDATE**
- ✅ **Rollback on errors**
- ✅ Validate registration before claiming

### Program Tests (programs.test.js)
- ✅ List all programs
- ✅ Get user programs with pagination
- ✅ Check-in to programs with validation
- ✅ Handle database deadlocks gracefully
- ✅ Add participants to programs
- ✅ Get program details with dress code
- ✅ SQL injection prevention

### Registration Tests (registration.test.js)
- ✅ Register new users
- ✅ **Validate email/phone uniqueness (exact match)**
- ✅ **Reject duplicates with 400 status (not 200)**
- ✅ Import users from Excel
- ✅ **ON CONFLICT handling (email only, not email+phone)**
- ✅ Password hashing
- ✅ SQL injection prevention

### Additional Tests (additional.test.js)
- ✅ Accommodation listing and details
- ✅ FAQ retrieval
- ✅ News gallery with pagination
- ✅ Multilingual support (EN/ID)

## Key Security Tests

### SQL Injection Prevention
All controllers test for SQL injection by attempting malicious inputs like:
- `'; DROP TABLE tbl_users; --`
- `'; DELETE FROM tbl_users; --`

Tests verify that parameterized queries ($1, $2, etc.) are used instead of string interpolation.

### Transaction Tests
Survey and Souvenir controllers verify:
- BEGIN/COMMIT wrapping
- Proper ROLLBACK on errors
- No partial data persistence

### Race Condition Tests
Souvenir claiming tests verify:
- Row-level locking with `FOR UPDATE`
- Atomic counter increments
- Prevention of double claims
- Concurrent operation handling

### Validation Tests
All forms test:
- Input validation
- Duplicate prevention
- Required field checks
- Proper HTTP status codes

## Mocking Strategy

Tests use Jest mocks for:
- Database connections (pool.connect)
- Query execution (connect.query)
- File uploads
- Email sending
- External APIs

Example mock setup:
```javascript
const mockConnection = {
  query: jest.fn(),
  release: jest.fn()
};

const mockPool = {
  connect: jest.fn().mockResolvedValue(mockConnection)
};
```

## Coverage Goals

Target coverage:
- Statements: > 80%
- Branches: > 75%
- Functions: > 80%
- Lines: > 80%

View coverage report:
```bash
npm run test:coverage
open coverage/lcov-report/index.html
```

## Common Test Patterns

### Testing Successful Operations
```javascript
it('should perform operation successfully', async () => {
  mockConnect.query
    .mockResolvedValueOnce({ rowCount: 1, rows: [mockData] });

  await controller.method(req, res, next);

  expect(res.status).toHaveBeenCalledWith(200);
  expect(mockConnect.release).toHaveBeenCalled();
});
```

### Testing Validation Errors
```javascript
it('should reject invalid input', async () => {
  mockConnect.query
    .mockResolvedValueOnce({ rowCount: 0 });

  await controller.method(req, res, next);

  expect(res.status).toHaveBeenCalledWith(400);
  expect(res.send).toHaveBeenCalledWith({
    status: false,
    message: expect.any(String)
  });
});
```

### Testing Transaction Rollback
```javascript
it('should rollback on error', async () => {
  mockConnect.query
    .mockResolvedValueOnce({ rowCount: 1 }) // BEGIN
    .mockRejectedValueOnce(new Error('DB Error'))
    .mockResolvedValueOnce({ rowCount: 1 }); // ROLLBACK

  await controller.method(req, res, next);

  expect(mockConnect.query).toHaveBeenCalledWith('ROLLBACK');
  expect(res.status).toHaveBeenCalledWith(500);
});
```

## Continuous Integration

Add to your CI/CD pipeline:

```yaml
# .github/workflows/test.yml
name: Run Tests
on: [push, pull_request]
jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - uses: actions/setup-node@v2
        with:
          node-version: '18'
      - run: npm install
      - run: npm test
      - run: npm run test:coverage
```

## Debugging Tests

Run single test with debugging:
```bash
node --inspect-brk node_modules/.bin/jest --runInBand authentication.test.js
```

Add breakpoints in VSCode:
```json
{
  "type": "node",
  "request": "launch",
  "name": "Jest Debug",
  "program": "${workspaceFolder}/node_modules/.bin/jest",
  "args": ["--runInBand", "--no-cache"],
  "console": "integratedTerminal"
}
```

## Best Practices

1. **Isolate tests** - Each test should be independent
2. **Clean mocks** - Reset mocks between tests using `beforeEach`
3. **Test edge cases** - Empty data, nulls, errors
4. **Verify cleanup** - Ensure `release()` is called
5. **Meaningful assertions** - Test specific values, not just success
6. **Error scenarios** - Test failure paths thoroughly

## Troubleshooting

### Tests hanging
- Ensure all promises resolve
- Check for missing `mockConnect.release()`
- Verify `testTimeout` in jest.config.js

### Mock not working
- Clear module cache with `jest.resetModules()`
- Check mock is defined before importing module
- Use `jest.clearAllMocks()` in `beforeEach`

### Database connection errors
- Verify test database configuration
- Check environment variables in setup.js
- Ensure proper mock pool setup

## Future Enhancements

- [ ] Integration tests with test database
- [ ] End-to-end API tests with supertest
- [ ] Performance/load testing
- [ ] Contract testing for API endpoints
- [ ] Mutation testing for code quality

## Contributing

When adding new features:
1. Write tests first (TDD)
2. Ensure all tests pass
3. Maintain > 80% coverage
4. Document test cases
5. Test security implications
