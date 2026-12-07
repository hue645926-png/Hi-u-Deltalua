// Optional local preflight using exactly the same compiler as the server.
import{readFile,writeFile,mkdir}from'node:fs/promises';import{resolve,dirname}from'node:path';import{compileLua}from'#nvh-lua-compiler';import{bundle}from'../src/menu_versions.mjs';import{sha}from'../src/crypto.mjs';
const [file,target]=process.argv.slice(2);if(!file||!target)throw Error('Usage: node scripts/compile-menu-local.mjs MENU.lua OUT.bundle');
const result=await compileLua(await readFile(file,'utf8'));const data=bundle(result.bytes);await mkdir(dirname(resolve(target)),{recursive:true});await writeFile(target,data);console.log(JSON.stringify({bytes:data.length,sha256:await sha(data),compiler:'Lua 5.3.6 / DFM v1',executed_source:false}));
