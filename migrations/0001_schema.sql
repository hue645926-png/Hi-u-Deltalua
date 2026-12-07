PRAGMA foreign_keys=ON;
CREATE TABLE IF NOT EXISTS licenses (
 id TEXT PRIMARY KEY, key_hash TEXT NOT NULL UNIQUE, key_prefix TEXT NOT NULL,
 label TEXT NOT NULL DEFAULT '', status TEXT NOT NULL DEFAULT 'active' CHECK(status IN('active','blocked')),
 duration_seconds INTEGER NOT NULL CHECK(duration_seconds BETWEEN 3600 AND 315360000),
 created_at INTEGER NOT NULL, activated_at INTEGER, expires_at INTEGER,
 device_limit INTEGER NOT NULL CHECK(device_limit BETWEEN 1 AND 10),
 features TEXT NOT NULL DEFAULT '["core"]', revision INTEGER NOT NULL DEFAULT 1
);
CREATE TABLE IF NOT EXISTS devices (
 id TEXT PRIMARY KEY, license_id TEXT NOT NULL REFERENCES licenses(id) ON DELETE CASCADE,
 device_hash TEXT NOT NULL, first_seen INTEGER NOT NULL, last_seen INTEGER NOT NULL,
 UNIQUE(license_id,device_hash)
);
CREATE TRIGGER IF NOT EXISTS enforce_device_limit BEFORE INSERT ON devices
WHEN NOT EXISTS(SELECT 1 FROM devices WHERE license_id=NEW.license_id AND device_hash=NEW.device_hash)
BEGIN
 SELECT CASE WHEN (SELECT count(*) FROM devices WHERE license_id=NEW.license_id)>=(SELECT device_limit FROM licenses WHERE id=NEW.license_id)
 THEN RAISE(ABORT,'DEVICE_LIMIT') END;
END;
CREATE TABLE IF NOT EXISTS releases (
 id TEXT PRIMARY KEY, version TEXT NOT NULL, enabled INTEGER NOT NULL DEFAULT 1,
 payload_sha256 TEXT NOT NULL, wrapped_keys TEXT NOT NULL, created_at INTEGER NOT NULL
);
CREATE TABLE IF NOT EXISTS challenges (
 id TEXT PRIMARY KEY, nonce_hash TEXT NOT NULL, device_hash TEXT NOT NULL,
 release_id TEXT NOT NULL, expires_at INTEGER NOT NULL, client_nonce TEXT NOT NULL, used_by TEXT
);
CREATE TABLE IF NOT EXISTS sessions (
 id TEXT PRIMARY KEY, license_id TEXT NOT NULL REFERENCES licenses(id) ON DELETE CASCADE,
 device_id TEXT NOT NULL REFERENCES devices(id) ON DELETE CASCADE,
 device_hash TEXT NOT NULL, release_id TEXT NOT NULL, revision INTEGER NOT NULL,
 refresh_hash TEXT NOT NULL UNIQUE, refresh_expires_at INTEGER NOT NULL,
 created_at INTEGER NOT NULL, last_seen INTEGER NOT NULL, challenge_id TEXT NOT NULL
);
CREATE TRIGGER IF NOT EXISTS consume_challenge BEFORE INSERT ON sessions BEGIN
 SELECT CASE WHEN NOT EXISTS(SELECT 1 FROM challenges WHERE id=NEW.challenge_id AND used_by IS NULL AND device_hash=NEW.device_hash AND release_id=NEW.release_id AND expires_at>NEW.created_at)
 THEN RAISE(ABORT,'CHALLENGE_INVALID') END;
 UPDATE challenges SET used_by=NEW.id WHERE id=NEW.challenge_id;
END;
CREATE TABLE IF NOT EXISTS admin_sessions (token_hash TEXT PRIMARY KEY,csrf TEXT NOT NULL,expires_at INTEGER NOT NULL);
CREATE TABLE IF NOT EXISTS rate_limits (bucket TEXT PRIMARY KEY,count INTEGER NOT NULL,expires_at INTEGER NOT NULL);
CREATE TABLE IF NOT EXISTS audit (id INTEGER PRIMARY KEY AUTOINCREMENT,at INTEGER NOT NULL,action TEXT NOT NULL,target_id TEXT,detail TEXT NOT NULL DEFAULT '{}');
CREATE INDEX IF NOT EXISTS devices_license ON devices(license_id);
CREATE INDEX IF NOT EXISTS sessions_license ON sessions(license_id);
CREATE INDEX IF NOT EXISTS audit_time ON audit(at DESC);
CREATE INDEX IF NOT EXISTS challenges_expiry ON challenges(expires_at);

CREATE TRIGGER IF NOT EXISTS require_active_license BEFORE INSERT ON devices BEGIN
 SELECT CASE WHEN NOT EXISTS(SELECT 1 FROM licenses WHERE id=NEW.license_id AND status='active' AND expires_at>NEW.last_seen)
 THEN RAISE(ABORT,'LICENSE_INACTIVE') END;
END;
CREATE TRIGGER IF NOT EXISTS consume_refresh_challenge BEFORE UPDATE OF refresh_hash ON sessions BEGIN
 SELECT CASE WHEN NOT EXISTS(SELECT 1 FROM challenges WHERE id=NEW.challenge_id AND used_by IS NULL AND device_hash=NEW.device_hash AND release_id=NEW.release_id AND expires_at>NEW.last_seen)
 THEN RAISE(ABORT,'CHALLENGE_INVALID') END;
 UPDATE challenges SET used_by=NEW.id WHERE id=NEW.challenge_id;
END;
