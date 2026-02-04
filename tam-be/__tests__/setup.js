const { Pool } = require('pg');

// Mock environment variables
process.env.SECRET_KEY = 'test-secret-key';
process.env.DB_HOST = 'localhost';
process.env.DB_USER = 'test_user';
process.env.DB_PASSWORD = 'test_password';
process.env.DB_NAME = 'test_db';
process.env.DB_PORT = '5432';

// Global test utilities
global.mockPool = null;
global.mockConnect = null;

beforeAll(() => {
  // Setup code that runs once before all tests
  console.log('Starting test suite...');
});

afterAll(async () => {
  // Cleanup code that runs once after all tests
  console.log('Test suite completed.');
});

beforeEach(() => {
  // Reset mocks before each test
  jest.clearAllMocks();
});

afterEach(() => {
  // Cleanup after each test
  jest.restoreAllMocks();
});

// Helper function to create mock database connection
global.createMockConnection = () => {
  const mockConnection = {
    query: jest.fn(),
    release: jest.fn(),
  };
  
  return mockConnection;
};

// Helper function to create mock pool
global.createMockPool = () => {
  const mockConnection = global.createMockConnection();
  
  const mockPool = {
    connect: jest.fn().mockResolvedValue(mockConnection),
  };
  
  return { mockPool, mockConnection };
};
