import{compileLua}from'#nvh-lua-compiler';import{sha,b64u,unb64,bytes}from'./crypto.mjs';import{adapter64}from'./compiler/adapter-data.mjs';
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
// Dedicated Durable Object gives compilation its own bounded CPU budget. No source is executed.
export class MenuCompiler{
 constructor(ctx,env){this.env=env;}
 async fetch(request){
  try{
   const path=new URL(request.url).pathname;const download=path.match(/^\/source\/([A-Za-z0-9_.-]+)$/);if(download&&request.method==='GET'){const row=await this.env.DB.prepare('SELECT * FROM menu_versions WHERE id=?').bind(download[1]).first();const data=row&&await getArtifact(this.env,row.id,'source');if(!data)return new Response('Not found',{status:404});return new Response(data,{headers:{'Content-Type':'text/plain; charset=utf-8','Cache-Control':'private, no-store','Content-Disposition':'attachment; filename="'+row.filename.replace(/[^A-Za-z0-9_.-]/g,'_')+'"'}});}
   const reader=request.body.getReader();let size=0;const parts=[];while(true){const r=await reader.read();if(r.done)break;size+=r.value.length;if(size>2*MAX_SOURCE+131072){await reader.cancel();return Response.json({ok:false,code:'SOURCE_SIZE',message:'File Lua vượt giới hạn 8 MB.'},{status:413});}parts.push(r.value);}
   const all=new Uint8Array(size);let at=0;for(const p of parts){all.set(p,at);at+=p.length;}const input=JSON.parse(new TextDecoder('utf-8',{fatal:true}).decode(all));
   return Response.json({ok:true,version:await compileAndStore(this.env,input)},{status:201,headers:{'Cache-Control':'no-store'}});
  }catch(error){return Response.json({ok:false,code:'INVALID_UPLOAD',message:'Không nhận được file Lua hợp lệ.'},{status:400});}
 }
}

export function artifactWire(data){const parts=[];for(let i=0;i<data.length;i+=49152)parts.push(b64u(data.subarray(i,i+49152)));return 'NVHR1\n'+parts.join('');}

export async function storedWire(env,id){const rows=await env.DB.prepare("SELECT part,data FROM menu_artifacts WHERE version_id=? AND kind='bundle' ORDER BY part").bind(id).all();if(!rows.results.length)throw Error('ARTIFACT_MISSING');return 'NVHR1\n'+rows.results.map((r,i)=>{if(r.part!==i)throw Error('ARTIFACT_INCOMPLETE');return r.data;}).join('');}
