
PRAGMA foreign_keys = ON;

-- Countries
CREATE TABLE countries (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL UNIQUE,
    code TEXT UNIQUE
);

-- Leagues
CREATE TABLE leagues (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    country_id INTEGER REFERENCES countries(id),
    name TEXT NOT NULL,
    level TEXT,
    UNIQUE(country_id, name)
);

-- Teams
CREATE TABLE teams (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    country_id INTEGER REFERENCES countries(id),
    UNIQUE(name, country_id)
);

-- Matches
CREATE TABLE matches (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    league_id INTEGER NOT NULL REFERENCES leagues(id),
    home_team_id INTEGER NOT NULL REFERENCES teams(id),
    away_team_id INTEGER NOT NULL REFERENCES teams(id),
    season TEXT,
    kickoff_at TEXT NOT NULL,
    status TEXT NOT NULL DEFAULT 'scheduled',
    source_id INTEGER,
    external_id TEXT,
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CHECK(home_team_id <> away_team_id),
    UNIQUE(source_id, external_id)
);

-- Match results
CREATE TABLE match_results (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    match_id INTEGER NOT NULL UNIQUE REFERENCES matches(id),
    home_score INTEGER NOT NULL,
    away_score INTEGER NOT NULL,
    half_time_home_score INTEGER,
    half_time_away_score INTEGER,
    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Match statistics
CREATE TABLE match_statistics (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    match_id INTEGER NOT NULL REFERENCES matches(id),
    metric_name TEXT NOT NULL,
    home_value REAL,
    away_value REAL,
    UNIQUE(match_id, metric_name)
);

-- Bookmakers
CREATE TABLE bookmakers (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL UNIQUE
);

-- Data sources
CREATE TABLE data_sources (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL UNIQUE,
    base_url TEXT,
    is_active INTEGER NOT NULL DEFAULT 1,
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Odds markets and outcomes
CREATE TABLE odds_markets (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    market_key TEXT NOT NULL,
    outcome_key TEXT NOT NULL,
    UNIQUE(market_key, outcome_key)
);

-- Odds snapshots
CREATE TABLE odds_snapshots (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    match_id INTEGER NOT NULL REFERENCES matches(id),
    bookmaker_id INTEGER NOT NULL REFERENCES bookmakers(id),
    market_id INTEGER NOT NULL REFERENCES odds_markets(id),
    source_id INTEGER REFERENCES data_sources(id),
    odds REAL NOT NULL,
    odds_phase TEXT NOT NULL DEFAULT 'current',
    captured_at TEXT NOT NULL,
    CHECK(odds > 1.0),
    CHECK(odds_phase IN ('opening', 'closing', 'current')),
    UNIQUE(match_id, bookmaker_id, market_id, odds_phase, captured_at)
);

-- Collection logs
CREATE TABLE collection_logs (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    source_id INTEGER REFERENCES data_sources(id),
    task_name TEXT NOT NULL,
    status TEXT NOT NULL,
    records_collected INTEGER NOT NULL DEFAULT 0,
    error_message TEXT,
    started_at TEXT NOT NULL,
    finished_at TEXT
);

-- Synchronization cursors
CREATE TABLE sync_cursors (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    source_id INTEGER NOT NULL REFERENCES data_sources(id),
    cursor_key TEXT NOT NULL,
    cursor_value TEXT,
    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(source_id, cursor_key)
);

-- Indexes
CREATE INDEX idx_matches_kickoff ON matches(kickoff_at);
CREATE INDEX idx_matches_league ON matches(league_id);
CREATE INDEX idx_matches_teams ON matches(home_team_id, away_team_id);
CREATE INDEX idx_odds_match ON odds_snapshots(match_id);
CREATE INDEX idx_odds_captured ON odds_snapshots(captured_at);
CREATE INDEX idx_odds_market ON odds_snapshots(market_id);
CREATE INDEX idx_results_match ON match_results(match_id);
CREATE INDEX idx_statistics_match ON match_statistics(match_id);
