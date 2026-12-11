import{MenuCompiler,compileAndStore,publicVersion,versionMeta,getArtifact,artifactWire,storedWire,MAX_SOURCE,ABI}from'./menu_versions.mjs';
export{MenuCompiler};
import{deviceProfile,identityMatches,publicDevice}from'./devices.mjs';
import{aovRoutes,aovClaims}from'./aov_xlua.mjs';
import {b64u,bytes,unb64,random,sha,hmac,equal,passwordHash,wrapKeys,unwrapKeys,signToken,verifyToken,newLicenseKey}from './crypto.mjs';
import {runtimeMeta,runtimeWire}from './runtime_payloads.mjs';
import {entranceBase64}from './compiler/entrance-base-data.mjs';
import {SELLER_MESSAGES,ensureSellerTables,adminSellerRoutes,sellerPortalRoutes,storeKeyVault,revealKeyVault,attachFullKeys,getLicenseBrandAssets}from './sellers.mjs';
const messages={...SELLER_MESSAGES,INVALID_REQUEST:'Dữ liệu không hợp lệ.',UNAUTHORIZED:'Vui lòng đăng nhập quản trị.',FORBIDDEN:'Yêu cầu không được phép.',RATE_LIMITED:'Bạn thử quá nhanh. Vui lòng chờ một phút.',KEY_INVALID:'Key không tồn tại.',KEY_BLOCKED:'Key đã bị khóa.',KEY_EXPIRED:'Key đã hết hạn.',DEVICE_LIMIT:'Key đã đủ số thiết bị được phép.',DEVICE_MISMATCH:'ID máy không khớp với thiết bị đã liên kết. Dùng bản mới trên máy đã đăng ký hoặc đặt lại thiết bị.',CHALLENGE_INVALID:'Phiên đăng nhập đã hết hạn. Vui lòng thử lại.',RELEASE_DISABLED:'Bản phát hành chưa được mở hoặc đã bị khóa.',SESSION_REVOKED:'Phiên đã bị thu hồi. Vui lòng đăng nhập lại.',PASSWORD_INVALID:'Mật khẩu quản trị không đúng.',NOT_FOUND:'Không tìm thấy dữ liệu.'};
class ApiError extends Error{constructor(code,status=400){super(code);this.code=code;this.status=status;}}
Object.assign(messages,{AOV_RELEASE_REQUIRED:'Bản phát hành này không dành cho Liên Quân.',AOV_PROTOCOL_MISMATCH:'Client Liên Quân không đúng giao thức XLua.',AOV_HEADER_INVALID:'Yêu cầu XLua không hợp lệ.'});
const fail=(code,status)=>{throw new ApiError(code,status);};
const now=env=>env.__clock?env.__clock():Math.floor(Date.now()/1000);
const json=(body,status=200,headers={})=>new Response(JSON.stringify(body),{status,headers:{'Content-Type':'application/json; charset=utf-8','Cache-Control':'no-store',...headers}});
async function body(request,max=8192){
 if(!(request.headers.get('Content-Type')||'').toLowerCase().startsWith('application/json'))fail('INVALID_REQUEST',415);
 if(Number(request.headers.get('Content-Length')||0)>max)fail('INVALID_REQUEST',413);
 const reader=request.body?.getReader();if(!reader)fail('INVALID_REQUEST');const chunks=[];let length=0;
 while(true){const {value,done}=await reader.read();if(done)break;length+=value.length;if(length>max){await reader.cancel();fail('INVALID_REQUEST',413);}chunks.push(value);}
 const data=new Uint8Array(length);let offset=0;for(const chunk of chunks){data.set(chunk,offset);offset+=chunk.length;}
 try{const parsed=JSON.parse(new TextDecoder('utf-8',{fatal:true}).decode(data));if(!parsed||typeof parsed!=='object'||Array.isArray(parsed))fail('INVALID_REQUEST');return parsed;}catch{fail('INVALID_REQUEST');}
}
const string=(v,min=1,max=96)=>{if(typeof v!=='string'||v.length<min||v.length>max)fail('INVALID_REQUEST');return v;};
const integer=(v,min,max)=>{if(!Number.isInteger(v)||v<min||v>max)fail('INVALID_REQUEST');return v;};
const normalizeKey=key=>string(key,10,96).trim().toUpperCase();
const id=()=>crypto.randomUUID();
const publicRelease=r=>({id:r.id,version:r.version,enabled:!!r.enabled,payload_sha256:r.payload_sha256,created_at:r.created_at});
const cookie=request=>(request.headers.get('cookie')||'').split(';').map(v=>v.trim().split('=')).find(([k])=>k==='nvh_admin')?.[1]||'';
function secretReady(env){for(const name of['KEY_PEPPER','ADMIN_PASSWORD_SALT','ADMIN_PASSWORD_HASH','SIGNING_PRIVATE_JWK','SIGNING_KID','RELEASE_MASTER_KEY'])if(!env[name])fail('SERVICE_NOT_CONFIGURED',503);}
async function audit(env,action,target,detail={}){await env.DB.prepare('INSERT INTO audit(at,action,target_id,detail)VALUES(?,?,?,?)').bind(now(env),action,target,JSON.stringify(detail)).run();}
async function limit(request,env,scope,max){const ip=request.headers.get('CF-Connecting-IP')||'local';const time=now(env);const bucket=await hmac(env.KEY_PEPPER,scope+'|'+ip+'|'+Math.floor(time/60));const row=await env.DB.prepare('INSERT INTO rate_limits(bucket,count,expires_at)VALUES(?,1,?) ON CONFLICT(bucket)DO UPDATE SET count=count+1 RETURNING count').bind(bucket,time+120).first();if(row.count>max)fail('RATE_LIMITED',429);}
async function admin(request,env){const value=cookie(request);if(!value)fail('UNAUTHORIZED',401);const session=await env.DB.prepare('SELECT * FROM admin_sessions WHERE token_hash=? AND expires_at>?').bind(await sha(value),now(env)).first();if(!session)fail('UNAUTHORIZED',401);if(!['GET','HEAD'].includes(request.method)){const origin=request.headers.get('Origin');if(origin&&origin!==new URL(request.url).origin)fail('FORBIDDEN',403);if(!equal(request.headers.get('X-CSRF-Token')||'',session.csrf))fail('FORBIDDEN',403);}return session;}
function assertLicense(license,time){if(!license)fail('KEY_INVALID',401);if(license.status!=='active')fail('KEY_BLOCKED',403);if(license.expires_at!==null&&license.expires_at<=time)fail('KEY_EXPIRED',403);}
function profile(value,releaseId){try{return deviceProfile(value,releaseId);}catch{fail('INVALID_REQUEST',400);}}
function bindDevice(row,p){if(!identityMatches(row,p))fail('DEVICE_MISMATCH',403);}
async function grant(env,license,session,release,deviceHash,nonce,refreshToken){const time=now(env);const exp=Math.min(time+Number(env.TOKEN_TTL_SECONDS||900),license.expires_at);const challenge=await env.DB.prepare('SELECT client_nonce FROM challenges WHERE id=?').bind(session.challenge_id).first();const claims={cnonce:challenge.client_nonce,iss:env.ISSUER||'nvhmod-license',aud:env.AUDIENCE||'NVHMOD',sub:license.id,sid:session.id,did:deviceHash,rid:release.id,kid:env.SIGNING_KID,nonce,iat:time,nbf:time-10,exp,lexp:license.expires_at,features:['core'],psha:release.payload_sha256};
 Object.assign(claims,aovClaims(release));
 if(['ram_v1','channel_v1'].includes(release.wrapped_keys)){const meta=release.wrapped_keys==='ram_v1'?runtimeMeta(release.id):await versionMeta(env,release.id);if(!meta||meta.sha256!==release.payload_sha256)fail('RELEASE_DISABLED',403);claims.delivery='ram_v1';claims.pbytes=meta.bytes;}
 else{const keys=await unwrapKeys(env.RELEASE_MASTER_KEY,release.id,release.wrapped_keys);claims.pk_enc=keys.enc;claims.pk_mac=keys.mac;}
 if(session.channel_id){claims.channel=session.channel_id;claims.abi=ABI;claims.version=release.version;}
 const linked=await env.DB.prepare('SELECT native_hash FROM devices WHERE id=?').bind(session.device_id).first();if(linked?.native_hash)claims.dhw=linked.native_hash;
 const brandAssets=await getLicenseBrandAssets(env,license.id);
 if(brandAssets?.brand)claims.brand=brandAssets.brand;
 const inlineLogo=(brandAssets?.logo_b64&&brandAssets.logo_b64.length<=24000)?brandAssets.logo_b64:null;
 return {ok:true,token:await signToken(env,claims),refresh_token:refreshToken,expires_at:exp,license_expires_at:license.expires_at,refresh_after:Number(env.REFRESH_INTERVAL_SECONDS||120),offline_grace:Number(env.OFFLINE_GRACE_SECONDS||120),...(inlineLogo?{brand_logo_b64:inlineLogo}:{})};}
async function ensureConfigTable(env){
 await env.DB.prepare('CREATE TABLE IF NOT EXISTS license_configs(license_id TEXT PRIMARY KEY,config_json TEXT NOT NULL,updated_at INTEGER NOT NULL)').run();
}
async function ensureRuntimeTable(env){
 await env.DB.prepare("CREATE TABLE IF NOT EXISTS runtime_activity(bucket_hour INTEGER NOT NULL,license_id TEXT NOT NULL,device_hash TEXT NOT NULL,platform TEXT NOT NULL DEFAULT 'unknown',PRIMARY KEY(bucket_hour,license_id,device_hash))").run();
}
async function recordRuntime(env,time,licenseId,deviceHash,platform){
 try{
  await ensureRuntimeTable(env);
  const bucket=Math.floor(time/3600)*3600;
  await env.DB.prepare('INSERT OR IGNORE INTO runtime_activity(bucket_hour,license_id,device_hash,platform)VALUES(?,?,?,?)').bind(bucket,licenseId,deviceHash,platform||'unknown').run();
 }catch{}
}
async function verifyRuntimeSession(request,env,scope,maxBody=8192){
 await limit(request,env,scope,30);const b=await body(request,maxBody);const deviceHash=await sha(string(b.device_id,16,128));let v;
 try{v=await verifyToken(env,b.token);}catch{fail('SESSION_REVOKED',401);}
 const t=now(env);
 if(v.iss!==(env.ISSUER||'nvhmod-license')||v.aud!==(env.AUDIENCE||'NVHMOD')||v.kid!==env.SIGNING_KID||v.did!==deviceHash||!Array.isArray(v.features)||!v.features.includes('core')||!['iat','nbf','exp','lexp'].every(k=>Number.isInteger(v[k]))||v.nbf>t||v.iat>t+10||v.exp<=t||v.exp>v.iat+900||v.lexp<v.exp)fail('SESSION_REVOKED',401);
 const session=await env.DB.prepare('SELECT * FROM sessions WHERE id=?').bind(v.sid).first();
 if(!session||session.license_id!==v.sub||session.device_hash!==deviceHash||session.release_id!==v.rid||session.refresh_expires_at<=t)fail('SESSION_REVOKED',401);
 const license=await env.DB.prepare('SELECT * FROM licenses WHERE id=?').bind(session.license_id).first();assertLicense(license,t);if(license.revision!==session.revision)fail('SESSION_REVOKED',401);
 const device=await env.DB.prepare('SELECT * FROM devices WHERE id=? AND license_id=? AND device_hash=?').bind(session.device_id,license.id,deviceHash).first();if(!device)fail('SESSION_REVOKED',401);bindDevice(device,profile(b.device_info,v.rid));if((v.dhw||'')!==(device.native_hash||''))fail('DEVICE_MISMATCH',403);
 return {b,v,t,session,license,device};
}
async function runtimeDownload(request,env,path){
 if(path==='/api/runtime/config/get'){
  if(request.method!=='POST')fail('NOT_FOUND',404);
  const {license}=await verifyRuntimeSession(request,env,'runtime-cfg',8192);
  await ensureConfigTable(env);
  const row=await env.DB.prepare('SELECT config_json,updated_at FROM license_configs WHERE license_id=?').bind(license.id).first();
  let config=null;if(row){try{config=JSON.parse(row.config_json);}catch{}}
  return json({ok:true,config,updated_at:row?.updated_at||null});
 }
 if(path==='/api/runtime/config/save'){
  if(request.method!=='POST')fail('NOT_FOUND',404);
  const {b,t,license}=await verifyRuntimeSession(request,env,'runtime-cfg',32768);
  if(!b.config||typeof b.config!=='object'||Array.isArray(b.config))fail('INVALID_REQUEST');
  const raw=JSON.stringify(b.config);if(raw.length>24576)fail('INVALID_REQUEST',413);
  await ensureConfigTable(env);
  await env.DB.prepare('INSERT INTO license_configs(license_id,config_json,updated_at)VALUES(?,?,?) ON CONFLICT(license_id)DO UPDATE SET config_json=excluded.config_json,updated_at=excluded.updated_at').bind(license.id,raw,t).run();
  return json({ok:true,updated_at:t});
 }
 if(path!=='/api/runtime/menu')return null;if(request.method!=='POST')fail('NOT_FOUND',404);
 const {v,session}=await verifyRuntimeSession(request,env,'runtime',8192);
 if(v.delivery!=='ram_v1')fail('SESSION_REVOKED',401);
 const release=await env.DB.prepare('SELECT * FROM releases WHERE id=? AND enabled=1').bind(v.rid).first();const meta=release?.wrapped_keys==='channel_v1'?await versionMeta(env,v.rid):runtimeMeta(v.rid);
 if(!release||!['ram_v1','channel_v1'].includes(release.wrapped_keys)||!meta||v.psha!==meta.sha256||release.payload_sha256!==meta.sha256||v.pbytes!==meta.bytes)fail('RELEASE_DISABLED',403);
 if(release.wrapped_keys==='channel_v1'&&!session.channel_id)fail('SESSION_REVOKED',401);
 if(session.channel_id&&(v.channel!==session.channel_id||v.abi!==ABI))fail('SESSION_REVOKED',401);
 const wire=release.wrapped_keys==='channel_v1'?await storedWire(env,v.rid):runtimeWire(v.rid);
 return new Response(wire,{headers:{'Content-Type':'text/plain; charset=us-ascii','Cache-Control':'private, no-store, max-age=0','Cloudflare-CDN-Cache-Control':'no-store','CDN-Cache-Control':'no-store','Pragma':'no-cache','Expires':'0'}});
}
async function checkChallenge(env,challengeId,deviceHash,releaseId,nonce,time){
 const c=await env.DB.prepare('SELECT * FROM challenges WHERE id=?').bind(challengeId).first();
 if(!c||c.used_by||c.expires_at<=time||c.device_hash!==deviceHash||c.release_id!==releaseId||!equal(c.nonce_hash,await sha(nonce)))fail('CHALLENGE_INVALID',401);return c;
}
async function publicAuth(request,env,path){
 const time=now(env);
 if(path==='/api/auth/install'&&request.method==='POST'){await limit(request,env,'install',10);await body(request);return json({ok:true,device_id:random(32)});}
 if(path==='/api/auth/challenge'&&request.method==='POST'){
  await limit(request,env,'challenge',30);const b=await body(request);const device=string(b.device_id,16,128);let release,channelId='';const clientNonce=string(b.client_nonce,32,80);
  if(b.channel_id!==undefined){
   channelId=string(b.channel_id,1,40);if(!/^[a-z0-9_-]+$/.test(channelId))fail('INVALID_REQUEST');
   if(b.refresh_token){const session=await env.DB.prepare('SELECT * FROM sessions WHERE refresh_hash=?').bind(await sha(string(b.refresh_token,32,128))).first();if(!session||session.channel_id!==channelId||session.device_hash!==await sha(device)||session.refresh_expires_at<=time)fail('SESSION_REVOKED',401);release=session.release_id;}
   else{const channel=await env.DB.prepare('SELECT active_release_id FROM menu_channels WHERE id=?').bind(channelId).first();if(!channel)fail('RELEASE_DISABLED',403);release=channel.active_release_id;}
  }else release=string(b.release_id,1,80);
  const r=await env.DB.prepare('SELECT id,wrapped_keys FROM releases WHERE id=? AND enabled=1').bind(release).first();if(!r||r.wrapped_keys==='channel_v1'&&!channelId)fail('RELEASE_DISABLED',403);
  const challenge=id(),nonce=random(32);await env.DB.prepare('INSERT INTO challenges(id,nonce_hash,device_hash,release_id,expires_at,client_nonce,channel_id)VALUES(?,?,?,?,?,?,?)').bind(challenge,await sha(nonce),await sha(device),release,time+120,clientNonce,channelId).run();
  return json({ok:true,challenge_id:challenge,nonce,expires_in:120,...(channelId?{channel_id:channelId,release_id:release}:{})});
 }
 if(path==='/api/auth/login'&&request.method==='POST'){
  await limit(request,env,'login',12);const b=await body(request);const rawKey=normalizeKey(b.key);const deviceHash=await sha(string(b.device_id,16,128));const nonce=string(b.nonce,32,80);const challengeId=string(b.challenge_id,16,80);const releaseId=string(b.release_id,1,80);
  const proof=await checkChallenge(env,challengeId,deviceHash,releaseId,nonce,time);
  const license=await env.DB.prepare('SELECT * FROM licenses WHERE key_hash=?').bind(await hmac(env.KEY_PEPPER,rawKey)).first();assertLicense(license,time);
  const release=await env.DB.prepare('SELECT * FROM releases WHERE id=? AND enabled=1').bind(releaseId).first();if(!release||release.wrapped_keys==='channel_v1'&&!proof.channel_id)fail('RELEASE_DISABLED',403);
  const info=profile(b.device_info,releaseId);const linked=await env.DB.prepare('SELECT * FROM devices WHERE license_id=? AND device_hash=?').bind(license.id,deviceHash).first();bindDevice(linked,info);
  const sessionId=id(),deviceId=id(),refresh=random(32),refreshHash=await sha(refresh);
  try{
   await env.DB.batch([
    env.DB.prepare('UPDATE licenses SET activated_at=COALESCE(activated_at,?),expires_at=COALESCE(expires_at,?+duration_seconds) WHERE id=? AND status=\'active\' AND(expires_at IS NULL OR expires_at>?)').bind(time,time,license.id,time),
    env.DB.prepare("INSERT INTO devices(id,license_id,device_hash,first_seen,last_seen,native_hash,info_json)VALUES(?,?,?,?,?,?,?) ON CONFLICT(license_id,device_hash)DO UPDATE SET last_seen=excluded.last_seen,native_hash=CASE WHEN devices.native_hash='' THEN excluded.native_hash ELSE devices.native_hash END,info_json=CASE WHEN ? THEN excluded.info_json ELSE devices.info_json END").bind(deviceId,license.id,deviceHash,time,time,info.native_hash,JSON.stringify(info.info||{}),info.info?1:0),
    env.DB.prepare('DELETE FROM sessions WHERE license_id=? AND device_hash=?').bind(license.id,deviceHash),
    env.DB.prepare("INSERT INTO sessions(id,license_id,device_id,device_hash,release_id,revision,refresh_hash,refresh_expires_at,created_at,last_seen,challenge_id,channel_id)SELECT ?,l.id,d.id,?,?,l.revision,?,MIN(l.expires_at,?),?,?,?,? FROM licenses l JOIN devices d ON d.license_id=l.id WHERE l.id=? AND d.device_hash=? AND l.status='active' AND l.expires_at>?").bind(sessionId,deviceHash,releaseId,refreshHash,time+86400,time,time,challengeId,proof.channel_id||'',license.id,deviceHash,time)
   ]);
  }catch(error){const text=String(error);if(text.includes('DEVICE_LIMIT'))fail('DEVICE_LIMIT',403);if(text.includes('DEVICE_MISMATCH'))fail('DEVICE_MISMATCH',403);if(text.includes('CHALLENGE_INVALID'))fail('CHALLENGE_INVALID',401);if(text.includes('LICENSE_INACTIVE'))fail('SESSION_REVOKED',403);throw error;}
  const session=await env.DB.prepare('SELECT * FROM sessions WHERE id=?').bind(sessionId).first();if(!session)fail('SESSION_REVOKED',403);
  const activated=await env.DB.prepare('SELECT * FROM licenses WHERE id=?').bind(license.id).first();await audit(env,'auth.login',license.id,{session_id:sessionId});await recordRuntime(env,time,license.id,deviceHash,info.info?.platform||'unknown');return json(await grant(env,activated,session,release,deviceHash,nonce,refresh));
 }
 if(path==='/api/auth/refresh'&&request.method==='POST'){
  await limit(request,env,'refresh',60);const b=await body(request);const hash=await sha(string(b.refresh_token,32,128));const deviceHash=await sha(string(b.device_id,16,128));const nonce=string(b.nonce,32,80);const challengeId=string(b.challenge_id,16,80);
  const session=await env.DB.prepare('SELECT * FROM sessions WHERE refresh_hash=?').bind(hash).first();if(!session||session.device_hash!==deviceHash||session.refresh_expires_at<=time)fail('SESSION_REVOKED',401);
  const license=await env.DB.prepare('SELECT * FROM licenses WHERE id=?').bind(session.license_id).first();assertLicense(license,time);if(license.revision!==session.revision)fail('SESSION_REVOKED',401);
  const release=await env.DB.prepare('SELECT * FROM releases WHERE id=? AND enabled=1').bind(session.release_id).first();if(!release||release.wrapped_keys==='channel_v1'&&!session.channel_id)fail('RELEASE_DISABLED',403);
  const info=profile(b.device_info,session.release_id);const linked=await env.DB.prepare('SELECT * FROM devices WHERE id=?').bind(session.device_id).first();if(!linked)fail('SESSION_REVOKED',401);bindDevice(linked,info);
  const proof=await checkChallenge(env,challengeId,deviceHash,session.release_id,nonce,time);if((proof.channel_id||'')!==(session.channel_id||''))fail('CHALLENGE_INVALID',401);
  const next=random(32);let result;try{result=await env.DB.prepare('UPDATE sessions SET refresh_hash=?,refresh_expires_at=?,last_seen=?,challenge_id=? WHERE id=? AND refresh_hash=? RETURNING id').bind(await sha(next),Math.min(license.expires_at,time+86400),time,challengeId,session.id,hash).first();}catch(e){if(String(e).includes('CHALLENGE_INVALID'))fail('CHALLENGE_INVALID',401);throw e;}if(!result)fail('SESSION_REVOKED',401);
  await env.DB.prepare('UPDATE devices SET last_seen=?,info_json=CASE WHEN ? THEN ? ELSE info_json END WHERE id=?').bind(time,info.info?1:0,JSON.stringify(info.info||{}),session.device_id).run();await recordRuntime(env,time,license.id,deviceHash,info.info?.platform||(JSON.parse(linked.info_json||'{}').platform)||'unknown');return json(await grant(env,license,{...session,challenge_id:challengeId},release,deviceHash,nonce,next));
 }
 return null;
}
async function adminRoutes(request,env,path){
 if(path==='/api/admin/login'&&request.method==='POST'){
  const origin=request.headers.get('Origin');if(origin&&origin!==new URL(request.url).origin)fail('FORBIDDEN',403);await limit(request,env,'admin-login',5);const b=await body(request);const pass=string(b.password,1,512);if(!equal(await passwordHash(pass,env.ADMIN_PASSWORD_SALT),env.ADMIN_PASSWORD_HASH))fail('PASSWORD_INVALID',401);
  const token=random(32),csrf=random(32);await env.DB.prepare('INSERT INTO admin_sessions(token_hash,csrf,expires_at)VALUES(?,?,?)').bind(await sha(token),csrf,now(env)+28800).run();
  return json({ok:true,csrf},200,{'Set-Cookie':`nvh_admin=${token}; HttpOnly; SameSite=Strict; Path=/; Max-Age=28800${env.COOKIE_SECURE==='false'?'':'; Secure'}`});
 }
 if(!path.startsWith('/api/admin/'))return null;const session=await admin(request,env);
 const sellerAdmin=await adminSellerRoutes(request,env,path,sellerHelpers);if(sellerAdmin)return sellerAdmin;
 if(path==='/api/admin/me'&&request.method==='GET')return json({ok:true,csrf:session.csrf,expires_at:session.expires_at});
 if(path==='/api/admin/entrance-flow'&&request.method==='GET'){
  return new Response(unb64(entranceBase64),{headers:{'Content-Type':'application/octet-stream','Cache-Control':'private, no-store','Content-Disposition':'attachment; filename="EntranceFlow.lua"'}});
 }
 if(path==='/api/admin/logout'&&request.method==='POST'){await env.DB.prepare('DELETE FROM admin_sessions WHERE token_hash=?').bind(session.token_hash).run();return json({ok:true},200,{'Set-Cookie':`nvh_admin=; HttpOnly; SameSite=Strict; Path=/; Max-Age=0${env.COOKIE_SECURE==='false'?'':'; Secure'}`});}
 if(path==='/api/admin/menu-versions'&&request.method==='GET'){
  await env.DB.prepare("UPDATE menu_versions SET status='failed',error='Biên dịch bị gián đoạn; tải source và tạo lại phiên bản.' WHERE status='compiling' AND created_at<?").bind(now(env)-300).run();
  const rows=await env.DB.prepare('SELECT * FROM menu_versions ORDER BY created_at DESC,id DESC LIMIT 100').all();const channel=await env.DB.prepare("SELECT * FROM menu_channels WHERE id='stable'").first();
  const previous=await env.DB.prepare("SELECT * FROM releases WHERE wrapped_keys='ram_v1' ORDER BY created_at DESC").all();const legacy=previous.results.filter(r=>runtimeMeta(r.id)&&!rows.results.some(v=>v.id===r.id)).map(r=>({id:r.id,version:r.version,notes:'Mốc menu trước khi có upload Lua, giữ để quay lại.',status:'ready',created_at:r.created_at,source_available:false,legacy:true}));
  return json({ok:true,versions:[...rows.results.map(publicVersion),...legacy],channel:channel||null,abi:ABI,max_source_bytes:MAX_SOURCE});
 }
 if(path==='/api/admin/menu-versions'&&request.method==='POST'){
  await limit(request,env,'menu-upload',10);
  if(env.MENU_COMPILER){const stub=env.MENU_COMPILER.get(env.MENU_COMPILER.idFromName('lua53'));return stub.fetch(new Request('https://compiler.internal/compile',{method:'POST',headers:{'Content-Type':'application/json'},body:request.body,duplex:'half'}));}
  const input=await body(request,2*MAX_SOURCE+131072);try{return json({ok:true,version:await compileAndStore(env,input)},201);}catch{fail('INVALID_REQUEST',400);}
 }
 const menuAction=path.match(/^\/api\/admin\/menu-versions\/([A-Za-z0-9_.-]+)\/(source|activate)$/);
 if(menuAction){
  const rid=menuAction[1],action=menuAction[2];const version=await env.DB.prepare('SELECT * FROM menu_versions WHERE id=?').bind(rid).first();
  if(action==='source'&&request.method==='GET'){if(!version)fail('NOT_FOUND',404);if(env.MENU_COMPILER){const stub=env.MENU_COMPILER.get(env.MENU_COMPILER.idFromName('lua53'));return stub.fetch(new Request('https://compiler.internal/source/'+rid));}const data=await getArtifact(env,rid,'source');if(!data)fail('NOT_FOUND',404);return new Response(data,{headers:{'Content-Type':'text/plain; charset=utf-8','Cache-Control':'private, no-store','Content-Disposition':'attachment; filename="'+version.filename.replace(/[^A-Za-z0-9_.-]/g,'_')+'"'}});}
  if(action==='activate'&&request.method==='POST'){
   const release=await env.DB.prepare('SELECT * FROM releases WHERE id=? AND enabled=1').bind(rid).first();if(!release||!(version?.status==='ready'||runtimeMeta(rid)))fail('INVALID_REQUEST',400);
   await env.DB.prepare("INSERT INTO menu_channels(id,active_release_id,updated_at)VALUES('stable',?,?) ON CONFLICT(id)DO UPDATE SET active_release_id=excluded.active_release_id,updated_at=excluded.updated_at,revision=revision+1").bind(rid,now(env)).run();await audit(env,'menu.activate',rid,{version:release.version});return json({ok:true,active_release_id:rid});
  }
  fail('NOT_FOUND',404);
 }
 if(path==='/api/admin/stats'&&request.method==='GET'){
  const t=now(env);const [all,unactivated,active,expired,blocked,devices,online,deviceRows]=await env.DB.batch([
   env.DB.prepare('SELECT count(*) n FROM licenses'),env.DB.prepare("SELECT count(*) n FROM licenses WHERE status='active' AND activated_at IS NULL"),env.DB.prepare("SELECT count(*) n FROM licenses WHERE status='active' AND expires_at>? ").bind(t),env.DB.prepare("SELECT count(*) n FROM licenses WHERE status='active' AND expires_at<=?").bind(t),env.DB.prepare("SELECT count(*) n FROM licenses WHERE status='blocked'"),env.DB.prepare('SELECT count(*) n FROM devices'),
   env.DB.prepare('SELECT count(DISTINCT s.device_id) n FROM sessions s JOIN licenses l ON l.id=s.license_id WHERE l.status=\'active\' AND l.expires_at>? AND s.refresh_expires_at>? AND s.revision=l.revision AND s.last_seen>?').bind(t,t,t-600),
   env.DB.prepare('SELECT info_json FROM devices')]);
  const platforms={android:0,ios:0,windows:0,macos:0,linux:0,unknown:0};
  for(const row of deviceRows.results){let p='unknown';try{const parsed=JSON.parse(row.info_json||'{}');if(parsed&&typeof parsed.platform==='string'&&Object.hasOwn(platforms,parsed.platform))p=parsed.platform;}catch{}platforms[p]++;}
  return json({ok:true,total:all.results[0].n,unactivated:unactivated.results[0].n,active:active.results[0].n,expired:expired.results[0].n,blocked:blocked.results[0].n,devices:devices.results[0].n,online_devices:online.results[0].n,platforms});
 }
 if(path==='/api/admin/runtime-stats'&&request.method==='GET'){
  const t=now(env);await ensureRuntimeTable(env);
  // Mốc ngày/tuần/tháng tính theo múi giờ Việt Nam (UTC+7)
  const tzOffset=7*3600;
  const startOfDay=Math.floor((t+tzOffset)/86400)*86400-tzOffset;
  const startOfWeek=startOfDay-6*86400;
  const startOfMonth=startOfDay-29*86400;
  const start24h=Math.floor(t/3600)*3600-23*3600;
  const [onlineRows,todayDev,weekDev,monthDev,todayAct,weekAct,monthAct,todayLogins,weekLogins,monthLogins,hourlyRows,peakRow]=await env.DB.batch([
   env.DB.prepare("SELECT d.id,d.device_hash,d.native_hash,d.info_json,d.last_seen,l.id license_id,l.key_prefix,l.label,s.last_seen session_seen,r.version menu_version FROM sessions s JOIN licenses l ON l.id=s.license_id JOIN devices d ON d.id=s.device_id LEFT JOIN releases r ON r.id=s.release_id WHERE l.status='active' AND l.expires_at>? AND s.refresh_expires_at>? AND s.revision=l.revision AND s.last_seen>? ORDER BY s.last_seen DESC LIMIT 100").bind(t,t,t-600),
   env.DB.prepare('SELECT count(DISTINCT device_hash) n FROM devices WHERE last_seen>=?').bind(startOfDay),
   env.DB.prepare('SELECT count(DISTINCT device_hash) n FROM devices WHERE last_seen>=?').bind(startOfWeek),
   env.DB.prepare('SELECT count(DISTINCT device_hash) n FROM devices WHERE last_seen>=?').bind(startOfMonth),
   env.DB.prepare('SELECT count(DISTINCT device_hash) n FROM runtime_activity WHERE bucket_hour>=?').bind(startOfDay),
   env.DB.prepare('SELECT count(DISTINCT device_hash) n FROM runtime_activity WHERE bucket_hour>=?').bind(startOfWeek),
   env.DB.prepare('SELECT count(DISTINCT device_hash) n FROM runtime_activity WHERE bucket_hour>=?').bind(startOfMonth),
   env.DB.prepare("SELECT count(*) n FROM audit WHERE action='auth.login' AND at>=?").bind(startOfDay),
   env.DB.prepare("SELECT count(*) n FROM audit WHERE action='auth.login' AND at>=?").bind(startOfWeek),
   env.DB.prepare("SELECT count(*) n FROM audit WHERE action='auth.login' AND at>=?").bind(startOfMonth),
   env.DB.prepare('SELECT bucket_hour,count(DISTINCT device_hash) players FROM runtime_activity WHERE bucket_hour>=? GROUP BY bucket_hour ORDER BY bucket_hour ASC').bind(start24h),
   env.DB.prepare('SELECT bucket_hour,count(DISTINCT device_hash) players FROM runtime_activity WHERE bucket_hour>=? GROUP BY bucket_hour ORDER BY players DESC,bucket_hour DESC LIMIT 1').bind(startOfMonth)
  ]);
  const onlinePlatforms={android:0,ios:0,other:0};
  const activeSessions=onlineRows.results.map(r=>{
   let info={};try{info=JSON.parse(r.info_json||'{}');}catch{}
   const p=info.platform||'unknown';
   if(p==='android')onlinePlatforms.android++;else if(p==='ios')onlinePlatforms.ios++;else onlinePlatforms.other++;
   return{license_id:r.license_id,key_prefix:r.key_prefix,label:r.label,platform:p,model:info.model||'',os_version:info.os_version||'',native_hash:r.native_hash||'',id_source:info.id_source||'installation_only',menu_version:r.menu_version||'',last_seen:r.session_seen||r.last_seen};
  });
  const hourMap=new Map(hourlyRows.results.map(r=>[r.bucket_hour,r.players]));
  const hourly=[];for(let h=start24h;h<=start24h+23*3600;h+=3600)hourly.push({bucket_hour:h,players:hourMap.get(h)||0});
  let peak=peakRow.results[0]||null;
  if(!peak){
   const auditPeak=await env.DB.prepare("SELECT (at/3600)*3600 bucket_hour,count(DISTINCT target_id) players FROM audit WHERE action='auth.login' AND at>=? GROUP BY bucket_hour ORDER BY players DESC,bucket_hour DESC LIMIT 1").bind(startOfMonth).first();
   if(auditPeak&&auditPeak.players>0)peak=auditPeak;
  }
  return json({
   ok:true,now:t,
   online_now:activeSessions.length,online_platforms:onlinePlatforms,
   today_players:Math.max(todayDev.results[0].n,todayAct.results[0].n),today_logins:todayLogins.results[0].n,
   week_players:Math.max(weekDev.results[0].n,weekAct.results[0].n),week_logins:weekLogins.results[0].n,
   month_players:Math.max(monthDev.results[0].n,monthAct.results[0].n),month_logins:monthLogins.results[0].n,
   peak:peak?{bucket_hour:peak.bucket_hour,players:peak.players}:null,
   hourly,active_sessions:activeSessions
  });
 }
 if(path==='/api/admin/licenses'&&request.method==='GET'){
  await ensureSellerTables(env);
  const url=new URL(request.url);const search=(url.searchParams.get('q')||'').slice(0,100);const page=Math.max(1,Math.min(100000,Number(url.searchParams.get('page'))||1));const pattern='%'+search.replace(/[\\%_]/g,'\\$&')+'%';
  const t=now(env);
  const status=url.searchParams.get('status')||'all';const filters={all:'1=1',active:"l.status='active' AND l.expires_at>"+t,unactivated:"l.status='active' AND l.activated_at IS NULL",expired:"l.status='active' AND l.expires_at<="+t,blocked:"l.status='blocked'"};if(!Object.hasOwn(filters,status))fail('INVALID_REQUEST');
  const platform=url.searchParams.get('platform')||'all';
  const platFilters={
   all:'1=1',
   android:"EXISTS(SELECT 1 FROM devices d WHERE d.license_id=l.id AND d.info_json LIKE '%\"platform\":\"android\"%')",
   ios:"EXISTS(SELECT 1 FROM devices d WHERE d.license_id=l.id AND d.info_json LIKE '%\"platform\":\"ios\"%')",
   other:"EXISTS(SELECT 1 FROM devices d WHERE d.license_id=l.id AND d.info_json NOT LIKE '%\"platform\":\"android\"%' AND d.info_json NOT LIKE '%\"platform\":\"ios\"%')",
   online:`EXISTS(SELECT 1 FROM sessions s WHERE s.license_id=l.id AND s.revision=l.revision AND s.refresh_expires_at>${t} AND s.last_seen>${t-600}) AND l.status='active' AND l.expires_at>${t}`
  };
  if(!Object.hasOwn(platFilters,platform))fail('INVALID_REQUEST');
  const owner=url.searchParams.get('owner')||'all';
  let ownerClause='1=1';const ownerBinds=[];
  if(owner==='admin'){ownerClause='lo.seller_id IS NULL';}
  else if(owner==='sellers'){ownerClause='lo.seller_id IS NOT NULL';}
  else if(owner!=='all'){if(!/^[a-f0-9-]+$/.test(owner))fail('INVALID_REQUEST');ownerClause='lo.seller_id=?';ownerBinds.push(owner);}
  const where="(l.label LIKE ? ESCAPE '\\' OR l.key_prefix LIKE ? ESCAPE '\\' OR COALESCE(se.username,'') LIKE ? ESCAPE '\\' OR COALESCE(se.display_name,'') LIKE ? ESCAPE '\\') AND("+filters[status]+') AND('+platFilters[platform]+') AND('+ownerClause+')';
  const baseBinds=[pattern,pattern,pattern,pattern,...ownerBinds];
  const rows=await env.DB.prepare('SELECT l.id,l.key_prefix,l.label,l.status,l.duration_seconds,l.created_at,l.activated_at,l.expires_at,l.device_limit,lo.seller_id,se.username seller_username,se.display_name seller_name,(SELECT count(*) FROM devices d WHERE d.license_id=l.id)device_count,(SELECT 1 FROM license_key_vault kv WHERE kv.license_id=l.id)has_key FROM licenses l LEFT JOIN license_owners lo ON lo.license_id=l.id LEFT JOIN sellers se ON se.id=lo.seller_id WHERE '+where+' ORDER BY l.created_at DESC,l.id DESC LIMIT 50 OFFSET ?').bind(...baseBinds,(page-1)*50).all();const total=await env.DB.prepare('SELECT count(*) n FROM licenses l LEFT JOIN license_owners lo ON lo.license_id=l.id LEFT JOIN sellers se ON se.id=lo.seller_id WHERE '+where).bind(...baseBinds).first();const list=url.searchParams.get('full')==='1'?await attachFullKeys(env,rows.results):rows.results;return json({ok:true,licenses:list,page,total:total.n});
 }
 if(path==='/api/admin/licenses'&&request.method==='POST'){
  const b=await body(request);const duration=integer(b.days,1,3650)*86400,deviceLimit=integer(b.device_limit,1,10),label=String(b.label||'').slice(0,120);const key=b.custom_key?normalizeKey(b.custom_key):newLicenseKey();if(!/^[A-Z0-9-]{10,96}$/.test(key))fail('INVALID_REQUEST');
  const licenseId=id();try{await env.DB.prepare('INSERT INTO licenses(id,key_hash,key_prefix,label,duration_seconds,created_at,device_limit)VALUES(?,?,?,?,?,?,?)').bind(licenseId,await hmac(env.KEY_PEPPER,key),key.slice(0,12)+'…',label,duration,now(env),deviceLimit).run();}catch(error){if(String(error).includes('UNIQUE'))fail('KEY_EXISTS',409);throw error;}
  await storeKeyVault(env,licenseId,key);
  await audit(env,'license.create',licenseId,{days:b.days,device_limit:deviceLimit});return json({ok:true,id:licenseId,key,activation:'first_successful_login'},201);
 }
 if(path==='/api/admin/licenses/batch'&&request.method==='POST'){
  const b=await body(request);const count=integer(b.count,1,50),duration=integer(b.days,1,3650)*86400,deviceLimit=integer(b.device_limit,1,10),label=String(b.label||'').slice(0,100);
  const t=now(env);const created=[];const stmts=[];
  for(let i=0;i<count;i++){const key=newLicenseKey(),lid=id(),itemLabel=label?(count>1?`${label} #${i+1}`:label):'';created.push({id:lid,key,label:itemLabel});stmts.push(env.DB.prepare('INSERT INTO licenses(id,key_hash,key_prefix,label,duration_seconds,created_at,device_limit)VALUES(?,?,?,?,?,?,?)').bind(lid,await hmac(env.KEY_PEPPER,key),key.slice(0,12)+'…',itemLabel,duration,t,deviceLimit));}
  await env.DB.batch(stmts);for(const item of created)await storeKeyVault(env,item.id,item.key);await audit(env,'license.batch_create','bulk',{count,days:b.days,device_limit:deviceLimit});return json({ok:true,keys:created},201);
 }
 if(path==='/api/admin/licenses/bulk'&&request.method==='POST'){
  const b=await body(request,65536);const action=string(b.action,1,32);const scope=b.scope?string(b.scope,1,24):'selected';const t=now(env);
  let ids=[];
  if(scope==='selected'){
   if(!Array.isArray(b.ids)||b.ids.length<1||b.ids.length>500)fail('INVALID_REQUEST');
   for(const v of b.ids){const s=string(v,10,64);if(!/^[a-f0-9-]+$/.test(s))fail('INVALID_REQUEST');ids.push(s);}
  }else if(scope==='all'){
   ids=(await env.DB.prepare('SELECT id FROM licenses').all()).results.map(r=>r.id);
  }else if(scope==='expired'){
   ids=(await env.DB.prepare("SELECT id FROM licenses WHERE status='active' AND expires_at<=?").bind(t).all()).results.map(r=>r.id);
  }else if(scope==='blocked'){
   ids=(await env.DB.prepare("SELECT id FROM licenses WHERE status='blocked'").all()).results.map(r=>r.id);
  }else if(scope==='expired_or_blocked'){
   ids=(await env.DB.prepare("SELECT id FROM licenses WHERE status='blocked' OR (status='active' AND expires_at<=?)").bind(t).all()).results.map(r=>r.id);
  }else fail('INVALID_REQUEST');
  if(!ids.length)return json({ok:true,affected:0});
  const chunked=async fn=>{for(let i=0;i<ids.length;i+=50){const part=ids.slice(i,i+50);const ph=part.map(()=>'?').join(',');await fn(part,ph);}};
  if(action==='reset-devices'){
   await chunked((part,ph)=>env.DB.batch([
    env.DB.prepare(`DELETE FROM sessions WHERE license_id IN (${ph})`).bind(...part),
    env.DB.prepare(`DELETE FROM devices WHERE license_id IN (${ph})`).bind(...part),
    env.DB.prepare(`UPDATE licenses SET revision=revision+1 WHERE id IN (${ph})`).bind(...part)
   ]));
   await audit(env,'license.bulk_reset_devices',scope,{affected:ids.length});return json({ok:true,affected:ids.length});
  }
  if(action==='delete'){
   await ensureConfigTable(env);await ensureSellerTables(env);
   await chunked((part,ph)=>env.DB.batch([
    env.DB.prepare(`DELETE FROM sessions WHERE license_id IN (${ph})`).bind(...part),
    env.DB.prepare(`DELETE FROM devices WHERE license_id IN (${ph})`).bind(...part),
    env.DB.prepare(`DELETE FROM license_configs WHERE license_id IN (${ph})`).bind(...part),
    env.DB.prepare(`DELETE FROM license_owners WHERE license_id IN (${ph})`).bind(...part),
    env.DB.prepare(`DELETE FROM license_key_vault WHERE license_id IN (${ph})`).bind(...part),
    env.DB.prepare(`DELETE FROM licenses WHERE id IN (${ph})`).bind(...part)
   ]));
   await audit(env,'license.bulk_delete',scope,{affected:ids.length});return json({ok:true,affected:ids.length});
  }
  if(action==='adjust-days'){
   const days=integer(b.days,-3650,3650);if(days===0)fail('INVALID_REQUEST');const delta=days*86400;
   await chunked((part,ph)=>env.DB.prepare(
    delta>0
     ?`UPDATE licenses SET duration_seconds=MIN(315360000,duration_seconds+?),expires_at=CASE WHEN activated_at IS NULL THEN NULL ELSE MAX(expires_at,?)+? END WHERE id IN (${ph})`
     :`UPDATE licenses SET duration_seconds=MAX(86400,duration_seconds+?),expires_at=CASE WHEN activated_at IS NULL THEN NULL ELSE MAX(0,expires_at+?) END WHERE id IN (${ph})`
   ).bind(...(delta>0?[delta,t,delta,...part]:[delta,delta,...part])).run());
   await audit(env,'license.bulk_adjust_days',scope,{days,affected:ids.length});return json({ok:true,affected:ids.length});
  }
  if(action==='reset-all'){
   await chunked((part,ph)=>env.DB.batch([
    env.DB.prepare(`DELETE FROM sessions WHERE license_id IN (${ph})`).bind(...part),
    env.DB.prepare(`DELETE FROM devices WHERE license_id IN (${ph})`).bind(...part),
    env.DB.prepare(`UPDATE licenses SET status='active',activated_at=NULL,expires_at=NULL,revision=revision+1 WHERE id IN (${ph})`).bind(...part)
   ]));
   await audit(env,'license.bulk_reset_all',scope,{affected:ids.length});return json({ok:true,affected:ids.length});
  }
  if(action==='block'||action==='unblock'){
   const nextStatus=action==='block'?'blocked':'active';
   await chunked((part,ph)=>env.DB.batch([
    env.DB.prepare(`UPDATE licenses SET status=?,revision=revision+1 WHERE id IN (${ph})`).bind(nextStatus,...part),
    env.DB.prepare(`DELETE FROM sessions WHERE license_id IN (${ph})`).bind(...part)
   ]));
   await audit(env,'license.bulk_'+action,scope,{affected:ids.length});return json({ok:true,affected:ids.length});
  }
  fail('INVALID_REQUEST');
 }
 const match=path.match(/^\/api\/admin\/licenses\/([a-f0-9-]+)(?:\/(extend|block|unblock|reset-devices|reset|delete|devices|config|reveal))?$/);
 if(match){
  const license=await env.DB.prepare('SELECT * FROM licenses WHERE id=?').bind(match[1]).first();if(!license)fail('NOT_FOUND',404);const action=match[2];
  if(action==='reveal'&&request.method==='GET'){const fullKey=await revealKeyVault(env,license.id);if(!fullKey)fail('NOT_FOUND',404);return json({ok:true,key:fullKey});}
  if(action==='config'&&request.method==='GET'){await ensureConfigTable(env);const row=await env.DB.prepare('SELECT config_json,updated_at FROM license_configs WHERE license_id=?').bind(license.id).first();let config=null;if(row){try{config=JSON.parse(row.config_json);}catch{}}return json({ok:true,connected:!!row,config,updated_at:row?.updated_at||null});}
  if(action==='config'&&request.method==='DELETE'){await ensureConfigTable(env);await env.DB.prepare('DELETE FROM license_configs WHERE license_id=?').bind(license.id).run();await audit(env,'license.config_reset',license.id);return json({ok:true});}
  if(action==='devices'&&request.method==='GET'){const devices=await env.DB.prepare('SELECT * FROM devices WHERE license_id=? ORDER BY first_seen').bind(license.id).all();const sessions=await env.DB.prepare('SELECT s.device_id,MAX(s.last_seen)seen FROM sessions s JOIN releases r ON r.id=s.release_id AND r.enabled=1 WHERE s.license_id=? AND s.refresh_expires_at>? AND s.revision=? GROUP BY s.device_id').bind(license.id,now(env),license.revision).all();const recent=new Map(sessions.results.map(s=>[s.device_id,s.seen]));return json({ok:true,devices:devices.results.map(d=>({...publicDevice(d),active_recently:license.status==='active'&&license.expires_at>now(env)&&(recent.get(d.id)||0)>now(env)-240}))});}
  if((!action&&request.method==='DELETE')||(action==='delete'&&request.method==='POST')){
   await ensureConfigTable(env);await ensureSellerTables(env);
   await env.DB.batch([env.DB.prepare('DELETE FROM sessions WHERE license_id=?').bind(license.id),env.DB.prepare('DELETE FROM devices WHERE license_id=?').bind(license.id),env.DB.prepare('DELETE FROM license_configs WHERE license_id=?').bind(license.id),env.DB.prepare('DELETE FROM license_owners WHERE license_id=?').bind(license.id),env.DB.prepare('DELETE FROM license_key_vault WHERE license_id=?').bind(license.id),env.DB.prepare('DELETE FROM licenses WHERE id=?').bind(license.id)]);await audit(env,'license.delete',license.id);return json({ok:true});
  }
  if(request.method!=='POST')fail('NOT_FOUND',404);
  if(action==='extend'){
   const b=await body(request);const days=integer(b.days,-3650,3650);if(days===0)fail('INVALID_REQUEST');const delta=days*86400;
   if(days>0){if(license.duration_seconds+delta>315360000)fail('INVALID_REQUEST');await env.DB.prepare('UPDATE licenses SET duration_seconds=duration_seconds+?,expires_at=CASE WHEN activated_at IS NULL THEN NULL ELSE MAX(expires_at,?)+? END WHERE id=?').bind(delta,now(env),delta,license.id).run();}
   else{await env.DB.prepare('UPDATE licenses SET duration_seconds=MAX(86400,duration_seconds+?),expires_at=CASE WHEN activated_at IS NULL THEN NULL ELSE MAX(0,expires_at+?) END WHERE id=?').bind(delta,delta,license.id).run();}
   await audit(env,'license.extend',license.id,{days});return json({ok:true});
  }
  if(action==='block'||action==='unblock'){
   await env.DB.batch([env.DB.prepare('UPDATE licenses SET status=?,revision=revision+1 WHERE id=?').bind(action==='block'?'blocked':'active',license.id),env.DB.prepare('DELETE FROM sessions WHERE license_id=?').bind(license.id)]);await audit(env,'license.'+action,license.id);return json({ok:true});
  }
  if(action==='reset-devices'){
   await env.DB.batch([env.DB.prepare('DELETE FROM sessions WHERE license_id=?').bind(license.id),env.DB.prepare('DELETE FROM devices WHERE license_id=?').bind(license.id),env.DB.prepare('UPDATE licenses SET revision=revision+1 WHERE id=?').bind(license.id)]);await audit(env,'license.reset_devices',license.id);return json({ok:true});
  }
  if(action==='reset'){
   await env.DB.batch([env.DB.prepare('DELETE FROM sessions WHERE license_id=?').bind(license.id),env.DB.prepare('DELETE FROM devices WHERE license_id=?').bind(license.id),env.DB.prepare("UPDATE licenses SET status='active',activated_at=NULL,expires_at=NULL,revision=revision+1 WHERE id=?").bind(license.id)]);await audit(env,'license.reset',license.id);return json({ok:true});
  }
 }
 if(path==='/api/admin/releases'&&request.method==='GET'){const rows=await env.DB.prepare('SELECT * FROM releases ORDER BY created_at DESC').all();return json({ok:true,releases:rows.results.map(publicRelease)});}
 if(path==='/api/admin/releases'&&request.method==='POST'){
  const b=await body(request);const rid=string(b.id,1,80),version=string(b.version,1,40);if(!/^[A-Za-z0-9_.-]+$/.test(rid)||!/^[a-f0-9]{64}$/.test(b.payload_sha256))fail('INVALID_REQUEST');
  let wrapped;if(b.delivery==='ram_v1'){const meta=runtimeMeta(rid);if(!meta||meta.sha256!==b.payload_sha256)fail('INVALID_REQUEST');wrapped='ram_v1';}
  else{if(unb64(b.enc).length!==32||unb64(b.mac).length!==32)fail('INVALID_REQUEST');wrapped=await wrapKeys(env.RELEASE_MASTER_KEY,rid,{enc:b.enc,mac:b.mac});}
  try{await env.DB.prepare('INSERT INTO releases(id,version,payload_sha256,wrapped_keys,created_at)VALUES(?,?,?,?,?)').bind(rid,version,b.payload_sha256,wrapped,now(env)).run();}catch(error){if(String(error).includes('UNIQUE'))fail('RELEASE_EXISTS',409);throw error;}
  await audit(env,'release.create',rid,{version});return json({ok:true},201);
 }
 const releaseAction=path.match(/^\/api\/admin\/releases\/([A-Za-z0-9_.-]+)\/(enable|disable)$/);
 if(releaseAction&&request.method==='POST'){const result=await env.DB.prepare('UPDATE releases SET enabled=? WHERE id=?').bind(releaseAction[2]==='enable'?1:0,releaseAction[1]).run();if(result.meta.changes!==1)fail('NOT_FOUND',404);await audit(env,'release.'+releaseAction[2],releaseAction[1]);return json({ok:true});}
 if(path==='/api/admin/audit'&&request.method==='GET'){const rows=await env.DB.prepare('SELECT * FROM audit ORDER BY id DESC LIMIT 100').all();return json({ok:true,events:rows.results});}
 if(path==='/api/admin/settings'&&request.method==='GET'){
  const privateJwk=JSON.parse(env.SIGNING_PRIVATE_JWK);return json({ok:true,issuer:env.ISSUER||'nvhmod-license',audience:env.AUDIENCE||'NVHMOD',endpoint:new URL(request.url).origin,public_key:{kty:'RSA',n:privateJwk.n,e:privateJwk.e,kid:env.SIGNING_KID},activation:'first_successful_login',refresh_interval:Number(env.REFRESH_INTERVAL_SECONDS||120),offline_grace:Number(env.OFFLINE_GRACE_SECONDS||120)});
 }
 fail('NOT_FOUND',404);
}
const sellerHelpers={now,json,body,string,integer,normalizeKey,id,fail,audit,limit,ensureConfigTable};
async function fetchHandler(request,env){
 const url=new URL(request.url);const path=url.pathname;
 if(path==='/api/health')return json({ok:true,service:'nvhmod-license',version:1});
 if(path.startsWith('/api/')){secretReady(env);const aov=await aovRoutes(request,env,path,{json,body,string,fail,publicAuth});if(aov)return aov;const runtime=await runtimeDownload(request,env,path);if(runtime)return runtime;const auth=await publicAuth(request,env,path);if(auth)return auth;const seller=await sellerPortalRoutes(request,env,path,sellerHelpers);if(seller)return seller;const administration=await adminRoutes(request,env,path);if(administration)return administration;fail('NOT_FOUND',404);}
 return env.ASSETS.fetch(request);
}
export default {
 async fetch(request,env){
  let response;try{response=await fetchHandler(request,env);}catch(error){if(error instanceof ApiError)response=json({ok:false,code:error.code,message:messages[error.code]||'Không thể thực hiện yêu cầu.'},error.status);else response=json({ok:false,code:'INTERNAL_ERROR',message:'Máy chủ tạm thời không xử lý được yêu cầu.'},500);}
  const headers=new Headers(response.headers);headers.set('X-Content-Type-Options','nosniff');headers.set('Referrer-Policy','no-referrer');headers.set('X-Frame-Options','DENY');headers.set('Content-Security-Policy',"default-src 'self'; script-src 'self'; style-src 'self'; img-src 'self' data:; connect-src 'self'; frame-ancestors 'none'; base-uri 'none'; form-action 'self'");
  return new Response(response.body,{status:response.status,headers});
 },
 async scheduled(_event,env){const t=now(env);await env.DB.batch([env.DB.prepare('DELETE FROM challenges WHERE expires_at<?').bind(t-3600),env.DB.prepare('DELETE FROM rate_limits WHERE expires_at<?').bind(t),env.DB.prepare('DELETE FROM admin_sessions WHERE expires_at<?').bind(t),env.DB.prepare('DELETE FROM sessions WHERE refresh_expires_at<?').bind(t)]);try{await env.DB.prepare('DELETE FROM seller_sessions WHERE expires_at<?').bind(t).run();}catch{}}
};
