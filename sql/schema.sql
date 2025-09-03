PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS Teams (
    team_id     INTEGER PRIMARY KEY AUTOINCREMENT,
    team_name   TEXT NOT NULL,
    country     TEXT
);

CREATE TABLE IF NOT EXISTS Players (
    player_id     INTEGER PRIMARY KEY AUTOINCREMENT,
    full_name     TEXT NOT NULL,
    playing_role  TEXT,
    batting_style TEXT,
    bowling_style TEXT,
    team_id       INTEGER,
    FOREIGN KEY (team_id) REFERENCES Teams(team_id) ON DELETE SET NULL
);

CREATE TABLE IF NOT EXISTS Venues (
    venue_id   INTEGER PRIMARY KEY AUTOINCREMENT,
    venue_name TEXT NOT NULL,
    city       TEXT,
    country    TEXT,
    capacity   INTEGER
);

CREATE TABLE IF NOT EXISTS Matches (
    match_id          INTEGER PRIMARY KEY AUTOINCREMENT,
    match_description TEXT,
    team1_id          INTEGER,
    team2_id          INTEGER,
    venue_id          INTEGER,
    match_date        TEXT,
    result            TEXT,
    FOREIGN KEY (team1_id) REFERENCES Teams(team_id),
    FOREIGN KEY (team2_id) REFERENCES Teams(team_id),
    FOREIGN KEY (venue_id) REFERENCES Venues(venue_id)
);

CREATE TABLE IF NOT EXISTS PlayerStats (
    stat_id      INTEGER PRIMARY KEY AUTOINCREMENT,
    player_id    INTEGER NOT NULL,
    match_id     INTEGER NOT NULL,
    runs         INTEGER DEFAULT 0,
    wickets      INTEGER DEFAULT 0,
    strike_rate  REAL,
    economy_rate REAL,
    FOREIGN KEY (player_id) REFERENCES Players(player_id) ON DELETE CASCADE,
    FOREIGN KEY (match_id)  REFERENCES Matches(match_id)  ON DELETE CASCADE
);
