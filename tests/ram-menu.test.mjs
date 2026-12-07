import{migrateLocal}from'../scripts/migrate-local.mjs';
import test from'node:test';import assert from'node:assert/strict';import{readFile}from'node:fs/promises';
import worker from'../src/worker.mjs';import{LocalD1}from'../scripts/db.mjs';import{generateSecrets}from'../scripts/setup-local.mjs';import{random,sha,signToken}from'../src/crypto.mjs';import{runtimeMeta,runtimeWire}from'../src/runtime_payloads.mjs';
const secrets=await generateSecrets('ram-menu-test-owner');const meta=runtimeMeta('nvhmod-v1-ram-003');
async function fixture(){
 let time=1800000000,cookie='',csrf='';const env={...secrets.env,DB:new LocalD1(':memory:'),__clock:()=>time,ASSETS:{fetch:()=>new Response('Not found',{status:404})}};await migrateLocal(env.DB);
 async function post(path,data={},method='POST'){
  const r=await worker.fetch(new Request('https://unit.invalid'+path,{method,headers:{'Content-Type':'application/json',Cookie:cookie,'X-CSRF-Token':csrf},...(method==='POST'?{body:JSON.stringify(data)}:{})}),env);
  const wire=(r.headers.get('content-type')||'').startsWith('text/plain');return{status:r.status,headers:r.headers,...(wire?{wire:await r.text()}:{body:await r.json()})};
 }
 const admin=await post('/api/admin/login',{password:secrets.password});assert.equal(admin.status,200);cookie=admin.headers.get('set-cookie').split(';')[0];csrf=admin.body.csrf;
 const registration=await post('/api/admin/releases',{id:meta.id,version:'V1 RAM',delivery:'ram_v1',payload_sha256:meta.sha256});assert.equal(registration.status,201);
 const license=(await post('/api/admin/licenses',{days:7,device_limit:1})).body;const device=random(32);
 async function login(){const challenge=(await post('/api/auth/challenge',{device_id:device,release_id:meta.id,client_nonce:random(32)})).body;const r=await post('/api/auth/login',{key:license.key,device_id:device,release_id:meta.id,nonce:challenge.nonce,challenge_id:challenge.challenge_id});assert.equal(r.status,200);return r.body;}
 return{env,post,license,device,login,advance:n=>time+=n};
}
test('RAM menu download requires a live signed license session and is never cached',async()=>{
 const f=await fixture();try{
  assert.equal((await f.post('/api/runtime/menu',{})).status,400);
  assert.equal((await f.post('/api/runtime/menu',{},'GET')).status,404);
  assert.equal((await f.post('/api/runtime/menu',{token:'bad',device_id:f.device})).status,401);
  const login=await f.login();const claims=JSON.parse(Buffer.from(login.token.split('.')[1],'base64url'));
  assert.equal(claims.delivery,'ram_v1');assert.equal(claims.pbytes,meta.bytes);assert(!('pk_enc'in claims));assert(!('pk_mac'in claims));
  const r=await f.post('/api/runtime/menu',{token:login.token,device_id:f.device});assert.equal(r.status,200);assert.equal(r.wire,runtimeWire(meta.id));
  assert(r.headers.get('cache-control').includes('no-store'));assert.equal(r.headers.get('cloudflare-cdn-cache-control'),'no-store');assert.equal(r.headers.get('pragma'),'no-cache');assert(!r.headers.has('set-cookie'));
  const plain=Buffer.from(r.wire.slice(6),'base64url');assert.equal(plain.length,meta.bytes);assert.equal(await sha(plain),meta.sha256);assert(plain.subarray(0,5).equals(Buffer.from('NVHB1')));
  assert.equal((await f.post('/api/runtime/menu',{token:login.token,device_id:random(32)})).status,401);
  const parts=login.token.split('.');parts[1]=parts[1].slice(0,20)+(parts[1][20]==='A'?'B':'A')+parts[1].slice(21);assert.equal((await f.post('/api/runtime/menu',{token:parts.join('.'),device_id:f.device})).status,401);
  const wrong=await signToken(f.env,{...claims,rid:'other-release'});assert.equal((await f.post('/api/runtime/menu',{token:wrong,device_id:f.device})).status,401);
  const malformed=await signToken(f.env,{...claims,delivery:'other',exp:claims.iat+9999});assert.equal((await f.post('/api/runtime/menu',{token:malformed,device_id:f.device})).status,401);
  const challenge=(await f.post('/api/auth/challenge',{device_id:f.device,release_id:meta.id,client_nonce:random(32)})).body;
  const renewed=await f.post('/api/auth/refresh',{refresh_token:login.refresh_token,device_id:f.device,nonce:challenge.nonce,challenge_id:challenge.challenge_id});assert.equal(renewed.status,200);
  const fresh=JSON.parse(Buffer.from(renewed.body.token.split('.')[1],'base64url'));assert.equal(fresh.delivery,'ram_v1');assert(!fresh.pk_enc&&!fresh.pk_mac);
  assert.equal((await f.post('/api/runtime/menu',{token:renewed.body.token,device_id:f.device})).status,200);
  f.advance(901);assert.equal((await f.post('/api/runtime/menu',{token:login.token,device_id:f.device})).status,401);
 }finally{f.env.DB.close();}
});
test('RAM menu access checks revocation, device reset, release disable and replaced sessions on every download',async()=>{
 for(const action of['block','reset-devices','disable','new-login']){
  const f=await fixture();try{
   const login=await f.login();
   if(action==='new-login')await f.login();
   else await f.post(action==='disable'?'/api/admin/releases/'+meta.id+'/disable':'/api/admin/licenses/'+f.license.id+'/'+action);
   const r=await f.post('/api/runtime/menu',{token:login.token,device_id:f.device});assert([401,403].includes(r.status),action);assert(!r.wire);assert(r.headers.get('cache-control').includes('no-store'));
  }finally{f.env.DB.close();}
 }
});
test('RAM release registration is pinned to the privately deployed bundle and never publishes the payload in listings',async()=>{
 const f=await fixture();try{
  assert.equal((await f.post('/api/admin/releases',{id:'invented',version:'V1',delivery:'ram_v1',payload_sha256:meta.sha256})).status,400);
  assert.equal((await f.post('/api/admin/releases',{id:meta.id,version:'V1',delivery:'ram_v1',payload_sha256:'00'.repeat(32)})).status,400);
  const list=await f.post('/api/admin/releases',{},'GET');assert.equal(list.status,200);assert(!JSON.stringify(list.body).includes(runtimeWire(meta.id).slice(6,128)));
  const r=await worker.fetch(new Request('https://unit.invalid/src/runtime_payloads.mjs'),f.env);assert.equal(r.status,404);
 }finally{f.env.DB.close();}
});
