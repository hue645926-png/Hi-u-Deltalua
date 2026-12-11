// Isolated in-memory Worker for AOV client/server integration; no production state.
import http from 'node:http';
import worker from '../src/worker.mjs';
import {LocalD1}from'./db.mjs';
import {migrateLocal}from'./migrate-local.mjs';
import {generateSecrets}from'./setup-local.mjs';
const secrets=await generateSecrets('local-aov-'+crypto.randomUUID());
const env={...secrets.env,DB:new LocalD1(':memory:'),ASSETS:{fetch:()=>new Response('missing',{status:404})}};
await migrateLocal(env.DB);
const server=http.createServer(async(req,res)=>{
 try{
  const chunks=[];for await(const chunk of req)chunks.push(chunk);
  const init={method:req.method,headers:req.headers};if(chunks.length)init.body=Buffer.concat(chunks);
  const out=await worker.fetch(new Request('http://127.0.0.1:'+server.address().port+req.url,init),env);
  res.writeHead(out.status,Object.fromEntries(out.headers));res.end(Buffer.from(await out.arrayBuffer()));
 }catch{res.writeHead(500);res.end('{}');}
});
server.listen(0,'127.0.0.1',()=>{
 // Parent test consumes this pipe. These are fresh fixture-only credentials.
 process.stdout.write(JSON.stringify({endpoint:'http://127.0.0.1:'+server.address().port,password:secrets.password})+'\n');
});
process.on('SIGTERM',()=>{server.close();env.DB.close();process.exit(0);});
