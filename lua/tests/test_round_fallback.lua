local base=arg[1];local UI=assert(loadfile(arg[2]or base..'/login_ui.lua','bt'))();local Input=dofile(base..'/input_router.lua')
local function label(w)if w.text then return w.text end;for _,child in ipairs(w.children or{})do local value=label(child);if value then return value end end end
for _,profile in ipairs({'texture','property','no_setter','no_texture'})do
 local e=dofile(base..'/tests/floating_ui_fixture.lua')();local original=e.import
 e.import=function(name)
  if profile=='no_texture'and name=='LuaResourceConverter'then return nil end
  local value=original(name)
  if name=='Border'and profile~='texture'then return function()
   local w=value();w.SetBrush=false
   if profile=='no_setter'then w.Background=nil;w.SynchronizeProperties=false end
   return w
  end end
  return value
 end
 local submitted=0;local key='NVH-ABCDE-FGHIJ-KLMNO-PQRST-UVWXY-Z2345';e.ULuaExtension={GetFromClipboard=function()return key end}
 local ui=UI.new(e,function()submitted=submitted+1 end,function()return''end,function()end,Input,{manual=true});ui.tick(.1)
 assert(ui.error()=='',profile..':'..ui.error());local info=ui.diagnostics();assert(info.rounded)
 if profile=='texture'or profile=='property'then
  assert(info.round_mode=='texture'and info.round_geometry==0,'real brush must be applied, not only created')
  local applied=0;for _,w in ipairs(e.widgets)do if w.kind=='Border'and w.appliedBrush and w.appliedBrush.ResourceObject then applied=applied+1 end end
  assert(applied>=8,'panel, field and all button faces receive the resource')
 else
  assert(info.round_mode=='geometry'and info.round_geometry>=8 and info.round_texture==0,'missing native API must use geometry, not a square fallback')
  local canvas;for _,w in ipairs(e.widgets)do if w.kind=='TitleOwner'and w.viewport then canvas=w.root.children[1];assert(w.root.SetBrushColor_args[1].A==0,'native host backing is transparent')end end
  local function covered(x,y)
   for _,w in ipairs(canvas.children)do if w.kind=='Border'then
    local tint=w.SetBrushColor_args[1];local p=w.Slot.Position;local s=w.Slot.Size
    if tint.A>0 and x>=p.X and x<p.X+s.X and y>=p.Y and y<p.Y+s.Y then return true end
   end end
   return false
  end
  assert(not covered(1,1)and not covered(958,1)and not covered(1,588)and not covered(958,588),'all four panel corners remain unpainted')
  assert(covered(480,10)and covered(480,300),'rounded panel still paints its edge and center')
 end
 local quick
 for _,w in ipairs(e.widgets)do if w.kind=='Button'then
  assert(w.SetBackgroundColor_args[1].A==0 and w.BackgroundColor.A==0,'native square button backing disabled')
  if label(w)=='DÁN VÀ ĐĂNG NHẬP'then quick=w end
 end end
 assert(quick);quick.OnClicked:emit();ui.tick(.1);assert(submitted==1,'fallback paint keeps click handling intact')
 ui.close()
end
print('Round compatibility PASS: native setter, reflected Background fallback, missing brush setter, missing texture API, empty corner pixels and active controls')
