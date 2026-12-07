import{readFile}from'node:fs/promises';
import test from'node:test';import assert from'node:assert/strict';import worker from'../src/worker.mjs';import{LocalD1}from'../scripts/db.mjs';import{migrateLocal}from'../scripts/migrate-local.mjs';import{generateSecrets}from'../scripts/setup-local.mjs';import{random}from'../src/crypto.mjs';import{runtimeMeta}from'../src/runtime_payloads.mjs';
const secrets=await generateSecrets('device-owner-unit-test'),meta=runtimeMeta('nvhmod-v1-ram-003');
const profile=n=>({version:1,platform:'android',platform_source:'GameplayStatics.GetPlatformName',model:'Samsung SM-S928B',os_version:'Android 15',native_hash:n.repeat(64),id_source:'ULuaExtension.GetDeviceID',client_build:'DEVICE_V14',package_name:'com.garena.game.dfvn',serial:'must-not-be-stored'});
async function fixture(){let time=1800000000;const env={...secrets.env,DB:new LocalD1(':memory:'),__clock:()=>time};await migrateLocal(env.DB);let cookie='',csrf='';
 async function post(path,data={},method='POST'){const r=await worker.fetch(new Request('https://unit.invalid'+path,{method,headers:{'Content-Type':'application/json',Cookie:cookie,'X-CSRF-Token':csrf},...(method==='POST'?{body:JSON.stringify(data)}:{})}),env);return{status:r.status,headers:r.headers,...((r.headers.get('content-type')||'').startsWith('text/plain')?{wire:await r.text()}:{body:await r.json()})};}
 const admin=await post('/api/admin/login',{password:secrets.password});cookie=admin.headers.get('set-cookie').split(';')[0];csrf=admin.body.csrf;
 assert.equal((await post('/api/admin/releases',{id:meta.id,version:'V1',delivery:'ram_v1',payload_sha256:meta.sha256})).status,201);
 const key=(await post('/api/admin/licenses',{days:7,device_limit:1})).body,device=random(32);
 const challenge=async()=> (await post('/api/auth/challenge',{device_id:device,release_id:meta.id,client_nonce:random(32)})).body;
 async function login(info){const c=await challenge();return post('/api/auth/login',{key:key.key,device_id:device,release_id:meta.id,nonce:c.nonce,challenge_id:c.challenge_id,device_info:info});}
 return{env,post,key,device,challenge,login,advance:n=>time+=n};}
test('native device binding blocks a copied installation ID at login, refresh and menu download',async()=>{
 const f=await fixture();try{
  const a=profile('a'),b=profile('b'),login=await f.login(a);assert.equal(login.status,200);const claims=JSON.parse(Buffer.from(login.body.token.split('.')[1],'base64url'));assert.equal(claims.dhw,a.native_hash);
  assert.equal((await f.post('/api/runtime/menu',{token:login.body.token,device_id:f.device,device_info:a})).status,200);
  const wrong=await f.login(b);assert.equal(wrong.body.code,'DEVICE_MISMATCH');assert.equal((await f.login()).body.code,'DEVICE_MISMATCH');
  for(const info of[b,undefined])assert.equal((await f.post('/api/runtime/menu',{token:login.body.token,device_id:f.device,device_info:info})).body.code,'DEVICE_MISMATCH');
  const c=await f.challenge();const data={refresh_token:login.body.refresh_token,device_id:f.device,nonce:c.nonce,challenge_id:c.challenge_id};
  assert.equal((await f.post('/api/auth/refresh',{...data,device_info:b})).body.code,'DEVICE_MISMATCH');assert.equal((await f.post('/api/auth/refresh',{...data,device_info:a})).status,200);
  const devices=await f.post('/api/admin/licenses/'+f.key.id+'/devices',{},'GET');const d=devices.body.devices[0];assert.equal(d.native_hash,a.native_hash);assert.equal(d.info.model,a.model);assert.equal(d.info.platform,'android');assert.equal(d.info.serial_status,'unavailable');assert(!JSON.stringify(d).includes('must-not-be-stored'));assert(d.active_recently);
  f.advance(241);assert(!(await f.post('/api/admin/licenses/'+f.key.id+'/devices',{},'GET')).body.devices[0].active_recently);
  await f.post('/api/admin/licenses/'+f.key.id+'/reset-devices',{});assert.equal((await f.login(b)).status,200,'owner reset authorizes moving to another device');
 }finally{f.env.DB.close();}
});
test('legacy unbound devices remain usable, upgrade on successful login and cannot silently downgrade',async()=>{
 const f=await fixture();try{
  assert.equal((await f.login()).status,200);let rows=(await f.post('/api/admin/licenses/'+f.key.id+'/devices',{},'GET')).body.devices;assert.equal(rows[0].native_hash,'');assert.equal(rows[0].identity_strength,'installation_only');
  assert.equal((await f.login(profile('a'))).status,200);assert.equal((await f.login()).body.code,'DEVICE_MISMATCH');
  const malformed={...profile('a'),native_hash:'not-a-sha'};assert.equal((await f.login(malformed)).status,400);
  rows=(await f.post('/api/admin/licenses/'+f.key.id+'/devices',{},'GET')).body.devices;assert.equal(rows.length,1);assert.equal(rows[0].native_hash,'a'.repeat(64));
 }finally{f.env.DB.close();}
});
test('native binding is enforced atomically when two machines race with the same copied installation ID',async()=>{
 const f=await fixture();try{const r=await Promise.all([f.login(profile('a')),f.login(profile('b'))]);assert.deepEqual(r.map(x=>x.status).sort(),[200,403]);assert.equal((await f.env.DB.prepare('SELECT count(*) n FROM devices').first()).n,1);}finally{f.env.DB.close();}
});
test('local migrations are idempotent and preserve old license/device rows',async()=>{
 const db=new LocalD1(':memory:');try{db.exec(await readFile('migrations/0001_schema.sql','utf8'));await db.prepare("INSERT INTO licenses(id,key_hash,key_prefix,duration_seconds,created_at,activated_at,expires_at,device_limit)VALUES('old-key','old-hash','OLD',86400,100,100,86500,1)").run();await db.prepare("INSERT INTO devices(id,license_id,device_hash,first_seen,last_seen)VALUES('old-device','old-key','old-install',100,100)").run();await migrateLocal(db);await migrateLocal(db);assert.equal((await db.prepare("SELECT * FROM devices WHERE id='old-device'").first()).device_hash,'old-install');const cols=await db.prepare('PRAGMA table_info(devices)').all();assert(cols.results.some(c=>c.name==='native_hash'));assert.equal((await db.prepare('SELECT count(*) n FROM _nvh_local_migrations').first()).n,3);}finally{db.close();}
});
