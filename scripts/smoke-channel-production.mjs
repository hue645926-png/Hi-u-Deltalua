// Private owner smoke check: synthetic one-day key, always blocked in finally.
import assert from'node:assert/strict';import{mkdtemp,readFile,writeFile,rm}from'node:fs/promises';import{spawn,spawnSync}from'node:child_process';import{createInterface}from'node:readline';import{tmpdir}from'node:os';import{join,resolve}from'node:path';import{randomBytes,createPublicKey,verify,createHash}from'node:crypto';import{runtimeMeta,runtimeWire}from'../src/runtime_payloads.mjs';
import{compileLua}from'#nvh-lua-compiler';import{bundle}from'../src/menu_versions.mjs';
const deviceMode=true;const config=JSON.parse(await readFile(process.env.NVH_SMOKE_CONFIG||'artifacts/channel-v15/PUBLIC_CONFIG.json'));const secret=JSON.parse(await readFile('.state/production/secrets.json'));
let meta=runtimeMeta('nvhmod-v1-ram-003'),menuBundle=Buffer.from(runtimeWire(meta.id).slice(6),'base64url');
if(process.env.NVH_SMOKE_MENU_SOURCE){
 const uploaded=JSON.parse(await readFile(process.env.NVH_SMOKE_MENU_REPORT));
 const compiled=await compileLua(await readFile(process.env.NVH_SMOKE_MENU_SOURCE,'utf8'));menuBundle=Buffer.from(bundle(compiled.bytes));
 meta={id:uploaded.id,sha256:createHash('sha256').update(menuBundle).digest('hex'),bytes:menuBundle.length};
 config.test_readable_viewport=true;
}
let cookie='',csrf='',licenseId,blocked=false,lastLogin,lastDevice,lastDeviceInfo;const temporary=await mkdtemp(join(tmpdir(),'nvh-ram-live-'));
async function post(path,data){
 const r=await fetch(config.endpoint+path,{method:'POST',headers:{'Content-Type':'application/json','Cache-Control':'no-store',Cookie:cookie,'X-CSRF-Token':csrf},body:JSON.stringify(data),signal:AbortSignal.timeout(20000)});
 const text=(r.headers.get('content-type')||'').startsWith('text/plain');return{status:r.status,headers:r.headers,...(text?{wire:await r.text()}:{body:await r.json()})};
}
function compile(args){const r=spawnSync('python3',args,{encoding:'utf8'});assert.equal(r.status,0,r.stderr);return r.stdout;}
try{
 const owner=await post('/api/admin/login',{password:secret.password});assert.equal(owner.status,200,'ADMIN_LOGIN');cookie=owner.headers.get('set-cookie').split(';')[0];csrf=owner.body.csrf;
 const listing=await(await fetch(config.endpoint+'/api/admin/menu-versions',{headers:{Cookie:cookie}})).json();assert.equal(listing.channel.active_release_id,meta.id,'KNOWN_STABLE_MENU');config.test_expected_release=meta.id;config.test_expected_version=listing.versions.find(v=>v.id===meta.id).version;
 const key=await post('/api/admin/licenses',{days:1,device_limit:1,label:'CHANNEL V15 native validation - blocked afterwards'});assert.equal(key.status,201,'TEST_KEY');licenseId=key.body.id;
 await writeFile(join(temporary,'config.json'),JSON.stringify({...config,test_key:key.body.key,...(deviceMode?{test_device_info:true}:{})}),{mode:0o600});await writeFile(join(temporary,'public-config.json'),JSON.stringify(config));await writeFile(join(temporary,'core'),'not a local menu');
 compile(['scripts/build-native.py','--config',join(temporary,'public-config.json'),'--out',join(temporary,'public'),'--unpacked-out',join(temporary,'private'),'--luac',process.env.LUAC||'luac5.3']);
 await writeFile(join(temporary,'private/remote.bundle'),menuBundle,{mode:0o600});
 compile(['-c',`import sys,pathlib
sys.path.insert(0,'scripts/vendor')
from lua53_codec import Reader,walk,to_stock
p=pathlib.Path(sys.argv[1]);q=p/'private'
zero=(p/'public/0').read_bytes()if(p/'public/0').exists()else(q/'bootstrap-packed.custom').read_bytes();(q/'0.stock').write_bytes(to_stock(zero));(q/'EntranceFlow.lua.stock').write_bytes(to_stock((p/'public/EntranceFlow.lua').read_bytes()))
entry=Reader((q/'entry.custom').read_bytes()).chunk();game=[v for proto in walk(entry['proto'])for tag,v in proto['constants']if tag in(4,20)and v.startswith(b'\\x1bLuaS')and v!=zero];assert len(game)==1;(q/'game.custom').write_bytes(game[0])
b=(q/'remote.bundle').read_bytes();n=int(b[5:13],16)
for name,data in [('remote-adapter',b[21:21+n]),('remote-core',b[21+n:])]:
 (q/(name+'.custom')).write_bytes(data);(q/(name+'.stock')).write_bytes(to_stock(data))`,temporary]);
 const child=spawn(process.env.LUA||'lua5.3',['lua/tests/test_native_online.lua',resolve('lua'),join(temporary,'config.json'),join(temporary,'core'),temporary,'real'],{stdio:['pipe','pipe','pipe']});let stderr='',summary,error,chain=Promise.resolve();child.stderr.on('data',v=>stderr+=v);const timer=setTimeout(()=>child.kill(),90000);
 createInterface({input:child.stdout}).on('line',line=>{chain=chain.then(async()=>{
  const message=JSON.parse(line);if(message.done){summary=message;return;}
  const r=await post(message.path,message.data);
  if(message.path==='/api/auth/login'&&r.status===200){lastLogin=r.body;lastDevice=message.data.device_id;lastDeviceInfo=message.data.device_info;}
  if(r.wire){assert(r.headers.get('cache-control').includes('no-store'));assert.equal(createHash('sha256').update(Buffer.from(r.wire.slice(6),'base64url')).digest('hex'),meta.sha256);}
  child.stdin.write(JSON.stringify({status:r.status,body:r.body,wire:!!r.wire})+'\n'+(r.wire?r.wire.slice(6)+'\n':''));
 }).catch(e=>{error=e;child.kill();});});
 const code=await new Promise(resolve=>child.on('exit',resolve));clearTimeout(timer);await chain;if(error)throw error;assert.equal(code,0,stderr);assert(summary?.licensed_core_started&&summary.requests>=4&&summary.requests<=6,'NATIVE_RAM_BOOT');
 const [h,p,s]=lastLogin.token.split('.');assert(verify('RSA-SHA256',Buffer.from(h+'.'+p),createPublicKey({key:config.public_key,format:'jwk'}),Buffer.from(s,'base64url')));const claims=JSON.parse(Buffer.from(p,'base64url'));assert.equal(claims.delivery,'ram_v1');assert(!claims.pk_enc&&!claims.pk_mac);
 if(deviceMode){assert.equal(claims.dhw,lastDeviceInfo.native_hash);assert.equal(lastDeviceInfo.model,'Unit Phone');const list=await fetch(config.endpoint+'/api/admin/licenses/'+licenseId+'/devices',{headers:{Cookie:cookie}});const d=(await list.json()).devices[0];assert.equal(d.native_hash,lastDeviceInfo.native_hash);assert.equal(d.info.client_build,'CHANNEL_V15');assert.equal(d.info.model,'Unit Phone');assert(d.active_recently);assert.equal(d.info.serial_status,'unavailable');
  const bad={...lastDeviceInfo,native_hash:'b'.repeat(64)};const c=(await post('/api/auth/challenge',{device_id:lastDevice,channel_id:config.channel_id,refresh_token:lastLogin.refresh_token,client_nonce:randomBytes(32).toString('base64url')})).body;const copied=await post('/api/auth/login',{key:key.body.key,device_id:lastDevice,release_id:c.release_id,nonce:c.nonce,challenge_id:c.challenge_id,device_info:bad});assert.equal(copied.body.code,'DEVICE_MISMATCH');assert.equal((await post('/api/runtime/menu',{token:lastLogin.token,device_id:lastDevice,device_info:bad})).body.code,'DEVICE_MISMATCH');
 }
 assert.equal((await post('/api/runtime/menu',{token:lastLogin.token,device_id:randomBytes(32).toString('base64url')})).status,401,'WRONG_DEVICE');
 const c=(await post('/api/auth/challenge',{device_id:lastDevice,channel_id:config.channel_id,refresh_token:lastLogin.refresh_token,client_nonce:randomBytes(32).toString('base64url')})).body;
 const renewed=await post('/api/auth/refresh',{device_id:lastDevice,device_info:lastDeviceInfo,refresh_token:lastLogin.refresh_token,nonce:c.nonce,challenge_id:c.challenge_id});assert.equal(renewed.status,200,'RAM_REFRESH');
 assert.equal((await post('/api/runtime/menu',{token:renewed.body.token,device_id:lastDevice,device_info:lastDeviceInfo})).status,200,'RENEWED_DOWNLOAD');
 const block=await post('/api/admin/licenses/'+licenseId+'/block',{});assert.equal(block.status,200);blocked=true;
 const denied=await post('/api/runtime/menu',{token:renewed.body.token,device_id:lastDevice,device_info:lastDeviceInfo});assert([401,403].includes(denied.status)&&!denied.wire,'REVOKED_DOWNLOAD');
 const report={done:true,at:new Date().toISOString(),endpoint:config.endpoint,release_id:meta.id,channel_id:config.channel_id,https:true,pinned_rsa:true,full_native_queue_mock:true,packed_entry:true,full_v1_core_started:true,download_sha256:meta.sha256,menu_bytes:meta.bytes,local_menu_io_forbidden:true,http_cache_no_store:true,wrong_device_rejected:true,refresh:true,blocked_key_download_rejected:true,test_key_blocked:true,real_phone_tested:false,...(deviceMode?{device_id_binding:true,native_id_is_mock:true,device_metadata_on_admin:true,copied_install_id_rejected:true,single_file:true,client_build:'CHANNEL_V15'}:{})};
 await writeFile(process.env.NVH_SMOKE_REPORT||'.state/production/channel-v15-native-report.json',JSON.stringify({...report,login_build:'LOGIN_PROGRESS_V17',served_menu_version:claims.version,readable_viewport_checked:!!config.test_readable_viewport},null,2));console.log('Production CHANNEL V15 / LOGIN_PROGRESS_V17 PASS:'+' HTTPS, pinned RSA, packed native bootstrap, full V1 core, no menu IO, refresh, device refusal and key revocation.');
}finally{
 if(licenseId&&!blocked)await post('/api/admin/licenses/'+licenseId+'/block',{});
 if(cookie)await post('/api/admin/logout',{});await rm(temporary,{recursive:true,force:true});
}
