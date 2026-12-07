import{migrateLocal}from'./migrate-local.mjs';
import {createServer}from 'node:http';
import {readFile,mkdir}from 'node:fs/promises';
import {resolve,dirname}from 'node:path';
import {fileURLToPath}from 'node:url';
import worker from '../src/worker.mjs';
import {LocalD1}from './db.mjs';
const root=dirname(dirname(fileURLToPath(import.meta.url)));const stateDir=process.env.NVH_STATE_DIR||resolve(root,'.state');await mkdir(stateDir,{recursive:true});
const env=JSON.parse(await readFile(resolve(stateDir,'secrets.json'),'utf8'));
env.DB=new LocalD1(resolve(stateDir,'development.sqlite'));
await migrateLocal(env.DB);
env.ASSETS={fetch:async request=>{
 const path=new URL(request.url).pathname;const files={'/':'index.html','/app.js':'app.js','/style.css':'style.css','/logo.png':'logo.png'};const name=files[path];if(!name)return new Response('Not found',{status:404});
 try{return new Response(await readFile(resolve(root,'public',name)),{headers:{'Content-Type':name.endsWith('.html')?'text/html; charset=utf-8':name.endsWith('.css')?'text/css':name.endsWith('.js')?'text/javascript':'image/png'}});}catch{return new Response('Not found',{status:404});}
}};
const port=Number(process.env.PORT||8787);
createServer(async(req,res)=>{
 try{
  const chunks=[];let size=0;const maximum=req.url.split('?')[0]==='/api/admin/menu-versions'?16908288:16384;for await(const chunk of req){size+=chunk.length;if(size>maximum){res.writeHead(413);res.end();return;}chunks.push(chunk);}
  const headers=new Headers();for(const[key,value]of Object.entries(req.headers))if(value&&key.toLowerCase()!=='cf-connecting-ip')headers.set(key,Array.isArray(value)?value.join(','):value);
  headers.set('CF-Connecting-IP',req.socket.remoteAddress||'127.0.0.1');
  const request=new Request('http://'+(req.headers.host||'127.0.0.1:'+port)+req.url,{method:req.method,headers,body:['GET','HEAD'].includes(req.method)?undefined:Buffer.concat(chunks)});
  const response=await worker.fetch(request,env);res.writeHead(response.status,Object.fromEntries(response.headers));res.end(Buffer.from(await response.arrayBuffer()));
 }catch{res.writeHead(500);res.end('Development server error');}
}).listen(port,'0.0.0.0',()=>process.stdout.write('NVHMOD admin listening on port '+port+'\n'));
