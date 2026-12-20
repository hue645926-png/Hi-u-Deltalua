-- The game's floating menu receives pointers through DFMGameHudDelegates.
-- Slate OnClicked alone is not sufficient in this client. Poll touch state too:
-- some builds expose the delegates without forwarding touch events to them.
local I={}
function I.new(host,options)
 local opt=options or {};local targets,bindings,touches={},{},{}
 local capture,controller,instance,tickOwner,tickController;local elapsed,retry=0,0
 local stopped=false;local stats={events=0,downs=0,actions=0,poll_frames=0,focus=0,drags=0};local mode='waiting';local errorCode='';local blockedSlateUntil=-1
 local function getField(o,k)return o and o[k]end
 local function read(o,k)local ok,v=pcall(getField,o,k);if ok then return v end end
 local function call(o,k,...)local fn=read(o,k);if type(fn)~='function'then return false end;return pcall(fn,o,...)end
 local function resolve(name)
  local v=read(host,name)or read(read(host,'UE'),name)
  if v then return v end
  local fn=read(host,'import');if type(fn)=='function'then local ok,r=pcall(fn,name);if ok then return r end end
 end
 local function static(o,k,...)local fn=read(o,k);if type(fn)~='function'then return false end;return pcall(fn,...)end
 local function vec(x,y)local ctor=resolve('Vector2D')or read(host,'FVector2D');return ctor(x,y)end
 local function finite(v)return type(v)=='number'and v==v and math.abs(v)<1e9 end
 local function xy(p)local x,y=read(p,'X'),read(p,'Y');if finite(x)and finite(y)then return x,y end end
 local function active()return not stopped and opt.active()end
 local function clock()
  local ok,v=static(resolve('KismetSystemLibrary'),'GetPlatformTime_Seconds')
  if ok and finite(v)then return v end;return elapsed
 end
 local function localPoint(point,space)
  if space~='viewport_pixels'then
   local root=opt.root();local ok,geometry=call(root,'GetCachedGeometry')
   if ok and geometry then
    local a,localPos=call(geometry,'AbsoluteToLocal',point);local b,size=call(geometry,'GetLocalSize')
    local x,y=xy(localPos);local w,h=xy(size)
    if a and b and x and w and w>0 and h>0 then return x,y end
   end
  end
  if opt.fallbackPoint then return opt.fallbackPoint(point,space)end
 end
 local function contains(target,x,y)
  local r=target.rect;return x>=r.x and x<=r.x+r.w and y>=r.y and y<=r.y+r.h,x,y
 end
 local function inside(target,point,space)
  local x,y=localPoint(point,space);return x and contains(target,x,y) or false
 end
 local function invoke(target,source)
  if not active()or(target.enabled and not target.enabled())then return false end
  local now=clock()
  if source=='slate'and(now<blockedSlateUntil or(capture and capture.dragging))then return false end
  if target.fired and now-target.fired<.22 and source~=target.source then return false end
  target.fired=now;target.source=source;stats.actions=stats.actions+1;stats.last_target=target.name;stats.last_source=source
  local ok=pcall(target.action);if not ok then errorCode='INPUT_ACTION_FAILED'end;return ok
 end
 local function down(id,point,space,source)
  if not active()or capture then return false end
  local px,py=localPoint(point,space);if not px then return false end
  local gesture
  if opt.beginGesture then local ok,value=pcall(opt.beginGesture,px,py,id);if ok then gesture=value end end
  local selected
  for n=#targets,1,-1 do
   local target=targets[n]
   if not target.enabled or target.enabled()then
    local hit=contains(target,px,py)
    if hit then selected=target;break end
   end
  end
  if selected or gesture then
   capture={id=id,target=selected,gesture=gesture,point=point,space=space,x=px,y=py,source=source};stats.downs=stats.downs+1
   if gesture and gesture.immediate then capture.dragging=true;blockedSlateUntil=clock()+.3;if gesture.update then pcall(gesture.update,px,py)end end
   return true
  end
  return false
 end
 local function move(id,point,space)
  if not capture or capture.id~=id then return end
  capture.point=point;capture.space=space
  local x,y=localPoint(point,space);if not x then return end
  if capture.gesture and(capture.dragging or math.abs(x-capture.x)>6 or math.abs(y-capture.y)>6)then
   if not capture.dragging then stats.drags=stats.drags+1 end
   capture.dragging=true;capture.cancelled=true;blockedSlateUntil=clock()+.3
   if capture.gesture.update then pcall(capture.gesture.update,x,y)end
  elseif capture.target then
   local hit=contains(capture.target,x,y);if not hit then capture.cancelled=true end
  end
 end
 local function up(id,point,space,source)
  if not capture or capture.id~=id then return end
  local saved=capture;capture=nil
  if saved.gesture and saved.gesture.finish then pcall(saved.gesture.finish,saved.dragging==true)end
  if saved.dragging then blockedSlateUntil=clock()+.3 end
  if saved.target and not saved.dragging and not saved.cancelled and inside(saved.target,point or saved.point,space or saved.space)then invoke(saved.target,source or saved.source)end
 end
 local function unbind()
  for _,b in ipairs(bindings)do
   if b.handle~=nil then call(b.event,'Remove',b.handle)else call(b.event,'Remove',b.fn,b.owner)end
  end;bindings={};instance=nil;capture=nil
 end
 local function attach()
  local ok,gameInstance=static(host,'GetGameInstance');if not ok or not gameInstance then return end
  local got,delegates=static(resolve('DFMGameHudDelegates'),'Get',gameInstance);if not got or not delegates then return end
  if #bindings==3 and instance==gameInstance then return end
  unbind()
  local names={'OnHandleMouseButtonDownEvent','OnHandleMouseMoveEvent','OnHandleMouseButtonUpEvent'}
  for index,name in ipairs(names)do
   local event=read(delegates,name);if type(read(event,'Add'))~='function'then unbind();return end
   local function handler(...)
    if not active()then return end;stats.events=stats.events+1
    local pointer
    for n=1,select('#',...)do local value=select(n,...);if type(read(value,'GetScreenSpacePosition'))=='function'then pointer=value;break end end
    if not pointer then errorCode='INPUT_POINTER_UNAVAILABLE';return end
    local good,point=call(pointer,'GetScreenSpacePosition');if not good or not xy(point)then return end
    local success,id=call(pointer,'GetPointerIndex')
    if not success or type(id)~='number'then success,id=static(resolve('KismetInputLibrary'),'PointerEvent_GetPointerIndex',pointer)end
    id=type(id)=='number'and id or 0
    if index==1 then down(id,point,'absolute','delegate')elseif index==2 then move(id,point,'absolute')else up(id,point,'absolute','delegate')end
   end
   local success,handle=call(event,'Add',handler,stats)
   if not success then errorCode='INPUT_BIND_FAILED';unbind();return end
   bindings[#bindings+1]={event=event,fn=handler,handle=handle,owner=stats}
  end
  instance=gameInstance;mode='delegates'
 end
 local function pollPoint(x,y)
  local layout=resolve('WidgetLayoutLibrary');local world=opt.world()
  local ok,geometry=static(layout,'GetViewportWidgetGeometry',world);local sized,size=static(layout,'GetViewportSize',world)
  local w,h=xy(size)
  if ok and geometry and sized and w and w>0 and h>0 then
   local got,logical=call(geometry,'GetLocalSize');local lw,lh=xy(logical)
   if got and lw and lw>0 and lh>0 then
    local converted,point=call(geometry,'LocalToAbsolute',vec(x*lw/w,y*lh/h))
    if converted and xy(point)then return point,'absolute'end
   end
  end
  return vec(x,y),'viewport_pixels'
 end
 local function poll()
  local fn=read(controller,'GetInputTouchState');if type(fn)~='function'then return false end
  stats.poll_frames=stats.poll_frames+1
  for finger=0,9 do
   local ok,x,y,pressed=pcall(fn,controller,finger,0,0,false)
   if not ok or type(pressed)~='boolean'then ok,x,y,pressed=pcall(fn,controller,finger)end
   if ok and type(pressed)=='boolean'then
    local old=touches[finger];local point,space
    if pressed and finite(x)and finite(y)then point,space=pollPoint(x,y)end
    if pressed and point then
     if not old then
      if down(finger,point,space,'poll')then capture.finger=finger
      elseif capture and capture.finger==nil then
       local hit=capture.gesture~=nil or(capture.target and inside(capture.target,point,space));if hit then capture.finger=finger end
      end
     elseif capture and capture.finger==finger then move(capture.id,point,space)end
     if not old then old={};touches[finger]=old end
     old.point,old.space=point,space
    elseif not pressed then
     touches[finger]=nil
     if old and capture and capture.finger==finger then up(capture.id,old.point,old.space,'poll')end
    end
   end
  end;return true
 end
 local router={}
 function router.add(name,widget,rect,action,enabled)
  local target={name=name,widget=widget,rect=rect,action=action,enabled=enabled};targets[#targets+1]=target
  return function()invoke(target,'slate')end
 end
 function router.tick(dt)
  if stopped then return end
  elapsed=elapsed+math.max(0,math.min(tonumber(dt)or .016,.5));retry=retry-(tonumber(dt)or .016)
  if not active()then capture=nil;touches={};return end
  if retry<=0 then
   retry=1
   local ok,currentInstance=static(host,'GetGameInstance');if not ok or currentInstance~=instance or #bindings~=3 then attach()end
   local got,pc=static(resolve('GameplayStatics'),'GetPlayerController',opt.world(),0);if got then controller=pc end
  end
  local polling=poll();mode=#bindings==3 and(polling and 'delegates+poll'or 'delegates')or(polling and 'poll'or 'waiting_for_input_api')
 end
 function router.start()
  if stopped then return end
  if tickOwner then return end
  local ok,value=static(resolve('LuaTickController'),'Get');if not ok or not value then return end
  local token={};token.LateUpdate=function(_,dt)router.tick(dt)end
  local success,result=call(value,'RegisterTick',token)
  if success and result~=false then tickOwner=token;tickController=value;stats.scheduler='LuaTickController.LateUpdate'end
 end
 function router.slowTick(dt)
  router.start();if not tickOwner then stats.scheduler='Timer';router.tick(dt)end
 end
 function router.stop()
  if stopped then return end;stopped=true;unbind();targets={};touches={}
  if tickOwner then call(tickController,'RemoveTick',tickOwner);tickOwner=nil;tickController=nil end
 end
 function router.diagnostics()
  return{mode=mode,events=stats.events,downs=stats.downs,actions=stats.actions,drags=stats.drags,poll_frames=stats.poll_frames,scheduler=stats.scheduler or 'waiting',last_target=stats.last_target or '',last_source=stats.last_source or '',error=errorCode}
 end
 return router
end
return I
