import {migrateLocal} from '../scripts/migrate-local.mjs';
import test from 'node:test';
import assert from 'node:assert/strict';
import worker from '../src/worker.mjs';
import {LocalD1} from '../scripts/db.mjs';
import {generateSecrets} from '../scripts/setup-local.mjs';
import {random} from '../src/crypto.mjs';

const secrets = await generateSecrets('Test-only-owner-password-42!');

async function fixture() {
 let time = 1800000000;
 const env = {
  ...secrets.env,
  DB: new LocalD1(':memory:'),
  __clock: () => time,
  ASSETS: {
   async fetch(req) {
    const p = new URL(req.url).pathname;
    return new Response('ASSET:' + p, {status: 200});
   },
  },
 };
 await migrateLocal(env.DB);

 function makeClient() {
  let cookie = '', csrf = '';
  async function req(path, data, options = {}) {
   const method = options.method || (data === undefined ? 'GET' : 'POST');
   const response = await worker.fetch(new Request('http://localhost' + path, {
    method,
    headers: {
     'Content-Type': 'application/json',
     Origin: 'http://localhost',
     'CF-Connecting-IP': options.ip || '127.0.0.1',
     ...(cookie ? {Cookie: cookie} : {}),
     ...(csrf ? {'X-CSRF-Token': csrf} : {}),
     ...options.headers,
    },
    body: data === undefined ? undefined : JSON.stringify(data),
   }), env);
   const text = await response.text();
   let body;
   try { body = JSON.parse(text); } catch { body = text; }
   return {status: response.status, body, headers: response.headers};
  }
  function setSession(res) {
   const sc = res.headers.get('Set-Cookie');
   if (sc) cookie = sc.split(';')[0];
   if (res.body?.csrf) csrf = res.body.csrf;
  }
  return {req, setSession, clear: () => { cookie = ''; csrf = ''; }};
 }

 const admin = makeClient();
 const loginRes = await admin.req('/api/admin/login', {password: secrets.password});
 assert.equal(loginRes.status, 200);
 admin.setSession(loginRes);
 return {env, admin, makeClient, advance: s => { time += s; }};
}

test('seller portal isolation, balance deduction, unused refund, admin full visibility and /seller route', async () => {
 const f = await fixture();

 // 1. /seller passes through directly to Cloudflare ASSETS (no redirect loop)
 const portalRes = await f.admin.req('/seller', undefined, {method: 'GET'});
 assert.equal(portalRes.status, 200);
 assert.equal(portalRes.body, 'ASSET:/seller');

 // 2. Admin creates an Admin-owned key
 const adminKey = await f.admin.req('/api/admin/licenses', {days: 30, device_limit: 2, label: 'Admin VIP'});
 assert.equal(adminKey.status, 201);
 assert(adminKey.body.key.startsWith('NVH-'), 'Admin key keeps NVH- prefix');

 // Admin can download base EntranceFlow.lua directly
 const admDl = await worker.fetch(new Request('http://localhost/api/admin/entrance-flow', {
  headers: {Cookie: (await f.admin.req('/api/admin/login', {password: secrets.password})).headers.get('Set-Cookie').split(';')[0]},
 }), f.env);
 assert.equal(admDl.status, 200);
 const admBuf = Buffer.from(await admDl.arrayBuffer());
 assert.equal(admBuf.subarray(0, 5).toString('latin1'), '\x1bLuaS');

 // 3. Admin creates Seller A (balance 50 days, max 2 devices) and Seller B (balance 20 days)
 const saCreate = await f.admin.req('/api/admin/sellers', {
  username: 'daily_a',
  display_name: 'Đại lý A',
  balance_days: 50,
  max_devices_per_key: 2,
  allow_reset_device: true,
  allow_extend: true,
  allow_delete: true,
 });
 assert.equal(saCreate.status, 201, JSON.stringify(saCreate.body));
 assert(saCreate.body.code.startsWith('SLR-'));

 const sbCreate = await f.admin.req('/api/admin/sellers', {
  username: 'daily_b',
  display_name: 'Đại lý B',
  balance_days: 20,
  max_devices_per_key: 1,
 });
 assert.equal(sbCreate.status, 201);

 // 4. Seller A logs into /api/seller/login
 const sellerA = f.makeClient();
 const saLogin = await sellerA.req('/api/seller/login', {username: 'daily_a', code: saCreate.body.code});
 assert.equal(saLogin.status, 200, JSON.stringify(saLogin.body));
 sellerA.setSession(saLogin);

 // Seller A CANNOT access any Admin route!
 assert.equal((await sellerA.req('/api/admin/licenses')).status, 401);
 assert.equal((await sellerA.req('/api/admin/sellers')).status, 401);
 assert.equal((await sellerA.req('/api/admin/menu-versions')).status, 401);

 // 5. Seller A creates 1 key (10 days) + batch 2 keys (5 days each = 10 days) -> balance 50 - 20 = 30
 const k1 = await sellerA.req('/api/seller/licenses', {days: 10, device_limit: 2, label: 'Khách A1'});
 assert.equal(k1.status, 201, JSON.stringify(k1.body));
 assert(k1.body.key.startsWith('DAILYA-'), 'Seller key uses Seller brand prefix, got: ' + k1.body.key);
 assert.equal(k1.body.balance_days, 40);

 // Exceeding max_devices_per_key fails with 403
 const badDev = await sellerA.req('/api/seller/licenses', {days: 5, device_limit: 3, label: 'Quá máy'});
 assert.equal(badDev.status, 403);
 assert.equal(badDev.body.code, 'DEVICE_LIMIT_EXCEEDED');

 const batchA = await sellerA.req('/api/seller/licenses/batch', {count: 2, days: 5, device_limit: 1, label: 'Lô A'});
 assert.equal(batchA.status, 201);
 assert.equal(batchA.body.keys.length, 2);
 assert.equal(batchA.body.balance_days, 30);

 // Insufficient balance fails cleanly (31 > 30)
 const over = await sellerA.req('/api/seller/licenses', {days: 31, device_limit: 1, label: 'Quá hạn mức'});
 assert.equal(over.status, 402);
 assert.equal(over.body.code, 'INSUFFICIENT_BALANCE');

 // 6. Seller B logs in and creates 1 key (7 days)
 const sellerB = f.makeClient();
 const sbLogin = await sellerB.req('/api/seller/login', {username: 'daily_b', code: sbCreate.body.code});
 assert.equal(sbLogin.status, 200);
 sellerB.setSession(sbLogin);
 const kb1 = await sellerB.req('/api/seller/licenses', {days: 7, device_limit: 1, label: 'Khách B1'});
 assert.equal(kb1.status, 201);
 assert.equal(kb1.body.balance_days, 13);

 // 7. STRICT ISOLATION CHECK
 const saList = await sellerA.req('/api/seller/licenses');
 assert.equal(saList.status, 200);
 assert.equal(saList.body.total, 3);
 assert(!saList.body.licenses.some(l => l.id === adminKey.body.id || l.id === kb1.body.id));

 // Seller A cannot touch Admin's key or Seller B's key
 assert.equal((await sellerA.req(`/api/seller/licenses/${adminKey.body.id}/block`, {})).status, 404);
 assert.equal((await sellerA.req(`/api/seller/licenses/${kb1.body.id}/block`, {})).status, 404);
 assert.equal((await sellerA.req(`/api/seller/licenses/${kb1.body.id}/delete`, {})).status, 404);

 // 8. Admin sees ALL 5 keys and can filter by owner=admin / owner=sellers / owner=<sellerId>
 const allAdmin = await f.admin.req('/api/admin/licenses?owner=all');
 assert.equal(allAdmin.body.total, 5);
 const onlyAdmin = await f.admin.req('/api/admin/licenses?owner=admin');
 assert.equal(onlyAdmin.body.total, 1);
 assert.equal(onlyAdmin.body.licenses[0].seller_id, null);
 const onlySellers = await f.admin.req('/api/admin/licenses?owner=sellers');
 assert.equal(onlySellers.body.total, 4);
 const onlyA = await f.admin.req('/api/admin/licenses?owner=' + saCreate.body.seller.id);
 assert.equal(onlyA.body.total, 3);
 assert.equal(onlyA.body.licenses[0].seller_username, 'daily_a');

 // 9. Seller A extends k1 (+5 days -> balance 25) and deletes unused batchA[0] (+5 refund -> balance 30)
 const ext = await sellerA.req(`/api/seller/licenses/${k1.body.id}/extend`, {days: 5});
 assert.equal(ext.status, 200);
 assert.equal(ext.body.balance_days, 25);

 const delUnused = await sellerA.req(`/api/seller/licenses/${batchA.body.keys[0].id}/delete`, {});
 assert.equal(delUnused.status, 200);
 assert.equal(delUnused.body.refunded_days, 5);
 assert.equal(delUnused.body.balance_days, 30);

 // 10. Admin top-up, block, and code reset
 const topup = await f.admin.req(`/api/admin/sellers/${saCreate.body.seller.id}/balance`, {delta_days: 100, note: 'Nạp thêm'});
 assert.equal(topup.status, 200);
 assert.equal(topup.body.balance_days, 130);

 const blockRes = await f.admin.req(`/api/admin/sellers/${saCreate.body.seller.id}/block`, {});
 assert.equal(blockRes.status, 200);
 assert.equal((await sellerA.req('/api/seller/me')).status, 401);

 await f.admin.req(`/api/admin/sellers/${saCreate.body.seller.id}/unblock`, {});
 const resetCode = await f.admin.req(`/api/admin/sellers/${saCreate.body.seller.id}/reset-code`, {});
 assert.equal(resetCode.status, 200);
 assert.notEqual(resetCode.body.code, saCreate.body.code);
 assert.equal((await sellerA.req('/api/seller/login', {username: 'daily_a', code: saCreate.body.code})).status, 401);
 assert.equal((await sellerA.req('/api/seller/login', {username: 'daily_a', code: resetCode.body.code})).status, 200);

 // 11. Seller key works identically for game client /api/auth/login AND embeds claims.brand
 await f.admin.req('/api/admin/releases', {id: 'v1-test', version: 'V1', payload_sha256: 'ab'.repeat(32), enc: random(32), mac: random(32)});
 const ch = (await f.admin.req('/api/auth/challenge', {device_id: 'device-seller-test-001', release_id: 'v1-test', client_nonce: random(32)})).body;
 const gameLogin = await f.admin.req('/api/auth/login', {key: k1.body.key, device_id: 'device-seller-test-001', release_id: 'v1-test', challenge_id: ch.challenge_id, nonce: ch.nonce});
 assert.equal(gameLogin.status, 200, JSON.stringify(gameLogin.body));
 const claims = JSON.parse(Buffer.from(gameLogin.body.token.split('.')[1], 'base64url').toString('utf8'));
 assert.equal(claims.brand, 'Đại lý A');

 // Admin key has NO seller brand claim (defaults to NVHMOD)
 const chAdm = (await f.admin.req('/api/auth/challenge', {device_id: 'device-admin-test-001', release_id: 'v1-test', client_nonce: random(32)})).body;
 const admLogin = await f.admin.req('/api/auth/login', {key: adminKey.body.key, device_id: 'device-admin-test-001', release_id: 'v1-test', challenge_id: chAdm.challenge_id, nonce: chAdm.nonce});
 assert.equal(admLogin.status, 200);
 const admClaims = JSON.parse(Buffer.from(admLogin.body.token.split('.')[1], 'base64url').toString('utf8'));
 assert.equal(admClaims.brand, undefined);

 // 12. Seller files tab + branded EntranceFlow.lua download + auto-rebuild on display_name rename
 const reLogin = await sellerA.req('/api/seller/login', {username: 'daily_a', code: resetCode.body.code});
 sellerA.setSession(reLogin);
 const files1 = await sellerA.req('/api/seller/files');
 assert.equal(files1.status, 200, JSON.stringify(files1.body));
 assert.equal(files1.body.brand, 'Đại lý A');
 assert.equal(files1.body.entrance.ready, true);
 assert(files1.body.entrance.bytes > 100000);

 // Rename Seller A to DUNGCU -> EntranceFlow.lua auto-rebuilds with brand DUNGCU
 const upd = await f.admin.req(`/api/admin/sellers/${saCreate.body.seller.id}/update`, {display_name: 'DUNGCU'});
 assert.equal(upd.status, 200);
 const files2 = await sellerA.req('/api/seller/files');
 assert.equal(files2.body.brand, 'DUNGCU');
 assert.notEqual(files2.body.entrance.sha256, files1.body.entrance.sha256);

 const dlRes = await worker.fetch(new Request('http://localhost/api/seller/entrance-flow', {
  headers: {Cookie: reLogin.headers.get('Set-Cookie').split(';')[0]},
 }), f.env);
 assert.equal(dlRes.status, 200);
 assert.match(dlRes.headers.get('Content-Disposition') || '', /EntranceFlow\.lua/);
 const dlBuf = Buffer.from(await dlRes.arrayBuffer());
 assert.equal(dlBuf.subarray(0, 5).toString('latin1'), '\x1bLuaS');
 // ChaCha20 static_pack: no plaintext brand/global/PNG strings leaked in file at rest
 assert(!dlBuf.includes(Buffer.from('DUNGCU', 'utf8')), 'Seller EntranceFlow.lua must be ChaCha20-packed');
 assert(!dlBuf.includes(Buffer.from('NVHMOD_BRAND', 'utf8')), 'Seller EntranceFlow.lua must not write _G.NVHMOD_BRAND');

 // 13. Upload custom Seller PNG logo -> delivered live in /api/auth/login (no EntranceFlow rebuild needed!)
 const tinyPng = Buffer.from('89504e470d0a1a0a0000000d49484452000000010000000108060000001f15c4890000000d49444154789c6360f8cf000000050001a5f645400000000049454e44ae426082', 'hex');
 const upLogo = await sellerA.req('/api/seller/logo', {png_b64: 'data:image/png;base64,' + tinyPng.toString('base64')});
 assert.equal(upLogo.status, 200, JSON.stringify(upLogo.body));
 assert.equal(upLogo.body.logo.has_logo, true);

 // 14. Live brand_logo_b64 returned directly in /api/auth/login + /reveal 1-click copy isolation
 const chLogo = (await f.admin.req('/api/auth/challenge', {device_id: 'device-seller-test-001', release_id: 'v1-test', client_nonce: random(32)})).body;
 const loginWithLogo = await f.admin.req('/api/auth/login', {key: k1.body.key, device_id: 'device-seller-test-001', release_id: 'v1-test', challenge_id: chLogo.challenge_id, nonce: chLogo.nonce});
 assert.equal(loginWithLogo.status, 200);
 assert.equal(loginWithLogo.body.brand_logo_b64, tinyPng.toString('base64url'));

 const revAdmin = await f.admin.req(`/api/admin/licenses/${adminKey.body.id}/reveal`);
 assert.equal(revAdmin.status, 200);
 assert.equal(revAdmin.body.key, adminKey.body.key);
 const revSellerOwn = await sellerA.req(`/api/seller/licenses/${k1.body.id}/reveal`);
 assert.equal(revSellerOwn.status, 200);
 assert.equal(revSellerOwn.body.key, k1.body.key);
 // Seller A cannot reveal Admin's key or Seller B's key
 assert.equal((await sellerA.req(`/api/seller/licenses/${adminKey.body.id}/reveal`)).status, 404);
 assert.equal((await sellerA.req(`/api/seller/licenses/${kb1.body.id}/reveal`)).status, 404);

 const resetLogo = await sellerA.req('/api/seller/logo/reset', {});
 assert.equal(resetLogo.status, 200);
 assert.equal(resetLogo.body.logo.has_logo, false);

 f.env.DB.close();
});
