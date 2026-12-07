// Compile the maintained lease adapter before deploying the server compiler.
import{readFile,writeFile}from'node:fs/promises';import{createHash}from'node:crypto';import{compileLua}from'#nvh-lua-compiler';
const source=await readFile('lua/adapter.lua','utf8');const result=await compileLua(source);const bytes=Buffer.from(result.bytes);
await writeFile('src/compiler/adapter-data.mjs',`// Generated from lua/adapter.lua; server-supplied lease adapter.\nexport const adapter64=${JSON.stringify(bytes.toString('base64url'))};\n`);
console.log(JSON.stringify({adapter_bytes:bytes.length,source_sha256:createHash('sha256').update(source).digest('hex')}));
