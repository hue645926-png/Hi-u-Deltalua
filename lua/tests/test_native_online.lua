local base=arg[1];local configFile=assert(io.open(arg[2],'rb'));local J=dofile(base..'/json.lua');local config=J.decode(configFile:read('*a'));configFile:close()
local C=dofile(base..'/crypto.lua');local A=dofile(base..'/auth_client.lua');local HTTP=dofile(base..'/native_http.lua');local e=dofile(base..'/tests/floating_ui_fixture.lua')()
local packed=arg[4];local root=packed and '/storage/emulated/0/Android/data/com.garena.game.dfvn/files/UE4Game/DeltaForce/DeltaForce/Saved/LuaDebug/LuaSource/DFM/'or '/DFM/'
if arg[5]=='real'then
 local check=assert;local expectedIcon;local seenIcon
e.UE={EHorizontalAlignment={HAlign_Fill=0,HAlign_Left=1,HAlign_Center=2,HAlign_Right=3},
 EVerticalAlignment={VAlign_Fill=0,VAlign_Top=1,VAlign_Center=2,VAlign_Bottom=3},ESlateSizeRule={Automatic=0,Fill=1}}
e.os.remove=function(path)e.files[path]=nil;return true end
local oldImport=e.import
e.import=function(name)
 local old=oldImport(name);if old and name~='LuaResourceConverter'then return old end
 local widgets={Image=true,SizeBox=true,ScrollBox=true,HorizontalBox=true,VerticalBox=true,Overlay=true,Slider=true,Spacer=true,ScaleBox=true,GridPanel=true}
 if widgets[name]then return function()
  local w=e.make(name);w.Brush={};w.AddChildToOverlay=w.AddChild
  w.AddChildToHorizontalBox=w.AddChild;w.AddChildToVerticalBox=w.AddChild
  function w:AddChildToGrid(child,row,column)
   local slot=self:AddChild(child);slot.Row=row;slot.Column=column;return slot
  end
  function w:SetBrushFromTextureDynamic(texture)self.Brush={ResourceObject=texture};self.texture=texture end
  return w
 end end
 if name=='SlateColor'or name=='SlateBrush'then return function()return {}end end
 if name=='EPropertyClass'then return {Byte=1}end
 if name=='LuaResourceConverter'then return {
  ConvertTextureFromBin=function(array)
   check(array.values[1]==137 and array.values[2]==80,'valid embedded PNG bytes')
   local bytes={};for i,v in ipairs(array.values)do bytes[i]=string.char(v)end
   local png=table.concat(bytes);if png==expectedIcon then seenIcon=true end
   return {texture=true,png=png}
  end,IsEmptyTexture=function()return false end}end
 if name=='GameplayStatics'then return {GetPlayerController=function()return nil end,GetPlayerCharacter=function()return nil end}end
end
e.slua={Array=function()
 local a={values={}};function a:Add(v)self.values[#self.values+1]=v end;return a
end,hasRef=function()return false end,addRef=function()end,removeRef=function()end}

end
e.NVHMOD_RUNTIME_ROOT=root;e.os.time=os.time;e.os.remove=function(path)e.files[path]=nil end
local function file(path)local f=assert(io.open(path,'rb'));local s=f:read('*a');f:close();return s end
e.files[root..'BusinessEntrance/30']=config.payload_layout=='bundle_v1'and 'error("PUBLIC_ADAPTER_MUST_NOT_BE_LOADED")'or file(base..'/adapter.lua');e.files[root..'BusinessEntrance/31']=file(arg[3]);e.files[root..'NVHMOD_LICENSE_KEY.txt']=config.test_key;e.files[root..'NVHMOD_AUTO_LOGIN.txt']='1'
e.load=function(bytes,name,mode,target)return load(bytes,name,mode,target or e)end
local nativeCallback=false;local pending={};local count=0
local manager={CreateRequest=function()
 assert(not nativeCallback,'request created reentrantly from native completion');local r={}
 r.delegate={Bind=function(self,fn)self.fn=fn end,Unbind=function()error('native Unbind must not be used')end}
 function r:OnProcessRequestComplete()return self.delegate end
 function r:SetURL(v)self.url=v end;function r:SetVerb(v)self.verb=v end;function r:SetHeader()end;function r:SetContentAsString(v)self.body=v end
 function r:ProcessRequest()pending[#pending+1]=self;count=count+1;return true end
 function r:CancelRequest()error('native CancelRequest must not be used')end
 return r
end}
e.FHttpModule={Get=function()return manager end}
local open=e.io.open;e.io.open=function(...)assert(not nativeCallback,'file/diagnostic IO performed inside native completion');return open(...)end
if config.payload_delivery=='ram_v1' then
 local openSafe=e.io.open
 e.io.open=function(path,mode)
  assert(not(config.inline_bootstrap and path:find('BusinessEntrance/0',1,true))and not path:find('BusinessEntrance/31',1,true)and not path:find('BusinessEntrance/30',1,true),'RAM delivery must never read or write local menu payloads')
  local f=openSafe(path,mode)
  if f and mode and mode:find('w',1,true)then
   local write=f.write;f.write=function(self,...)
    for _,v in ipairs({...})do assert(type(v)~='string'or(not v:find('\27Lua',1,true)and not v:find('NVHB1',1,true)and not v:find('NVHR1\n',1,true)),'downloaded menu must not be written to disk')end
    return write(self,...)
   end
  end
  return f
 end
 C.openPayload=function()error('RAM delivery must not use AES payload opening')end
end
local delay=e.Timer.DelayCall;e.Timer.DelayCall=function(...)assert(not nativeCallback,'timer scheduled inside native completion');return delay(...)end
local UI={new=function()
 local visible=true
 return{tick=function()assert(not nativeCallback)end,status=function(v)assert(not nativeCallback,'UMG status changed inside native completion');visible=v.phase~='active'and v.phase~='opening'end,error=function()return''end,diagnostics=function()return{visible=visible,build='test',host='viewport',width=1120,height=690,input={}}end}
end}
local state;local tapped=false;local tapStage;local loaded={};local sawLoading,sawComplete=false,false
if packed then
 local map={}
 for _,name in ipairs({'bootstrap','entry'})do map[file(packed..'/private/'..name..'.custom')]={stock=file(packed..'/private/'..name..'.stock'),name=name}end
 local zero=file(packed..(config.inline_bootstrap and '/private/bootstrap-packed.custom'or '/public/0'))
 map[zero]={stock=file(packed..'/private/0.stock'),name='outer0'}
 if config.payload_delivery=='ram_v1' then
  for _,name in ipairs({'remote-core','remote-adapter'})do map[file(packed..'/private/'..name..'.custom')]={stock=file(packed..'/private/'..name..'.stock'),name=name}end
 end
 local game=file(packed..'/private/game.custom')
 e.load=function(bytes,name,mode,target)
  if bytes==game then return function()return{LuaWarmupEntrance=function()return 'game',nil,5 end}end end
  local item=map[bytes]
  if item then loaded[item.name]=(loaded[item.name]or 0)+1;bytes=item.stock end
  return load(bytes,name,mode,target or e)
 end
 e.loadstring=function(bytes,name)return e.load(bytes,name,'bt',e)end
 if config.inline_bootstrap then
  e.files[root..'BusinessEntrance/0']=nil;e.files[root..'BusinessEntrance/30']=nil;e.files[root..'BusinessEntrance/31']=nil
  e.files[root..'BusinessEntrance/EntranceFlow.lua']=file(packed..'/public/EntranceFlow.lua')
 else e.files[root..'BusinessEntrance/0']=zero end
 e.ULuaExtension={GetFromClipboard=function()return config.test_key end}
 if config.test_device_info then
  e.ULuaExtension.GetDeviceID=function(...)assert(select('#',...)==0);return 'native-unit-phone-identifier'end
  e.ULuaExtension.GetDeviceMakeAndModel=function()return 'Unit Phone'end;e.ULuaExtension.GetOSVersion=function()return 'Android 15'end
 end
 local entrance=assert(loadfile(packed..'/private/EntranceFlow.lua.stock','b',e))()
 local result=table.pack(entrance.LuaWarmupEntrance());assert(result.n==3 and result[1]=='game'and result[2]==nil and result[3]==5,'game warmup return values preserved')
else
 local N=assert(loadfile(base..'/native.lua','t',e))();state=N.start(config,C,J,A,UI,{},HTTP,dofile(base..'/payload_bundle.lua'))
end
for step=1,1500 do
 e.runJobs()
 state=state or e.NVHMOD_BOOT_STATE
 if packed and state then
  for _,w in ipairs(e.widgets)do
   if w.kind=='TextBlock'and w.text and w.text:find('Đang tải…',1,true)==1 then sawLoading=true end
   if w.kind=='TextBlock'and w.text=='Đã tải xong. 100%'then sawComplete=true end
  end
  if state.payload_percent==100 then
   local running=e.NVHMOD_V1_STATE
   assert(running and running.runtime and running.runtime.ready,'complete percentage requires an actually ready runtime')
  end
 end
 if packed and state and not tapped then
  local field,paste,quick
  local function caption(w)if w.text then return w.text end;for _,child in ipairs(w.children or{})do local v=caption(child);if v then return v end end end
  for _,w in ipairs(e.widgets)do
   if w.kind=='TextBlock'and w.Slot and w.Slot.Position and w.Slot.Position.X==48 and w.Slot.Position.Y==193then field=w end
   if w.kind=='Button'and caption(w)=='DÁN KEY'then paste=w end
   if w.kind=='Button'and caption(w)=='DÁN VÀ ĐĂNG NHẬP'then quick=w end
  end
  if field and paste and quick then
   if not tapStage then
    assert(field:GetText():find('Chạm',1,true)==1 and count==0,'packed manual login starts empty and ignores old auto flag')
    paste.OnClicked:emit();tapStage='paste'
   elseif field:GetText()==config.test_key then
    assert(count==0,'packed Paste fills without authenticating');quick.OnClicked:emit();tapped=true
   end
  end
 end
 local requests=pending;pending={}
 for _,r in ipairs(requests)do
  io.write(J.encode({path=r.url:sub(#config.endpoint+1),data=J.decode(r.body)}),'\n');io.flush()
  local response=J.decode(assert(io.read('*l')))
  local text=response.wire and('NVHR1\n'..assert(io.read('*l')))or J.encode(response.body)
  nativeCallback=true
  r.delegate.fn(r,{GetContentAsString=function()assert(nativeCallback);return text end},true)
  nativeCallback=false
 end
 if config.test_menu_fault and state and state.phase=='login'and(state.boot_error or''):find('RAM_MENU_FAILED:',1,true)==1 then
  assert(not e.NVHMOD_V1_STATE and not loaded['remote-core'] and not loaded['remote-adapter'],'bad or missing menu must never initialize')
  io.write(J.encode({done=true,requests=count,licensed_core_started=false}), '\n');io.flush();return
 end
 if state and state.phase=='active'and e.NVHMOD_V1_STATE and e.NVHMOD_V1_STATE.runtime and e.NVHMOD_V1_STATE.runtime.ready then
  if config.test_readable_viewport then
   local app=e.NVHMOD_V1_STATE.runtime.app
   assert(app and app.viewport and app.viewport.ready and app.viewport.owner:IsInViewport(),'readable menu must own a visible UserWidget')
   assert(app.root.parent==app.viewport.owner.root and app.menu.launcher and app.menu.open,'menu tree and launcher must be attached and initially open')
  end
  local expected=config.payload_delivery=='ram_v1'and 4 or 3
  if config.channel_id then
   assert(state.menu_release==config.test_expected_release and state.menu_version==(config.test_expected_version or 'Lua upload integration'),'channel loader must use the signed server-selected version')
   local versionVisible=false;for _,w in ipairs(e.widgets)do if w.kind=='TextBlock'and w.text=='Phiên bản menu: '..state.menu_version then versionVisible=true end end
   assert(not packed or versionVisible,'login must display the real signed channel version')
  end
  if config.inline_bootstrap then assert(state.boot_build==(config.channel_id and 'CHANNEL_V15'or(config.device_identity and 'DEVICE_V14'or 'SINGLE_FILE_V13'))and not e.files[root..'BusinessEntrance/0']and not e.files[root..'BusinessEntrance/30']and not e.files[root..'BusinessEntrance/31'],'single entry boot must not materialize external modules')end
  assert(count>=expected and count<=expected+2,'install, challenge, login, optional RAM download and optional cloud config load should run once each (got '..tostring(count)..' expected '..tostring(expected)..')')
  assert(e.files[root..'NVHMOD_INSTALL_ID.txt']and #e.files[root..'NVHMOD_INSTALL_ID.txt']==43,'installation ID saved on main tick')
  assert(state.http_callbacks>=expected and state.http_callbacks<=count,'all HTTP completions processed')
  assert(not(e.files[root..'NVHMOD_LICENSE_STATUS.txt']or''):find(config.test_key,1,true),'key leaked into diagnostics')
  if packed then assert(tapped and loaded.entry==1 and loaded.outer0==1 and loaded.bootstrap==1 and not e.FSB_EXTENSION_ERROR,'both packed layers and exact module match completed');assert(sawLoading and sawComplete,'packed login must render loading progress and completion before closing')end
  io.write(J.encode({done=true,requests=count,licensed_core_started=true}), '\n');io.flush();return
 end
end
error('NATIVE_LOGIN_DID_NOT_COMPLETE:'..tostring(state and state.phase)..':'..tostring(state and state.boot_error)..':'..tostring(e.FSB_EXTENSION_ERROR))
