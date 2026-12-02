const express = require('express');
const path = require('path');

const app = express();

app.use(express.json());

// Homepage
app.get('/', (req, res) => {
  res.sendFile(path.join(__dirname, 'index.html'));
});

// Health Check
app.get('/health', (req, res) => {
  res.status(200).json({
    status: 'UP',
    message: 'Application is running successfully'
  });
});

module.exports = app;