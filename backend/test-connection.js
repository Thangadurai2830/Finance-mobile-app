// Quick test script to verify server is running and CORS is working
const http = require('http');

const options = {
  hostname: 'localhost',
  port: 3000,
  path: '/api/health',
  method: 'GET',
  headers: {
    'Origin': 'http://localhost:63522'
  }
};

console.log('Testing backend connection...\n');

const req = http.request(options, (res) => {
  console.log(`✅ Server is running! Status: ${res.statusCode}`);
  console.log(`📋 CORS Headers:`);
  console.log(`   Access-Control-Allow-Origin: ${res.headers['access-control-allow-origin'] || 'NOT SET'}`);
  console.log(`   Access-Control-Allow-Methods: ${res.headers['access-control-allow-methods'] || 'NOT SET'}`);
  console.log(`   Access-Control-Allow-Headers: ${res.headers['access-control-allow-headers'] || 'NOT SET'}`);
  
  let data = '';
  res.on('data', (chunk) => {
    data += chunk;
  });
  
  res.on('end', () => {
    console.log(`\n📦 Response:`, data);
    console.log('\n✅ If you see CORS headers above, the server is configured correctly!');
    console.log('🔄 Restart your Flutter app and try again.');
  });
});

req.on('error', (error) => {
  console.error('❌ Connection failed!');
  console.error('   Make sure the server is running: npm run dev');
  console.error('   Error:', error.message);
});

req.end();

