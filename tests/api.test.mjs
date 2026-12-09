import{migrateLocal}from'../scripts/migrate-local.mjs';
import test from 'node:test';import assert from 'node:assert/strict';
import {readFile}from 'node:fs/promises';
import worker from '../src/worker.mjs';import {LocalD1}from '../scripts/db.mjs';import {generateSecrets}from '../scripts/setup-local.mjs';import {random,unb64}from '../src/crypto.mjs';
const secrets=await generateSecrets('Test-only-owner-password-42!');const schema=await readFile(new URL('../migrations/0001_schema.sql',import.meta.url),'utf8');
async function fixture(){
 let time=1800000000;const env={...secrets.env,DB:new LocalD1(':memory:'),__clock:()=>time};await migrateLocal(env.DB);let cookie='',csrf='';
 async function request(path,data,options={}){const method=options.method|| (data===undefined?'GET':'POST');const response=await worker.fetch(new Request('http://localhost'+path,{method,headers:{'Content-Type':'application/json',Origin:'http://localhost','CF-Connecting-IP':options.ip||'127.0.0.1',...(cookie?{Cookie:cookie}:{}),...(csrf?{'X-CSRF-Token':csrf}:{}),...options.headers},body:data===undefined?undefined:JSON.stringify(data)}),env);const body=await response.json();return{status:response.status,body,headers:response.headers};}
 async function loginAdmin(){const r=await request('/api/admin/login',{password:secrets.password});assert.equal(r.status,200,JSON.stringify(r.body));cookie=r.headers.get('Set-Cookie').split(';')[0];csrf=r.body.csrf;}
 async function create(days=7,device_limit=1){const r=await request('/api/admin/licenses',{days,device_limit,label:'Khách thử nghiệm'});assert.equal(r.status,201,JSON.stringify(r.body));return r.body;}
 async function release(){const r=await request('/api/admin/releases',{id:'v1-test',version:'V1',payload_sha256:'ab'.repeat(32),enc:random(32),mac:random(32)});assert.equal(r.status,201,JSON.stringify(r.body));}
 async function authenticate(key,device='device-installation-0001',challengeOverride){const c=challengeOverride|| (await request('/api/auth/challenge',{device_id:device,release_id:'v1-test',client_nonce:random(32)})).body;return request('/api/auth/login',{key,device_id:device,release_id:'v1-test',challenge_id:c.challenge_id,nonce:c.nonce});}
 return {env,request,loginAdmin,create,release,authenticate,advance:seconds=>{time+=seconds;},time:()=>time,auth:()=>({cookie,csrf})};
}
test('administration requires authentication and CSRF; no public key creation',async()=>{const f=await fixture();assert.equal((await f.request('/api/admin/licenses')).status,401);assert.equal((await f.request('/api/admin/licenses',{days:7,device_limit:1})).status,401);await f.loginAdmin();assert.equal((await f.request('/api/admin/licenses',{days:7,device_limit:1},{headers:{'X-CSRF-Token':'wrong'}})).status,403);assert.equal((await f.request('/api/admin/licenses',{days:7,device_limit:1},{headers:{Origin:'https://attacker.invalid'}})).status,403);f.env.DB.close();});
test('license duration begins at first successful activation, not creation or failed login',async()=>{const f=await fixture();await f.loginAdmin();await f.release();const key=await f.create(7);let row=await f.env.DB.prepare('SELECT * FROM licenses WHERE id=?').bind(key.id).first();assert.equal(row.activated_at,null);f.advance(86400*12);assert.equal((await f.authenticate('INVALID-KEY-00000')).body.code,'KEY_INVALID');row=await f.env.DB.prepare('SELECT * FROM licenses WHERE id=?').bind(key.id).first();assert.equal(row.activated_at,null);const activatedAt=f.time();const r=await f.authenticate(key.key);assert.equal(r.status,200,JSON.stringify(r.body));assert.equal(r.body.license_expires_at,activatedAt+7*86400);f.advance(60);await f.authenticate(key.key);row=await f.env.DB.prepare('SELECT * FROM licenses WHERE id=?').bind(key.id).first();assert.equal(row.activated_at,activatedAt);assert.equal(row.expires_at,activatedAt+7*86400);f.env.DB.close();});
test('signed token binds device, challenge and release; signature verifies with public RSA key',async()=>{const f=await fixture();await f.loginAdmin();await f.release();const key=await f.create();const challenge=(await f.request('/api/auth/challenge',{device_id:'device-installation-0001',release_id:'v1-test',client_nonce:random(32)})).body;const response=await f.authenticate(key.key,'device-installation-0001',challenge);assert.equal(response.status,200);const [header,payload,signature]=response.body.token.split('.');const claims=JSON.parse(new TextDecoder().decode(unb64(payload)));assert.equal(claims.nonce,challenge.nonce);assert.equal(claims.rid,'v1-test');assert.equal(claims.exp,f.time()+900);assert.equal(unb64(claims.pk_enc).length,32);const pub=await crypto.subtle.importKey('jwk',secrets.publicJwk,{name:'RSASSA-PKCS1-v1_5',hash:'SHA-256'},false,['verify']);assert(await crypto.subtle.verify('RSASSA-PKCS1-v1_5',pub,unb64(signature),new TextEncoder().encode(header+'.'+payload)));assert(!await crypto.subtle.verify('RSASSA-PKCS1-v1_5',pub,unb64(signature),new TextEncoder().encode(header+'.'+payload+'x')));assert.equal((await f.authenticate(key.key,'device-installation-0001',challenge)).body.code,'CHALLENGE_INVALID');f.env.DB.close();});
test('device limit is enforced atomically across competing logins',async()=>{const f=await fixture();await f.loginAdmin();await f.release();const key=await f.create(7,1);const result=await Promise.all([f.authenticate(key.key,'device-installation-0001'),f.authenticate(key.key,'device-installation-0002')]);assert.deepEqual(result.map(x=>x.status).sort(),[200,403]);assert(result.some(x=>x.body.code==='DEVICE_LIMIT'));assert.equal((await f.env.DB.prepare('SELECT count(*) n FROM devices WHERE license_id=?').bind(key.id).first()).n,1);f.env.DB.close();});
test('block, device reset and release disable revoke access on next renewal',async()=>{for(const operation of['block','reset-devices','disable']){const f=await fixture();await f.loginAdmin();await f.release();const key=await f.create();const login=await f.authenticate(key.key);assert.equal(login.status,200);const path=operation==='disable'?'/api/admin/releases/v1-test/disable':`/api/admin/licenses/${key.id}/${operation}`;assert.equal((await f.request(path,{})).status,200);const refresh=await f.request('/api/auth/refresh',{refresh_token:login.body.refresh_token,device_id:'device-installation-0001',nonce:random(32),challenge_id:'invalid-challenge-id'});assert([401,403].includes(refresh.status),operation);f.env.DB.close();}});
test('refresh tokens rotate and reject replay or wrong devices',async()=>{const f=await fixture();await f.loginAdmin();await f.release();const key=await f.create();const login=await f.authenticate(key.key);const c=(await f.request('/api/auth/challenge',{device_id:'device-installation-0001',release_id:'v1-test',client_nonce:random(32)})).body;const data={refresh_token:login.body.refresh_token,device_id:'device-installation-0001',nonce:c.nonce,challenge_id:c.challenge_id};assert.equal((await f.request('/api/auth/refresh',{...data,device_id:'device-installation-other'})).status,401);const renewed=await f.request('/api/auth/refresh',data);assert.equal(renewed.status,200);assert.notEqual(renewed.body.refresh_token,data.refresh_token);assert.equal((await f.request('/api/auth/refresh',data)).status,401);f.env.DB.close();});
test('expiry, extension and reset allow controlled device changes',async()=>{const f=await fixture();await f.loginAdmin();await f.release();const key=await f.create(1);await f.authenticate(key.key);f.advance(86401);assert.equal((await f.authenticate(key.key)).body.code,'KEY_EXPIRED');await f.loginAdmin();assert.equal((await f.request(`/api/admin/licenses/${key.id}/extend`,{days:3})).status,200);assert.equal((await f.authenticate(key.key)).status,200);assert.equal((await f.authenticate(key.key,'device-installation-0002')).body.code,'DEVICE_LIMIT');await f.request(`/api/admin/licenses/${key.id}/reset-devices`,{});assert.equal((await f.authenticate(key.key,'device-installation-0002')).status,200);f.env.DB.close();});
test('pre-activation extension keeps dates null; invalid input and duplicate keys fail cleanly',async()=>{const f=await fixture();await f.loginAdmin();const key=await f.create(7);await f.request(`/api/admin/licenses/${key.id}/extend`,{days:3});const row=await f.env.DB.prepare('SELECT * FROM licenses WHERE id=?').bind(key.id).first();assert.equal(row.duration_seconds,10*86400);assert.equal(row.activated_at,null);assert.equal(row.expires_at,null);assert.equal((await f.request('/api/admin/licenses',{days:0,device_limit:1})).status,400);const imported={days:7,device_limit:1,custom_key:'QWJZX-73MCY-TUYCZ'};assert.equal((await f.request('/api/admin/licenses',imported)).status,201);assert.equal((await f.request('/api/admin/licenses',imported)).status,409);f.env.DB.close();});
test('list filters and storage never reveal complete keys or raw release keys',async()=>{const f=await fixture();await f.loginAdmin();await f.release();const key=await f.create();assert.equal((await f.request('/api/admin/licenses?status=unactivated')).body.total,1);await f.authenticate(key.key);assert.equal((await f.request('/api/admin/licenses?status=active')).body.total,1);assert.equal((await f.request('/api/admin/licenses?status=unactivated')).body.total,0);const list=await f.request('/api/admin/licenses');assert(!JSON.stringify(list.body).includes(key.key));const releases=await f.request('/api/admin/releases');assert(!JSON.stringify(releases.body).includes('wrapped_keys'));const audit=await f.request('/api/admin/audit');assert(!JSON.stringify(audit.body).includes(key.key));const db=await f.env.DB.prepare('SELECT * FROM licenses').all();assert(!JSON.stringify(db).includes(key.key));f.env.DB.close();});
test('rate limit and malformed request handling',async()=>{const f=await fixture();for(let i=0;i<5;i++)assert.equal((await f.request('/api/admin/login',{password:'incorrect'})).status,401);assert.equal((await f.request('/api/admin/login',{password:'incorrect'})).status,429);assert.equal((await f.request('/api/admin/login',{password:'x'.repeat(9000)},{ip:'other'})).status,413);f.env.DB.close();});

test('bulk key management, batch creation, negative day adjust, reset, delete and platform analytics',async()=>{
 const f=await fixture();await f.loginAdmin();await f.release();
 const batch=await f.request('/api/admin/licenses/batch',{label:'VIP',count:4,days:10,device_limit:2});
 assert.equal(batch.status,201);assert.equal(batch.body.keys.length,4);
 // Simulate 1 Android and 1 iOS login on key 0
 const c1=(await f.request('/api/auth/challenge',{device_id:'device-android-00001',release_id:'v1-test',client_nonce:random(32)})).body;
 assert.equal((await f.request('/api/auth/login',{key:batch.body.keys[0].key,device_id:'device-android-00001',release_id:'v1-test',challenge_id:c1.challenge_id,nonce:c1.nonce,device_info:{platform:'android',model:'Pixel 8'}})).status,200);
 const c2=(await f.request('/api/auth/challenge',{device_id:'device-ios-000000002',release_id:'v1-test',client_nonce:random(32)})).body;
 assert.equal((await f.request('/api/auth/login',{key:batch.body.keys[0].key,device_id:'device-ios-000000002',release_id:'v1-test',challenge_id:c2.challenge_id,nonce:c2.nonce,device_info:{platform:'ios',model:'iPhone 15'}})).status,200);
 const st=(await f.request('/api/admin/stats')).body;
 assert.equal(st.total,4);assert.equal(st.devices,2);assert.equal(st.online_devices,2);assert.equal(st.platforms.android,1);assert.equal(st.platforms.ios,1);
 assert.equal((await f.request('/api/admin/licenses/bulk',{action:'adjust-days',scope:'all',days:5})).body.affected,4);
 assert.equal((await f.request('/api/admin/licenses/bulk',{action:'adjust-days',scope:'all',days:-3})).body.affected,4);
 const listed=(await f.request('/api/admin/licenses')).body.licenses;
 assert.equal(listed[0].duration_seconds,12*86400);
 const sel=[batch.body.keys[0].id,batch.body.keys[1].id];
 assert.equal((await f.request('/api/admin/licenses/bulk',{action:'block',scope:'selected',ids:sel})).body.affected,2);
 assert.equal((await f.request('/api/admin/licenses/bulk',{action:'reset-devices',scope:'all'})).body.affected,4);
 assert.equal((await f.request('/api/admin/licenses/bulk',{action:'reset-all',scope:'all'})).body.affected,4);
 const st2=(await f.request('/api/admin/stats')).body;
 assert.equal(st2.blocked,0);assert.equal(st2.devices,0);assert.equal(st2.unactivated,4);
 assert.equal((await f.request('/api/admin/licenses/bulk',{action:'delete',scope:'selected',ids:sel})).body.affected,2);
 assert.equal((await f.request(`/api/admin/licenses/${batch.body.keys[2].id}/delete`,{})).status,200);
 assert.equal((await f.request('/api/admin/licenses/bulk',{action:'delete',scope:'all'})).body.affected,1);
 assert.equal((await f.request('/api/admin/stats')).body.total,0);
 f.env.DB.close();
});

test('per-key cloud config isolation, platform filter (android/ios/online) and runtime analytics',async()=>{
 const f=await fixture();await f.loginAdmin();await f.release();
 const kA=await f.create(30,2);const kB=await f.create(30,2);
 const cA=(await f.request('/api/auth/challenge',{device_id:'device-android-keyA1',release_id:'v1-test',client_nonce:random(32)})).body;
 const lA=await f.request('/api/auth/login',{key:kA.key,device_id:'device-android-keyA1',release_id:'v1-test',challenge_id:cA.challenge_id,nonce:cA.nonce,device_info:{platform:'android',model:'Galaxy S24',native_hash:'a'.repeat(64),id_source:'ULuaExtension.GetDeviceID'}});
 assert.equal(lA.status,200);
 const cB=(await f.request('/api/auth/challenge',{device_id:'device-ios-keyB00002',release_id:'v1-test',client_nonce:random(32)})).body;
 const lB=await f.request('/api/auth/login',{key:kB.key,device_id:'device-ios-keyB00002',release_id:'v1-test',challenge_id:cB.challenge_id,nonce:cB.nonce,device_info:{platform:'ios',model:'iPhone 16 Pro',native_hash:'b'.repeat(64),id_source:'ULuaExtension.GetDeviceID'}});
 assert.equal(lB.status,200);
 // Platform filtering
 const adrList=(await f.request('/api/admin/licenses?platform=android')).body;
 assert.equal(adrList.total,1);assert.equal(adrList.licenses[0].id,kA.id);
 const iosList=(await f.request('/api/admin/licenses?platform=ios')).body;
 assert.equal(iosList.total,1);assert.equal(iosList.licenses[0].id,kB.id);
 const onlineList=(await f.request('/api/admin/licenses?platform=online')).body;
 assert.equal(onlineList.total,2);
 // Per-key cloud config save/get/isolation
 const saveA=await f.request('/api/runtime/config/save',{token:lA.body.token,device_id:'device-android-keyA1',device_info:{platform:'android',native_hash:'a'.repeat(64),id_source:'ULuaExtension.GetDeviceID'},config:{schema:1,values:{esp:true,fps:180},skins:{gun:{},knife:{},character:{}}}});
 assert.equal(saveA.status,200);assert.equal(saveA.body.ok,true);
 const getA=(await f.request('/api/runtime/config/get',{token:lA.body.token,device_id:'device-android-keyA1',device_info:{platform:'android',native_hash:'a'.repeat(64),id_source:'ULuaExtension.GetDeviceID'}})).body;
 assert.equal(getA.config.values.fps,180);
 const getB=(await f.request('/api/runtime/config/get',{token:lB.body.token,device_id:'device-ios-keyB00002',device_info:{platform:'ios',native_hash:'b'.repeat(64),id_source:'ULuaExtension.GetDeviceID'}})).body;
 assert.equal(getB.config,null);
 // Admin config inspection + delete
 const admCfgA=(await f.request(`/api/admin/licenses/${kA.id}/config`)).body;
 assert.equal(admCfgA.connected,true);assert.equal(admCfgA.config.values.fps,180);
 const admCfgB=(await f.request(`/api/admin/licenses/${kB.id}/config`)).body;
 assert.equal(admCfgB.connected,false);
 assert.equal((await f.request(`/api/admin/licenses/${kA.id}/config`,undefined,{method:'DELETE'})).status,200);
 assert.equal((await f.request(`/api/admin/licenses/${kA.id}/config`)).body.connected,false);
 // Runtime analytics
 const rt=(await f.request('/api/admin/runtime-stats')).body;
 assert.equal(rt.online_now,2);assert.equal(rt.online_platforms.android,1);assert.equal(rt.online_platforms.ios,1);
 assert.equal(rt.today_players,2);assert.equal(rt.week_players,2);assert.equal(rt.month_players,2);
 assert.equal(rt.hourly.length,24);assert(rt.peak&&rt.peak.players===2);assert.equal(rt.active_sessions.length,2);
 f.env.DB.close();
});
