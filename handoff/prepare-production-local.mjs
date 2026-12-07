// Local configuration only. Does not authenticate, call a server, generate or rotate secrets.
import {readFile,writeFile,mkdir} from 'node:fs/promises';
import {fileURLToPath} from 'node:url';
import {resolve} from 'node:path';
const root=fileURLToPath(new URL('../',import.meta.url));
const config=JSON.parse(await readFile(resolve(root,'handoff/production/wrangler.json'),'utf8'));
config.main=resolve(root,'src/worker.mjs');
config.assets.directory=resolve(root,'public');
for(const db of config.d1_databases)db.migrations_dir=resolve(root,'migrations');
config.alias={'#nvh-lua-compiler':resolve(root,'src/compiler/worker-engine.mjs')};
await mkdir(resolve(root,'.state/production'),{recursive:true});
await writeFile(resolve(root,'.state/production/wrangler.json'),JSON.stringify(config,null,2)+'\n');
const client=await readFile(resolve(root,'handoff/production/CLIENT_PUBLIC_CONFIG.json'));
for(const dir of ['.state/production','artifacts/channel-v15','artifacts/login-progress-v17']){
 await mkdir(resolve(root,dir),{recursive:true});
 await writeFile(resolve(root,dir,'PUBLIC_CONFIG.json'),client);
}
console.log('Prepared local Worker/D1 and public client configs. No remote changes; existing secrets untouched.');
