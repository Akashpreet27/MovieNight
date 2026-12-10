const Database = require("better-sqlite3");

const db = new Database("movienight.db");

db.prepare(`
    CREATE TABLE IF NOT EXISTS watchlist (
        id INTEGER PRIMARY KEY,
        title TEXT,
        overview TEXT,
        poster_path TEXT,
        release_date TEXT
    )
`).run();

module.exports = db;