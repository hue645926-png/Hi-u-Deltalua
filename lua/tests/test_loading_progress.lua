local base=arg[1];local UI=assert(loadfile(arg[2]or base..'/login_ui.lua','bt'))();local Input=dofile(base..'/input_router.lua')
local count=0;local function check(value,message)count=count+1;assert(value,message)end
local function scenario()
 local e=dofile(base..'/tests/floating_ui_fixture.lua')();local now=100;local deps,ui,download,progress;local licensed=false
 local version='NVHMOD V1 - Engine Lua đọc sửa V16';local release='test-menu-v16'
 e.NVHMOD_RUNTIME_ROOT='/DFM/';e.os.time=os.time
 e.KismetSystemLibrary={GetPlatformTime_Seconds=function()return now end}
 local bridge=assert(loadfile(base..'/adapter.lua','t',e))()
 e.loadstring=function(bytes)
  if bytes=='core'then return function()return function(env)return function()env.ASGA8_20260926={ready=false}end end end end
  if bytes=='adapter'then return function()return bridge end end
  error('unexpected test bytes')
 end
 local A={new=function(_,d)
  deps=d
  return{setDevice=function()end,poll=function()end,isAuthorized=function()return licensed end,
   state=function()return{phase=licensed and 'active'or 'login',menu_version=licensed and version or nil,release_id=licensed and release or nil}end,
   fetchMenu=function(done,report)download=done;progress=report end,
   logout=function()licensed=false;deps.status({phase='login',message='Thử lại',busy=false});deps.revoked('test')end}
 end}
 local UITest={new=function(...)ui=UI.new(...);return ui end}
 local HTTP={new=function()return{poll=function()end,diagnostics=function()return{}end}end}
 local native=assert(loadfile(base..'/native.lua','t',e))()
 local state=native.start({endpoint='https://unit.invalid',ready=true,login_mode='manual',payload_delivery='ram_v1',payload_layout='bundle_v1'}, {},{},A,UITest,Input,HTTP,{unpack=function()return'core','adapter'end})
 local function step(n)for _=1,n or 1 do now=now+.1;e.runJobs(.1)end end
 local function label(value)
  for i=#e.widgets,1,-1 do local w=e.widgets[i];if w.kind=='TextBlock'and w.text==value then return w end end
 end
 local function fill()
  for i=#e.widgets,1,-1 do local w=e.widgets[i];local s=w.Slot
   if w.kind=='Border'and s and s.Position and s.Position.X==32 and s.Position.Y==573 and s.SetZOrder_args[1]==14 then return w,s end
  end
 end
 step();check(ui.diagnostics().visible and label('Phiên bản menu: —'),'unknown menu version is not invented before authentication')
 deps.progress('begin');deps.status({phase='connecting',busy=true});step()
 check(ui.diagnostics().load_percent==0 and label('Đang tải… 0%'),'a real attempt starts at zero')
 deps.progress('device');deps.progress('challenge');licensed=true
 deps.status({phase='active',menu_version=version,release_id=release});deps.authorized();step(3)
 check(state.menu_version==version and label('Phiên bản menu: '..version),'exact server-selected version is shown')
 check(state.payload_percent==20 and ui.diagnostics().load_percent==20,'verified login advances the completed authentication stages')
 step(20);check(state.payload_percent==20,'waiting for download never manufactures progress')
 progress('payload_download',100,100);progress('payload_decode',50,100);step(3)
 local _,slot=fill();check(state.payload_percent==68 and math.abs(slot.Size.X-896*.68)<.001,'bar width matches the byte-derived percentage')
 progress('payload_decode',25,100);step(3);check(state.payload_percent==68,'out-of-order progress cannot move backwards')
 progress('payload_hash',100,100);download(true,'bundle');step(6)
 local adapter=e.NVHMOD_V1_STATE
 check(adapter and not adapter.environment.ASGA8_20260926.ready,'test initializer deliberately waits for runtime readiness')
 check(state.payload_percent==96 and state.phase=='opening','100 percent is withheld after compile and initialization')
 check(ui.diagnostics().visible and ui.diagnostics().handoff_ready and ui.diagnostics().input.mode=='inactive','loading stays visible without polling input during core startup')
 step(50);check(state.payload_percent==96 and state.phase=='opening','a slow runtime cannot complete from elapsed time')
 return{e=e,state=state,ui=ui,step=step,label=label,fill=fill,adapter=adapter}
end
local f=scenario();f.adapter.environment.ASGA8_20260926.ready=true;f.step()
check(f.state.payload_percent==100 and f.state.phase=='complete','runtime readiness is the only successful completion event')
f.step();local _,slot=f.fill();check(slot.Size.X==896 and f.label('Đã tải xong. 100%')and f.ui.diagnostics().visible,'the complete bar renders before the login view closes')
f.step(3);check(f.state.phase=='active'and not f.ui.diagnostics().visible,'ready menu takes over after completion')
local failed=scenario();failed.adapter.environment.ASGA8_20260926_ERROR='test startup failed';failed.step(3)
check(failed.state.phase=='login'and failed.state.payload_percent==0 and not failed.state.menu_version,'startup failure resets progress and version for retry')
check(not failed.e.NVHMOD_V1_STATE and failed.ui.diagnostics().visible and not failed.ui.diagnostics().handoff_ready,'failed startup cleans the runtime and restores login input')
check(not failed.label('Đã tải xong. 100%'),'a failed runtime never renders 100 percent')
print('Login loading progress PASS: '..count..' assertions; signed version, real stages/bytes, no time-based progress, passive handoff, runtime readiness and retry')
