// Lua 5.3 stock dump -> game's custom opcode order and 32-bit size_t; strips debug.
const stock='move loadk loadkx loadbool loadnil getupval gettabup gettable settabup setupval settable newtable self add sub mul mod pow div idiv band bor bxor shl shr unm bnot not len concat jmp eq lt le test testset call tailcall return forloop forprep tforcall tforloop setlist closure vararg extraarg'.split(' ');
const custom='move self add sub mul mod pow div idiv band bor bxor shl shr unm bnot not len concat jmp eq lt le test testset call tailcall return forloop forprep tforcall tforloop setlist closure vararg loadk loadkx loadbool loadnil getupval gettabup gettable settabup setupval settable newtable extraarg'.split(' ');
export function convertStock(data){
 let pos=0,index=0,prototypes=0,instructions=0;const view=new DataView(data.buffer,data.byteOffset,data.byteLength);
 const take=n=>{if(n<0||pos+n>data.length)throw Error('LUA_DUMP_TRUNCATED');const s=data.subarray(pos,pos+n);pos+=n;return s;};
 const u8=()=>take(1)[0],u32=()=>{const n=view.getUint32(pos,true);take(4);return n;};
 const count=()=>{const n=u32();if(n>4000000)throw Error('LUA_DUMP_LIMIT');return n;};
 if([...take(5)].join(',')!=='27,76,117,97,83'||u8()!==0)throw Error('LUA53_DUMP_REQUIRED');
 const signature=take(6),sizes=take(5);if(sizes[0]!==4||![4,8].includes(sizes[1])||sizes[2]!==4||sizes[3]!==8||sizes[4]!==8)throw Error('LUA53_DUMP_ABI');const sizeT=sizes[1],numeric=take(16),nups=u8();
 const str=()=>{let n=u8();if(n===255){if(sizeT===4)n=u32();else{n=Number(view.getBigUint64(pos,true));take(8);}}return n?take(n-1):null;};
 function proto(depth=0){if(depth>100)throw Error('LUA_DUMP_DEPTH');str();u32();u32();const params=u8(),vararg=u8(),stack=u8(),code=[];prototypes++;
  for(let i=0,n=count();i<n;i++){const word=u32(),op=word&63;if(!stock[op])throw Error('LUA_DUMP_OPCODE');code.push(((word&0xffffffc0)|custom.indexOf(stock[op]))>>>0);}instructions+=code.length;
  const constants=[];for(let i=0,n=count();i<n;i++){const tag=u8();let value;if(tag===0)value=new Uint8Array();else if(tag===1)value=take(1);else if(tag===3||tag===19)value=take(8);else if(tag===4||tag===20)value=str();else throw Error('LUA_DUMP_CONSTANT');constants.push({tag,value});}
  const ups=[];for(let i=0,n=count();i<n;i++)ups.push(take(2));const subs=[];for(let i=0,n=count();i<n;i++)subs.push(proto(depth+1));for(let i=0,n=count();i<n;i++)u32();for(let i=0,n=count();i<n;i++){str();u32();u32();}for(let i=0,n=count();i<n;i++)str();return{params,vararg,stack,code,constants,ups,subs};
 }
 const root=proto();if(pos!==data.length)throw Error('LUA_DUMP_TRAILING');const chunks=[];
 const raw=v=>chunks.push(v);const byte=n=>raw(Uint8Array.of(n));const word=n=>{const b=new Uint8Array(4);new DataView(b.buffer).setUint32(0,n,true);raw(b);};
 const string=s=>{if(s===null){byte(0);return;}const n=s.length+1;if(n<255)byte(n);else{byte(255);word(n);}raw(s);};
 function emit(p){string(null);word(0);word(0);byte(p.params);byte(p.vararg);byte(p.stack);word((0x80000000|index++)>>>0);word(p.code.length);for(const n of p.code)word(n);word(p.constants.length);for(const c of p.constants){byte(c.tag);if(c.tag===4||c.tag===20)string(c.value);else raw(c.value);}word(p.ups.length);p.ups.forEach(raw);word(p.subs.length);p.subs.forEach(emit);word(0);word(0);word(0);}
 raw(Uint8Array.of(27,76,117,97,83,1));raw(signature);raw(Uint8Array.of(4,4,4,8,8));raw(numeric);byte(nups);emit(root);
 const length=chunks.reduce((n,c)=>n+c.length,0),result=new Uint8Array(length);let at=0;for(const c of chunks){result.set(c,at);at+=c.length;}return{bytes:result,prototypes,instructions};
}
