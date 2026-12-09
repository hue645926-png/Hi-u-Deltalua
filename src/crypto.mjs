const enc=new TextEncoder();
export const bytes=s=>typeof s==='string'?enc.encode(s):s;
export function b64u(v){const u=new Uint8Array(v);let s='';for(let i=0;i<u.length;i+=16384)s+=String.fromCharCode(...u.subarray(i,i+16384));return btoa(s).replace(/=/g,'').replace(/\+/g,'-').replace(/\//g,'_');}
export function unb64(s){if(typeof s!=='string'||!/^[A-Za-z0-9_-]*$/.test(s))throw Error('INVALID_BASE64');return Uint8Array.from(atob(s.replace(/-/g,'+').replace(/_/g,'/')),c=>c.charCodeAt(0));}
export const random=n=>b64u(crypto.getRandomValues(new Uint8Array(n)));
export const sha=async s=>Array.from(new Uint8Array(await crypto.subtle.digest('SHA-256',bytes(s))),b=>b.toString(16).padStart(2,'0')).join('');
export async function hmac(secret,text){const key=await crypto.subtle.importKey('raw',bytes(secret),{name:'HMAC',hash:'SHA-256'},false,['sign']);return b64u(await crypto.subtle.sign('HMAC',key,bytes(text)));}
export function equal(a,b){if(typeof a!=='string'||typeof b!=='string')return false;let d=a.length^b.length;for(let i=0;i<Math.max(a.length,b.length);i++)d|=(a.charCodeAt(i%Math.max(1,a.length))||0)^(b.charCodeAt(i%Math.max(1,b.length))||0);return d===0;}
export async function passwordHash(password,salt){const k=await crypto.subtle.importKey('raw',bytes(password),'PBKDF2',false,['deriveBits']);return b64u(await crypto.subtle.deriveBits({name:'PBKDF2',salt:unb64(salt),iterations:100000,hash:'SHA-256'},k,256));}
export async function wrapKeys(master,releaseId,value){const key=await crypto.subtle.importKey('raw',unb64(master),'AES-GCM',false,['encrypt']);const nonce=crypto.getRandomValues(new Uint8Array(12));const ciphertext=await crypto.subtle.encrypt({name:'AES-GCM',iv:nonce,additionalData:bytes(releaseId)},key,bytes(JSON.stringify(value)));return b64u(nonce)+'.'+b64u(ciphertext);}
export async function unwrapKeys(master,releaseId,value){const [iv,data]=value.split('.');const key=await crypto.subtle.importKey('raw',unb64(master),'AES-GCM',false,['decrypt']);return JSON.parse(new TextDecoder().decode(await crypto.subtle.decrypt({name:'AES-GCM',iv:unb64(iv),additionalData:bytes(releaseId)},key,unb64(data))));}
export async function signToken(env,claims){const head=b64u(bytes(JSON.stringify({alg:'RS256',typ:'JWT',kid:env.SIGNING_KID})));const body=b64u(bytes(JSON.stringify(claims)));const key=await crypto.subtle.importKey('jwk',JSON.parse(env.SIGNING_PRIVATE_JWK),{name:'RSASSA-PKCS1-v1_5',hash:'SHA-256'},false,['sign']);return head+'.'+body+'.'+b64u(await crypto.subtle.sign('RSASSA-PKCS1-v1_5',key,bytes(head+'.'+body)));}
export async function verifyToken(env,token){
 if(typeof token!=='string'||token.length>16384)throw Error('TOKEN_FORMAT');
 const parts=token.split('.');if(parts.length!==3||parts.some(p=>!p||!/^[A-Za-z0-9_-]+$/.test(p)))throw Error('TOKEN_FORMAT');
 const [h,p,s]=parts;const header=JSON.parse(new TextDecoder().decode(unb64(h)));
 if(header.alg!=='RS256'||header.typ!=='JWT'||header.kid!==env.SIGNING_KID)throw Error('TOKEN_HEADER');
 const privateJwk=JSON.parse(env.SIGNING_PRIVATE_JWK);
 const key=await crypto.subtle.importKey('jwk',{kty:'RSA',n:privateJwk.n,e:privateJwk.e},{name:'RSASSA-PKCS1-v1_5',hash:'SHA-256'},false,['verify']);
 if(!await crypto.subtle.verify('RSASSA-PKCS1-v1_5',key,unb64(s),bytes(h+'.'+p)))throw Error('TOKEN_SIGNATURE');
 return JSON.parse(new TextDecoder().decode(unb64(p)));
}
export function newLicenseKey(prefix='NVH'){const clean=String(prefix||'NVH').normalize('NFD').replace(/[\u0300-\u036f]/g,'').replace(/đ/gi,'D').toUpperCase().replace(/[^A-Z0-9]/g,'').slice(0,10)||'NVH';const alphabet='ABCDEFGHJKLMNPQRSTUVWXYZ23456789';const values=crypto.getRandomValues(new Uint8Array(30));let s='';for(const v of values)s+=alphabet[v%alphabet.length];return clean+'-'+s.match(/.{5}/g).join('-');}
