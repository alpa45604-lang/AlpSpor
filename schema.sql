
CREATE TABLE IF NOT EXISTS matches (
    id TEXT PRIMARY KEY NOT NULL,

    title TEXT NOT NULL,

    home_team TEXT NOT NULL,

    away_team TEXT NOT NULL,

    home_logo TEXT DEFAULT '',

    away_logo TEXT DEFAULT '',

    stream_url TEXT DEFAULT '',

    match_time TEXT NOT NULL,

    status TEXT NOT NULL DEFAULT 'upcoming'
        CHECK (status IN ('live', 'upcoming', 'finished')),

    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_matches_status
ON matches(status);

CREATE INDEX IF NOT EXISTS idx_matches_time
ON matches(match_time);

CREATE INDEX IF NOT EXISTS idx_matches_status_time
ON matches(status, match_time);

-- Reklam alanları (altı sayfa reklamı + beş canlı yayın reklamı)
CREATE TABLE IF NOT EXISTS ad_slots (
    slot TEXT PRIMARY KEY NOT NULL,
    image_url TEXT NOT NULL DEFAULT '',
    target_url TEXT NOT NULL DEFAULT '',
    active INTEGER NOT NULL DEFAULT 0 CHECK (active IN (0, 1)),
    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Canlı yayın izleyici oturumları
CREATE TABLE IF NOT EXISTS stream_view_sessions (
    match_id TEXT NOT NULL,
    viewer_id TEXT NOT NULL,
    first_seen INTEGER NOT NULL,
    last_seen INTEGER NOT NULL,
    PRIMARY KEY (match_id, viewer_id),
    FOREIGN KEY (match_id) REFERENCES matches(id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_stream_view_sessions_last_seen
ON stream_view_sessions(last_seen);

CREATE INDEX IF NOT EXISTS idx_stream_view_sessions_match_last_seen
ON stream_view_sessions(match_id, last_seen);
