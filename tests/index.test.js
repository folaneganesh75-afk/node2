const request = require('supertest');
const app = require('../app');

describe('Node.js Application Unit Tests', () => {

  test('Homepage should return HTTP 200', async () => {

    const response = await request(app).get('/');

    expect(response.statusCode).toBe(200);

  });

  test('Health endpoint should return UP status', async () => {

    const response = await request(app).get('/health');

    expect(response.statusCode).toBe(200);

    expect(response.body.status).toBe('UP');

  });

  test('Health endpoint should return success message', async () => {

    const response = await request(app).get('/health');

    expect(response.body.message).toBe(
      'Application is running successfully'
    );

  });

});