local base=arg[1];local UI=assert(loadfile(arg[2]or base..'/login_ui.lua','bt'))();local Input=dofile(base..'/input_router.lua')
local e=dofile(base..'/tests/floating_ui_fixture.lua')();local inside=false;local reads,logins,writes=0,0,0;local key='NVH-ABCDE-FGHIJ-KLMNO-PQRST-UVWXY-Z2345'
e.ULuaExtension={GetFromClipboard=function()assert(not inside,'clipboard native call inside button event');reads=reads+1;return key end}
local ui=UI.new(e,function()assert(not inside,'auth inside button event');logins=logins+1 end,function()return''end,function()assert(not inside,'key IO inside button event');writes=writes+1 end,Input,{manual=true})
local function label(w)if w.text then return w.text end;for _,c in ipairs(w.children or{})do local v=label(c);if v then return v end end end
local function button(value)for _,w in ipairs(e.widgets)do if w.kind=='Button'and label(w)==value and next(w.OnClicked.handlers)then return w end end end
ui.tick(.1);assert(ui.error()=='',ui.error());assert(ui.diagnostics().rounded,'native rounded brush applied')
local initial=0;for _,w in ipairs(e.widgets)do if w.kind=='Button'then initial=initial+1 end end
assert(initial==6 and not button('Q'),'keypad is not allocated until requested')
local mutations=0
for _,w in ipairs(e.widgets)do for _,name in ipairs({'SetText','SetIsEnabled','SetPositionInViewport','SetRenderScale'})do
 local fn=w[name];if type(fn)=='function'then w[name]=function(...)mutations=mutations+1;return fn(...)end end
end end
for i=1,40 do ui.tick(.1)end;assert(mutations==0,'idle login must not repeatedly mutate layout, labels or enabled state')
inside=true;for i=1,20 do button('DÁN VÀ ĐĂNG NHẬP').OnClicked:emit()end;inside=false
assert(reads==0 and logins==0 and writes==0,'native input only queues one action')
ui.tick(.1);assert(reads==1 and logins==1 and writes==1,'repeated taps produce one deferred authentication')
ui.status({phase='connecting',message='Đang xác thực',busy=true});ui.tick(.1)
local before=mutations;for i=1,40 do ui.tick(.1)end;assert(mutations==before,'waiting for auth has no repeated UMG writes')
ui.status({phase='login',busy=false,message='Thử lại'});ui.tick(.1)
button('DÁN VÀ ĐĂNG NHẬP').OnClicked:emit();e.world={};ui.tick(.1);assert(logins==1,'scene transition discards stale queued actions')
button('ABC').OnClicked:emit();ui.tick(.1);assert(button('Q')and button('Q').visibility==0,'keypad appears lazily')
ui.status({phase='opening',busy=true,message='Đang tải…',load_percent=88});ui.tick(.1);assert(ui.diagnostics().visible and ui.diagnostics().handoff_ready and next(e.owners)==nil,'progress stays visible while all login input is released before core initialization')
ui.status({phase='active',message='OK'});ui.tick(.1);assert(not ui.diagnostics().visible,'ready menu removes the progress view')
ui.close();local delayed=dofile(base..'/tests/floating_ui_fixture.lua')();local callback
delayed.Facade.ResourceManager.AsyncLoadResource=function(_,_,_,fn)callback=fn end
local closed=UI.new(delayed,function()error('late login')end,function()return''end,function()end,Input,{manual=true})
closed.tick(.1);assert(callback);closed.close();callback({['/Game/BluePrints/UI/UMG/Common/Library/WBP_TitleWithLine.WBP_TitleWithLine_C']={}});closed.tick(.1)
assert(not closed.diagnostics().visible and #delayed.widgets==0,'late resource completion cannot revive closed UI')
print('Login lifecycle PASS: event deferral, repeated taps, idle native writes, scene transitions, lazy keypad, rounding, pre-core cleanup and late callbacks')
