-- 1. App configuration (including the DM password hash)
CREATE TABLE IF NOT EXISTS app_config (
    key TEXT PRIMARY KEY,
    value TEXT NOT NULL
);

-- 2. Characters
CREATE TABLE IF NOT EXISTS characters (
    id TEXT PRIMARY KEY,
    character_name TEXT NOT NULL,
    player_name TEXT DEFAULT '',
    class_name TEXT NOT NULL,
    short_class TEXT NOT NULL,
    theme_color TEXT DEFAULT '#8b5cf6',
    level INTEGER NOT NULL DEFAULT 1,
    ac INTEGER NOT NULL DEFAULT 10,
    hp_current INTEGER NOT NULL DEFAULT 10,
    hp_max INTEGER NOT NULL DEFAULT 10,
    hp_temp INTEGER NOT NULL DEFAULT 0,
    initiative_bonus INTEGER NOT NULL DEFAULT 0,
    speed TEXT NOT NULL DEFAULT '30 pies',
    stats_json TEXT NOT NULL DEFAULT '{"str":10,"dex":10,"con":10,"int":10,"wis":10,"cha":10}',
    saves_prof_json TEXT NOT NULL DEFAULT '[]',
    spell_levels_json TEXT,
    updated_at INTEGER NOT NULL
);

-- 3. Character resources
CREATE TABLE IF NOT EXISTS resources (
    id TEXT PRIMARY KEY,
    character_id TEXT NOT NULL REFERENCES characters(id) ON DELETE CASCADE,
    name TEXT NOT NULL,
    current_val INTEGER NOT NULL,
    max_base INTEGER NOT NULL DEFAULT 1,
    reset_on TEXT NOT NULL DEFAULT 'Descanso largo',
    min_level INTEGER NOT NULL DEFAULT 1,
    by_level_json TEXT,
    sort_order INTEGER NOT NULL DEFAULT 0,
    updated_at INTEGER NOT NULL
);

-- 4. Character entries: abilities, spells, animals, inventory
CREATE TABLE IF NOT EXISTS entries (
    id TEXT PRIMARY KEY,
    character_id TEXT NOT NULL REFERENCES characters(id) ON DELETE CASCADE,
    section TEXT NOT NULL,
    name TEXT NOT NULL,
    timing TEXT NOT NULL DEFAULT 'Passive/Free',
    cost TEXT DEFAULT '',
    tag TEXT DEFAULT '',
    summary TEXT DEFAULT '',
    details TEXT DEFAULT '',
    min_level INTEGER NOT NULL DEFAULT 1,
    spend_json TEXT,
    meta_json TEXT,
    sort_order INTEGER NOT NULL DEFAULT 0,
    updated_at INTEGER NOT NULL
);

-- 5. Shared session feed (reserved for future session events)
CREATE TABLE IF NOT EXISTS session_feed (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    character_id TEXT NOT NULL,
    character_name TEXT NOT NULL,
    theme_color TEXT NOT NULL,
    event_type TEXT NOT NULL,
    title TEXT NOT NULL,
    result_main TEXT NOT NULL,
    result_sub TEXT DEFAULT '',
    created_at INTEGER NOT NULL
);

-- Indexes for faster lookups
CREATE INDEX IF NOT EXISTS idx_resources_char
ON resources(character_id, sort_order);

CREATE INDEX IF NOT EXISTS idx_entries_char_sec
ON entries(character_id, section, sort_order);

CREATE INDEX IF NOT EXISTS idx_feed_created
ON session_feed(created_at DESC);
