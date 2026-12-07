import test from'node:test';import assert from'node:assert/strict';import worker from'../src/worker.mjs';import{LocalD1}from'../scripts/db.mjs';import{migrateLocal}from'../scripts/migrate-local.mjs';import{generateSecrets}from'../scripts/setup-local.mjs';import{runtimeMeta}from'../src/runtime_payloads.mjs';import{random,sha}from'../src/crypto.mjs';
const secrets=await generateSecrets('menu-version-owner'),legacy=runtimeMeta('nvhmod-v1-ram-003');
async function fixture(){const env={...secrets.env,DB:new LocalD1(':memory:')};await migrateLocal(env.DB);let cookie='',csrf='';
 async function request(path,data,options={}){const method=options.method||(data===undefined?'GET':'POST');const r=await worker.fetch(new Request('https://unit.invalid'+path,{method,headers:{'Content-Type':'application/json',Cookie:options.anonymous?'':cookie,'X-CSRF-Token':options.csrf??csrf},...(data===undefined?{}:{body:JSON.stringify(data)})}),env);const text=(r.headers.get('content-type')||'').startsWith('text/plain');return{status:r.status,headers:r.headers,...(text?{text:await r.text()}:{body:await r.json()})};}
 const admin=await request('/api/admin/login',{password:secrets.password});cookie=admin.headers.get('set-cookie').split(';')[0];csrf=admin.body.csrf;
 await request('/api/admin/releases',{id:legacy.id,version:'Bản ổn định cũ',delivery:'ram_v1',payload_sha256:legacy.sha256});await env.DB.prepare("INSERT INTO menu_channels(id,active_release_id,updated_at)VALUES('stable',?,?)").bind(legacy.id,Math.floor(Date.now()/1000)).run();
 const key=(await request('/api/admin/licenses',{days:1,device_limit:1})).body,device=random(32);
 async function login(){const c=(await request('/api/auth/challenge',{channel_id:'stable',device_id:device,client_nonce:random(32)})).body;return request('/api/auth/login',{key:key.key,release_id:c.release_id,device_id:device,challenge_id:c.challenge_id,nonce:c.nonce});}
 return{env,request,login,key,device};}
const source=n=>'return function(environment) return function() environment.ASGA8_20260926={ready=true,version="'+n+'"} end end';
test('upload compiles/stores immutable versions, preserves source and leaves active menu unchanged on errors',async()=>{
 const f=await fixture();try{
  assert.equal((await f.request('/api/admin/menu-versions',undefined,{anonymous:true})).status,401);assert.equal((await f.request('/api/admin/menu-versions',{version:'bad',source:source('A')},{csrf:'wrong'})).status,403);
  const good=await f.request('/api/admin/menu-versions',{version:'V1 A',notes:'test',source:source('A'),filename:'a.lua'});assert.equal(good.status,201);assert.equal(good.body.version.status,'ready');const id=good.body.version.id;
  const downloaded=await f.request('/api/admin/menu-versions/'+id+'/source');assert.equal(downloaded.text,source('A'));assert(downloaded.headers.get('cache-control').includes('no-store'));
  const bad=await f.request('/api/admin/menu-versions',{version:'syntax error',source:'return function(',filename:'broken.lua'});assert.equal(bad.body.version.status,'failed');assert.match(bad.body.version.error,/menu.lua:1/);assert.equal((await f.request('/api/admin/menu-versions/'+bad.body.version.id+'/activate',{})).status,400);
  const list=(await f.request('/api/admin/menu-versions')).body;assert.equal(list.channel.active_release_id,legacy.id);assert.equal(list.versions.filter(v=>v.source_available).length,2);assert(list.versions.some(v=>v.legacy));
 }finally{f.env.DB.close();}
});
test('stable channel switches and rolls back without changing the loader; existing sessions stay on their version',async()=>{
 const f=await fixture();try{
  const a=(await f.request('/api/admin/menu-versions',{version:'A',source:source('A')})).body.version;const b=(await f.request('/api/admin/menu-versions',{version:'B',source:source('B')})).body.version;
  await f.request('/api/admin/menu-versions/'+a.id+'/activate',{});const login=await f.login();assert.equal(login.status,200);const claims=JSON.parse(Buffer.from(login.body.token.split('.')[1],'base64url'));assert.equal(claims.channel,'stable');assert.equal(claims.abi,'dfm-lua53-v1');assert.equal(claims.rid,a.id);
  const download=async(token)=>f.request('/api/runtime/menu',{token,device_id:f.device});const payload=await download(login.body.token);assert.equal(await sha(Buffer.from(payload.text.slice(6),'base64url')),claims.psha);
  await f.request('/api/admin/menu-versions/'+b.id+'/activate',{});assert.equal((await download(login.body.token)).status,200);
  const c=(await f.request('/api/auth/challenge',{channel_id:'stable',device_id:f.device,refresh_token:login.body.refresh_token,client_nonce:random(32)})).body;assert.equal(c.release_id,a.id);
  const refresh=await f.request('/api/auth/refresh',{device_id:f.device,refresh_token:login.body.refresh_token,nonce:c.nonce,challenge_id:c.challenge_id});assert.equal(JSON.parse(Buffer.from(refresh.body.token.split('.')[1],'base64url')).rid,a.id);
  const newer=await f.login();assert.equal(JSON.parse(Buffer.from(newer.body.token.split('.')[1],'base64url')).rid,b.id);
  assert((await f.request('/api/admin/menu-versions')).body.versions.some(v=>v.id===legacy.id));await f.request('/api/admin/menu-versions/'+legacy.id+'/activate',{});const old=await f.login();assert.equal(JSON.parse(Buffer.from(old.body.token.split('.')[1],'base64url')).rid,legacy.id);
 }finally{f.env.DB.close();}
});
