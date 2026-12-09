import {random,sha,hmac,equal,passwordHash,newLicenseKey,b64u,unb64,wrapKeys,unwrapKeys} from './crypto.mjs';
import {publicDevice} from './devices.mjs';
import {compileBrandedEntrance,entranceBaseSha256} from './menu_versions.mjs';

export const SELLER_MESSAGES = {
 SELLER_INVALID: 'Tài khoản hoặc mã đại lý không đúng.',
 SELLER_BLOCKED: 'Tài khoản đại lý đã bị khóa. Liên hệ Admin.',
 SELLER_EXISTS: 'Tên tài khoản đại lý đã tồn tại.',
 SELLER_UNAUTHORIZED: 'Vui lòng đăng nhập tài khoản đại lý.',
 INSUFFICIENT_BALANCE: 'Số dư ngày không đủ để thực hiện thao tác này.',
 SELLER_PERMISSION_DENIED: 'Admin chưa cấp quyền thực hiện chức năng này cho tài khoản của bạn.',
 DEVICE_LIMIT_EXCEEDED: 'Số thiết bị vượt quá giới hạn tối đa Admin cấp cho đại lý.',
};

const sellerCookie = request => (request.headers.get('cookie') || '').split(';').map(v => v.trim().split('=')).find(([k]) => k === 'nvh_seller')?.[1] || '';

function sellerKeyPrefix(seller) {
 const raw = String(seller?.display_name || seller?.username || 'SLR')
  .normalize('NFD').replace(/[\u0300-\u036f]/g, '').replace(/đ/gi, 'D')
  .toUpperCase().replace(/[^A-Z0-9]/g, '').slice(0, 10);
 return raw.length >= 2 ? raw : (String(seller?.username || 'SLR').toUpperCase().replace(/[^A-Z0-9]/g, '').slice(0, 10) || 'SLR');
}

export function newSellerCode() {
 const alphabet = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
 const raw = new Uint8Array(12);
 crypto.getRandomValues(raw);
 let out = 'SLR';
 for (let i = 0; i < 12; i++) {
  if (i % 4 === 0) out += '-';
  out += alphabet[raw[i] % alphabet.length];
 }
 return out;
}

export async function ensureSellerTables(env) {
 await env.DB.batch([
  env.DB.prepare(`CREATE TABLE IF NOT EXISTS sellers(
   id TEXT PRIMARY KEY,
   username TEXT NOT NULL UNIQUE,
   display_name TEXT NOT NULL,
   code_salt TEXT NOT NULL,
   code_hash TEXT NOT NULL,
   status TEXT NOT NULL DEFAULT 'active',
   balance_days INTEGER NOT NULL DEFAULT 0,
   max_devices_per_key INTEGER NOT NULL DEFAULT 1,
   allow_reset_device INTEGER NOT NULL DEFAULT 1,
   allow_extend INTEGER NOT NULL DEFAULT 1,
   allow_delete INTEGER NOT NULL DEFAULT 1,
   note TEXT NOT NULL DEFAULT '',
   created_at INTEGER NOT NULL,
   updated_at INTEGER NOT NULL,
   last_login_at INTEGER
  )`),
  env.DB.prepare(`CREATE TABLE IF NOT EXISTS seller_sessions(
   token_hash TEXT PRIMARY KEY,
   seller_id TEXT NOT NULL,
   csrf TEXT NOT NULL,
   expires_at INTEGER NOT NULL
  )`),
  env.DB.prepare(`CREATE TABLE IF NOT EXISTS license_owners(
   license_id TEXT PRIMARY KEY,
   seller_id TEXT NOT NULL,
   created_at INTEGER NOT NULL
  )`),
  env.DB.prepare(`CREATE TABLE IF NOT EXISTS seller_ledger(
   id INTEGER PRIMARY KEY AUTOINCREMENT,
   seller_id TEXT NOT NULL,
   delta_days INTEGER NOT NULL,
   balance_after INTEGER NOT NULL,
   reason TEXT NOT NULL,
   detail TEXT NOT NULL DEFAULT '{}',
   at INTEGER NOT NULL
  )`),
  env.DB.prepare(`CREATE TABLE IF NOT EXISTS seller_entrance_builds(
   seller_id TEXT PRIMARY KEY,
   brand TEXT NOT NULL,
   base_sha256 TEXT NOT NULL,
   sha256 TEXT NOT NULL,
   byte_length INTEGER NOT NULL,
   updated_at INTEGER NOT NULL
  )`),
  env.DB.prepare(`CREATE TABLE IF NOT EXISTS seller_entrance_parts(
   seller_id TEXT NOT NULL,
   part INTEGER NOT NULL,
   data TEXT NOT NULL,
   PRIMARY KEY(seller_id, part)
  )`),
  env.DB.prepare(`CREATE TABLE IF NOT EXISTS seller_logos(
   seller_id TEXT PRIMARY KEY,
   png_b64 TEXT NOT NULL,
   sha256 TEXT NOT NULL,
   byte_length INTEGER NOT NULL,
   updated_at INTEGER NOT NULL
  )`),
  env.DB.prepare(`CREATE TABLE IF NOT EXISTS license_key_vault(
   license_id TEXT PRIMARY KEY,
   cipher TEXT NOT NULL
  )`),
  env.DB.prepare('CREATE INDEX IF NOT EXISTS idx_license_owners_seller ON license_owners(seller_id)'),
  env.DB.prepare('CREATE INDEX IF NOT EXISTS idx_seller_ledger_seller ON seller_ledger(seller_id, id DESC)'),
 ]);
}

export async function storeKeyVault(env, licenseId, rawKey) {
 try {
  await ensureSellerTables(env);
  const cipher = await wrapKeys(env.RELEASE_MASTER_KEY, 'key:' + licenseId, {key: rawKey});
  await env.DB.prepare('INSERT INTO license_key_vault(license_id,cipher)VALUES(?,?) ON CONFLICT(license_id)DO UPDATE SET cipher=excluded.cipher').bind(licenseId, cipher).run();
 } catch {}
}

export async function revealKeyVault(env, licenseId) {
 await ensureSellerTables(env);
 const row = await env.DB.prepare('SELECT cipher FROM license_key_vault WHERE license_id=?').bind(licenseId).first();
 if (!row) return null;
 const data = await unwrapKeys(env.RELEASE_MASTER_KEY, 'key:' + licenseId, row.cipher);
 return data?.key || null;
}

export async function attachFullKeys(env, rows) {
 if (!rows.length) return rows;
 await ensureSellerTables(env);
 const ids = rows.map(r => r.id);
 const ph = ids.map(() => '?').join(',');
 const vaultRows = await env.DB.prepare(`SELECT license_id,cipher FROM license_key_vault WHERE license_id IN (${ph})`).bind(...ids).all();
 const map = new Map();
 for (const vr of vaultRows.results) {
  try {
   const d = await unwrapKeys(env.RELEASE_MASTER_KEY, 'key:' + vr.license_id, vr.cipher);
   if (d?.key) map.set(vr.license_id, d.key);
  } catch {}
 }
 return rows.map(r => ({...r, full_key: map.get(r.id) || null}));
}

export async function getLicenseBrandAssets(env, licenseId) {
 try {
  await ensureSellerTables(env);
  const row = await env.DB.prepare('SELECT s.display_name, sl.png_b64 FROM license_owners lo JOIN sellers s ON s.id=lo.seller_id LEFT JOIN seller_logos sl ON sl.seller_id=s.id WHERE lo.license_id=?').bind(licenseId).first();
  if (!row) return null;
  return {brand: row.display_name || null, logo_b64: row.png_b64 || null};
 } catch {
  return null;
 }
}

function isPng(data) {
 return data && data.length > 24 && data.length <= 65536
  && data[0] === 0x89 && data[1] === 0x50 && data[2] === 0x4e && data[3] === 0x47
  && data[4] === 0x0d && data[5] === 0x0a && data[6] === 0x1a && data[7] === 0x0a;
}

async function ensureSellerEntrance(env, seller, time) {
 const cacheKey = entranceBaseSha256;
 const existing = await env.DB.prepare('SELECT * FROM seller_entrance_builds WHERE seller_id=?').bind(seller.id).first();
 if (existing && existing.brand === seller.display_name && existing.base_sha256 === cacheKey) {
  return existing;
 }
 let bytesOut, shaOut;
 if (env.MENU_COMPILER) {
  const stub = env.MENU_COMPILER.get(env.MENU_COMPILER.idFromName('lua53'));
  const res = await stub.fetch(new Request('https://compiler.internal/compile-entrance', {
   method: 'POST',
   headers: {'Content-Type': 'application/json'},
   body: JSON.stringify({brand: seller.display_name}),
  }));
  const payload = await res.json();
  if (!res.ok || !payload.ok) throw Error('ENTRANCE_COMPILE_FAILED');
  bytesOut = unb64(payload.data_b64);
  shaOut = payload.sha256;
 } else {
  const built = await compileBrandedEntrance(seller.display_name);
  bytesOut = built.bytes;
  shaOut = built.sha256;
 }
 const stmts = [
  env.DB.prepare('DELETE FROM seller_entrance_parts WHERE seller_id=?').bind(seller.id),
  env.DB.prepare('INSERT INTO seller_entrance_builds(seller_id,brand,base_sha256,sha256,byte_length,updated_at)VALUES(?,?,?,?,?,?) ON CONFLICT(seller_id)DO UPDATE SET brand=excluded.brand,base_sha256=excluded.base_sha256,sha256=excluded.sha256,byte_length=excluded.byte_length,updated_at=excluded.updated_at')
   .bind(seller.id, seller.display_name, cacheKey, shaOut, bytesOut.length, time),
 ];
 for (let p = 0, idx = 0; p < bytesOut.length; p += 49152, idx++) {
  stmts.push(env.DB.prepare('INSERT INTO seller_entrance_parts(seller_id,part,data)VALUES(?,?,?)').bind(seller.id, idx, b64u(bytesOut.subarray(p, p + 49152))));
 }
 for (let i = 0; i < stmts.length; i += 24) await env.DB.batch(stmts.slice(i, i + 24));
 return {seller_id: seller.id, brand: seller.display_name, base_sha256: cacheKey, sha256: shaOut, byte_length: bytesOut.length, updated_at: time};
}

async function readSellerEntranceBytes(env, sellerId) {
 const rows = await env.DB.prepare('SELECT part,data FROM seller_entrance_parts WHERE seller_id=? ORDER BY part').bind(sellerId).all();
 if (!rows.results.length) return null;
 const chunks = rows.results.map((r, i) => {
  if (r.part !== i) throw Error('ENTRANCE_PART_INCOMPLETE');
  return unb64(r.data);
 });
 const out = new Uint8Array(chunks.reduce((n, c) => n + c.length, 0));
 let at = 0;
 for (const c of chunks) { out.set(c, at); at += c.length; }
 return out;
}

function publicSeller(row) {
 return {
  id: row.id,
  username: row.username,
  display_name: row.display_name,
  status: row.status,
  balance_days: row.balance_days,
  max_devices_per_key: row.max_devices_per_key,
  allow_reset_device: !!row.allow_reset_device,
  allow_extend: !!row.allow_extend,
  allow_delete: !!row.allow_delete,
  note: row.note || '',
  created_at: row.created_at,
  updated_at: row.updated_at,
  last_login_at: row.last_login_at || null,
 };
}

async function requireSeller(request, env, h) {
 await ensureSellerTables(env);
 const value = sellerCookie(request);
 if (!value) h.fail('SELLER_UNAUTHORIZED', 401);
 const t = h.now(env);
 const session = await env.DB.prepare('SELECT * FROM seller_sessions WHERE token_hash=? AND expires_at>?').bind(await sha(value), t).first();
 if (!session) h.fail('SELLER_UNAUTHORIZED', 401);
 const seller = await env.DB.prepare('SELECT * FROM sellers WHERE id=?').bind(session.seller_id).first();
 if (!seller) h.fail('SELLER_UNAUTHORIZED', 401);
 if (seller.status !== 'active') h.fail('SELLER_BLOCKED', 403);
 if (!['GET', 'HEAD'].includes(request.method)) {
  const origin = request.headers.get('Origin');
  if (origin && origin !== new URL(request.url).origin) h.fail('FORBIDDEN', 403);
  if (!equal(request.headers.get('X-CSRF-Token') || '', session.csrf)) h.fail('FORBIDDEN', 403);
 }
 return {session, seller};
}

async function addLedger(env, sellerId, deltaDays, balanceAfter, reason, detail, time) {
 await env.DB.prepare('INSERT INTO seller_ledger(seller_id,delta_days,balance_after,reason,detail,at)VALUES(?,?,?,?,?,?)')
  .bind(sellerId, deltaDays, balanceAfter, reason, JSON.stringify(detail || {}), time).run();
}

export async function adminSellerRoutes(request, env, path, h) {
 if (!path.startsWith('/api/admin/sellers')) return null;
 await ensureSellerTables(env);
 const t = h.now(env);

 if (path === '/api/admin/sellers' && request.method === 'GET') {
  const rows = await env.DB.prepare(`
   SELECT s.*,
    (SELECT count(*) FROM license_owners lo WHERE lo.seller_id=s.id) AS total_keys,
    (SELECT count(*) FROM license_owners lo JOIN licenses l ON l.id=lo.license_id WHERE lo.seller_id=s.id AND l.status='active' AND l.expires_at>?) AS active_keys,
    (SELECT count(*) FROM license_owners lo JOIN licenses l ON l.id=lo.license_id WHERE lo.seller_id=s.id AND l.status='active' AND l.activated_at IS NULL) AS unactivated_keys,
    (SELECT count(*) FROM license_owners lo JOIN licenses l ON l.id=lo.license_id WHERE lo.seller_id=s.id AND l.status='blocked') AS blocked_keys,
    (SELECT count(DISTINCT se.device_id) FROM sessions se JOIN licenses l ON l.id=se.license_id JOIN license_owners lo ON lo.license_id=l.id WHERE lo.seller_id=s.id AND l.status='active' AND l.expires_at>? AND se.refresh_expires_at>? AND se.revision=l.revision AND se.last_seen>?) AS online_devices,
    (SELECT COALESCE(SUM(-delta_days),0) FROM seller_ledger sl WHERE sl.seller_id=s.id AND sl.delta_days<0 AND sl.reason IN ('create_key','batch_create','extend_key')) AS total_days_spent
   FROM sellers s
   ORDER BY s.created_at DESC
  `).bind(t, t, t, t - 600).all();
  return h.json({
   ok: true,
   sellers: rows.results.map(r => ({
    ...publicSeller(r),
    total_keys: r.total_keys || 0,
    active_keys: r.active_keys || 0,
    unactivated_keys: r.unactivated_keys || 0,
    blocked_keys: r.blocked_keys || 0,
    online_devices: r.online_devices || 0,
    total_days_spent: r.total_days_spent || 0,
   })),
  });
 }

 if (path === '/api/admin/sellers' && request.method === 'POST') {
  const b = await h.body(request);
  const username = h.string(b.username, 3, 32).trim().toLowerCase();
  if (!/^[a-z0-9_.-]{3,32}$/.test(username) || username === 'admin') h.fail('INVALID_REQUEST');
  const displayName = h.string(b.display_name || username, 1, 80).trim();
  const balanceDays = b.balance_days === undefined ? 0 : h.integer(b.balance_days, 0, 1000000);
  const maxDevices = b.max_devices_per_key === undefined ? 1 : h.integer(b.max_devices_per_key, 1, 10);
  const allowReset = b.allow_reset_device === undefined ? 1 : (b.allow_reset_device ? 1 : 0);
  const allowExtend = b.allow_extend === undefined ? 1 : (b.allow_extend ? 1 : 0);
  const allowDelete = b.allow_delete === undefined ? 1 : (b.allow_delete ? 1 : 0);
  const note = String(b.note || '').slice(0, 200);
  const rawCode = b.code ? h.string(b.code, 6, 64).trim() : newSellerCode();
  const salt = random(16);
  const codeHash = await passwordHash(rawCode, salt);
  const sellerId = h.id();
  try {
   await env.DB.prepare('INSERT INTO sellers(id,username,display_name,code_salt,code_hash,status,balance_days,max_devices_per_key,allow_reset_device,allow_extend,allow_delete,note,created_at,updated_at)VALUES(?,?,?,?,?,\'active\',?,?,?,?,?,?,?,?)')
    .bind(sellerId, username, displayName, salt, codeHash, balanceDays, maxDevices, allowReset, allowExtend, allowDelete, note, t, t).run();
  } catch (error) {
   if (String(error).includes('UNIQUE')) h.fail('SELLER_EXISTS', 409);
   throw error;
  }
  if (balanceDays > 0) {
   await addLedger(env, sellerId, balanceDays, balanceDays, 'admin_topup', {note: 'Số dư khởi tạo'}, t);
  }
  await h.audit(env, 'seller.create', sellerId, {username, balance_days: balanceDays, max_devices_per_key: maxDevices});
  const created = await env.DB.prepare('SELECT * FROM sellers WHERE id=?').bind(sellerId).first();
  let entrance = null;
  try { entrance = await ensureSellerEntrance(env, created, t); } catch {}
  return h.json({ok: true, seller: publicSeller(created), code: rawCode, entrance: entrance ? {brand: entrance.brand, sha256: entrance.sha256, bytes: entrance.byte_length} : null}, 201);
 }

 const match = path.match(/^\/api\/admin\/sellers\/([a-f0-9-]+)(?:\/(balance|reset-code|update|block|unblock|delete|ledger))?$/);
 if (!match) return null;
 const sellerId = match[1], action = match[2];
 const seller = await env.DB.prepare('SELECT * FROM sellers WHERE id=?').bind(sellerId).first();
 if (!seller) h.fail('NOT_FOUND', 404);

 if (action === 'ledger' && request.method === 'GET') {
  const rows = await env.DB.prepare('SELECT * FROM seller_ledger WHERE seller_id=? ORDER BY id DESC LIMIT 80').bind(sellerId).all();
  return h.json({ok: true, seller: publicSeller(seller), ledger: rows.results});
 }
 if ((!action && request.method === 'DELETE') || (action === 'delete' && request.method === 'POST')) {
  await env.DB.batch([
   env.DB.prepare('DELETE FROM seller_sessions WHERE seller_id=?').bind(sellerId),
   env.DB.prepare('DELETE FROM seller_ledger WHERE seller_id=?').bind(sellerId),
   env.DB.prepare('DELETE FROM seller_entrance_parts WHERE seller_id=?').bind(sellerId),
   env.DB.prepare('DELETE FROM seller_entrance_builds WHERE seller_id=?').bind(sellerId),
   env.DB.prepare('DELETE FROM seller_logos WHERE seller_id=?').bind(sellerId),
   env.DB.prepare('DELETE FROM sellers WHERE id=?').bind(sellerId),
  ]);
  await h.audit(env, 'seller.delete', sellerId, {username: seller.username});
  return h.json({ok: true});
 }
 if (request.method !== 'POST') h.fail('NOT_FOUND', 404);

 if (action === 'balance') {
  const b = await h.body(request);
  const delta = h.integer(b.delta_days, -1000000, 1000000);
  if (delta === 0) h.fail('INVALID_REQUEST');
  const note = String(b.note || '').slice(0, 160);
  const updated = await env.DB.prepare('UPDATE sellers SET balance_days=MAX(0,balance_days+?),updated_at=? WHERE id=? RETURNING balance_days')
   .bind(delta, t, sellerId).first();
  await addLedger(env, sellerId, delta, updated.balance_days, delta > 0 ? 'admin_topup' : 'admin_deduct', {note}, t);
  await h.audit(env, 'seller.balance', sellerId, {delta_days: delta, balance_after: updated.balance_days, note});
  return h.json({ok: true, balance_days: updated.balance_days});
 }

 if (action === 'reset-code') {
  const b = await h.body(request);
  const rawCode = b.code ? h.string(b.code, 6, 64).trim() : newSellerCode();
  const salt = random(16);
  const codeHash = await passwordHash(rawCode, salt);
  await env.DB.batch([
   env.DB.prepare('UPDATE sellers SET code_salt=?,code_hash=?,updated_at=? WHERE id=?').bind(salt, codeHash, t, sellerId),
   env.DB.prepare('DELETE FROM seller_sessions WHERE seller_id=?').bind(sellerId),
  ]);
  await h.audit(env, 'seller.reset_code', sellerId, {username: seller.username});
  return h.json({ok: true, code: rawCode});
 }

 if (action === 'update') {
  const b = await h.body(request);
  const displayName = b.display_name !== undefined ? h.string(b.display_name, 1, 80).trim() : seller.display_name;
  const maxDevices = b.max_devices_per_key !== undefined ? h.integer(b.max_devices_per_key, 1, 10) : seller.max_devices_per_key;
  const allowReset = b.allow_reset_device !== undefined ? (b.allow_reset_device ? 1 : 0) : seller.allow_reset_device;
  const allowExtend = b.allow_extend !== undefined ? (b.allow_extend ? 1 : 0) : seller.allow_extend;
  const allowDelete = b.allow_delete !== undefined ? (b.allow_delete ? 1 : 0) : seller.allow_delete;
  const note = b.note !== undefined ? String(b.note || '').slice(0, 200) : seller.note;
  await env.DB.prepare('UPDATE sellers SET display_name=?,max_devices_per_key=?,allow_reset_device=?,allow_extend=?,allow_delete=?,note=?,updated_at=? WHERE id=?')
   .bind(displayName, maxDevices, allowReset, allowExtend, allowDelete, note, t, sellerId).run();
  await h.audit(env, 'seller.update', sellerId, {max_devices_per_key: maxDevices, allow_reset_device: !!allowReset, allow_extend: !!allowExtend, allow_delete: !!allowDelete});
  const updated = await env.DB.prepare('SELECT * FROM sellers WHERE id=?').bind(sellerId).first();
  if (updated.display_name !== seller.display_name) {
   try { await ensureSellerEntrance(env, updated, t); } catch {}
  }
  return h.json({ok: true, seller: publicSeller(updated)});
 }

 if (action === 'block' || action === 'unblock') {
  let blockKeys = false;
  try { const b = await h.body(request); blockKeys = !!b.block_keys; } catch {}
  const nextStatus = action === 'block' ? 'blocked' : 'active';
  const stmts = [
   env.DB.prepare('UPDATE sellers SET status=?,updated_at=? WHERE id=?').bind(nextStatus, t, sellerId),
   env.DB.prepare('DELETE FROM seller_sessions WHERE seller_id=?').bind(sellerId),
  ];
  if (action === 'block' && blockKeys) {
   stmts.push(
    env.DB.prepare("UPDATE licenses SET status='blocked',revision=revision+1 WHERE id IN (SELECT license_id FROM license_owners WHERE seller_id=?)").bind(sellerId),
    env.DB.prepare('DELETE FROM sessions WHERE license_id IN (SELECT license_id FROM license_owners WHERE seller_id=?)').bind(sellerId)
   );
  }
  await env.DB.batch(stmts);
  await h.audit(env, 'seller.' + action, sellerId, {block_keys: blockKeys});
  return h.json({ok: true});
 }

 h.fail('NOT_FOUND', 404);
}

export async function sellerPortalRoutes(request, env, path, h) {
 if (!path.startsWith('/api/seller/')) return null;
 await ensureSellerTables(env);
 const t = h.now(env);

 if (path === '/api/seller/login' && request.method === 'POST') {
  const origin = request.headers.get('Origin');
  if (origin && origin !== new URL(request.url).origin) h.fail('FORBIDDEN', 403);
  await h.limit(request, env, 'seller-login', 8);
  const b = await h.body(request);
  const username = h.string(b.username, 2, 40).trim().toLowerCase();
  const code = h.string(b.code, 4, 128).trim();
  const seller = await env.DB.prepare('SELECT * FROM sellers WHERE username=?').bind(username).first();
  if (!seller || !equal(await passwordHash(code, seller.code_salt), seller.code_hash)) h.fail('SELLER_INVALID', 401);
  if (seller.status !== 'active') h.fail('SELLER_BLOCKED', 403);
  const token = random(32), csrf = random(32);
  await env.DB.batch([
   env.DB.prepare('INSERT INTO seller_sessions(token_hash,seller_id,csrf,expires_at)VALUES(?,?,?,?)').bind(await sha(token), seller.id, csrf, t + 28800),
   env.DB.prepare('UPDATE sellers SET last_login_at=? WHERE id=?').bind(t, seller.id),
  ]);
  await h.audit(env, 'seller.login', seller.id, {username: seller.username});
  return h.json(
   {ok: true, csrf, seller: publicSeller({...seller, last_login_at: t})},
   200,
   {'Set-Cookie': `nvh_seller=${token}; HttpOnly; SameSite=Strict; Path=/; Max-Age=28800${env.COOKIE_SECURE === 'false' ? '' : '; Secure'}`}
  );
 }

 const {session, seller} = await requireSeller(request, env, h);

 if (path === '/api/seller/me' && request.method === 'GET') {
  return h.json({ok: true, csrf: session.csrf, expires_at: session.expires_at, seller: publicSeller(seller)});
 }

 if (path === '/api/seller/logout' && request.method === 'POST') {
  await env.DB.prepare('DELETE FROM seller_sessions WHERE token_hash=?').bind(session.token_hash).run();
  return h.json(
   {ok: true},
   200,
   {'Set-Cookie': `nvh_seller=; HttpOnly; SameSite=Strict; Path=/; Max-Age=0${env.COOKIE_SECURE === 'false' ? '' : '; Secure'}`}
  );
 }

 if (path === '/api/seller/stats' && request.method === 'GET') {
  const [all, unactivated, active, expired, blocked, online, spent] = await env.DB.batch([
   env.DB.prepare('SELECT count(*) n FROM license_owners WHERE seller_id=?').bind(seller.id),
   env.DB.prepare("SELECT count(*) n FROM licenses l JOIN license_owners lo ON lo.license_id=l.id WHERE lo.seller_id=? AND l.status='active' AND l.activated_at IS NULL").bind(seller.id),
   env.DB.prepare("SELECT count(*) n FROM licenses l JOIN license_owners lo ON lo.license_id=l.id WHERE lo.seller_id=? AND l.status='active' AND l.expires_at>?").bind(seller.id, t),
   env.DB.prepare("SELECT count(*) n FROM licenses l JOIN license_owners lo ON lo.license_id=l.id WHERE lo.seller_id=? AND l.status='active' AND l.expires_at<=?").bind(seller.id, t),
   env.DB.prepare("SELECT count(*) n FROM licenses l JOIN license_owners lo ON lo.license_id=l.id WHERE lo.seller_id=? AND l.status='blocked'").bind(seller.id),
   env.DB.prepare("SELECT count(DISTINCT s.device_id) n FROM sessions s JOIN licenses l ON l.id=s.license_id JOIN license_owners lo ON lo.license_id=l.id WHERE lo.seller_id=? AND l.status='active' AND l.expires_at>? AND s.refresh_expires_at>? AND s.revision=l.revision AND s.last_seen>?").bind(seller.id, t, t, t - 600),
   env.DB.prepare("SELECT COALESCE(SUM(-delta_days),0) n FROM seller_ledger WHERE seller_id=? AND delta_days<0 AND reason IN ('create_key','batch_create','extend_key')").bind(seller.id),
  ]);
  return h.json({
   ok: true,
   seller: publicSeller(seller),
   total: all.results[0].n,
   unactivated: unactivated.results[0].n,
   active: active.results[0].n,
   expired: expired.results[0].n,
   blocked: blocked.results[0].n,
   online_devices: online.results[0].n,
   total_days_spent: spent.results[0].n || 0,
  });
 }

 if (path === '/api/seller/ledger' && request.method === 'GET') {
  const rows = await env.DB.prepare('SELECT * FROM seller_ledger WHERE seller_id=? ORDER BY id DESC LIMIT 60').bind(seller.id).all();
  return h.json({ok: true, balance_days: seller.balance_days, ledger: rows.results});
 }

 if (path === '/api/seller/logo' && request.method === 'GET') {
  const row = await env.DB.prepare('SELECT png_b64 FROM seller_logos WHERE seller_id=?').bind(seller.id).first();
  if (!row) h.fail('NOT_FOUND', 404);
  return new Response(unb64(row.png_b64), {headers: {'Content-Type': 'image/png', 'Cache-Control': 'private, no-store'}});
 }

 if (path === '/api/seller/logo' && request.method === 'POST') {
  const b = await h.body(request, 131072);
  const raw = h.string(b.png_b64, 32, 96000).trim().replace(/^data:image\/png;base64,/i, '').replace(/\+/g, '-').replace(/\//g, '_').replace(/=+$/, '');
  let decoded;
  try { decoded = unb64(raw); } catch { h.fail('INVALID_REQUEST'); }
  if (!isPng(decoded)) h.fail('INVALID_REQUEST');
  const logoSha = await sha(decoded);
  await env.DB.prepare('INSERT INTO seller_logos(seller_id,png_b64,sha256,byte_length,updated_at)VALUES(?,?,?,?,?) ON CONFLICT(seller_id)DO UPDATE SET png_b64=excluded.png_b64,sha256=excluded.sha256,byte_length=excluded.byte_length,updated_at=excluded.updated_at')
   .bind(seller.id, b64u(decoded), logoSha, decoded.length, t).run();
  await h.audit(env, 'seller.logo_update', seller.id, {bytes: decoded.length});
  return h.json({ok: true, logo: {has_logo: true, bytes: decoded.length, sha256: logoSha, updated_at: t}});
 }

 if ((path === '/api/seller/logo' && request.method === 'DELETE') || (path === '/api/seller/logo/reset' && request.method === 'POST')) {
  await env.DB.prepare('DELETE FROM seller_logos WHERE seller_id=?').bind(seller.id).run();
  await h.audit(env, 'seller.logo_reset', seller.id, {});
  return h.json({ok: true, logo: {has_logo: false, bytes: 0, sha256: '', updated_at: null}});
 }

 if (path === '/api/seller/files' && request.method === 'GET') {
  const built = await ensureSellerEntrance(env, seller, t);
  const logoRow = await env.DB.prepare('SELECT sha256,byte_length,updated_at FROM seller_logos WHERE seller_id=?').bind(seller.id).first();
  const channel = await env.DB.prepare("SELECT active_release_id,updated_at FROM menu_channels WHERE id='stable'").first();
  let menu = null;
  if (channel && channel.active_release_id) {
   const mv = await env.DB.prepare('SELECT version,bundle_bytes,created_at,status FROM menu_versions WHERE id=?').bind(channel.active_release_id).first();
   const rel = mv || await env.DB.prepare('SELECT version,created_at FROM releases WHERE id=?').bind(channel.active_release_id).first();
   if (rel) {
    menu = {
     version: rel.version,
     bundle_bytes: mv?.bundle_bytes || null,
     updated_at: channel.updated_at || rel.created_at,
     branded_for: seller.display_name,
     converted: true,
     readonly: true,
    };
   }
  }
  return h.json({
   ok: true,
   brand: seller.display_name,
   logo: {
    has_logo: !!logoRow,
    bytes: logoRow?.byte_length || 0,
    sha256: logoRow?.sha256 || '',
    updated_at: logoRow?.updated_at || null,
   },
   entrance: {
    ready: true,
    filename: 'EntranceFlow.lua',
    brand: built.brand,
    bytes: built.byte_length,
    sha256: built.sha256,
    updated_at: built.updated_at,
   },
   menu,
  });
 }

 if (path === '/api/seller/entrance-flow' && request.method === 'GET') {
  await ensureSellerEntrance(env, seller, t);
  const data = await readSellerEntranceBytes(env, seller.id);
  if (!data) h.fail('NOT_FOUND', 404);
  return new Response(data, {
   headers: {
    'Content-Type': 'application/octet-stream',
    'Cache-Control': 'private, no-store',
    'Content-Disposition': 'attachment; filename="EntranceFlow.lua"',
   },
  });
 }

 if (path === '/api/seller/licenses' && request.method === 'GET') {
  const url = new URL(request.url);
  const search = (url.searchParams.get('q') || '').slice(0, 100);
  const page = Math.max(1, Math.min(100000, Number(url.searchParams.get('page')) || 1));
  const pattern = '%' + search.replace(/[\\%_]/g, '\\$&') + '%';
  const status = url.searchParams.get('status') || 'all';
  const filters = {
   all: '1=1',
   active: "l.status='active' AND l.expires_at>" + t,
   unactivated: "l.status='active' AND l.activated_at IS NULL",
   expired: "l.status='active' AND l.expires_at<=" + t,
   blocked: "l.status='blocked'",
  };
  if (!Object.hasOwn(filters, status)) h.fail('INVALID_REQUEST');
  const where = "lo.seller_id=? AND (l.label LIKE ? ESCAPE '\\' OR l.key_prefix LIKE ? ESCAPE '\\') AND (" + filters[status] + ')';
  const rows = await env.DB.prepare(
   'SELECT l.id,l.key_prefix,l.label,l.status,l.duration_seconds,l.created_at,l.activated_at,l.expires_at,l.device_limit,(SELECT count(*) FROM devices d WHERE d.license_id=l.id) device_count,(SELECT 1 FROM license_key_vault kv WHERE kv.license_id=l.id) has_key FROM licenses l INNER JOIN license_owners lo ON lo.license_id=l.id WHERE ' + where + ' ORDER BY l.created_at DESC,l.id DESC LIMIT 50 OFFSET ?'
  ).bind(seller.id, pattern, pattern, (page - 1) * 50).all();
  const total = await env.DB.prepare('SELECT count(*) n FROM licenses l INNER JOIN license_owners lo ON lo.license_id=l.id WHERE ' + where).bind(seller.id, pattern, pattern).first();
  const list = url.searchParams.get('full') === '1' ? await attachFullKeys(env, rows.results) : rows.results;
  return h.json({ok: true, licenses: list, page, total: total.n, balance_days: seller.balance_days});
 }

 if (path === '/api/seller/licenses' && request.method === 'POST') {
  const b = await h.body(request);
  const days = h.integer(b.days, 1, 3650);
  const deviceLimit = h.integer(b.device_limit, 1, 10);
  if (deviceLimit > seller.max_devices_per_key) h.fail('DEVICE_LIMIT_EXCEEDED', 403);
  const label = String(b.label || '').slice(0, 120);
  const key = b.custom_key ? h.normalizeKey(b.custom_key) : newLicenseKey(sellerKeyPrefix(seller));
  if (!/^[A-Z0-9-]{10,96}$/.test(key)) h.fail('INVALID_REQUEST');
  // Trừ số dư nguyên tử để không bao giờ vượt quá hạn mức khi gửi đồng thời
  const deducted = await env.DB.prepare("UPDATE sellers SET balance_days=balance_days-?,updated_at=? WHERE id=? AND status='active' AND balance_days>=? RETURNING balance_days")
   .bind(days, t, seller.id, days).first();
  if (!deducted) h.fail('INSUFFICIENT_BALANCE', 402);
  const licenseId = h.id();
  try {
   await env.DB.batch([
    env.DB.prepare('INSERT INTO licenses(id,key_hash,key_prefix,label,duration_seconds,created_at,device_limit)VALUES(?,?,?,?,?,?,?)')
     .bind(licenseId, await hmac(env.KEY_PEPPER, key), key.slice(0, 12) + '…', label, days * 86400, t, deviceLimit),
    env.DB.prepare('INSERT INTO license_owners(license_id,seller_id,created_at)VALUES(?,?,?)').bind(licenseId, seller.id, t),
   ]);
   await storeKeyVault(env, licenseId, key);
  } catch (error) {
   await env.DB.prepare('UPDATE sellers SET balance_days=balance_days+?,updated_at=? WHERE id=?').bind(days, t, seller.id).run();
   if (String(error).includes('UNIQUE')) h.fail('KEY_EXISTS', 409);
   throw error;
  }
  await addLedger(env, seller.id, -days, deducted.balance_days, 'create_key', {license_id: licenseId, label, days, device_limit: deviceLimit}, t);
  await h.audit(env, 'seller.license_create', licenseId, {seller_id: seller.id, username: seller.username, days, device_limit: deviceLimit});
  return h.json({ok: true, id: licenseId, key, balance_days: deducted.balance_days, activation: 'first_successful_login'}, 201);
 }

 if (path === '/api/seller/licenses/batch' && request.method === 'POST') {
  const b = await h.body(request);
  const count = h.integer(b.count, 1, 50);
  const days = h.integer(b.days, 1, 3650);
  const deviceLimit = h.integer(b.device_limit, 1, 10);
  if (deviceLimit > seller.max_devices_per_key) h.fail('DEVICE_LIMIT_EXCEEDED', 403);
  const label = String(b.label || '').slice(0, 100);
  const totalCost = count * days;
  const deducted = await env.DB.prepare("UPDATE sellers SET balance_days=balance_days-?,updated_at=? WHERE id=? AND status='active' AND balance_days>=? RETURNING balance_days")
   .bind(totalCost, t, seller.id, totalCost).first();
  if (!deducted) h.fail('INSUFFICIENT_BALANCE', 402);
  const created = [];
  const stmts = [];
  const prefix = sellerKeyPrefix(seller);
  for (let i = 0; i < count; i++) {
   const key = newLicenseKey(prefix), lid = h.id();
   const itemLabel = label ? (count > 1 ? `${label} #${i + 1}` : label) : '';
   created.push({id: lid, key, label: itemLabel});
   stmts.push(
    env.DB.prepare('INSERT INTO licenses(id,key_hash,key_prefix,label,duration_seconds,created_at,device_limit)VALUES(?,?,?,?,?,?,?)')
     .bind(lid, await hmac(env.KEY_PEPPER, key), key.slice(0, 12) + '…', itemLabel, days * 86400, t, deviceLimit),
    env.DB.prepare('INSERT INTO license_owners(license_id,seller_id,created_at)VALUES(?,?,?)').bind(lid, seller.id, t)
   );
  }
  try {
   await env.DB.batch(stmts);
   for (const item of created) await storeKeyVault(env, item.id, item.key);
  } catch (error) {
   await env.DB.prepare('UPDATE sellers SET balance_days=balance_days+?,updated_at=? WHERE id=?').bind(totalCost, t, seller.id).run();
   throw error;
  }
  await addLedger(env, seller.id, -totalCost, deducted.balance_days, 'batch_create', {count, days, label, device_limit: deviceLimit}, t);
  await h.audit(env, 'seller.license_batch', seller.id, {username: seller.username, count, days, total_cost: totalCost});
  return h.json({ok: true, keys: created, balance_days: deducted.balance_days}, 201);
 }

 const match = path.match(/^\/api\/seller\/licenses\/([a-f0-9-]+)(?:\/(extend|block|unblock|reset-devices|delete|devices|reveal))?$/);
 if (!match) h.fail('NOT_FOUND', 404);
 const licenseId = match[1], action = match[2];
 // Xác minh tuyệt đối key thuộc về đúng Seller này
 const owned = await env.DB.prepare('SELECT l.* FROM licenses l INNER JOIN license_owners lo ON lo.license_id=l.id WHERE l.id=? AND lo.seller_id=?').bind(licenseId, seller.id).first();
 if (!owned) h.fail('NOT_FOUND', 404);

 if (action === 'reveal' && request.method === 'GET') {
  const fullKey = await revealKeyVault(env, owned.id);
  if (!fullKey) h.fail('NOT_FOUND', 404);
  return h.json({ok: true, key: fullKey});
 }

 if (action === 'devices' && request.method === 'GET') {
  const devices = await env.DB.prepare('SELECT * FROM devices WHERE license_id=? ORDER BY first_seen').bind(owned.id).all();
  const sessions = await env.DB.prepare('SELECT s.device_id,MAX(s.last_seen) seen FROM sessions s JOIN releases r ON r.id=s.release_id AND r.enabled=1 WHERE s.license_id=? AND s.refresh_expires_at>? AND s.revision=? GROUP BY s.device_id').bind(owned.id, t, owned.revision).all();
  const recent = new Map(sessions.results.map(s => [s.device_id, s.seen]));
  return h.json({ok: true, devices: devices.results.map(d => ({...publicDevice(d), active_recently: owned.status === 'active' && owned.expires_at > t && (recent.get(d.id) || 0) > t - 240}))});
 }

 if ((!action && request.method === 'DELETE') || (action === 'delete' && request.method === 'POST')) {
  if (!seller.allow_delete) h.fail('SELLER_PERMISSION_DENIED', 403);
  const refundDays = owned.activated_at === null ? Math.max(0, Math.floor(owned.duration_seconds / 86400)) : 0;
  await h.ensureConfigTable(env);
  const stmts = [
   env.DB.prepare('DELETE FROM sessions WHERE license_id=?').bind(owned.id),
   env.DB.prepare('DELETE FROM devices WHERE license_id=?').bind(owned.id),
   env.DB.prepare('DELETE FROM license_configs WHERE license_id=?').bind(owned.id),
   env.DB.prepare('DELETE FROM license_owners WHERE license_id=?').bind(owned.id),
   env.DB.prepare('DELETE FROM license_key_vault WHERE license_id=?').bind(owned.id),
   env.DB.prepare('DELETE FROM licenses WHERE id=?').bind(owned.id),
  ];
  await env.DB.batch(stmts);
  let nextBalance = seller.balance_days;
  if (refundDays > 0) {
   const refunded = await env.DB.prepare('UPDATE sellers SET balance_days=balance_days+?,updated_at=? WHERE id=? RETURNING balance_days').bind(refundDays, t, seller.id).first();
   nextBalance = refunded.balance_days;
   await addLedger(env, seller.id, refundDays, nextBalance, 'refund_unused_key', {license_id: owned.id, key_prefix: owned.key_prefix, label: owned.label}, t);
  }
  await h.audit(env, 'seller.license_delete', owned.id, {seller_id: seller.id, refund_days: refundDays});
  return h.json({ok: true, refunded_days: refundDays, balance_days: nextBalance});
 }

 if (request.method !== 'POST') h.fail('NOT_FOUND', 404);

 if (action === 'extend') {
  if (!seller.allow_extend) h.fail('SELLER_PERMISSION_DENIED', 403);
  const b = await h.body(request);
  const days = h.integer(b.days, 1, 3650);
  const delta = days * 86400;
  if (owned.duration_seconds + delta > 315360000) h.fail('INVALID_REQUEST');
  const deducted = await env.DB.prepare("UPDATE sellers SET balance_days=balance_days-?,updated_at=? WHERE id=? AND status='active' AND balance_days>=? RETURNING balance_days")
   .bind(days, t, seller.id, days).first();
  if (!deducted) h.fail('INSUFFICIENT_BALANCE', 402);
  await env.DB.prepare('UPDATE licenses SET duration_seconds=duration_seconds+?,expires_at=CASE WHEN activated_at IS NULL THEN NULL ELSE MAX(expires_at,?)+? END WHERE id=?')
   .bind(delta, t, delta, owned.id).run();
  await addLedger(env, seller.id, -days, deducted.balance_days, 'extend_key', {license_id: owned.id, key_prefix: owned.key_prefix, days}, t);
  await h.audit(env, 'seller.license_extend', owned.id, {seller_id: seller.id, days});
  return h.json({ok: true, balance_days: deducted.balance_days});
 }

 if (action === 'block' || action === 'unblock') {
  await env.DB.batch([
   env.DB.prepare('UPDATE licenses SET status=?,revision=revision+1 WHERE id=?').bind(action === 'block' ? 'blocked' : 'active', owned.id),
   env.DB.prepare('DELETE FROM sessions WHERE license_id=?').bind(owned.id),
  ]);
  await h.audit(env, 'seller.license_' + action, owned.id, {seller_id: seller.id});
  return h.json({ok: true});
 }

 if (action === 'reset-devices') {
  if (!seller.allow_reset_device) h.fail('SELLER_PERMISSION_DENIED', 403);
  await env.DB.batch([
   env.DB.prepare('DELETE FROM sessions WHERE license_id=?').bind(owned.id),
   env.DB.prepare('DELETE FROM devices WHERE license_id=?').bind(owned.id),
   env.DB.prepare('UPDATE licenses SET revision=revision+1 WHERE id=?').bind(owned.id),
  ]);
  await h.audit(env, 'seller.license_reset_devices', owned.id, {seller_id: seller.id});
  return h.json({ok: true});
 }

 h.fail('NOT_FOUND', 404);
}
