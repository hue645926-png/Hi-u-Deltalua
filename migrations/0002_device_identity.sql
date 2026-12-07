ALTER TABLE devices ADD COLUMN native_hash TEXT NOT NULL DEFAULT '';
ALTER TABLE devices ADD COLUMN info_json TEXT NOT NULL DEFAULT '{}';
CREATE TRIGGER enforce_native_device BEFORE INSERT ON devices
WHEN EXISTS(SELECT 1 FROM devices WHERE license_id=NEW.license_id AND device_hash=NEW.device_hash AND native_hash<>'' AND native_hash<>NEW.native_hash)
BEGIN
 SELECT RAISE(ABORT,'DEVICE_MISMATCH');
END;
