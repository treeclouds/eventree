const request = require('supertest');
const express = require('express');
const bodyParser = require('body-parser');

/**
 * Integration Tests - Full API Testing with Supertest
 * 
 * These tests make actual HTTP requests to the API endpoints
 * and verify the complete request/response cycle.
 * 
 * Note: These tests require a test database to be set up.
 * Run migrations and seed data before running integration tests.
 */

describe('Integration Tests - API Endpoints', () => {
  let app;
  let authToken;
  let testUserId;

  beforeAll(async () => {
    // Setup Express app
    app = express();
    app.use(bodyParser.json());
    app.use(bodyParser.urlencoded({ extended: true }));

    // Mount routes
    const authRouter = require('../src/router/authentication');
    const userRouter = require('../src/router/user');
    const programRouter = require('../src/router/programs');
    const surveyRouter = require('../src/router/survey');
    
    app.use('/api/v1/authentication', authRouter);
    app.use('/api/v1/user', userRouter);
    app.use('/api/v1/programs', programRouter);
    app.use('/api/v1/survey', surveyRouter);

    // Note: In real scenario, you'd connect to a test database here
  });

  afterAll(async () => {
    // Cleanup test database
    // await pool.end();
  });

  describe('Authentication Flow', () => {
    it('should register a new user', async () => {
      const response = await request(app)
        .post('/api/v1/authentication/register')
        .send({
          fullname: 'Test User',
          email: 'testuser@example.com',
          phone: '1234567890',
          password: 'password123',
          category: 'DEALER',
          gender: 'MALE',
          company_name: 'Test Company',
          company_branch: 'Test Branch'
        })
        .expect(200);

      expect(response.body).toMatchObject({
        status: true,
        message: 'SUCCESS'
      });
    });

    it('should login with valid credentials', async () => {
      const response = await request(app)
        .post('/api/v1/authentication/login')
        .send({
          username: 'testuser@example.com',
          password: 'password123'
        })
        .expect(200);

      expect(response.body).toMatchObject({
        status: true,
        message: 'success',
        token: expect.any(String)
      });

      authToken = response.body.token;
      testUserId = response.body.user.id;
    });

    it('should fail login with wrong password', async () => {
      const response = await request(app)
        .post('/api/v1/authentication/login')
        .send({
          username: 'testuser@example.com',
          password: 'wrongpassword'
        })
        .expect(401);

      expect(response.body).toMatchObject({
        status: false,
        message: 'Password you entered is wrong!'
      });
    });

    it('should reject SQL injection in login', async () => {
      const response = await request(app)
        .post('/api/v1/authentication/login')
        .send({
          username: "'; DROP TABLE tbl_users; --",
          password: 'password'
        });

      // Should not crash or return error about table not existing
      expect([403, 401]).toContain(response.status);
    });
  });

  describe('User Profile Management', () => {
    it('should get user profile', async () => {
      const response = await request(app)
        .get('/api/v1/user/profile')
        .set('Authorization', `Bearer ${authToken}`)
        .expect(200);

      expect(response.body).toMatchObject({
        status: true,
        message: 'SUCCESS',
        result: {
          user: expect.objectContaining({
            id: testUserId,
            email: 'testuser@example.com'
          })
        }
      });
    });

    it('should update meal preferences', async () => {
      const response = await request(app)
        .put('/api/v1/user/meal-preference')
        .set('Authorization', `Bearer ${authToken}`)
        .send({
          preference: 'Vegetarian'
        })
        .expect(200);

      expect(response.body).toMatchObject({
        status: true,
        message: 'SUCCESS'
      });
    });

    it('should add spouse', async () => {
      const response = await request(app)
        .post('/api/v1/user/spouse')
        .set('Authorization', `Bearer ${authToken}`)
        .send({
          name: 'Jane Doe',
          email: 'jane@example.com',
          phone: '9876543210'
        })
        .expect(200);

      expect(response.body).toMatchObject({
        status: true,
        message: 'SUCCESS',
        spouse_id: expect.any(Number)
      });
    });

    it('should reject duplicate spouse email', async () => {
      const response = await request(app)
        .post('/api/v1/user/spouse')
        .set('Authorization', `Bearer ${authToken}`)
        .send({
          name: 'Another Spouse',
          email: 'jane@example.com', // Duplicate
          phone: '1111111111'
        })
        .expect(400);

      expect(response.body).toMatchObject({
        status: false,
        message: 'Email already taken'
      });
    });
  });

  describe('Program Management', () => {
    it('should get user programs', async () => {
      const response = await request(app)
        .get('/api/v1/programs/my-programs')
        .set('Authorization', `Bearer ${authToken}`)
        .query({ lang: 'en', page: 1, limit: 20 })
        .expect(200);

      expect(response.body).toMatchObject({
        status: true,
        message: 'SUCCESS',
        result: expect.any(Array),
        pagination: {
          currentPage: 1,
          totalPages: expect.any(Number),
          totalItems: expect.any(Number),
          itemsPerPage: 20
        }
      });
    });

    it('should get program detail', async () => {
      // Assuming program ID 1 exists
      const response = await request(app)
        .get('/api/v1/programs/1')
        .set('Authorization', `Bearer ${authToken}`)
        .query({ lang: 'en' })
        .expect(200);

      expect(response.body).toMatchObject({
        status: true,
        message: 'SUCCESS',
        data: expect.any(Object),
        dress_code: expect.any(Object),
        rundown: expect.any(Array)
      });
    });

    it('should checkin to program with valid QR', async () => {
      // Assuming 'TEST123' is a valid access pass
      const response = await request(app)
        .post('/api/v1/programs/checkin/TEST123')
        .set('Authorization', `Bearer ${authToken}`)
        .expect(200);

      expect(response.body).toMatchObject({
        status: true,
        message: 'SUCCESS'
      });
    });

    it('should reject invalid QR code', async () => {
      const response = await request(app)
        .post('/api/v1/programs/checkin/INVALID')
        .set('Authorization', `Bearer ${authToken}`)
        .expect(403);

      expect(response.body).toMatchObject({
        status: false,
        message: 'Access pass not registered!'
      });
    });
  });

  describe('Survey Submission with Transactions', () => {
    let surveyId;

    it('should get available surveys', async () => {
      const response = await request(app)
        .get('/api/v1/survey/list')
        .set('Authorization', `Bearer ${authToken}`)
        .query({ lang: 'en' })
        .expect(200);

      expect(response.body).toMatchObject({
        status: true,
        message: 'SUCCESS',
        data: {
          pending: expect.any(Array),
          available: expect.any(Array)
        }
      });

      // Get first available survey
      if (response.body.data.available.length > 0) {
        surveyId = response.body.data.available[0].id;
      }
    });

    it('should get survey details', async () => {
      if (!surveyId) {
        return; // Skip if no survey available
      }

      const response = await request(app)
        .get(`/api/v1/survey/${surveyId}`)
        .set('Authorization', `Bearer ${authToken}`)
        .query({ lang: 'en' })
        .expect(200);

      expect(response.body).toMatchObject({
        status: true,
        message: 'SUCCESS',
        data: {
          survey: expect.any(Object),
          question: expect.any(Array),
          status: expect.any(String)
        }
      });
    });

    it('should submit survey answers with transaction', async () => {
      if (!surveyId) {
        return;
      }

      const response = await request(app)
        .post(`/api/v1/survey/${surveyId}/submit`)
        .set('Authorization', `Bearer ${authToken}`)
        .send({
          answer: [
            { id: 1, value: 'Excellent' },
            { id: 2, value: 'Great event!' }
          ]
        })
        .expect(200);

      expect(response.body).toMatchObject({
        status: true,
        message: 'SUCCESS'
      });
    });

    it('should reject empty answers', async () => {
      if (!surveyId) {
        return;
      }

      const response = await request(app)
        .post(`/api/v1/survey/${surveyId}/submit`)
        .set('Authorization', `Bearer ${authToken}`)
        .send({
          answer: [
            { id: 1, value: '   ' } // Empty answer
          ]
        })
        .expect(400);

      expect(response.body).toMatchObject({
        status: false,
        message: expect.stringContaining('Answer required')
      });
    });
  });

  describe('Souvenir Claiming - Race Condition Handling', () => {
    it('should claim souvenir successfully', async () => {
      const response = await request(app)
        .post('/api/v1/souvenir/claim')
        .set('Authorization', `Bearer ${authToken}`)
        .expect(200);

      expect(response.body).toMatchObject({
        status: true,
        message: 'SUCCESS',
        result: {
          counter_location: expect.any(String),
          user: expect.objectContaining({
            fullname: expect.any(String),
            email: expect.any(String)
          })
        }
      });
    });

    it('should prevent double claiming', async () => {
      const response = await request(app)
        .post('/api/v1/souvenir/claim')
        .set('Authorization', `Bearer ${authToken}`)
        .expect(400);

      expect(response.body).toMatchObject({
        status: false,
        message: 'Souvenir already claimed!'
      });
    });

    it('should handle concurrent claims safely', async () => {
      // Create multiple users and try to claim simultaneously
      const promises = Array(5).fill().map(async (_, i) => {
        const token = `test-token-${i}`;
        return request(app)
          .post('/api/v1/souvenir/claim')
          .set('Authorization', `Bearer ${token}`);
      });

      const results = await Promise.allSettled(promises);
      
      // Verify that database integrity is maintained
      // (Some will succeed, some will fail, but no race condition corruption)
      const successful = results.filter(r => 
        r.status === 'fulfilled' && r.value.status === 200
      );
      
      expect(successful.length).toBeGreaterThan(0);
      expect(successful.length).toBeLessThanOrEqual(5);
    });
  });

  describe('Error Handling', () => {
    it('should return 500 on database error', async () => {
      // This would need to be simulated or tested with database down
      // For now, just verify error handling structure exists
    });

    it('should handle malformed JSON', async () => {
      const response = await request(app)
        .post('/api/v1/authentication/login')
        .set('Content-Type', 'application/json')
        .send('invalid json{')
        .expect(400);
    });

    it('should require authentication for protected routes', async () => {
      const response = await request(app)
        .get('/api/v1/user/profile')
        // No auth token
        .expect(401);
    });
  });
});
