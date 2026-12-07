import {mkdir,writeFile,readFile,access}from 'node:fs/promises';
import {fileURLToPath}from 'node:url';
import {resolve,dirname}from 'node:path';
import {passwordHash,random}from '../src/crypto.mjs';
export async function generateSecrets(password=random(24)){
 const keys=await crypto.subtle.generateKey({name:'RSASSA-PKCS1-v1_5',modulusLength:2048,publicExponent:new Uint8Array([1,0,1]),hash:'SHA-256'},true,['sign','verify']);
 const privateJwk=await crypto.subtle.exportKey('jwk',keys.privateKey);const publicJwk=await crypto.subtle.exportKey('jwk',keys.publicKey);const salt=random(16);
 return {password,publicJwk,env:{ADMIN_PASSWORD_SALT:salt,ADMIN_PASSWORD_HASH:await passwordHash(password,salt),KEY_PEPPER:random(32),RELEASE_MASTER_KEY:random(32),SIGNING_PRIVATE_JWK:JSON.stringify(privateJwk),SIGNING_KID:'nvh-'+random(8),ISSUER:'nvhmod-license',AUDIENCE:'NVHMOD',TOKEN_TTL_SECONDS:'900',REFRESH_INTERVAL_SECONDS:'120',OFFLINE_GRACE_SECONDS:'120',COOKIE_SECURE:'false'}};
}
if(resolve(process.argv[1]||'')===fileURLToPath(import.meta.url)){
 const root=dirname(dirname(fileURLToPath(import.meta.url)));await mkdir(resolve(root,'.state'),{recursive:true});
 try{await access(resolve(root,'.state/secrets.json'));process.stdout.write('Local secrets already exist; no replacement made.\n');process.exit(0);}catch{}
 const result=await generateSecrets();await writeFile(resolve(root,'.state/secrets.json'),JSON.stringify(result.env,null,2)+'\n',{mode:0o600});
 await writeFile(resolve(root,'.state/public-key.json'),JSON.stringify({...result.publicJwk,kid:result.env.SIGNING_KID},null,2)+'\n');
 await writeFile(resolve(root,'LOCAL_ACCESS.txt'),'LOCAL DEVELOPMENT ONLY\nURL: http://127.0.0.1:8787\nMật khẩu quản trị: '+result.password+'\nKhông đưa file này vào bản phát hành.\n',{mode:0o600});
 await writeFile(resolve(root,'.dev.vars'),Object.entries(result.env).map(([k,v])=>k+"='"+v+"'").join('\n')+'\n',{mode:0o600});
 process.stdout.write('Local secrets created. Credentials are in LOCAL_ACCESS.txt; values were not logged.\n');
}
