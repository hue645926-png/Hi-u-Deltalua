import {mkdtemp,writeFile,readFile,mkdir,rm} from 'node:fs/promises';import{spawnSync}from'node:child_process';import{tmpdir}from'node:os';import{join,resolve}from'node:path';import{chromium}from'playwright';
const dir=await mkdtemp(join(tmpdir(),'nvh-login-preview-'));const out=resolve(process.argv[2]||'artifacts/login-compact-preview.png');
try{
 const script=`local base=arg[1];local J=dofile(base..'/json.lua');local e=dofile(base..'/tests/floating_ui_fixture.lua')();if arg[2]=='geometry'then local imp=e.import;e.import=function(name)if name=='LuaResourceConverter'then return nil end;return imp(name)end end;local UI=dofile(base..'/login_ui.lua');local Input=dofile(base..'/input_router.lua');local ui=UI.new(e,function()end,function()return''end,function()end,Input,{manual=true});ui.tick(.1)
 if arg[3]=='progress'then ui.status({phase='opening',busy=true,load_percent=68,menu_version='NVHMOD V1 · Phiên bản từ server'});ui.tick(.1)end
 local canvas;for _,w in ipairs(e.widgets)do if w.kind=='TitleOwner'and w.viewport then canvas=w.root.children[1]end end
 local nodes={};local function text(w)if w.text then return w end;for _,c in ipairs(w.children or{})do local found=text(c);if found then return found end end end
 for _,w in ipairs(canvas.children)do
  local p=w.Slot.Position;local size=w.Slot.Size
  if w.kind=='Border'then local tint=w.SetBrushColor_args and w.SetBrushColor_args[1];nodes[#nodes+1]={kind='box',x=p.X,y=p.Y,w=size.X,h=size.Y,color=tint,round=w.appliedBrush~=nil,z=w.Slot.SetZOrder_args[1]}
  elseif w.kind=='Button'and #w.children>0 then local face=w.children[1];local t=text(w)
   if face.kind=='CanvasPanel'then
    for _,v in ipairs(face.children)do local vp=v.Slot.Position;local vs=v.Slot.Size
     if v.kind=='Border'then nodes[#nodes+1]={kind='box',x=p.X+vp.X,y=p.Y+vp.Y,w=vs.X,h=vs.Y,color=v.SetBrushColor_args[1],round=false,z=10}
     elseif v.kind=='TextBlock'then nodes[#nodes+1]={kind='text',x=p.X+vp.X,y=p.Y+vp.Y,w=vs.X,h=vs.Y,color=v.SetColorAndOpacity_args[1],text=v.text,font=v.Font.Size,center=true,z=20}end
    end
   else nodes[#nodes+1]={kind='button',x=p.X,y=p.Y,w=size.X,h=size.Y,color=face.SetBrushColor_args[1],text=t.text,font=t.Font.Size,round=face.appliedBrush~=nil,z=w.Slot.SetZOrder_args[1]}end
  elseif w.kind=='TextBlock'then nodes[#nodes+1]={kind='text',x=p.X,y=p.Y,w=size.X,h=size.Y,text=w.text,font=w.Font.Size,color=w.SetColorAndOpacity_args[1],z=w.Slot.SetZOrder_args[1]}end
 end
 io.write(J.encode({nodes=nodes,diagnostics=ui.diagnostics()}))`;
 await writeFile(join(dir,'capture.lua'),script);const r=spawnSync(process.env.LUA||'lua5.3',[join(dir,'capture.lua'),resolve('lua'),process.argv.includes('--geometry')?'geometry':'texture',process.argv.includes('--progress')?'progress':'login'],{encoding:'utf8'});if(r.status!==0)throw Error(r.stderr);const model=JSON.parse(r.stdout);
 const color=c=>c?`rgba(${Math.round(c.R*255)},${Math.round(c.G*255)},${Math.round(c.B*255)},${c.A})`:'#faf7fa';const escape=s=>s.replaceAll('&','&amp;').replaceAll('<','&lt;').replaceAll('>','&gt;');
 const markup=model.nodes.map(n=>`<div style="position:absolute;left:${n.x}px;top:${n.y}px;width:${n.w}px;height:${n.h}px;z-index:${n.z};box-sizing:border-box;${n.kind!=='text'?`background:${color(n.color)};border-radius:${n.round?24:0}px;`:''}${n.kind==='button'?`display:flex;align-items:center;justify-content:center;`:''}font-size:${n.font||18}px;color:${n.kind==='button'?'#faf7fa':color(n.color)};line-height:1.2;font-weight:${n.kind==='button'?600:500};${n.center?'text-align:center;':''}">${escape(n.text||'')}</div>`).join('');
 const html=`<!doctype html><meta charset="utf-8"><style>body{margin:0;background:#11121a;font-family:Arial,'DejaVu Sans',sans-serif;}#panel{position:absolute;left:32px;top:32px;width:960px;height:590px;}</style><div id="panel">${markup}</div>`;
 await writeFile(join(dir,'preview.html'),html);await mkdir(resolve(out,'..'),{recursive:true});const browser=await chromium.launch({headless:true,executablePath:'/usr/bin/chromium',args:['--no-sandbox']});try{const page=await browser.newPage({viewport:{width:1024,height:654},deviceScaleFactor:1});await page.setContent(html);await page.screenshot({path:out});}finally{await browser.close();}
 console.log(JSON.stringify({preview:out,diagnostics:model.diagnostics,method:'rendered from native fixture widget tree; not a phone screenshot'}));
}finally{await rm(dir,{recursive:true,force:true});}
