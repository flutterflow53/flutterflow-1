const http = require('http');

function testBackend() {
  const options = {
    hostname: 'localhost',
    port: 3000,
    path: '/api/devices',
    method: 'GET'
  };

  const req = http.request(options, (res) => {
    let data = '';
    res.on('data', (chunk) => {
      data += chunk;
    });
    res.on('end', () => {
      console.log('Status Code:', res.statusCode);
      console.log('Response body:', data);

      if (res.statusCode === 200) {
        console.log('SUCCESS: Backend is up and returned device list.');
        process.exit(0);
      } else {
        console.error('FAILURE: Unexpected status code.');
        process.exit(1);
      }
    });
  });

  req.on('error', (error) => {
    console.error('FAILURE: Could not connect to backend:', error.message);
    process.exit(1);
  });

  req.end();
}

// Wait for server to start
setTimeout(testBackend, 2000);
