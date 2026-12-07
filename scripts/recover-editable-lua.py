"""Lift the full existing core to self-contained, directly compilable Lua 5.3.
Every opcode becomes Lua expressions/branches/calls, never a bytecode blob or VM data.
Register-style names are retained where original source names are unavailable.
"""
from pathlib import Path
import sys,struct,math,json,hashlib,argparse
sys.path.insert(0,str(Path(__file__).resolve().parent/'vendor'))
from lua53_codec import Reader,CUSTOM,STOCK,walk
root=Path(__file__).resolve().parents[1];parser=argparse.ArgumentParser();parser.add_argument('--input',type=Path,default=root/'client-base/core.custom.luac');parser.add_argument('--out',type=Path,default=root/'menu/editable/menu.lua');lift_options=parser.parse_args();c=Reader(lift_options.input.read_bytes()).chunk();nodes=[]
def visit(p,path):
 n=len(nodes);nodes.append({'p':p,'path':path,'kids':[]});nodes[n]['kids']=[visit(q,path+'/'+str(i))for i,q in enumerate(p['subs'])];return n
visit(c['proto'],'root');images={}
def quote(b):
 try:s=b.decode('utf8')
 except UnicodeDecodeError:return '"'+''.join('\\%03d'%x for x in b)+'"'
 return '"'+''.join('\\%03d'%ord(x)if ord(x)<32 or ord(x)==127 else '\\"'if x=='"'else '\\\\'if x=='\\'else x for x in s)+'"'
def val(tag,v):
 if tag==0:return'nil'
 if tag==1:return'true'if v else'false'
 if tag==19:
  number=struct.unpack('<q',v)[0];return '(-9223372036854775807 - 1)'if number==-(1<<63)else str(number)
 if tag==3:
  f=struct.unpack('<d',v)[0];assert math.isfinite(f);return f.hex()
 if v.startswith(b'\x89PNG\r\n\x1a\n'):
  key=hashlib.sha256(v).hexdigest()[:16];images[key]=v;return 'image('+quote(key.encode())+')'
 return quote(v)
pre='''-- NVHMOD V1: complete directly compilable Lua 5.3 source, recovered from the existing core.
-- Register-style local names reflect lost original symbols. All logic below is Lua,
-- not an encoded bytecode blob, opcode table, or a dependency on a .luac file.
-- Contract: this chunk returns function(environment) -> initialize().
local pack,unpack=table.pack,table.unpack
local readUp=function(u)if u.r then return u.r[u.i]end;return u.v end
local writeUp=function(u,v)if u.r then u.r[u.i]=v else u.v=v end end
local function closeUp(open,r,from)
 for i,u in pairs(open)do if i>=from then u.v=r[i];u.r=nil;open[i]=nil end end
end
local function capture(open,r,i)
 local u=open[i];if not u then u={r=r,i=i};open[i]=u end;return u
end
local function numericFor(r,a)
 local init,limit,step=r[a],tonumber(r[a+1]),r[a+2]
 if math.type(init)=='integer'and math.type(step)=='integer'and limit then
  local bound=math.tointeger(step<0 and math.ceil(limit)or math.floor(limit));local stop=false
  if not bound then
   if limit>0 then bound=math.maxinteger;stop=step<0 else bound=math.mininteger;stop=step>=0 end
  end
  r[a]=(stop and 0 or init)-step;r[a+1]=bound
 else
  limit=assert(limit,"'for' limit must be a number")
  step=assert(tonumber(step),"'for' step must be a number")
  init=assert(tonumber(init),"'for' initial value must be a number")
  r[a]=(init+0.0)-(step+0.0);r[a+1]=limit+0.0;r[a+2]=step+0.0
 end
end
local images={}
-- IMAGE_DATA
local function image(name)return images[name]end
local constants,functions={},{}
'''
lines=[pre];metadata=[]
for ident,node in enumerate(nodes):
 p=node['p'];consts=[]
 for i,(tag,v)in enumerate(p['constants']):consts.append('['+str(i)+']='+val(tag,v))
 lines.append('constants[%d]={%s}'%(ident,','.join(consts)))
for ident,node in enumerate(nodes):
 p=node['p'];start=len(lines)+1;lines+=['-- '+node['path'],f'functions[{ident}]=function(U)',f' return function(...)',f'  local C=constants[{ident}];local R={{}};local O={{}};local V=pack(...);local top={p["stack"]}']
 for i in range(p['params']):lines.append(f'  R[{i}]=V[{i+1}]')
 lines.append('  local varargs={n=math.max(0,V.n-%d)};for i=1,varargs.n do varargs[i]=V[i+%d]end'%(p['params'],p['params']))
 def rk(v):return 'C[%d]'%(v-256)if v>=256 else'R[%d]'%v
 n=len(p['code'])
 for pc,w in enumerate(p['code'],1):
  name=(CUSTOM if c['fmt']==1 else STOCK)[w&63];a=(w>>6)&255;b=(w>>23)&511;d=(w>>14)&511;bx=w>>14;sb=bx-131071;op=[]
  if name=='move':op=[f'R[{a}]=R[{b}]']
  elif name=='loadk':op=[f'R[{a}]=C[{bx}]']
  elif name=='loadkx':op=[f'R[{a}]=C[{p["code"][pc]>>6}]',f'goto PC{pc+2}']
  elif name=='loadbool':op=[f'R[{a}]='+('true'if b else'false')]+([f'goto PC{pc+2}']if d else[])
  elif name=='loadnil':op=[f'for i={a},{a+b} do R[i]=nil end']
  elif name=='getupval':op=[f'R[{a}]=readUp(U[{b+1}])']
  elif name=='setupval':op=[f'writeUp(U[{b+1}],R[{a}])']
  elif name=='gettabup':op=[f'R[{a}]=readUp(U[{b+1}])[{rk(d)}]']
  elif name=='settabup':op=[f'readUp(U[{a+1}])[{rk(b)}]={rk(d)}']
  elif name=='gettable':op=[f'R[{a}]=R[{b}][{rk(d)}]']
  elif name=='settable':op=[f'R[{a}][{rk(b)}]={rk(d)}']
  elif name=='newtable':op=[f'R[{a}]={{}}']
  elif name=='self':op=[f'R[{a+1}]=R[{b}]',f'R[{a}]=R[{b}][{rk(d)}]']
  elif name in {'add','sub','mul','mod','pow','div','idiv','band','bor','bxor','shl','shr'}:
   symbol={'add':'+','sub':'-','mul':'*','mod':'%','pow':'^','div':'/','idiv':'//','band':'&','bor':'|','bxor':'~','shl':'<<','shr':'>>'}[name];op=[f'R[{a}]={rk(b)} {symbol} {rk(d)}']
  elif name in {'unm','bnot','not','len'}:op=[f'R[{a}]='+{'unm':'-','bnot':'~','not':'not ','len':'#'}[name]+f'R[{b}]']
  elif name=='concat':op=[f'local v=R[{d}];for i={d-1},{b},-1 do v=R[i]..v end;R[{a}]=v']
  elif name=='jmp':op=([f'closeUp(O,R,{a-1})']if a else[])+[f'goto PC{pc+1+sb}']
  elif name in{'eq','lt','le'}:
   symbol={'eq':'==','lt':'<','le':'<='}[name];op=[f'if ({rk(b)} {symbol} {rk(d)})~='+('true'if a else'false')+f' then goto PC{pc+2} end']
  elif name=='test':op=[f'if (not not R[{a}])~='+('true'if d else'false')+f' then goto PC{pc+2} end']
  elif name=='testset':op=[f'if (not not R[{b}])=='+('true'if d else'false')+f' then R[{a}]=R[{b}]else goto PC{pc+2} end']
  elif name in{'call','tailcall'}:
   args=f'unpack(R,{a+1},'+(str(a+b-1)if b else'top-1')+')';call=f'R[{a}]({args})'
   if name=='tailcall':op=['closeUp(O,R,0)','return '+call]
   else:
    op=[f'local result=pack({call})']
    if d:op +=[f'for i=1,{d-1} do R[{a}+i-1]=result[i]end',f'top={p["stack"]}']
    else:op +=[f'for i=1,result.n do R[{a}+i-1]=result[i]end',f'top={a}+result.n']
  elif name=='return':op=['closeUp(O,R,0)',f'return unpack(R,{a},'+(str(a+b-2)if b else'top-1')+')']
  elif name=='forprep':op=[f'numericFor(R,{a})',f'goto PC{pc+1+sb}']
  elif name=='forloop':op=[f'local idx=R[{a}]+R[{a+2}];local step=R[{a+2}];local limit=R[{a+1}]',f'if(step>0 and idx<=limit)or(step<=0 and limit<=idx)then R[{a}]=idx;R[{a+3}]=idx;goto PC{pc+1+sb} end']
  elif name=='tforcall':op=[f'local result=pack(R[{a}](R[{a+1}],R[{a+2}]))',f'for i=1,{d} do R[{a+2}+i]=result[i]end',f'top={p["stack"]}']
  elif name=='tforloop':op=[f'if R[{a+1}]~=nil then R[{a}]=R[{a+1}];goto PC{pc+1+sb} end']
  elif name=='setlist':
   block=d or(p['code'][pc]>>6);op=[f'local count='+ (str(b)if b else f'top-{a}-1'),f'for i=1,count do R[{a}][{(block-1)*50}+i]=R[{a}+i]end']+([f'goto PC{pc+2}']if not d else[])
  elif name=='closure':
   child=p['subs'][bx];captures=[f'capture(O,R,{idx})'if stack else f'U[{idx+1}]'for stack,idx in child['ups']];op=[f'R[{a}]=functions[{node["kids"][bx]}]({{{",".join(captures)}}})']
  elif name=='vararg':op=[f'for i=1,'+(str(b-1)if b else'varargs.n')+f' do R[{a}+i-1]=varargs[i]end']+([f'top={a}+varargs.n']if b==0 else[])
  elif name=='extraarg':op=['-- Extra operand for preceding instruction.']
  else:raise ValueError(name)
  lines.append(f'  ::PC{pc}:: do '+(';'.join(op))+' end')
 lines +=[f'  ::PC{n+1}:: closeUp(O,R,0);return',' end','end',''];metadata.append({'path':node['path'],'factory':ident,'source_line':start,'instructions':n})
# Include the UI sources as normal named Lua, so visual changes do not require register edits.
paths={node['path']:i for i,node in enumerate(nodes)}
if 'root/0/0/1/21'in paths:
 ui_id=paths['root/0/0/1/21'];original_id=nodes[ui_id]['kids'][0]
 ui=(root/'menu/ui/cyber_ui.lua').read_text()
 import re
 ui=ui.replace('local function original(a,b)return _ENV end',f'local original=functions[{original_id}](U)')
 def image_ref(match):
  data=(root/'menu/assets'/match.group(1)).read_bytes();key=hashlib.sha256(data).hexdigest()[:16];images[key]=data;return'image('+quote(key.encode())+')'
 ui=re.sub(r'readAsset\(\"([^\"]+)\"\)',image_ref,ui)
 lines+=['-- ===== GIAO DIEN CYBER: sua mau, bo cuc, chu va hieu ung tai day =====',f'functions[{ui_id}]=function(U)','local _ENV=readUp(U[1])',ui,'end']
 launch=(root/'menu/ui/cyber_launcher.lua').read_text().replace('return function(hud,state,env,facade,skin)','local function makeLauncher(hud,state,env,facade,skin)',1)
 lines+=['-- ===== NUT MO MENU: source Lua co ten bien de sua =====',launch]
 update_id=paths['root/0/0/1/25/87'];layout_id=paths['root/0/0/1/25/88']
 lines += [f'functions[{update_id}]=function(U)',"local fn,lastHud,lastState,lastEnv,lastFacade;return function(...) local hud,env,state,facade=readUp(U[1]),readUp(U[2]),readUp(U[3]),readUp(U[4]);if not fn or hud~=lastHud or state~=lastState or env~=lastEnv or facade~=lastFacade then fn=makeLauncher(hud,state,env,facade,nil);lastHud,lastState,lastEnv,lastFacade=hud,state,env,facade end;return fn(...)end end",f'functions[{layout_id}]=function(U)',"local fn,lastHud,lastEnv,lastSkin;return function(...) local hud,env,skin=readUp(U[1]),readUp(U[2]),readUp(U[3]);if not fn or hud~=lastHud or env~=lastEnv or skin~=lastSkin then local update;update,fn=makeLauncher(hud,nil,env,nil,skin);lastHud,lastEnv,lastSkin=hud,env,skin end;return fn(...)end end"]
lines+=['return functions[0]({'+','.join('{v=_ENV}'for _ in range(c['nups']))+'})()',''];text='\n'.join(lines)
imagecode='\n'.join('images['+quote(k.encode())+']='+quote(v)for k,v in images.items());text=text.replace('-- IMAGE_DATA',imagecode)
path=lift_options.out;path.parent.mkdir(exist_ok=True,parents=True);path.write_text(text);(path.parent/'SOURCE_MAP.json').write_text(json.dumps(metadata,indent=2)+'\n');print(json.dumps({'source':str(path),'bytes':len(text.encode()),'prototypes':len(nodes),'images':len(images),'lines':len(text.splitlines())}))
