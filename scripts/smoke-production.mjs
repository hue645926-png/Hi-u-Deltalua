import{readFile,writeFile,mkdtemp,rm}from'node:fs/promises';import{join,resolve}from'node:path';import{tmpdir}from'node:os';import{spawn}from'node:child_process';import{createInterface}from'node:readline';import assert from'node:assert/strict';
const rid=process.argv[2];if(!rid||!/^[A-Za-z0-9_.-]+$/.test(rid))throw Error('Usage: node scripts/smoke-production.mjs RELEASE_ID');
const config=JSON.parse(await readFile('dist/'+rid+'/PUBLIC_CONFIG.json','utf8'));const secret=JSON.parse(await readFile('.state/production/secrets.json','utf8'));const endpoint=config.endpoint;let cookie='',csrf='',licenseId,blocked=false;
async function post(path,data){const response=await fetch(endpoint+path,{method:'POST',headers:{'Content-Type':'application/json',Cookie:cookie,'X-CSRF-Token':csrf},body:JSON.stringify(data),signal:AbortSignal.timeout(20000)});const body=await response.json();return{status:response.status,body,headers:response.headers};}
const admin=await post('/api/admin/login',{password:secret.password});assert.equal(admin.status,200,'ADMIN_LOGIN_FAILED');cookie=admin.headers.get('set-cookie').split(';')[0];csrf=admin.body.csrf;
const directory=await mkdtemp(join(tmpdir(),'nvh-production-'));try{
 const key=await post('/api/admin/licenses',{days:1,device_limit:1,label:'Kiểm tra triển khai Lua/API (đã khóa sau kiểm tra)'});assert.equal(key.status,201,'TEST_KEY_CREATION_FAILED');licenseId=key.body.id;
 await writeFile(join(directory,'config.json'),JSON.stringify({...config,test_key:key.body.key}),{mode:0o600});
 const child=spawn(process.env.LUA||'lua5.3',['lua/tests/test_production.lua',resolve('lua'),join(directory,'config.json'),resolve('dist/'+rid+'/TEST/Saved/LuaDebug/LuaSource/DFM/BusinessEntrance/31')],{stdio:['pipe','pipe','pipe']});let stderr='',summary,chain=Promise.resolve(),failed;child.stderr.on('data',v=>stderr+=v);
 const timer=setTimeout(()=>child.kill('SIGTERM'),120000);
 createInterface({input:child.stdout}).on('line',line=>{chain=chain.then(async()=>{const request=JSON.parse(line);if(request.done){summary=request;return;}const result=request.path==='/test/block'?await post('/api/admin/licenses/'+licenseId+'/block',{}):await post(request.path,request.data);if(request.path==='/test/block'&&result.status===200)blocked=true;child.stdin.write(JSON.stringify({status:result.status,body:result.body})+'\n');}).catch(e=>{failed=e;child.kill('SIGTERM');});});
 const code=await new Promise(resolve=>child.on('exit',resolve));clearTimeout(timer);await chain;if(failed)throw failed;assert.equal(code,0,stderr);assert(summary?.done,'MISSING_TEST_SUMMARY');await writeFile('.state/production/smoke-report.json',JSON.stringify({...summary,endpoint,release_id:rid,at:new Date().toISOString(),real_phone_tested:false},null,2));console.log('Production PASS: HTTPS, pinned RSA token, Lua login, real encrypted V1 core, refresh and key revocation.');
}finally{
 if(licenseId&&!blocked)await post('/api/admin/licenses/'+licenseId+'/block',{});
 await post('/api/admin/logout',{});await rm(directory,{recursive:true,force:true});
}
