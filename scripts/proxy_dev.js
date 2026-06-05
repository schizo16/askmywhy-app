/**
 * Dev proxy server để bypass CORS khi chạy Flutter web local.
 * 
 * Chạy: node scripts/proxy_dev.js
 * Sau đó: flutter run --web-port=3000
 * 
 * App sẽ gọi API qua proxy tại http://localhost:3001
 */

const http = require('http');

const BACKEND = 'askmywhy.com';
const PORT = 3001;

const server = http.createServer((req, res) => {
  // CORS headers — cho phép localhost:3000
  res.setHeader('Access-Control-Allow-Origin', 'http://localhost:3000');
  res.setHeader('Access-Control-Allow-Methods', 'GET, POST, PUT, DELETE, OPTIONS');
  res.setHeader('Access-Control-Allow-Headers', 'Content-Type, Authorization');
  res.setHeader('Access-Control-Allow-Credentials', 'true');

  if (req.method === 'OPTIONS') {
    res.writeHead(204);
    res.end();
    return;
  }

  const options = {
    hostname: BACKEND,
    port: 443,
    path: req.url,
    method: req.method,
    headers: { ...req.headers, host: BACKEND },
  };

  const proxyReq = https.request(options, (proxyRes) => {
    res.writeHead(proxyRes.statusCode, proxyRes.headers);
    proxyRes.pipe(res);
  });

  proxyReq.on('error', () => {
    res.writeHead(502);
    res.end('Proxy error');
  });

  if (req.method !== 'GET') {
    req.pipe(proxyReq);
  } else {
    proxyReq.end();
  }
});

const https = require('https');
server.listen(PORT, () => {
  console.log(`Proxy running at http://localhost:${PORT} → https://${BACKEND}`);
});
