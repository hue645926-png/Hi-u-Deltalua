-- Login owns a viewport widget. HUD_Common can be HitTestInvisible in the game.
-- Native buttons own their captions, so the button face cannot paint over them.
local UI={}
local WIDTH,HEIGHT=960,590
local HOST_CLASS='/Game/BluePrints/UI/UMG/Common/Library/WBP_TitleWithLine.WBP_TitleWithLine_C'
function UI.new(host,onLogin,readKey,saveKey,Input,preferences)
 preferences=preferences or {}
 assert(Input and type(Input.new)=='function','LOGIN_INPUT_ROUTER_MISSING')
 local rawBrand=preferences.brand
 local brandName=(type(rawBrand)=='string'and rawBrand:match('^%s*(.-)%s*$')~='')and rawBrand:match('^%s*(.-)%s*$')or 'NVHMOD'
 local current={phase='login',message='Nhập key để đăng nhập '..brandName..'.'}
 local owner,root,field,label,hint,world,classObject,keyDisplay,versionLabel,progressTrack,progressFill,progressSlot,statusLed,statusHalo,ledState;local t=0;local remembered=true
 local closed=false;local actions={};local generation=0;local normalQueued=false;local classTicket=0
 local lastMessage,lastBusy,lastDisplay,lastVersion,lastProgress;local handedOff=false;local fitAt=0;local fitKey;local keyboardBuilt=false;local rounded=false;local roundTexture,roundGeometry=0,0;local roundError=''
 local input;local view;local bindings,buttons={},{};local lastError='';local clipboardPath='';local pending=false;local retryAt=0
 local keyboardOpen=false;local normalButtons,normalDecor,keyButtons={},{},{};local toggleKeyboard
 local draft=preferences.manual and ''or(readKey()or '');local showKeyboard;local clipboardState='not_read';local clipboardApi='';local clipboardReturn='';local automaticPaste=preferences.manual==true;local self={}
 local function read(o,k)local ok,v=pcall(function()return o and o[k]end);if ok then return v end end
 local function call(o,k,...)local f=read(o,k);if type(f)~='function'then return false end;return pcall(f,o,...)end
 local resolved={}
 local function resolve(name)
  if resolved[name]~=nil then return resolved[name]or nil end
  local value=read(host,name)or read(read(host,'UE'),name)
  if value==nil and type(read(host,'import'))=='function'then local ok,v=pcall(host.import,name);if ok then value=v end end
  resolved[name]=value or false;return value
 end
 local function new(name)return assert(resolve(name),'UMG '..name)()end
 local function vec(x,y)return assert(resolve('Vector2D')or read(host,'FVector2D'))(x,y)end
 local function color(r,g,b,a)return assert(resolve('LinearColor')or read(host,'FLinearColor'))(r,g,b,a or 1)end
 local function passive(w)call(w,'SetVisibility',3);return w end
 local function font(w,size)
  if not call(w,'SetFontSize',size)then pcall(function()local info=w.Font;info.Size=size;w:SetFont(info)end)end
 end
 local function text(value,size,tint)
  local w=new('TextBlock');w:SetText(value);font(w,size or 28);call(w,'SetAutoWrapText',true)
  local ok=call(w,'SetColorAndOpacity',tint or color(.96,.94,.93))
  if not ok then pcall(function()local c=new('SlateColor');c.SpecifiedColor=tint or color(.96,.94,.93);c.ColorUseRule=0;w:SetColorAndOpacity(c)end)end
  return passive(w)
 end
 local function place(w,x,y,width,height,z)
  local slot=root:AddChildToCanvas(w);slot:SetPosition(vec(x,y));slot:SetSize(vec(width,height));slot:SetZOrder(z or 5);return slot
 end
 local function caption(value,x,y,width,height,size,tint)local w=text(value,size,tint);place(w,x,y,width,height,20);return w end
 local function roundBrush()
  local cache=rawget(host,'NVHMOD_LOGIN_ROUND_V8_BRUSH')
  if cache~=nil then return cache or nil end
  local good,brush=pcall(function()
   local slua=read(host,'slua');local property=resolve('EPropertyClass');local converter=resolve('LuaResourceConverter')
   assert(slua and type(read(slua,'Array'))=='function'and property and converter)
   local bytes=('89504e470d0a1a0a0000000d4948445200000060000000600806000000e2987738000002124944415478daed9dc191842010000dc23749180f49f83709f2f16f1244e15f0eab70cbf5765d4461f6ceee2a9ef7601ac699db2aa672ce55172ce597f6cbf8d5fb65fd1afd9adcdf670a7bb1616f26ec555d11bb337f5cfbd5fa35b8fb328418d42505a8700a2607eb5b62526ec5d1e07704fea3882e8780e6e6a9262535355709d09cfae4dba0cf0a6889e369da540104bf8084bdb403d7a2630534e4fc6cdf84264600d54edeea685740478cb2d3bd13a0483dc552917a25c0109b6298ad809ad35ffc16d46b01d4fc42bd01958f7045b47c7c410645d72bdc1d53fd085743b3809e3888d1cf022c7110c3ce0246e220c658d180c936641531900501084000200001800004000210000840002000018000040002100008400020000180000400021000084000200001800004000210000840002000018000040002100008400020000180000440a4001e6c9263e2c93259461eed93c5f26ca52c3d0fb7ca6278ba5816cde3ddb2289eaf97e3f17c3d031c64781ae0c00893c20d98db8c30a11a2a5cfd38c658899efe9763ac18e45686b783dca8880a553e8e619e62a9276a9827dd71a6aed731d059b6e6778c34ffaee0c70858d211df84b49caf3fc53746c0f261a63a3a56ed3431b18d15b0ee13b80dfba7be3b12d3a302968ed920e257e0cdbac3cd2960fd0fbcf6e6a9690831a853e37846c0f656e8700ae6df98e71ffac77f724ba6b0171bf666c25ed515b1fb013c0e8d4809a73e140000000049454e44ae426082'):gsub('%x%x',function(pair)return string.char(tonumber(pair,16))end)
   local array=slua.Array(property.Byte);for i=1,#bytes do array:Add(bytes:byte(i))end
   local texture=assert(converter.ConvertTextureFromBin(array));local empty=read(converter,'IsEmptyTexture');if type(empty)=='function'then assert(not empty(texture),'EMPTY_ROUND_TEXTURE')end;local image=new('Image');image:SetBrushFromTextureDynamic(texture,false)
   local value=assert(image.Brush);local draw=resolve('ESlateBrushDrawType');value.DrawAs=read(draw,'Box')or 1
   local margin=resolve('Margin')or read(host,'FMargin');value.Margin=margin(.25,.25,.25,.25);value.ImageSize=vec(96,96)
   rawset(host,'NVHMOD_LOGIN_ROUND_V8_TEXTURE',{texture=texture,image=image})
   return value
  end)
  rawset(host,'NVHMOD_LOGIN_ROUND_V8_BRUSH',good and brush or false);if not good then roundError='ROUND_TEXTURE_UNAVAILABLE'end;return good and brush or nil
 end
 local function zeroPadding(w)
  local ctor=resolve('Margin')or read(host,'FMargin')
  if ctor then local ok,v=pcall(ctor,0,0,0,0);if ok then call(w,'SetPadding',v)end end
 end
 local function face(w,tint)
  local brush=roundBrush();local applied=false
  if brush then
   local ok,result=call(w,'SetBrush',brush);applied=ok and result~=false
   if not applied and read(w,'Background')~=nil then
    local assigned=pcall(function()w.Background=brush end)
    local synced,syncResult=call(w,'SynchronizeProperties');applied=assigned and synced and syncResult~=false
   end
  end
  if applied then
   w:SetBrushColor(tint);rounded=true;roundTexture=roundTexture+1;return true
  end
  if brush then roundError='ROUND_BRUSH_NOT_APPLIED'end
  return false
 end
 local function addRect(canvas,x,y,width,height,tint,z)
  local w=new('Border');w:SetBrushColor(tint);passive(w)
  local slot=canvas:AddChildToCanvas(w);slot:SetPosition(vec(x,y));slot:SetSize(vec(width,height));slot:SetZOrder(z or 0)
  return w,slot
 end
 local function geometry(canvas,x,y,width,height,tint,z,radius)
  -- Basic rectangles only: corners remain empty even without texture/brush APIs.
  local r=math.min(radius or 20,width/2,height/2);local steps=math.min(8,math.max(3,math.ceil(r/3)));local band=r/steps
  for i=0,steps-1 do
   local y0=i*band;local y1=(i+1)*band
   -- Use each band's outer edge so no strip reaches into the missing corner.
   local inset=r-math.sqrt(math.max(0,r*r-(r-y0)*(r-y0)))
   addRect(canvas,x+inset,y+y0,width-2*inset,y1-y0,tint,z)
   addRect(canvas,x+inset,y+height-y1,width-2*inset,y1-y0,tint,z)
  end
  addRect(canvas,x,y+r,width,height-2*r,tint,z)
  rounded=true;roundGeometry=roundGeometry+1
 end
 local function rect(x,y,width,height,tint,z,round)
  local w=new('Border')
  if round and not face(w,tint)then geometry(root,x,y,width,height,tint,z,24);return end
  if not round then w:SetBrushColor(tint)end
  passive(w);return w,place(w,x,y,width,height,z)
 end
 local function queued(action,keyboard)
  local stamp=generation
  return function()
   if closed or current.busy or stamp~=generation or #actions>=16 or(not keyboard and normalQueued)then return end
   actions[#actions+1]={run=action,stamp=stamp};if not keyboard then normalQueued=true end
  end
 end
 local function bind(w,event,fn)
  local delegate=read(w,event);assert(delegate,'Không có sự kiện '..event)
  if type(read(delegate,'Add'))=='function'then local context={};delegate:Add(fn,context);bindings[#bindings+1]={delegate,fn,context}
  elseif type(read(delegate,'Bind'))=='function'then delegate:Bind(fn);bindings[#bindings+1]={delegate}
  else error('Không có API nối nút')end
 end
 local function asText(value)
  if type(value)=='string'then return value end
  if type(value)~='userdata'and type(value)~='table'then return end
  local convert=read(resolve('KismetTextLibrary'),'Conv_TextToString')
  if type(convert)=='function'then local ok,text=pcall(convert,value);if ok and type(text)=='string'and not text:match('^table:')and not text:match('^userdata:')then return text end end
  local ok,text=call(value,'ToString');if ok and type(text)=='string'then return text end
  local mt=getmetatable(value)
  if type(value)=='userdata'or(type(mt)=='table'and type(mt.__tostring)=='function')then
   local good,result=pcall(tostring,value);if good and type(result)=='string'and not result:match('^table:')and not result:match('^userdata:')then return result end
  end
 end
 local function displayValue()
  local value=draft~=''and draft or 'Chạm để nhập key hoặc chọn ABC'
  if keyDisplay and value~=lastDisplay then keyDisplay:SetText(value);font(keyDisplay,#value>60 and 16 or(#value>32 and 20 or 24));lastDisplay=value end
 end
 local function setDraft(value)draft=value;displayValue()end
 local function fieldValue()return draft end
 local function releaseInput()
  if input then input.stop();input=nil end
  for _,b in ipairs(bindings)do if b[2]then call(b[1],'Remove',b[2],b[3])else call(b[1],'Unbind')end end
  generation=generation+1;actions={};normalQueued=false;bindings={}
 end
 local function clear()
  releaseInput()
  buttons={};normalButtons={};normalDecor={};keyButtons={};keyboardBuilt=false;keyboardOpen=false;keyDisplay=nil;statusLed=nil;statusHalo=nil;ledState=nil;call(owner,'RemoveFromParent');owner=nil;root=nil;field=nil;label=nil;hint=nil;versionLabel=nil;progressTrack=nil;progressFill=nil;progressSlot=nil;world=nil;lastMessage=nil;lastBusy=nil;lastDisplay=nil;lastVersion=nil;lastProgress=nil;handedOff=false;view=nil;fitKey=nil;fitAt=0
 end
 local function normalize(value,automatic)
  if type(value)~='string'then return end
  value=value:gsub('^\239\187\191',''):gsub('\226\128\139',''):gsub('\226\128\140',''):gsub('\226\128\141','')
  value=value:match('^%s*(.-)%s*$'):upper()
  local embedded=value:match('(NVH%-[A-Z0-9%-]+)');if embedded then value=embedded end
  if #value<10 or #value>96 or not value:match('^[A-Z0-9-]+$')then return end
  if automatic and not value:match('^NVH%-')and not value:match('^[A-Z0-9]+%-[A-Z0-9]+%-[A-Z0-9%-]+$')then return end
  return value
 end
 draft=normalize(draft,false)or ''
 local function clipboard(automatic)
  -- Exact reflected game APIs, verified against DFMLuaSupport/LAI SDK signatures.
  -- LuaExtension has no input; Luautils has one FString out parameter.
  local methods={'ClipboardPaste','GetClipboardText','GetClipboardContent','GetClipboardString','GetTextFromClipboard','ReadClipboard'}
  local exposed=false;clipboardState='api_unavailable';clipboardApi='';clipboardReturn=''
  local rank={api_unavailable=0,api_failed=1,empty=2,unsupported_value=3,not_key=4,pasted=5}
  local function record(state,api,kind)if rank[state]>=rank[clipboardState]then clipboardState=state;clipboardApi=api;clipboardReturn=kind or ''end end
  local function accept(api,ok,...)
   if not ok then return end
   if select('#',...)==0 then record('empty',api,'nil')end
   for i=1,select('#',...)do
    local raw=select(i,...);local value=asText(raw);local key=normalize(value,automatic)
    if key then clipboardPath=api;record('pasted',api,type(raw));return key end
    if value==''or raw==nil then record('empty',api,type(raw))elseif value then record('not_key',api,type(raw))else record('unsupported_value',api,type(raw))end
   end
  end
  local providers={
   {'ULuaExtension','GetFromClipboard','return'}, {'LuaExtension','GetFromClipboard','return'},
   {'ULuautils','ClipboardPaste','out'}, {'Luautils','ClipboardPaste','out'},
   {'UGPToolGUI','GetClipboardText','return'}, {'GPToolGUI','GetClipboardText','return'},
  }
  for _,provider in ipairs(providers)do
   local library=read(host,provider[1])or resolve(provider[1]);local fn=read(library,provider[2])
   if type(fn)=='function'then
    exposed=true;local api=provider[1]..'.'..provider[2];record('api_failed',api,'')
    local ok,a,b,c
    if provider[3]=='out'then ok,a,b,c=pcall(fn,'')else ok,a,b,c=pcall(fn)end
    local key=accept(api,ok,a,b,c);if key then return key end
    -- Some bindings expose a method requiring the class receiver. Only retry if
    -- the documented static call failed, never reinterpret an empty read as key data.
    if not ok then
     if provider[3]=='out'then key=accept(api,pcall(fn,library,''))else key=accept(api,pcall(fn,library))end
     if key then return key end
    end
   end
  end
  -- Compatibility fallbacks for alternate game builds. Read-only APIs only.
  local sources={{name='_G',value=host},{name='UE',value=read(host,'UE')},{name='slua',value=read(host,'slua')},{name='Clipboard',value=read(host,'Clipboard')}}
  for _,name in ipairs({'KismetSystemLibrary','ClientFunctionLibrary','LuaFunctionLibrary','LuaBlueprintFunctionLibrary','LuaUtility','PlatformFunctionLibrary','ClipboardFunctionLibrary','DFMBlueprintFunctionLibrary'})do sources[#sources+1]={name=name,value=resolve(name)}end
  local facade=read(host,'Facade')
  for _,name in ipairs({'PlatformManager','CommonUtility','SDKManager'})do sources[#sources+1]={name='Facade.'..name,value=read(facade,name)}end
  for _,source in ipairs(sources)do for _,method in ipairs(methods)do
   local fn=read(source.value,method)
   if type(fn)=='function'then
    exposed=true;local api=source.name..'.'..method;record('api_failed',api,'')
    local key=accept(api,pcall(fn));if not key then key=accept(api,pcall(fn,source.value))end
    if not key and method=='ClipboardPaste'then key=accept(api,pcall(fn,''))end
    if key then return key end
   end
  end end
  clipboardPath=exposed and 'available_no_valid_key'or 'native_clipboard_unavailable'
 end
 local function openKeyboard()
  if showKeyboard and not current.busy then showKeyboard(true)end
 end
 local function setHint(value)if hint then hint:SetText(value)end end
 local function paste(automatic)
  if current.busy then return end
  local key=clipboard(automatic)
  if not key then
   if not automatic then
    local messages={api_unavailable='Không truy cập được bộ nhớ tạm của game. Dùng key có sẵn hoặc nhập bằng ABC.',api_failed='Game chưa trả về nội dung sao chép. Dùng key có sẵn hoặc nhập bằng ABC.',empty='Bộ nhớ tạm đang trống. Hãy sao chép key rồi thử lại.',not_key='Nội dung sao chép không có dạng key hợp lệ.',unsupported_value='Chưa đọc được định dạng nội dung sao chép. Bạn có thể nhập bằng ABC.'}
    setHint(draft~=''and 'Chưa dán được clipboard. Ô nhập đang có key; bấm Đăng nhập để dùng key này.'or(messages[clipboardState]or 'Chưa đọc được bộ nhớ tạm. Dùng ABC để nhập key.'))
    if draft==''then openKeyboard()end
   end;return
  end
  setDraft(key);setHint(automatic and 'Đã tự dán key đã sao chép. Bấm Đăng nhập để tiếp tục.'or 'Đã dán key. Bấm Đăng nhập hoặc Dán và đăng nhập.');return key
 end
 local function submit(key)
  if current.busy then return end
  key=key or normalize(fieldValue(),false)
  if not key or key==''then key=paste(false)end
  if not key then setHint('Nhập hoặc sao chép key rồi bấm Đăng nhập.');openKeyboard();return end
  draft=key;if remembered then saveKey(key)else saveKey(nil)end;onLogin(key)
 end
 local function button(value,x,y,width,height,action,primary,kind)
  local b=new('Button');call(b,'SetVisibility',0);call(b,'SetIsFocusable',false);call(b,'SetTouchMethod',0);call(b,'SetClickMethod',0)
  local transparent=color(1,1,1,0);call(b,'SetBackgroundColor',transparent)
  pcall(function()b.BackgroundColor=transparent end)
  local style=kind~='keyboard'and read(b,'WidgetStyle')
  if style then
   pcall(function()
    for _,name in ipairs({'Normal','Hovered','Pressed','Disabled'})do local brush=style[name];if brush then brush.DrawAs=0 end end
    local ok,result=call(b,'SetStyle',style)
    if not ok or result==false then b.WidgetStyle=style;call(b,'SynchronizeProperties')end
   end)
  end
  local tint=primary and color(.49,.28,.93,1)or color(.105,.082,.195,.95)
  local borderTint=primary and color(.77,.71,1,.95)or color(.545,.361,.965,.48)
  local background=new('Border');local textured
  if kind=='keyboard'then background:SetBrushColor(tint);textured=true else textured=face(background,tint)end
  local label=text(value,24,primary and color(1,1,1,1)or color(.94,.93,1,1));call(label,'SetJustification',1)
  if textured then
   call(background,'SetVisibility',4);zeroPadding(background)
   local slot=background:AddChild(label);call(slot,'SetHorizontalAlignment',0);call(slot,'SetVerticalAlignment',2)
  else
   background=new('CanvasPanel');call(background,'SetVisibility',4)
   geometry(background,0,0,width,height,tint,0,kind=='keyboard'and 8 or 12)
   local slot=background:AddChildToCanvas(label);slot:SetPosition(vec(12,(height-29)/2));slot:SetSize(vec(width-24,38));slot:SetZOrder(2)
  end
  if kind~='keyboard'then
   local b1=rect(x-1,y-1,width+2,height+2,borderTint,9,true)
   local b2=rect(x+2,y+8,4,height-16,primary and color(.86,.81,1,1)or color(.62,.46,.98,.92),11)
   if kind==nil then
    if b1 then normalDecor[#normalDecor+1]=b1 end
    if b2 then normalDecor[#normalDecor+1]=b2 end
   end
  end
  local childSlot=b:AddChild(background);call(childSlot,'SetHorizontalAlignment',0);call(childSlot,'SetVerticalAlignment',0);zeroPadding(childSlot)
  place(b,x,y,width,height,10)
  local enabled=function()return not current.busy and(kind=='always'or(kind=='keyboard'and keyboardOpen)or(kind==nil and not keyboardOpen))end
  local activate=input.add(kind=='keyboard'and 'keyboard_key'or value,b,{x=x,y=y,w=width,h=height},queued(action,kind=='keyboard'),enabled)
  bind(b,'OnClicked',activate);buttons[#buttons+1]=b
  if kind=='keyboard'then keyButtons[#keyButtons+1]=b;call(b,'SetVisibility',1)elseif kind~='always'then normalButtons[#normalButtons+1]=b end
  return b,label
 end
 local function requestClass()
  if classObject or pending or t<retryAt then return end
  local manager=read(read(host,'Facade'),'ResourceManager');local fn=read(manager,'AsyncLoadResource')
  if type(fn)~='function'then lastError='LOGIN_RESOURCE_MANAGER_NOT_READY';retryAt=t+2;return end
  pending=true;local stamp=t;classTicket=classTicket+1;local ticket=classTicket
  local function loaded(result)
   if closed or ticket~=classTicket then return end
   pending=false;classObject=read(result,HOST_CLASS)
   if not classObject then lastError='LOGIN_CLASS_LOAD_FAILED';retryAt=t+3 end
  end
  local ok=pcall(fn,manager,nil,HOST_CLASS,loaded,nil)
  if not ok then pending=false;lastError='LOGIN_CLASS_REQUEST_FAILED';retryAt=t+3 end
  -- A callback may be lost during a scene transition; allow another request.
  self.pendingAt=stamp
 end
 local function mount(currentWorld)
  local library=assert(resolve('WidgetBlueprintLibrary'),'VIEWPORT_API_NOT_READY')
  owner=assert(library.Create(currentWorld,classObject,nil),'LOGIN_OWNER_MISSING');world=currentWorld
  local ok,container=call(owner,'GetRootWidget')
  if not ok or not container then container=read(read(owner,'WidgetTree'),'RootWidget')end
  assert(container,'LOGIN_ROOT_MISSING');assert(call(container,'ClearChildren'),'LOGIN_ROOT_NOT_WRITABLE')
  call(container,'SetBrushColor',color(0,0,0,0));zeroPadding(container)
  roundTexture,roundGeometry=0,0;rounded=false
  root=new('CanvasPanel');local child=container:AddChild(root);call(child,'SetHorizontalAlignment',0);call(child,'SetVerticalAlignment',0)
  call(container,'SetVisibility',4);call(container,'SetWidthOverride',WIDTH);call(container,'SetHeightOverride',HEIGHT);call(root,'SetVisibility',4);call(owner,'SetVisibility',4)
  -- Khung Cosmic Purple Glassmorphism đồng bộ 100% với menu chính V20
  rect(6,8,WIDTH-6,HEIGHT-6,color(.02,.01,.05,.62),1,true)
  rect(0,0,WIDTH,HEIGHT,color(.545,.361,.965,.88),2,true)
  rect(2,2,WIDTH-4,HEIGHT-4,color(.055,.042,.105,.96),3,true)
  rect(4,4,WIDTH-8,108,color(.082,.062,.155,.94),4,true)
  -- Các chấm sao nền cosmic nhẹ đồng bộ menu chính
  for _,sc in ipairs({{58,140,2},{165,280,2},{410,128,3},{720,148,2},{895,215,2},{840,420,3},{112,510,2},{615,525,2}})do
   rect(sc[1],sc[2],sc[3],sc[3],color(.90,.86,1,.42),5)
  end
  -- Thanh ánh sáng tím trên cùng + 4 góc khung lavender tinh tế
  rect(WIDTH/2-180,2,360,3,color(.70,.56,1,1),6)
  rect(14,14,22,2,color(.68,.52,1,.85),6);rect(14,14,2,22,color(.68,.52,1,.85),6)
  rect(WIDTH-36,14,22,2,color(.68,.52,1,.85),6);rect(WIDTH-16,14,2,22,color(.68,.52,1,.85),6)
  rect(14,HEIGHT-16,22,2,color(.545,.361,.965,.75),6);rect(14,HEIGHT-36,2,22,color(.545,.361,.965,.75),6)
  rect(WIDTH-36,HEIGHT-16,22,2,color(.545,.361,.965,.75),6);rect(WIDTH-16,HEIGHT-36,2,22,color(.545,.361,.965,.75),6)
  -- Đường phân cách header tím glass
  rect(32,114,896,1,color(.65,.55,.98,.24),5)
  rect(WIDTH/2-90,113,180,3,color(.545,.361,.965,1),6)
  input=Input.new(host,{active=function()return owner~=nil and current.phase~='active'and not current.busy end,root=function()return root end,world=function()return world end,
   fallbackPoint=function(point,space)
    if not view or not view.pixelScale or view.pixelScale<=0 then return end
    local x,y=read(point,'X'),read(point,'Y');if type(x)~='number'or type(y)~='number'then return end
    if space~='viewport_pixels'then
     local layout=resolve('WidgetLayoutLibrary')
     if layout and type(read(layout,'GetViewportWidgetGeometry'))=='function'then
      local ok,g=pcall(layout.GetViewportWidgetGeometry,world)
      if ok and g then
       local converted,localPos=call(g,'AbsoluteToLocal',point);local sized,size=call(g,'GetLocalSize')
       if converted and sized and size.X>0 and size.Y>0 then x=localPos.X*view.width/size.X;y=localPos.Y*view.height/size.Y end
      end
     end
    end
    return (x-view.left)/view.pixelScale,(y-view.top)/view.pixelScale
   end})
  -- Tiêu đề thương hiệu căn giữa + phiên bản lavender ngay dưới
  local brand=caption(brandName,160,18,640,48,40,color(.97,.96,1,1));call(brand,'SetJustification',1)
  versionLabel=caption('',140,72,680,28,16,color(.769,.710,.992,1));call(versionLabel,'SetJustification',1)
  -- Huy hiệu KEY TRỰC TUYẾN nhỏ gọn góc phải kèm ô đèn LED xanh/đỏ nhấp nháy
  rect(760,24,174,30,color(.095,.072,.180,.96),6,true)
  rect(760,24,174,1,color(.545,.361,.965,.55),7);rect(760,53,174,1,color(.545,.361,.965,.55),7)
  statusHalo=rect(770,32,14,14,color(.10,.95,.36,.32),7)
  statusLed=rect(772,34,10,10,color(.10,.95,.36,1),8)
  local badge=caption('KEY TRỰC TUYẾN',790,31,138,20,13,color(.88,.86,.98,1));call(badge,'SetJustification',0)
  rect(32,138,4,20,color(.545,.361,.965,1),6)
  caption('KEY CỦA BẠN',44,136,400,26,17,color(.769,.710,.992,1))
  -- A non-focusable hit target only; no Android editable/IME widget is created.
  field=new('Button');call(field,'SetVisibility',0);call(field,'SetIsEnabled',true);call(field,'SetIsFocusable',false)
  call(field,'SetRenderOpacity',0);call(field,'SetBackgroundColor',color(1,1,1,0));pcall(function()field.BackgroundColor=color(1,1,1,0)end)
  call(field,'SetTouchMethod',0);call(field,'SetClickMethod',0);place(field,32,178,772,74,15);buttons[#buttons+1]=field
  rect(31,177,774,76,color(.545,.361,.965,.68),11,true)
  rect(32,178,772,74,color(.078,.058,.148,.98),12,true)
  rect(34,188,4,54,color(.68,.52,1,1),13)
  keyDisplay=caption('',48,193,740,52,24,color(.97,.96,1,1));displayValue()
  local buildKeyboard
  showKeyboard=function(value)
   if current.busy or value==keyboardOpen then return end
   if value and not keyboardBuilt then buildKeyboard();keyboardBuilt=true end
   keyboardOpen=value
   for _,b in ipairs(normalButtons)do call(b,'SetVisibility',keyboardOpen and 1 or 0)end
   for _,d in ipairs(normalDecor)do call(d,'SetVisibility',keyboardOpen and 1 or 3)end
   for _,b in ipairs(keyButtons)do call(b,'SetVisibility',keyboardOpen and 0 or 1)end
   setHint(keyboardOpen and 'Nhập key, chọn XONG rồi Đăng nhập.'or 'Chọn Đăng nhập để xác thực key.')
  end
  toggleKeyboard=function()showKeyboard(not keyboardOpen)end
  button('ABC',820,178,108,74,toggleKeyboard,false,'always')
  local activate=input.add('key_field',field,{x=32,y=178,w=772,h=74},queued(openKeyboard),function()return not current.busy end)
  bind(field,'OnClicked',activate)
  hint=caption('Sao chép key rồi chọn Dán và đăng nhập.',32,262,896,38,17,color(.72,.69,.86,1))
  progressTrack=rect(32,573,896,6,color(.14,.11,.25,1),13)
  progressFill,progressSlot=rect(32,573,0,6,color(.545,.361,.965,1),14)
  button('DÁN KEY',32,326,280,62,function()paste(false)end)
  button('DÁN VÀ ĐĂNG NHẬP',328,326,600,62,function()local key=paste(false);if key then submit(key)end end)
  local remember,rememberLabel
  remember,rememberLabel=button((remembered and 'BẬT'or 'TẮT')..' | GHI NHỚ KEY',32,408,896,46,function()
   remembered=not remembered;rememberLabel:SetText((remembered and 'BẬT'or 'TẮT')..' | GHI NHỚ KEY');if not remembered then saveKey(nil)end
  end);font(rememberLabel,19)
  button('ĐĂNG NHẬP',32,472,896,64,function()submit()end,true)
  local function editKey(value)
   local key=fieldValue()
   if value=='XÓA 1'then key=key:sub(1,-2)elseif value=='XÓA HẾT'then key=''elseif value=='XONG'then toggleKeyboard();return elseif #key<96 then key=key..value end
   setDraft(key)
  end
  buildKeyboard=function()
   local rows={'1234567890','QWERTYUIOP','ASDFGHJKL-','ZXCVBNM'}
   for row,letters in ipairs(rows)do
    local keys={};for i=1,#letters do keys[#keys+1]=letters:sub(i,i)end
    if row==4 then keys[#keys+1]='XÓA 1';keys[#keys+1]='XÓA HẾT';keys[#keys+1]='XONG'end
    for col,value in ipairs(keys)do
     local key=value;local b,l=button(key,32+(col-1)*90,318+(row-1)*55,84,48,function()editKey(key)end,false,'keyboard');font(l,#key>1 and 15 or 24)
    end
   end
  end
  label=caption('',32,546,896,36,18,color(.96,.57,.66))
  assert(call(owner,'AddToViewport',2147483000),'LOGIN_ADD_TO_VIEWPORT_FAILED')
  lastError=''
  if draft==''and not automaticPaste then automaticPaste=true;paste(true)end
 end
 local function fit()
  local layout=resolve('WidgetLayoutLibrary');if not layout then return end
  local ok,size=pcall(layout.GetViewportSize,world);if not ok or not size then return end
  local good,dpi=pcall(layout.GetViewportScale,world);if not good or type(dpi)~='number'or dpi<=0 then dpi=1 end
  local vw,vh=size.X/dpi,size.Y/dpi
  local scale=math.min(vw*.68/WIDTH,vh*.76/HEIGHT)
  local key=size.X..':'..size.Y..':'..dpi;if key==fitKey then return end;fitKey=key
  view={width=size.X,height=size.Y,pixelScale=dpi*scale,left=(size.X-WIDTH*dpi*scale)/2,top=(size.Y-HEIGHT*dpi*scale)/2}
  call(owner,'SetDesiredSizeInViewport',vec(WIDTH,HEIGHT));call(owner,'SetAlignmentInViewport',vec(.5,.5));call(owner,'SetPositionInViewport',vec(vw/2,vh/2),false)
  call(owner,'SetRenderTransformPivot',vec(.5,.5));call(owner,'SetRenderScale',vec(scale,scale))
 end
 function self.status(value)current=value end
 local function applyStatus()
  local message=current.message or ''
  local percent=type(current.load_percent)=='number'and math.max(0,math.min(100,math.floor(current.load_percent)))or nil
  if percent then message=(percent==100 and 'Đã tải xong.'or 'Đang tải…')..' '..percent..'%'end
  if label and lastMessage~=message then label:SetText(message);lastMessage=message end
  local version='Phiên bản menu: '..(current.menu_version or '—')
  if versionLabel and lastVersion~=version then versionLabel:SetText(version);font(versionLabel,#version>65 and 16 or 19);lastVersion=version end
  local progress=percent or -1
  if progressSlot and lastProgress~=progress then
   local visible=percent~=nil
   call(progressTrack,'SetVisibility',visible and 3 or 1);call(progressFill,'SetVisibility',visible and 3 or 1)
   progressSlot:SetSize(vec(896*(percent or 0)/100,6));lastProgress=progress
  end
  local busy=current.busy==true
  if busy~=lastBusy then
   if hint then hint:SetText(busy and 'Vui lòng chờ trong giây lát.'or 'Dán key hoặc nhập lại để tiếp tục.')end
   for _,b in ipairs(buttons)do call(b,'SetIsEnabled',not busy)end
   if field then call(field,'SetIsEnabled',not busy)end;lastBusy=busy
  end
 end
 function self.tick(dt)
  if closed then return end;t=t+(dt or .1)
  if current.phase=='active'then if owner then clear()end;return end
  if handedOff and current.phase~='opening'and current.phase~='complete'then clear()end
  local getWorld=read(host,'GetWorld');if type(getWorld)~='function'then return end
  local ok,currentWorld=pcall(getWorld)
  if not ok or not currentWorld then if owner then clear()end;return end
  if owner and world~=currentWorld then clear()end
  if not owner then
   if pending and t-(self.pendingAt or t)>10 then pending=false;classTicket=classTicket+1;retryAt=t+1 end
   requestClass();if not classObject or t<retryAt then return end
   local good,err=pcall(mount,currentWorld);if not good then lastError=tostring(err);clear();retryAt=t+2;return end
  end
  if t>=fitAt then pcall(fit);fitAt=t+.5 end
  if (current.phase=='opening'or current.phase=='complete')and not handedOff then
   -- The progress view stays visible, but owns no input when the menu starts.
   releaseInput();handedOff=true;call(root,'SetVisibility',3);call(owner,'SetVisibility',3)
  end
  local ready=actions;actions={};normalQueued=false
  for _,action in ipairs(ready)do
   if action.stamp==generation and not current.busy then
    local good=pcall(action.run);if not good then lastError='LOGIN_ACTION_FAILED'end
   end
  end
  local blink=math.floor(t*1.8)%2==0
  if statusLed and blink~=ledState then
   ledState=blink
   call(statusLed,'SetBrushColor',blink and color(.10,.95,.36,1)or color(.96,.10,.20,1))
   if statusHalo then call(statusHalo,'SetBrushColor',blink and color(.10,.95,.36,.32)or color(.96,.10,.20,.32))end
  end
  if keyDisplay and not current.busy then displayValue()end
  applyStatus();if input then input.slowTick(dt or .1)end
 end
 function self.error()return lastError end
 function self.diagnostics()return{build='LOGIN_PROGRESS_V17',entry_mode='menu_keypad',key_length=#draft,keyboard_open=keyboardOpen,manual=preferences.manual==true,rounded=rounded,round_mode=roundGeometry>0 and(roundTexture>0 and 'mixed'or 'geometry')or(roundTexture>0 and 'texture'or 'none'),round_error=roundError,round_texture=roundTexture,round_geometry=roundGeometry,queued_actions=#actions,host='viewport',clipboard=clipboardPath,clipboard_state=clipboardState,clipboard_api=clipboardApi,clipboard_return=clipboardReturn,width=WIDTH,height=HEIGHT,visible=owner~=nil,handoff_ready=handedOff,load_percent=current.load_percent,menu_version=current.menu_version,input=input and input.diagnostics()or {mode='inactive'}}end
 function self.close()closed=true;classTicket=classTicket+1;clear()end
 return self
end
return UI
