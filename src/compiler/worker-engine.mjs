import wasm from'./lua53.wasm';import{compileWithModule}from'./engine.mjs';
export async function compileLua(source){return compileWithModule(wasm,source);}
