const http = require('http');

function checkHealth() {
  const options = {
    hostname: 'localhost',
    port: process.env.PORT || 3000,
    path: '/health',
    method: 'GET'
  };

  const req = http.request(options, res => {
    let data = '';
    res.on('data', chunk => (data += chunk));
    res.on('end', () => console.log('Health response:', data));
  });

  req.on('error', error => console.error('Health check error:', error));
  req.end();
}

checkHealth();
