local root=arg[1]
local R=dofile(root..'/runtime.lua');local B=dofile(root..'/direct_client.lua')
local current={phase='login',busy=false,message=''};local authorized=false;local deps
local activate=nil;local tick=nil;local menu={};local stops=0;local finished=0
local function emit(s)current=s;deps.status(s)end
local A={new=function(_,d)
 deps=d
 return{state=function()return current end,isAuthorized=function()return authorized end,configScope=function()return'synthetic'end,
 setDevice=function()end,poll=function()end,
 login=function()emit({phase='connecting',busy=true});activate=function()authorized=true;emit({phase='active',busy=false,message='Key hợp lệ.'})end;return true end,
 logout=function()authorized=false;emit({phase='login',busy=false,message='Đã đăng xuất.'})end}
end}
local p={clock=function()return 0 end,loadDevice=function()end,license=function()end,cancelRequests=function()end,
 pump=function()if activate then local f=activate;activate=nil;f()end end,
 menuStart=function()menu.loading=true end,menuStop=function()stops=stops+1;menu={}return true end,menuState=function()return menu end,
 startTick=function(f)tick=f;return function()tick=nil end end}
local c=R.new({runtime_menu_required=true},p,A,{setYield=function()end},{})
local b=B.new(c)
_G.__kr_key_gui_wait=true;_G.__kr_key_gui_finish=function()finished=finished+1 end
assert(b.start('NVH-SYNTHETIC'));tick()
assert(finished==0 and c.state().busy,'Authorization alone must not complete the GUI')
menu.error='NVH-MENU-UI-TIMEOUT: fixture';tick()
assert(finished==1 and not c.isAuthorized()and stops==1)
assert(__kr_key_gui_msg:find('NVH%-MENU%-UI%-TIMEOUT'),'A logout notification must not hide the actual menu error')
assert(__kr_key_gui_ok==false)
print('Menu runtime error passed: no false completion and original diagnostic preserved')
