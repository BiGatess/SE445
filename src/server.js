// Enhanced server with optional SQLite DB support
const express = require('express');
const path = require('path');
const fs = require('fs');
const sqlite3 = require('sqlite3').verbose && require('sqlite3').verbose();
const app = express();
const port = process.env.PORT || 3000;

// Serve static files from 'public' if exists
const staticDir = path.join(__dirname, '..', 'public');
if (fs.existsSync(staticDir)) app.use(express.static(staticDir));

// DB path (data/database.sqlite or any .db placed in data/)
const dbDir = path.join(__dirname, '..', 'data');
let dbPath = null;
// find first .sqlite or .db file in data/
if (fs.existsSync(dbDir)) {
  const files = fs.readdirSync(dbDir);
  for (const f of files) {
    if (f.endsWith('.sqlite') || f.endsWith('.db') || f.endsWith('.sqlite3')) {
      dbPath = path.join(dbDir, f);
      break;
    }
  }
}

// function to open DB (if exists)
function openDb() {
  if (!dbPath) return null;
  try {
    const db = new sqlite3.Database(dbPath);
    return db;
  } catch (e) {
    console.error('Failed to open DB:', e);
    return null;
  }
}

// health check
app.get('/health', (req, res) => res.json({status: 'ok', db: !!dbPath}));

// endpoint: list tables
app.get('/api/tables', (req, res) => {
  const db = openDb();
  if (!db) return res.status(404).json({error: 'No database found'});
  db.all("SELECT name, type FROM sqlite_master WHERE type IN ('table','view') AND name NOT LIKE 'sqlite_%' ORDER BY name;", (err, rows) => {
    db.close();
    if (err) return res.status(500).json({error: err.message});
    res.json({tables: rows});
  });
});

// endpoint: query a table (limit results)
app.get('/api/table/:name', (req, res) => {
  const name = req.params.name;
  const limit = parseInt(req.query.limit) || 100;
  const db = openDb();
  if (!db) return res.status(404).json({error: 'No database found'});
  // basic sanitization of table name: allow letters, numbers, underscore
  if (!/^[A-Za-z0-9_]+$/.test(name)) return res.status(400).json({error: 'Invalid table name'});
  const sql = `SELECT * FROM "${name}" LIMIT ${limit};`;
  db.all(sql, (err, rows) => {
    db.close();
    if (err) return res.status(500).json({error: err.message});
    res.json({rows});
  });
});

// root fallback - serve index.html or info
app.get('/', (req, res) => {
  const index = path.join(staticDir, 'index.html');
  if (fs.existsSync(index)) return res.sendFile(index);
  res.type('text/plain').send('Project converted. Use /health and /api endpoints. See README for instructions.');
});

app.listen(port, () => console.log(`Server listening on port ${port}`));
