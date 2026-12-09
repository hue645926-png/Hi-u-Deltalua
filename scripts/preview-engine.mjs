// Render the readable engine's live fixture widget tree; this is not a phone capture.
import{mkdtemp,readFile,writeFile,rm,mkdir}from'node:fs/promises';import{spawnSync}from'node:child_process';import{join,resolve}from'node:path';import{tmpdir}from'node:os';import{chromium}from'playwright';
const dir=await mkdtemp(join(tmpdir(),'nvh-engine-preview-'));const out=resolve(process.argv[2]||'artifacts/engine-v16-5-preview.png');
const requestedPage=process.argv[3]||'home';if(!['home','esp','aim','items','fps','features','skins'].includes(requestedPage))throw Error('Unknown page');
const assetNames=['logo','cyber_shell','cyber_core','cyber_overview','cyber_stat','cyber_card','cyber_actions_panel','cyber_nav','cyber_selection'];
try{
const script=`package.path='./?.lua;'..package.path
local J=require('nvhmod.json');local e=dofile('tests/game_fixture.lua')();local assets={}
for _,name in ipairs(${JSON.stringify(assetNames).replaceAll('[','{').replaceAll(']','}')})do local f=assert(io.open('assets/'..name..'.png','rb'));assets[name]=f:read('*a');f:close()end
e.classes.LuaResourceConverter={ConvertTextureFromBin=function(array)local t={};for _,b in ipairs(array.values)do t[#t+1]=string.char(b)end;local data=table.concat(t);for name,bytes in pairs(assets)do if data==bytes then return{name=name}end end;error('unknown PNG')end,IsEmptyTexture=function()return false end}
e.classes.WidgetLayoutLibrary.GetViewportSize=function()return e.FVector2D(2312,1080)end
e.classes.WidgetLayoutLibrary.GetViewportScale=function()return .75 end
e.classes.WidgetLayoutLibrary.GetViewportWidgetGeometry=function()return{LocalToAbsolute=function(_,p)return e.FVector2D(p.X*.75,p.Y*.75)end}end
local app=require('nvhmod.app').new(e,assets)
app.root.GetCachedGeometry=function()return{GetLocalSize=function()return e.FVector2D(3082.6667480469,1011.9047851562)end,AbsoluteToLocal=function(_,p)return e.FVector2D(p.X/.75,p.Y/.75)end}end
app:start();e.frames(400);assert(app.runtime.ready and not app.lastError,app.lastError)
if ${JSON.stringify(requestedPage)}~='home'then app.menu.page=${JSON.stringify(requestedPage)};app.menu.pendingRebuild=true;e.frames(220)end
app.renderer:beginFrame();app.renderer:endFrame()
local function arg(w,name)local a=rawget(w,name..'_args');return type(a)=='table'and a[1]or nil end
local function tree(w,parentWidth,parentHeight)
 if w.visibility==1 or w.visibility==2 then return end
 local slot=w.Slot or{};local p=slot.Position or{X=0,Y=0};local size=slot.Size
 local width=type(size)=='table'and size.X or arg(w,'SetWidthOverride')or parentWidth
 local height=type(size)=='table'and size.Y or arg(w,'SetHeightOverride')or parentHeight
 local node={kind=w.kind,x=p.X,y=p.Y,w=width,h=height,text=w.text,font=w.Font and w.Font.Size,fill=arg(w,'SetBrushColor'),tint=w.textColor or arg(w,'SetColorAndOpacity'),clip=arg(w,'SetClipping')==1,justify=arg(w,'SetJustification')or 0,scale=w.RenderScale,pivot=arg(w,'SetRenderTransformPivot'),angle=w.angle,asset=w.Brush and w.Brush.ResourceObject and w.Brush.ResourceObject.name,sliced=w.Brush and w.Brush.DrawAs==1,children={}}
 local children={};for _,c in ipairs(w.children or{})do children[#children+1]=c end
 table.sort(children,function(a,b)return(arg(a.Slot or{},'SetZOrder')or 0)<(arg(b.Slot or{},'SetZOrder')or 0)end)
 for _,c in ipairs(children)do local child=tree(c,width,height);if child then node.children[#node.children+1]=child end end
 return node
end
io.write(J.encode(tree(app.root,2312/.75,1080/.75)))`;
await writeFile(join(dir,'capture.lua'),script);const run=spawnSync(process.env.LUA||'lua5.3',[join(dir,'capture.lua')],{cwd:resolve('menu/engine_source'),encoding:'utf8'});if(run.status!==0)throw Error(run.stderr);const model=JSON.parse(run.stdout);
const assets={};for(const name of assetNames)assets[name]='data:image/png;base64,'+(await readFile('menu/engine_source/assets/'+name+'.png')).toString('base64');
const escape=s=>String(s).replaceAll('&','&amp;').replaceAll('<','&lt;').replaceAll('>','&gt;');const gamma=v=>Math.round((v<=.0031308?12.92*v:1.055*v**(1/2.4)-.055)*255);const color=c=>c?`rgba(${gamma(c.R)},${gamma(c.G)},${gamma(c.B)},${c.A??1})`:'#eee';
let clipSerial=0;
function draw(n){const sx=n.scale?.X??1,sy=n.scale?.Y??1,px=(n.pivot?.X||0)*n.w,py=(n.pivot?.Y||0)*n.h;let body='';
 if(n.kind==='Border'&&n.fill)body+=`<rect width="${n.w}" height="${n.h}" fill="${color(n.fill)}"/>`;
 if(n.kind==='Image'&&n.asset){
  if(n.sliced){
   const sourceX=[0,12,200,212],sourceY=[0,12,66,78],destX=[0,12,n.w-12,n.w],destY=[0,12,n.h-12,n.h];
   for(let y=0;y<3;y++)for(let x=0;x<3;x++)body+=`<svg x="${destX[x]}" y="${destY[y]}" width="${destX[x+1]-destX[x]}" height="${destY[y+1]-destY[y]}" viewBox="${sourceX[x]} ${sourceY[y]} ${sourceX[x+1]-sourceX[x]} ${sourceY[y+1]-sourceY[y]}" preserveAspectRatio="none"><image width="212" height="78" href="${assets[n.asset]}"/></svg>`;
  }else body+=`<image width="${n.w}" height="${n.h}" href="${assets[n.asset]}" preserveAspectRatio="none"/>`;
 }
 if(n.kind==='TextBlock'&&n.text){const anchor=n.justify===1?'middle':(n.justify===2?'end':'start');const tx=n.justify===1?n.w/2:(n.justify===2?n.w:0);const lines=n.text.split('\n');body+=lines.map((line,i)=>`<text x="${tx}" y="${n.font*.92+i*n.font*1.15}" font-size="${n.font}" font-family="Arial,DejaVu Sans,sans-serif" font-weight="500" text-anchor="${anchor}" fill="${color(n.tint)}">${escape(line)}</text>`).join('');}
 body+=(Array.isArray(n.children)?n.children:[]).map(draw).join('');
 if(n.clip){const id='clip'+(++clipSerial);body=`<defs><clipPath id="${id}"><rect width="${n.w}" height="${n.h}"/></clipPath></defs><g clip-path="url(#${id})">${body}</g>`;}
 return`<g transform="translate(${n.x},${n.y}) translate(${px},${py}) rotate(${n.angle||0}) scale(${sx},${sy}) translate(${-px},${-py})">${body}</g>`;
}
const svg=`<svg xmlns="http://www.w3.org/2000/svg" width="1280" height="598" viewBox="0 0 2312 1080"><rect width="2312" height="1080" fill="#15171c"/><g transform="scale(.75)">${draw(model)}</g><text x="28" y="1052" fill="#aaa" font-family="sans-serif" font-size="22">MÔ PHỎNG UI V16.5 • KÍCH THƯỚC 2312×1080 / DPI 0.75 • CHƯA PHẢI ẢNH TEST ĐIỆN THOẠI</text></svg>`;
await mkdir(resolve(out,'..'),{recursive:true});await writeFile(out.replace(/\.png$/,'.svg'),svg);
const browser=await chromium.launch({headless:true,executablePath:'/usr/bin/chromium',args:['--no-sandbox']});try{const page=await browser.newPage({viewport:{width:1280,height:598},deviceScaleFactor:1});await page.setContent('<style>body{margin:0}</style>'+svg);await page.screenshot({path:out});}finally{await browser.close();}
console.log(JSON.stringify({preview:out,method:'native fixture widget tree; not a phone screenshot'}));
}finally{await rm(dir,{recursive:true,force:true});}
