import{readFile}from'node:fs/promises';import{compileWithModule}from'./engine.mjs';
let cached;export async function compileLua(source){cached??=readFile(new URL('./lua53.wasm',import.meta.url)).then(bytes=>new WebAssembly.Module(bytes));return compileWithModule(await cached,source);}
