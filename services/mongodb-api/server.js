'use strict';

const http = require('node:http');
const { MongoClient } = require('mongodb');

const port = Number.parseInt(process.env.PORT || '3000', 10);
const mongoUri = process.env.MONGODB_URI;
const databaseName = process.env.MONGODB_DB || 'sourceofmana';

if (!mongoUri) {
  console.error('Missing required environment variable: MONGODB_URI');
  process.exit(1);
}

const client = new MongoClient(mongoUri, {
  appName: 'sourceofmana-mongodb-bootstrap',
  serverSelectionTimeoutMS: 10000,
});

let database;
let shuttingDown = false;

function sendJson(response, statusCode, payload) {
  response.writeHead(statusCode, {
    'content-type': 'application/json; charset=utf-8',
    'cache-control': 'no-store',
    'x-content-type-options': 'nosniff',
  });
  response.end(JSON.stringify(payload));
}

const server = http.createServer(async (request, response) => {
  const pathname = new URL(request.url, 'http://localhost').pathname;

  if (request.method === 'GET' && pathname === '/health') {
    return sendJson(response, 200, { status: 'ok', service: 'mongodb-api-bootstrap' });
  }

  if (request.method === 'GET' && pathname === '/ready') {
    if (!database || shuttingDown) {
      return sendJson(response, 503, { status: 'not_ready' });
    }

    try {
      await database.command({ ping: 1 });
      return sendJson(response, 200, { status: 'ready', database: databaseName });
    } catch (_error) {
      return sendJson(response, 503, { status: 'database_unavailable' });
    }
  }

  return sendJson(response, 404, { error: 'not_found' });
});

async function shutdown(signal) {
  if (shuttingDown) return;
  shuttingDown = true;
  console.log(`Received ${signal}; shutting down.`);

  server.close(async () => {
    try {
      await client.close();
    } finally {
      process.exit(0);
    }
  });

  setTimeout(() => process.exit(1), 10000).unref();
}

async function start() {
  try {
    await client.connect();
    database = client.db(databaseName);
    await database.command({ ping: 1 });

    server.listen(port, '0.0.0.0', () => {
      console.log(`MongoDB bootstrap listening on port ${port}.`);
    });
  } catch (error) {
    // Avoid logging connection strings or credentials from the MongoDB URI.
    console.error(`MongoDB startup failed (${error.name || 'Error'}). Check MONGODB_URI, Atlas network access, and database-user permissions.`);
    await client.close().catch(() => {});
    process.exit(1);
  }
}

process.on('SIGTERM', () => shutdown('SIGTERM'));
process.on('SIGINT', () => shutdown('SIGINT'));
start();
