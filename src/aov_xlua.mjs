// AOV transport/profile boundary. The shared licensing policy remains in worker.mjs.
import {unb64,sha} from './crypto.mjs';
export const AOV_ABI='aov-xlua-5013-v1';
export const AOV_PREFIX='/api/aov/v1/';
export const AOV_HEADER='X-Resource-Manifest-Context';
export const isAovRelease=id=>typeof id==='string'&&/^aov-5013-[A-Za-z0-9_.-]{1,64}$/.test(id);
export function aovClaims(release){return isAovRelease(release.id)?{game:'aov',client_abi:AOV_ABI}:{};}
function validateProfile(value,fail){
 if(value===undefined)return;
 if(!value||typeof value!=='object'||Array.isArray(value))fail('INVALID_REQUEST',400);
 if(!['installation_only','UnityEngine.SystemInfo.deviceUniqueIdentifier'].includes(value.id_source||'installation_only'))fail('AOV_PROTOCOL_MISMATCH',400);
 if(value.package_name&&value.package_name!=='com.garena.game.kgvn')fail('AOV_PROTOCOL_MISMATCH',400);
}
export async function aovRoutes(request,env,path,h){
 if(!path.startsWith(AOV_PREFIX))return null;
 const url=new URL(request.url);
 if(url.search)h.fail('INVALID_REQUEST',400);
 if(path===AOV_PREFIX+'config'&&request.method==='GET'){
  const key=JSON.parse(env.SIGNING_PRIVATE_JWK);
  return h.json({ok:true,game:'aov',client_abi:AOV_ABI,version:1,
   auth_prefix:AOV_PREFIX+'auth/',transport:{method:'GET',header:AOV_HEADER,encoding:'base64url-json'},
   measured_builds:['1.64.1.1810130'],issuer:env.ISSUER||'nvhmod-license',audience:env.AUDIENCE||'NVHMOD',
   public_key:{kty:'RSA',n:key.n,e:key.e,kid:env.SIGNING_KID}});
 }
 const match=path.match(/^\/api\/aov\/v1\/auth\/(install|challenge|login|refresh)$/);
 if(!match)h.fail('NOT_FOUND',404);
 if(!['GET','POST'].includes(request.method))h.fail('INVALID_REQUEST',405);
 let data;
 if(request.method==='GET'){
  const wire=request.headers.get(AOV_HEADER)||'';
  if(wire.length<2||wire.length>10924||!/^[A-Za-z0-9_-]+$/.test(wire))h.fail('AOV_HEADER_INVALID',400);
  try{
   const raw=unb64(wire);if(raw.length>8192)h.fail('INVALID_REQUEST',413);
   data=JSON.parse(new TextDecoder('utf-8',{fatal:true}).decode(raw));
  }catch(error){if(error?.code)throw error;h.fail('AOV_HEADER_INVALID',400);}
  if(!data||typeof data!=='object'||Array.isArray(data))h.fail('INVALID_REQUEST',400);
 }else data=await h.body(request);
 const operation=match[1];
 if(operation!=='install'&&(typeof data.device_id!=='string'||!/^AOV1_[A-Za-z0-9_-]{43}$/.test(data.device_id)))h.fail('AOV_PROTOCOL_MISMATCH',400);
 if(data.channel_id!==undefined)h.fail('AOV_PROTOCOL_MISMATCH',400);
 if(operation==='challenge'||operation==='login'){
  if(!isAovRelease(data.release_id))h.fail('AOV_RELEASE_REQUIRED',403);
  const release=await env.DB.prepare('SELECT id,wrapped_keys FROM releases WHERE id=? AND enabled=1').bind(data.release_id).first();
  if(!release||['ram_v1','channel_v1'].includes(release.wrapped_keys))h.fail('RELEASE_DISABLED',403);
 }
 if(operation==='refresh'){
  const token=h.string(data.refresh_token,32,128);
  const session=await env.DB.prepare('SELECT release_id,channel_id FROM sessions WHERE refresh_hash=?').bind(await sha(token)).first();
  if(!session||!isAovRelease(session.release_id)||session.channel_id)h.fail('SESSION_REVOKED',401);
 }
 validateProfile(data.device_info,h.fail);
 // Preserve the real IP for the existing rate limiter; cookies/admin headers
 // never enter the delegated public authentication request.
 const headers=new Headers({'Content-Type':'application/json'});
 for(const name of ['CF-Connecting-IP','User-Agent'])if(request.headers.has(name))headers.set(name,request.headers.get(name));
 const target=new URL('/api/auth/'+operation,url);
 const delegated=new Request(target,{method:'POST',headers,body:JSON.stringify(data)});
 const response=await h.publicAuth(delegated,env,target.pathname);
 if(operation==='install'&&response.status===200){
  const installed=await response.json();
  return h.json({...installed,device_id:'AOV1_'+installed.device_id,game:'aov',client_abi:AOV_ABI},200,{'X-NVH-Client-ABI':AOV_ABI});
 }
 const output=new Headers(response.headers);
 for(const name of ['Cache-Control','CDN-Cache-Control','Cloudflare-CDN-Cache-Control'])output.set(name,'no-store');
 output.set('Vary',AOV_HEADER);output.set('X-NVH-Client-ABI',AOV_ABI);
 return new Response(response.body,{status:response.status,headers:output});
}
