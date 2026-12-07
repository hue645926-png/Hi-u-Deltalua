-- Regression: never emit OnClicked to prove the game input routes drive actions.
local base=arg[1];local UI=assert(loadfile(arg[2]or base..'/login_ui.lua','bt'))();local Input=assert(loadfile(arg[3]or base..'/input_router.lua','bt'))()
local n=0;local function check(v,message)n=n+1;assert(v,message)end
local function caption(w)
 if w.text then return w.text end
 for _,child in ipairs(w.children or {})do local value=caption(child);if value then return value end end
end
local function scenario(withEvents,dpi,geometry)
 local e=dofile(base..'/tests/floating_ui_fixture.lua')();local t={};local handlers={down=e.event(),move=e.event(),up=e.event()};local ignored=e.make('GameHUD');local old=e.import
 local clip='';local logins,selected,reads=0,nil,0;local ui;local width,height=1280,600;local ox,oy=137,61
 local controller={GetInputTouchState=function(_,finger,px,py,pressed)
  assert(px==0 and py==0 and pressed==false,'native out-parameter convention');local fingerState=t[finger];return fingerState and fingerState.x or 0,fingerState and fingerState.y or 0,fingerState~=nil
 end}
 local viewport={GetLocalSize=function()return {X=width/dpi,Y=height/dpi}end,
  LocalToAbsolute=function(_,p)return {X=ox+p.X*dpi,Y=oy+p.Y*dpi}end,
  AbsoluteToLocal=function(_,p)return {X=(p.X-ox)/dpi,Y=(p.Y-oy)/dpi}end}
 e.ULuaExtension={GetFromClipboard=function()reads=reads+1;return clip end}
 e.import=function(name)
  if name=='Vector2D'then return e.FVector2D elseif name=='LinearColor'then return e.FLinearColor end
  if name=='GameplayStatics'then return {GetPlayerController=function()return controller end}end
  if name=='DFMGameHudDelegates'then return {Get=function()
   if withEvents then return{OnHandleMouseButtonDownEvent=handlers.down,OnHandleMouseMoveEvent=handlers.move,OnHandleMouseButtonUpEvent=handlers.up}end;return{}
  end}end
  if name=='WidgetLayoutLibrary'then return{GetViewportSize=function()return{X=width,Y=height}end,GetViewportScale=function()return dpi end,GetViewportWidgetGeometry=function()return viewport end}end
  return old(name)
 end
 ui=UI.new(e,function(key)logins=logins+1;selected=key;ui.status({phase='connecting',message='Đang xác thực',busy=true})end,function()return''end,function()end,Input)
 local owner,root,field
 local function wire()
  ui.tick(.1)
  for _,w in ipairs(e.widgets)do if w.kind=='TitleOwner'and w.viewport then owner=w;root=w.root.children[1]end;if w.kind=='TextBlock'and w.Slot and w.Slot.Position and w.Slot.Position.X==48 and w.Slot.Position.Y==193then field=w end end
  root.GetCachedGeometry=function()
   return {GetLocalSize=function()return{X=geometry and 960 or 0,Y=geometry and 590 or 0}end,
    AbsoluteToLocal=function(_,p)local scale=owner.RenderScale.X*dpi;local left=width/2-960*scale/2;local top=height/2-590*scale/2;return{X=(p.X-ox-left)/scale,Y=(p.Y-oy-top)/scale}end}
  end
  e.frames(1)
 end
 local function button(label)
  for i=#e.widgets,1,-1 do local w=e.widgets[i];if w.kind=='Button'and next(w.OnClicked.handlers)and caption(w)==label then return w end end
 end
 local function point(x,y,absolute)
  local scale=owner.RenderScale.X*dpi
  return {X=width/2+(x-960/2)*scale+(absolute and ox or 0),Y=height/2+(y-590/2)*scale+(absolute and oy or 0)}
 end
 local function event(kind,x,y,id)
  local p=point(x,y,true);local pointer={GetScreenSpacePosition=function()return p end,GetPointerIndex=function()return id or 0 end}
  handlers[kind]:emit({unrelated=true},pointer)
 end
 local function tap(x,y)
  event('down',x,y);event('up',x,y);e.frames(6);ui.tick(.1)
 end
 local function pollTap(x,y)
  local p=point(x,y,false);t[0]={x=p.X,y=p.Y};e.frames(1);t[0]=nil;e.frames(1);e.frames(6);ui.tick(.1)
 end
 wire();check(owner.viewport,'login visible');check(ignored.removed~=true,'game HUD retained')
 local original=button('BẬT | GHI NHỚ KEY')
 if withEvents then
  tap(200,225);check(ui.diagnostics().keyboard_open,'coordinate tap opens internal keypad without OnClicked')
  check(rawget(field,'SetKeyboardFocus_args')==nil and rawget(field,'SetUserFocus_args')==nil,'key entry never requests native keyboard focus')
  button('XONG').OnClicked:emit();ui.tick(.1)
  tap(500,431);check(caption(original):match('^TẮT'),'delegate tap toggles remember')
  local actions=ui.diagnostics().input.actions;tap(-30,431);check(ui.diagnostics().input.actions==actions,'outside tap is ignored')
  event('down',200,357);event('move',-50,357);event('up',-50,357);e.frames(6);check(ui.diagnostics().input.actions==actions,'drag off a button is cancelled')
 end
 -- Polling must work even if delegates exist but receive no touch events.
 clip='NVH-ABCDE-FGHIJ-KLMNO-PQRST-UVWXY-Z2345'
 pollTap(200,357);check(field.text==clip,'touch-state polling pastes key without Slate or delegate delivery')
 check(logins==0,'paste does not submit')
 check(ui.diagnostics().input.scheduler=='LuaTickController.LateUpdate','polling runs every native frame, not only the 100ms timer')
 if withEvents then tap(800,357)else pollTap(800,357)end
 check(logins==1 and selected==clip,'physical tap pastes and logs in')
 -- A native Slate click emitted for the same tap cannot log in twice.
 button('DÁN VÀ ĐĂNG NHẬP').OnClicked:emit();check(logins==1,'native and forwarded click are deduplicated')
 local before=reads
 if withEvents then tap(200,357)else pollTap(200,357)end
 check(reads==before and logins==1,'busy state rejects touches before clipboard access')
 ui.status({phase='login',message='Nhập key',busy=false});e.frames(6)
 -- The in-menu keyboard works even when Android IME / native clipboard is blocked.
 local tapControl=withEvents and tap or pollTap
 tapControl(870,215)
 check(button('DÁN KEY').visibility==1 and button('Q').visibility==0,'ABC replaces normal controls with its own keypad')
 tapControl(794,507) -- Clear all.
 if withEvents then
  event('down',74,342);event('up',74,342);event('down',74,342);event('up',74,342)
 else
  local pos=point(74,342,false)
  for i=1,2 do t[0]={x=pos.X,y=pos.Y};e.frames(1);t[0]=nil;e.frames(1)end
 end
 ui.tick(.1);check(field.text=='11','two fast taps of the same keypad key are preserved')
 button('1').OnClicked:emit();check(field.text=='11','cross-route duplicate does not append another digit')
 e.frames(6);tapControl(794,507)
 local rows={'1234567890','QWERTYUIOP','ASDFGHJKL-','ZXCVBNM'}
 local manual='QWJZX-73MCY-TUYCZ'
 for index=1,#manual do
  local char=manual:sub(index,index);local found=false
  for row,letters in ipairs(rows)do
   local col=letters:find(char,1,true)
   if col then tapControl(32+(col-1)*90+42,318+(row-1)*55+24);found=true;break end
  end
  assert(found,'keypad character missing')
 end
 check(field.text==manual,'key can be typed entirely through game touch coordinates')
 tapControl(884,507)
 check(button('DÁN KEY').visibility==0 and button('Q').visibility==1,'XONG restores normal controls')
 tapControl(500,504)
 check(logins==2 and selected==manual,'typed key submits through game touch without OnClicked or system keyboard')
 ui.status({phase='login',message='Nhập key',busy=false});e.frames(6)
 -- Hold one finger over Remember and press another target with a second finger.
 local p=point(500,431,false);local q=point(800,357,false)
 local beforeLogins=logins;t[0]={x=p.X,y=p.Y};e.frames(1);t[1]={x=q.X,y=q.Y};e.frames(1);t[1]=nil;e.frames(1);t[0]=nil;e.frames(1);e.frames(6);ui.tick(.1)
 check(logins==beforeLogins,'secondary finger cannot activate a second control')
 local oldOwner=owner;e.world={};wire();check(oldOwner.removed,'scene transition removes previous viewport')
 if withEvents then check(handlers.down.serial>=2 and #e.widgets>0,'game input reattaches after scene transition')end
 ui.status({phase='active',message='OK'});ui.tick(.1)
 check(next(e.owners)==nil,'native input tick is removed on success')
 check(next(handlers.down.handlers)==nil and next(handlers.up.handlers)==nil and next(handlers.move.handlers)==nil,'game input handlers are removed on success')
 check(e.added==e.removed,'no event bindings leak')
end
scenario(true,.4,true)
scenario(false,1.25,true)
scenario(true,.4,false)
print('Game touch routing PASS: '..n..' assertions; delegate coordinates, silent delegates, touch polling, DPI, focus, multi-touch and cleanup')
