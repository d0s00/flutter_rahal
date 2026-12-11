import http from 'node:http';
import https from 'node:https';
import { URL } from 'node:url';

const TARGET = process.env.RAHAL_TARGET_ORIGIN || 'https://rahal-production-ff4ba729.up.railway.app';
const PORT = Number(process.env.RAHAL_PROXY_PORT || 8787);
const targetUrl = new URL(TARGET);

function setCorsHeaders(req, res) {
  const origin = req.headers.origin || '*';
  res.setHeader('Access-Control-Allow-Origin', origin);
  res.setHeader('Vary', 'Origin');
  res.setHeader('Access-Control-Allow-Credentials', 'true');
  res.setHeader('Access-Control-Allow-Methods', 'GET,POST,PUT,PATCH,DELETE,OPTIONS');
  res.setHeader(
    'Access-Control-Allow-Headers',
    req.headers['access-control-request-headers'] ||
      'Content-Type,Authorization,Accept,Origin,X-Requested-With,X-Idempotency-Key',
  );
}

const server = http.createServer((req, res) => {
  setCorsHeaders(req, res);

  if (req.method === 'OPTIONS') {
    res.writeHead(204);
    res.end();
    return;
  }

  const headers = { ...req.headers };
  headers.host = targetUrl.host;
  headers.origin = targetUrl.origin;
  headers.referer = `${targetUrl.origin}/`;

  const proxyReq = https.request(
    {
      protocol: targetUrl.protocol,
      hostname: targetUrl.hostname,
      port: targetUrl.port || 443,
      method: req.method,
      path: req.url,
      headers,
    },
    (proxyRes) => {
      const outHeaders = { ...proxyRes.headers };
      delete outHeaders['access-control-allow-origin'];
      delete outHeaders['access-control-allow-credentials'];
      delete outHeaders['access-control-allow-methods'];
      delete outHeaders['access-control-allow-headers'];
      setCorsHeaders(req, res);
      res.writeHead(proxyRes.statusCode || 502, outHeaders);
      proxyRes.pipe(res, { end: true });
    },
  );

  proxyReq.on('error', (err) => {
    if (!res.headersSent) {
      setCorsHeaders(req, res);
      res.writeHead(502, { 'Content-Type': 'application/json; charset=utf-8' });
    }
    res.end(
      JSON.stringify({
        statusCode: 502,
        messageAr: `تعذر الاتصال بالخادم الأونلاين: ${err.message}`,
      }),
    );
  });

  req.pipe(proxyReq, { end: true });
});

server.listen(PORT, '127.0.0.1', () => {
  console.log(`[Rahal CORS Proxy] http://127.0.0.1:${PORT} -> ${targetUrl.origin}`);
});
