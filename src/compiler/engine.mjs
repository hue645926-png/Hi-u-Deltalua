import{convertStock}from'./codec.mjs';
const encoder=new TextEncoder(),decoder=new TextDecoder();
export function compileWithModule(module,source){
 if(typeof source!=='string'||!source.trim()||encoder.encode(source).length>8*1024*1024)throw Error('LUA_SOURCE_SIZE');
 if(source.charCodeAt(0)===0xfeff)source=source.slice(1);
 let instance;const exports=()=>instance.exports;const zero=(p,n=0)=>{new DataView(exports().memory.buffer).setUint32(p,n,true);return 0;};
 const wasi={args_get:()=>0,args_sizes_get:(a,b)=>{zero(a);return zero(b);},clock_time_get:(_id,_precision,ptr)=>{new DataView(exports().memory.buffer).setBigUint64(ptr,BigInt(Date.now())*1000000n,true);return 0;},fd_close:()=>8,fd_prestat_get:()=>8,fd_prestat_dir_name:()=>8,fd_read:()=>8,fd_seek:()=>70,fd_write:(_fd,_iovs,_n,ptr)=>zero(ptr),proc_exit:()=>{throw Error('LUA_COMPILER_EXIT');}};
 instance=new WebAssembly.Instance(module,{wasi_snapshot_preview1:wasi});const e=instance.exports,input=encoder.encode(source),ptr=e.malloc(input.length+1);if(!ptr)throw Error('LUA_MEMORY_LIMIT');new Uint8Array(e.memory.buffer,ptr,input.length).set(input);
 const message=()=>{const start=e.nvh_error(),all=new Uint8Array(e.memory.buffer),end=all.indexOf(0,start);return decoder.decode(all.subarray(start,Math.min(start+4095,end<0?start+4095:end)))||'LUA_COMPILE_FAILED';};
 let status;try{status=e.nvh_compile(ptr,input.length);}catch{throw Error(message());}finally{try{e.free(ptr);}catch{}}
 if(status!==0)throw Error(message());const output=new Uint8Array(e.memory.buffer,e.nvh_output(),e.nvh_output_size()).slice();return convertStock(output);
}
