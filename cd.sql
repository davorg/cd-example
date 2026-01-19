-- Enable FK enforcement (SQLite requires this at runtime)
PRAGMA foreign_keys = ON;

CREATE TABLE artist (
  id   INTEGER PRIMARY KEY,
  name TEXT NOT NULL UNIQUE
);

CREATE TABLE cd (
  id        INTEGER PRIMARY KEY,
  artist_id INTEGER NOT NULL,
  title     TEXT NOT NULL,
  year      INTEGER,
  FOREIGN KEY (artist_id) REFERENCES artist(id)
    ON UPDATE CASCADE
    ON DELETE CASCADE
);

CREATE TABLE track (
  id       INTEGER PRIMARY KEY,
  cd_id    INTEGER NOT NULL,
  title    TEXT NOT NULL,
  track_no INTEGER NOT NULL,
  FOREIGN KEY (cd_id) REFERENCES cd(id)
    ON UPDATE CASCADE
    ON DELETE CASCADE,
  UNIQUE (cd_id, track_no)
);

