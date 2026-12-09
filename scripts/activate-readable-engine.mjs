// Select the tested AIM head/neck/legs/exposed-regions update, validate signed production flow, restore on failure.
import{readFile,writeFile}from'node:fs/promises';import{spawn}from'node:child_process';import assert from'node:assert/strict';
import{createHash}from'node:crypto';
const config=JSON.parse(await readFile('artifacts/login-progress-v17/PUBLIC_CONFIG.json'));
const secret=JSON.parse(await readFile('.state/production/secrets.json'));
const candidate=JSON.parse(await readFile('.state/production/engine-v20-5-source-report.json'));
assert.equal(createHash('sha256').update(await readFile('menu/engine_source/dist/NVHMOD_MENU_SOURCE.lua')).digest('hex'),candidate.source_sha256,'UPLOADED_SOURCE_MUST_MATCH');
let cookie='',csrf='',previous,selected=false,validated=false;
async function request(path,data){
 const response=await fetch(config.endpoint+path,{method:data===undefined?'GET':'POST',headers:{'Content-Type':'application/json',Cookie:cookie,'X-CSRF-Token':csrf},...(data===undefined?{}:{body:JSON.stringify(data)}),signal:AbortSignal.timeout(30000)});
 const body=await response.json();assert(response.ok,path+': '+(body.code||response.status));return{body,response};
}
const owner=await request('/api/admin/login',{password:secret.password});cookie=owner.response.headers.get('set-cookie').split(';')[0];csrf=owner.body.csrf;
try{
 const before=(await request('/api/admin/menu-versions')).body;previous=before.channel.active_release_id;
 const version=before.versions.find(v=>v.id===candidate.id);assert(version?.status==='ready'&&version.source_sha256===candidate.source_sha256,'TESTED_SOURCE_REQUIRED');
 await request('/api/admin/menu-versions/'+candidate.id+'/activate',{});selected=true;
 const code=await new Promise((resolve,reject)=>{
  const child=spawn(process.execPath,['scripts/smoke-channel-production.mjs'],{stdio:'inherit',env:{...process.env,
   NVH_SMOKE_CONFIG:'artifacts/login-progress-v17/PUBLIC_CONFIG.json',
   NVH_SMOKE_MENU_SOURCE:'menu/engine_source/dist/NVHMOD_MENU_SOURCE.lua',
   NVH_SMOKE_MENU_REPORT:'.state/production/engine-v20-5-source-report.json',
   NVH_SMOKE_REPORT:'.state/production/engine-v20-5-native-report.json'}});
  child.once('error',reject);child.once('exit',resolve);
 });assert.equal(code,0,'PRODUCTION_NATIVE_VALIDATION_FAILED');
 const after=(await request('/api/admin/menu-versions')).body;assert.equal(after.channel.active_release_id,candidate.id,'ACTIVE_REPAIR_REQUIRED');
 const native=JSON.parse(await readFile('.state/production/engine-v20-5-native-report.json'));
 assert(native.done&&native.readable_viewport_checked&&native.test_key_blocked,'VISIBLE_UI_PROOF_REQUIRED');validated=true;
 const report={done:true,at:new Date().toISOString(),previous_release_id:previous,active_release_id:candidate.id,version:candidate.version,source_sha256:candidate.source_sha256,production_native_validation:native,real_phone_tested:false,user_key_used:false};
 await writeFile('.state/production/engine-v20-5-activation-report.json',JSON.stringify(report,null,2));
 console.log(JSON.stringify({activated:true,version:candidate.version,id:candidate.id,visible_userwidget_validated:true,previous_preserved:true,user_key_used:false}));
}finally{
 if(selected&&!validated&&previous&&previous!==candidate.id){
  const current=(await request('/api/admin/menu-versions')).body;
  if(current.channel.active_release_id===candidate.id)await request('/api/admin/menu-versions/'+previous+'/activate',{});
 }
 await request('/api/admin/logout',{});
}
