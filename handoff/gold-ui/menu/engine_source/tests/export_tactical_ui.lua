-- Fixture widget export; not a native device screenshot.
package.path='./?.lua;'..package.path
local json=dofile('../../lua/json.lua');local e=dofile('tests/game_fixture.lua')();e.enemies={}
local assets=dofile('tests/ui_assets.lua');local names={}
for name,bytes in pairs(assets)do names[#bytes]=name end
e.classes.LuaResourceConverter={ConvertTextureFromBin=function(a)return{asset=assert(names[#a.values])}end,IsEmptyTexture=function()return false end}
local app=require('nvhmod.app').new(e,assets);app:start();assert(e.waitReady(app,1800),app.lastError)
app.menu:setOpen(true);e.frames(3)
local function capture(page)
 app.menu:switchPage(page);e.frames(3)
 local out={width=1400,height=748,page=page,fixture=true,nodes={}}
 local function walk(w,x,y,width,height,root)
  if w.visibility==1 or w.visibility==2 then return end
  local slot=w.Slot or{};local p=slot.Position or{};local size=slot.Size or{}
  if not root then x=x+(p.X or 0);y=y+(p.Y or 0)end
  width=size.X or width;height=size.Y or height
  local n={kind=w.kind,x=x,y=y,w=width,h=height,angle=w.angle}
  if w.kind=='TextBlock'then n.text=w.text;n.font=w.Font.Size;n.color=w.textColor;n.justify=rawget(w,"SetJustification_args") and rawget(w,"SetJustification_args")[1]or 0
  elseif w.kind=='Image'then n.asset=w.Brush and w.Brush.ResourceObject and w.Brush.ResourceObject.asset
  elseif w.kind=='Border'then n.color=rawget(w,"SetBrushColor_args") and rawget(w,"SetBrushColor_args")[1]end
  if n.text or n.asset or n.color then out.nodes[#out.nodes+1]=n end
  local children={};for i,c in ipairs(w.children or{})do children[#children+1]={c=c,i=i,z=c.Slot and rawget(c.Slot,"SetZOrder_args") and rawget(c.Slot,"SetZOrder_args")[1]or 0}end
  table.sort(children,function(a,b)if a.z==b.z then return a.i<b.i end;return a.z<b.z end)
  for _,v in ipairs(children)do walk(v.c,x,y,width,height,false)end
 end
 walk(app.menu.frame,0,0,1400,748,true)
 local f=assert(io.open((arg[1]or'../../handoff/previews/ui-v20-12-')..page..'.json','w'));f:write(json.encode(out));f:close()
end
for _,page in ipairs({'home','esp','aim','items','fps','features','skins'})do capture(page)end
app:stop();print('Fixture geometry exported; phone rendering unverified.')
