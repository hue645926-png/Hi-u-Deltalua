import test from 'node:test';
import assert from 'node:assert/strict';
import worker from '../src/worker.mjs';
import {LocalD1}from'../scripts/db.mjs';
import {migrateLocal}from'../scripts/migrate-local.mjs';
import {generateSecrets}from'../scripts/setup-local.mjs';
import {random,sha,unb64}from'../src/crypto.mjs';
import {AOV_ABI,AOV_HEADER}from'../src/aov_xlua.mjs';
const secrets=await generateSecrets('local-aov-fixture-only');
const rid='aov-5013-auth-server-test';
async function fixture(){
 let time=1800000000,cookie='',csrf='';
 const env={...secrets.env,DB:new LocalD1(':memory:'),__clock:()=>time};await migrateLocal(env.DB);
 async function request(path,data,options={}){
  const headers={'Content-Type':'application/json',Cookie:cookie,'X-CSRF-Token':csrf,'CF-Connecting-IP':options.ip||'127.0.0.1',...options.headers};
  const method=options.method||(data===undefined?'GET':'POST');
  const r=await worker.fetch(new Request('https://unit.invalid'+path,{method,headers,...(data===undefined?{}:{body:JSON.stringify(data)})}),env);
  return{status:r.status,headers:r.headers,body:await r.json()};
 }
 const login=await request('/api/admin/login',{password:secrets.password});assert.equal(login.status,200);
 cookie=login.headers.get('set-cookie').split(';')[0];csrf=login.body.csrf;
 for(const id of[rid,'dfm-test'])assert.equal((await request('/api/admin/releases',{id,version:id,payload_sha256:'ab'.repeat(32),enc:random(32),mac:random(32)})).status,201);
 const key=(await request('/api/admin/licenses',{days:1,device_limit:1})).body;
 const aov=(op,data,method='GET')=>request('/api/aov/v1/auth/'+op,method==='GET'?undefined:data,{method,headers:method==='GET'?{[AOV_HEADER]:Buffer.from(JSON.stringify(data)).toString('base64url')}:{}});
 const device=(await aov('install',{})).body.device_id;
 const profile={id_source:'UnityEngine.SystemInfo.deviceUniqueIdentifier',native_hash:'a'.repeat(64),platform:'ios',package_name:'com.garena.game.kgvn',model:'iPad16,1',client_build:'AOV_XLUA_V1'};
 const challenge=(release=rid)=>aov('challenge',{device_id:device,release_id:release,client_nonce:random(32)});
 async function activate(info=profile){const c=(await challenge()).body;return aov('login',{key:key.key,device_id:device,release_id:rid,challenge_id:c.challenge_id,nonce:c.nonce,device_info:info});}
 return{env,request,aov,key,device,profile,challenge,activate,advance:n=>time+=n};
}
test('AOV config/install/profile and signed claims are separate from DFM',async()=>{
 const f=await fixture();try{
  const cfg=await f.request('/api/aov/v1/config');assert.equal(cfg.body.client_abi,AOV_ABI);assert(!JSON.stringify(cfg.body).includes('private'));
  assert.match(f.device,/^AOV1_[A-Za-z0-9_-]{43}$/);
  const legacy=await f.request('/api/auth/install',{});assert.equal(legacy.body.device_id.length,43);
  const r=await f.activate();assert.equal(r.status,200,JSON.stringify(r.body));assert.equal(r.headers.get('cache-control'),'no-store');assert.equal(r.headers.get('X-NVH-Client-ABI'),AOV_ABI);
  const [h,p,s]=r.body.token.split('.'),claims=JSON.parse(Buffer.from(p,'base64url'));
  assert.equal(claims.game,'aov');assert.equal(claims.client_abi,AOV_ABI);assert.equal(claims.rid,rid);assert.equal(claims.did,await sha(f.device));assert.equal(claims.dhw,f.profile.native_hash);assert.equal(claims.delivery,undefined);
  const pub=await crypto.subtle.importKey('jwk',secrets.publicJwk,{name:'RSASSA-PKCS1-v1_5',hash:'SHA-256'},false,['verify']);
  assert(await crypto.subtle.verify('RSASSA-PKCS1-v1_5',pub,unb64(s),new TextEncoder().encode(h+'.'+p)));
  const devices=await f.env.DB.prepare('SELECT info_json FROM devices').all();assert.equal(JSON.parse(devices.results[0].info_json).id_source,f.profile.id_source);
 }finally{f.env.DB.close();}
});
test('AOV GET adapter and AOV POST use the same activation/device/replay policy',async()=>{
 const f=await fixture();try{
  const c=(await f.challenge()).body;
  const payload={key:f.key.key,device_id:f.device,release_id:rid,challenge_id:c.challenge_id,nonce:c.nonce,device_info:f.profile};
  assert.equal((await f.aov('login',payload,'POST')).status,200);
  assert.equal((await f.aov('login',payload)).body.code,'CHALLENGE_INVALID');
  const bad={...f.profile,native_hash:'b'.repeat(64)};assert.equal((await f.activate(bad)).body.code,'DEVICE_MISMATCH');
  const other=(await f.aov('install',{})).body.device_id,c2=(await f.aov('challenge',{device_id:other,release_id:rid,client_nonce:random(32)})).body;
  assert.equal((await f.aov('login',{...payload,device_id:other,challenge_id:c2.challenge_id,nonce:c2.nonce})).body.code,'DEVICE_LIMIT');
 }finally{f.env.DB.close();}
});
test('AOV rejects DFM release/channel/device profile and cross-runtime refresh',async()=>{
 const f=await fixture();try{
  assert.equal((await f.challenge('dfm-test')).body.code,'AOV_RELEASE_REQUIRED');
  assert.equal((await f.aov('challenge',{device_id:f.device,channel_id:'stable',client_nonce:random(32)})).body.code,'AOV_PROTOCOL_MISMATCH');
  assert.equal((await f.activate({...f.profile,id_source:'ULuaExtension.GetDeviceID'})).body.code,'AOV_PROTOCOL_MISMATCH');
  const d='dfm-installation-test-1',c=(await f.request('/api/auth/challenge',{device_id:d,release_id:'dfm-test',client_nonce:random(32)})).body;
  const bad=await f.request('/api/auth/login',{key:f.key.key,device_id:d,release_id:'dfm-test',challenge_id:c.challenge_id,nonce:c.nonce,device_info:f.profile});assert.equal(bad.status,400);
  const good=await f.request('/api/auth/login',{key:f.key.key,device_id:d,release_id:'dfm-test',challenge_id:c.challenge_id,nonce:c.nonce});assert.equal(good.status,200);
  const claims=JSON.parse(Buffer.from(good.body.token.split('.')[1],'base64url'));assert.equal(claims.game,undefined);assert.equal(claims.client_abi,undefined);
  assert.equal((await f.aov('refresh',{device_id:f.device,refresh_token:good.body.refresh_token,challenge_id:random(32),nonce:random(32)})).body.code,'SESSION_REVOKED');
 }finally{f.env.DB.close();}
});
test('AOV refresh rotates tokens and observes block/release disable',async()=>{
 for(const action of['block','disable']){
  const f=await fixture();try{
   const login=await f.activate();assert.equal(login.status,200);
   let c=(await f.challenge()).body;
   const data={device_id:f.device,refresh_token:login.body.refresh_token,challenge_id:c.challenge_id,nonce:c.nonce,device_info:f.profile};
   const refreshed=await f.aov('refresh',data);assert.equal(refreshed.status,200);assert.notEqual(refreshed.body.refresh_token,data.refresh_token);assert.equal((await f.aov('refresh',data)).status,401);
   const path=action==='block'?'/api/admin/licenses/'+f.key.id+'/block':'/api/admin/releases/'+rid+'/disable';assert.equal((await f.request(path,{})).status,200);
   assert([401,403].includes((await f.aov('refresh',{...data,refresh_token:refreshed.body.refresh_token})).status));
  }finally{f.env.DB.close();}
 }
});
test('AOV rejects query secrets, malformed/oversized headers, unknown operations and retains rate limits',async()=>{
 const f=await fixture();try{
  assert.equal((await f.request('/api/aov/v1/auth/install?key=not-accepted')).status,400);
  for(const wire of['','not base64','@@','A'.repeat(12000),Buffer.from('[]').toString('base64url')])assert.equal((await f.request('/api/aov/v1/auth/install',undefined,{headers:{[AOV_HEADER]:wire}})).status,400);
  assert.equal((await f.request('/api/aov/v1/auth/unknown')).status,404);
  for(let i=0;i<9;i++)assert.equal((await f.aov('install',{})).status,200);
  assert.equal((await f.aov('install',{})).status,429);
 }finally{f.env.DB.close();}
});
