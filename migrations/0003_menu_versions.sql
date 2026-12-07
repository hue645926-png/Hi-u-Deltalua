CREATE TABLE menu_versions (
 id TEXT PRIMARY KEY, version TEXT NOT NULL, notes TEXT NOT NULL DEFAULT '',
 filename TEXT NOT NULL, status TEXT NOT NULL CHECK(status IN('compiling','ready','failed')),
 source_sha256 TEXT NOT NULL, source_bytes INTEGER NOT NULL,
 core_sha256 TEXT, core_bytes INTEGER, bundle_sha256 TEXT, bundle_bytes INTEGER,
 compiler TEXT NOT NULL DEFAULT 'lua-5.3.6/dfm-v1', error TEXT NOT NULL DEFAULT '',
 created_at INTEGER NOT NULL
);
CREATE TABLE menu_artifacts (
 version_id TEXT NOT NULL REFERENCES menu_versions(id) ON DELETE CASCADE,
 kind TEXT NOT NULL CHECK(kind IN('source','bundle')), part INTEGER NOT NULL,
 data TEXT NOT NULL, PRIMARY KEY(version_id,kind,part)
);
CREATE TABLE menu_channels (
 id TEXT PRIMARY KEY, active_release_id TEXT NOT NULL REFERENCES releases(id),
 updated_at INTEGER NOT NULL, revision INTEGER NOT NULL DEFAULT 1
);
CREATE INDEX menu_versions_created ON menu_versions(created_at DESC);
ALTER TABLE sessions ADD COLUMN channel_id TEXT NOT NULL DEFAULT '';
ALTER TABLE challenges ADD COLUMN channel_id TEXT NOT NULL DEFAULT '';
