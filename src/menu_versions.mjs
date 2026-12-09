import{compileLua}from'#nvh-lua-compiler';import{sha,b64u,unb64,bytes}from'./crypto.mjs';import{adapter64}from'./compiler/adapter-data.mjs';import{entranceBase64,entranceBaseSha256}from'./compiler/entrance-base-data.mjs';
export const ABI='dfm-lua53-v1',MAX_SOURCE=8*1024*1024,MAX_BUNDLE=4*1024*1024;
const now=env=>env.__clock?env.__clock():Math.floor(Date.now()/1000);
export async function putArtifact(env,id,kind,data){
 const statements=[];for(let p=0,index=0;p<data.length;p+=49152,index++)statements.push(env.DB.prepare('INSERT INTO menu_artifacts(version_id,kind,part,data)VALUES(?,?,?,?)').bind(id,kind,index,b64u(data.subarray(p,p+49152))));
 for(let i=0;i<statements.length;i+=24)await env.DB.batch(statements.slice(i,i+24));
}
export async function getArtifact(env,id,kind){
 const rows=await env.DB.prepare('SELECT part,data FROM menu_artifacts WHERE version_id=? AND kind=? ORDER BY part').bind(id,kind).all();if(!rows.results.length)return null;
 const chunks=rows.results.map((r,i)=>{if(r.part!==i)throw Error('ARTIFACT_INCOMPLETE');return unb64(r.data);});const out=new Uint8Array(chunks.reduce((n,s)=>n+s.length,0));let at=0;for(const c of chunks){out.set(c,at);at+=c.length;}return out;
}
export function bundle(core){const adapter=unb64(adapter64),head=bytes('NVHB1'+adapter.length.toString(16).padStart(8,'0')+core.length.toString(16).padStart(8,'0'));const result=new Uint8Array(head.length+adapter.length+core.length);result.set(head);result.set(adapter,head.length);result.set(core,head.length+adapter.length);return result;}
export function publicVersion(v){return{id:v.id,version:v.version,notes:v.notes,filename:v.filename,status:v.status,error:v.error,source_sha256:v.source_sha256,source_bytes:v.source_bytes,core_bytes:v.core_bytes,bundle_bytes:v.bundle_bytes,created_at:v.created_at,compiler:v.compiler,source_available:true};}
export async function compileAndStore(env,input){
 if(!input||typeof input.version!=='string'||!input.version.trim()||input.version.length>80||typeof input.source!=='string')throw Error('INVALID_UPLOAD');
 const source=bytes(input.source);if(!source.length||source.length>MAX_SOURCE||input.source.includes('\0'))throw Error('SOURCE_SIZE');
 const id='menu-'+crypto.randomUUID(),version=input.version.trim(),notes=String(input.notes||'').slice(0,1000),filename=String(input.filename||'menu.lua').replace(/[\r\n/\\]/g,'_').slice(0,120),time=now(env);
 await env.DB.prepare('INSERT INTO menu_versions(id,version,notes,filename,status,source_sha256,source_bytes,created_at)VALUES(?,?,?,?,?,?,?,?)').bind(id,version,notes,filename,'compiling',await sha(source),source.length,time).run();
 try{
  await putArtifact(env,id,'source',source);
  const result=await compileLua(input.source),payload=bundle(result.bytes);if(payload.length>MAX_BUNDLE)throw Error('Bytecode vượt giới hạn 4 MB.');
  await putArtifact(env,id,'bundle',payload);const coreHash=await sha(result.bytes),payloadHash=await sha(payload);
  await env.DB.batch([
   env.DB.prepare('INSERT INTO releases(id,version,payload_sha256,wrapped_keys,created_at)VALUES(?,?,?,?,?)').bind(id,version,payloadHash,'channel_v1',time),
   env.DB.prepare("UPDATE menu_versions SET status='ready',core_sha256=?,core_bytes=?,bundle_sha256=?,bundle_bytes=? WHERE id=?").bind(coreHash,result.bytes.length,payloadHash,payload.length,id),
   env.DB.prepare('INSERT INTO audit(at,action,target_id,detail)VALUES(?,?,?,?)').bind(time,'menu.compile',id,JSON.stringify({version,source_bytes:source.length,core_bytes:result.bytes.length}))
  ]);
 }catch(error){await env.DB.prepare("UPDATE menu_versions SET status='failed',error=? WHERE id=?").bind(String(error.message||error).slice(0,4096),id).run();}
 return publicVersion(await env.DB.prepare('SELECT * FROM menu_versions WHERE id=?').bind(id).first());
}
export async function versionMeta(env,id){const row=await env.DB.prepare("SELECT id,bundle_sha256,bundle_bytes FROM menu_versions WHERE id=? AND status='ready'").bind(id).first();return row?{id:row.id,sha256:row.bundle_sha256,bytes:row.bundle_bytes}:null;}
function luaEscapeBytes(data){
 const chunks=[];
 for(let i=0;i<data.length;i+=4096){
  let s='';const end=Math.min(data.length,i+4096);
  for(let j=i;j<end;j++){const b=data[j];s+='\\'+(b<10?'00':b<100?'0':'')+b;}
  chunks.push(s);
 }
 return '"'+chunks.join('')+'"';
}
function chacha20(data,key,nonce){
 const st=new Uint32Array(16);
 st[0]=0x61707865;st[1]=0x3320646e;st[2]=0x79622d32;st[3]=0x6b206574;
 for(let i=0;i<8;i++)st[4+i]=key[i];
 st[12]=1;st[13]=nonce[0];st[14]=nonce[1];st[15]=nonce[2];
 const rot=(v,k)=>((v<<k)|(v>>>(32-k)))>>>0;
 const qr=(x,a,b,c,d)=>{
  x[a]=(x[a]+x[b])>>>0;x[d]=rot(x[d]^x[a],16);
  x[c]=(x[c]+x[d])>>>0;x[b]=rot(x[b]^x[c],12);
  x[a]=(x[a]+x[b])>>>0;x[d]=rot(x[d]^x[a],8);
  x[c]=(x[c]+x[d])>>>0;x[b]=rot(x[b]^x[c],7);
 };
 const out=new Uint8Array(data.length);
 const x=new Uint32Array(16);
 for(let off=0;off<data.length;off+=64){
  x.set(st);
  for(let r=0;r<10;r++){
   qr(x,0,4,8,12);qr(x,1,5,9,13);qr(x,2,6,10,14);qr(x,3,7,11,15);
   qr(x,0,5,10,15);qr(x,1,6,11,12);qr(x,2,7,8,13);qr(x,3,4,9,14);
  }
  for(let i=0;i<16;i++)x[i]=(x[i]+st[i])>>>0;
  const lim=Math.min(64,data.length-off);
  for(let j=0;j<lim;j++)out[off+j]=data[off+j]^((x[j>>>2]>>>((j&3)*8))&255);
  st[12]=(st[12]+1)>>>0;
 }
 return out;
}
function adler32(data){
 let s1=1,s2=0;
 for(let i=0;i<data.length;i++){s1=(s1+data[i])%65521;s2=(s2+s1)%65521;}
 return(((s2<<16)|s1)>>>0);
}
function staticPackLua(plain){
 const key=new Uint32Array(8),mask=new Uint32Array(8),nonce=new Uint32Array(3);
 crypto.getRandomValues(key);crypto.getRandomValues(mask);crypto.getRandomValues(nonce);
 const right=Array.from(mask,(m,i)=>(m^key[i])>>>0);
 const cipher=chacha20(plain,key,nonce);
 return `local a={${Array.from(mask).join(',')}}
local b={${right.join(',')}}
local n={${Array.from(nonce).join(',')}}
local data=${luaEscapeBytes(cipher)}
local expected=${adler32(plain)}
local function rotate(v,k)return((v<<k)|(v>>(32-k)))&0xffffffff end
local function quarter(x,i,j,k,l)
 x[i]=(x[i]+x[j])&0xffffffff;x[l]=rotate(x[l]~x[i],16)
 x[k]=(x[k]+x[l])&0xffffffff;x[j]=rotate(x[j]~x[k],12)
 x[i]=(x[i]+x[j])&0xffffffff;x[l]=rotate(x[l]~x[i],8)
 x[k]=(x[k]+x[l])&0xffffffff;x[j]=rotate(x[j]~x[k],7)
end
local state={0x61707865,0x3320646e,0x79622d32,0x6b206574}
for i=1,8 do state[i+4]=a[i]~b[i]end
state[13]=1;state[14]=n[1];state[15]=n[2];state[16]=n[3]
a=nil;b=nil;n=nil
local parts={};local sum1,sum2=1,0
for offset=1,#data,64 do
 local x={};for i=1,16 do x[i]=state[i]end
 for _=1,10 do
  quarter(x,1,5,9,13);quarter(x,2,6,10,14);quarter(x,3,7,11,15);quarter(x,4,8,12,16)
  quarter(x,1,6,11,16);quarter(x,2,7,12,13);quarter(x,3,8,9,14);quarter(x,4,5,10,15)
 end
 for i=1,16 do x[i]=(x[i]+state[i])&0xffffffff end
 local part={}
 for j=0,math.min(63,#data-offset)do
  local v=data:byte(offset+j)~((x[j//4+1]>>((j%4)*8))&255)
  part[j+1]=string.char(v);sum1=(sum1+v)%65521;sum2=(sum2+sum1)%65521
 end
 parts[#parts+1]=table.concat(part);state[13]=(state[13]+1)&0xffffffff
end
assert(((sum2<<16)|sum1)==expected,'P1')
local plain=table.concat(parts);data=nil;parts=nil;state=nil
local legacy=rawget(_G,'loadstring');local fn
if legacy then fn=legacy(plain,'@')else fn=load(plain,'@','b',_ENV)end
plain=nil;assert(type(fn)=='function','P2')
return fn(...)
`;
}
export async function compileBrandedEntrance(brandName){
 const clean=String(brandName||'NVHMOD').trim().slice(0,80)||'NVHMOD';
 const baseBytes=unb64(entranceBase64);
 const innerSource=`local e=setmetatable({NVHMOD_LOGIN_BRAND=${luaEscapeBytes(bytes(clean))}},{__index=_ENV,__newindex=_ENV})\nreturn assert(load(${luaEscapeBytes(baseBytes)},'@','b',e))(...)\n`;
 const innerCompiled=await compileLua(innerSource);
 const packed=await compileLua(staticPackLua(innerCompiled.bytes));
 return{bytes:packed.bytes,sha256:await sha(packed.bytes),base_sha256:entranceBaseSha256,brand:clean};
}
export {entranceBaseSha256};
// Dedicated Durable Object gives compilation its own bounded CPU budget. No source is executed.
export class MenuCompiler{
 constructor(ctx,env){this.env=env;}
 async fetch(request){
  try{
   const path=new URL(request.url).pathname;const download=path.match(/^\/source\/([A-Za-z0-9_.-]+)$/);if(download&&request.method==='GET'){const row=await this.env.DB.prepare('SELECT * FROM menu_versions WHERE id=?').bind(download[1]).first();const data=row&&await getArtifact(this.env,row.id,'source');if(!data)return new Response('Not found',{status:404});return new Response(data,{headers:{'Content-Type':'text/plain; charset=utf-8','Cache-Control':'private, no-store','Content-Disposition':'attachment; filename="'+row.filename.replace(/[^A-Za-z0-9_.-]/g,'_')+'"'}});}
   if(path==='/compile-entrance'&&request.method==='POST'){
    const input=await request.json();
    const built=await compileBrandedEntrance(input.brand);
    return Response.json({ok:true,brand:built.brand,sha256:built.sha256,base_sha256:built.base_sha256,byte_length:built.bytes.length,data_b64:b64u(built.bytes)},{status:200,headers:{'Cache-Control':'no-store'}});
   }
   const reader=request.body.getReader();let size=0;const parts=[];while(true){const r=await reader.read();if(r.done)break;size+=r.value.length;if(size>2*MAX_SOURCE+131072){await reader.cancel();return Response.json({ok:false,code:'SOURCE_SIZE',message:'File Lua vượt giới hạn 8 MB.'},{status:413});}parts.push(r.value);}
   const all=new Uint8Array(size);let at=0;for(const p of parts){all.set(p,at);at+=p.length;}const input=JSON.parse(new TextDecoder('utf-8',{fatal:true}).decode(all));
   return Response.json({ok:true,version:await compileAndStore(this.env,input)},{status:201,headers:{'Cache-Control':'no-store'}});
  }catch(error){return Response.json({ok:false,code:'INVALID_UPLOAD',message:'Không nhận được file Lua hợp lệ.'},{status:400});}
 }
}

export function artifactWire(data){const parts=[];for(let i=0;i<data.length;i+=49152)parts.push(b64u(data.subarray(i,i+49152)));return 'NVHR1\n'+parts.join('');}

export async function storedWire(env,id){const rows=await env.DB.prepare("SELECT part,data FROM menu_artifacts WHERE version_id=? AND kind='bundle' ORDER BY part").bind(id).all();if(!rows.results.length)throw Error('ARTIFACT_MISSING');return 'NVHR1\n'+rows.results.map((r,i)=>{if(r.part!==i)throw Error('ARTIFACT_INCOMPLETE');return r.data;}).join('');}
