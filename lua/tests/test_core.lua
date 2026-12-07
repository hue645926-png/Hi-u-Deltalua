local iconFile=assert(io.open(assert(arg[3]),'rb'));local expectedIcon=iconFile:read('*a');iconFile:close()
local seenIcon=false
local here=arg[0]:match('^(.*[/])')or ''
local e=dofile(here..'floating_ui_fixture.lua')();local n=0
local function check(v,msg)n=n+1;assert(v,msg or 'failed')end
e.NVHMOD_KEY_PASSED=true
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
e.CoHttpRequest=function()error('network forbidden')end;e.HttpRequest=e.CoHttpRequest
local bridge,state
if arg[4]then
 local function readActual(path)local f=assert(io.open(path,'rb'));local data=f:read('*a');f:close();return data end
 e.NVHMOD_RUNTIME_ROOT='/DFM/'
 e.files['/DFM/卡密验证.h']=readActual(assert(arg[5]))
 e.files['/DFM/BusinessEntrance/30']=readActual(arg[1])
 e.files['/DFM/BusinessEntrance/31']=readActual(arg[2])
 e.load=function(bytes,name,mode,target)return load(bytes,name,mode,target or e)end
 local boot=assert(loadfile(arg[4],'b',e))()
 check(boot.phase=='loaded','fresh DFM loader starts actual adapter')
 state=e.NVHMOD_V1_STATE
 check(state~=nil,'actual adapter exposes V1 state')
 bridge={new=state.new}
else
 bridge=assert(loadfile(assert(arg[1]),'bt',e))()
 local factory=assert(loadfile(assert(arg[2]),'b',e))()
 state=bridge.new({host=e,root='/DFM/',factory=factory,isAuthorized=function()return true end})
end
e.runJobs(0.5);state.report()
check(state.error==nil,'initializer error: '..tostring(state.error))
check(state.environment.ASGA8_20260926_ERROR==nil,'runtime error: '..tostring(state.environment.ASGA8_20260926_ERROR))
check(state.runtime and state.runtime.ready,'V1 runtime ready')
check(state.gateIntercepted,'original gate payload replaced by existing NVHMOD authorization')
check(state.environment.NVHMOD_KEYOK==true,'validated parent key controls V1')
check(state.networkCalls==0,'no network key request')
check(state.mapPath('/private/var/mobile/Containers/Data/Application/0/Documents/vstool3_config.ini')=='/DFM/vstool3_config.ini','Android config path mapped')
e.frames(120);state.report()
local launcher
for _,w in ipairs(e.widgets)do
 if w.kind=='Button'and w.OnClicked and next(w.OnClicked.handlers)then launcher=w;break end
end
check(launcher~=nil,'original floating launcher created')
local beforeOpen=#e.widgets
launcher.OnClicked:emit();e.frames(500);state.report()
check(state.runtime.floating_error==nil,'native V1 menu build failed: '..tostring(state.runtime.floating_error))
check(#e.widgets>beforeOpen+100,'floating launcher builds complete native menu')
check(state.runtime.last_error==nil,'main native V1 tick has no error')
check(state.networkCalls==0,'opening native menu does not contact license server')
check(state.environment.EHorizontalAlignment.HAlign_Fill==0,'missing enum globals resolved from UE')
check(e.files['/DFM/NVHMOD_V1_STATUS.txt']:find('runtime_ready=true',1,true),'status report written')
local oldBrand=false;local nvhLabels=0
for _,w in ipairs(e.widgets)do
 if w.text then
  if w.text:lower():find('h4rry',1,true)then oldBrand=true end
  if w.text:find('NVHMOD',1,true)then nvhLabels=nvhLabels+1 end
 end
end
check(not oldBrand,'all visible menu strings use new branding')
check(nvhLabels>=3,'NVHMOD header, overview and footer present')
check(seenIcon,'native converter receives embedded NVHMOD icon')
local theme=state.environment.NVHMOD_CYBER_UI
check(theme and theme.frames>0,'cyber UI runs on native menu tick')
check(#theme.navHover>=3,'cyber navigation buttons preserve native actions')
local t=theme.time;local frames=theme.frames
e.frames(4)
check(theme.time>t and theme.frames>frames,'scan and border animation advances')
local hover=theme.navHover[2]
hover.button.OnHovered:emit();e.frames(8)
check(hover.value>.9,'navigation hover animates toward highlight')
hover.button.OnUnhovered:emit();e.frames(8)
check(hover.value<.05,'navigation hover returns to idle')
theme.navHover[3].button.OnClicked:emit();e.frames(500)
check(state.runtime.floating_error==nil,'AIM page opens without UI error: '..tostring(state.runtime.floating_error))
check(#theme.sections>=2,'AIM uses grouped settings cards; page='..tostring(theme.page)..' cards='..#theme.sections..' error='..tostring(state.runtime.last_error)..' float='..tostring(state.runtime.floating_error))
check(theme.sections[1].column==0 and theme.sections[2].column==1,'settings groups use two columns')
local aimGroup=theme.groups[3]
check(theme.sections[1].card:GetParent()==aimGroup.columns[1]and theme.sections[2].card:GetParent()==aimGroup.columns[2],'cards use independent vertical columns')
local section=theme.sections[1]
check(section.card.visibility==4,'card keeps controls interactive')
section.header.OnClicked:emit()
check(section.body.visibility==1,'section header collapses settings')
section.header.OnClicked:emit()
check(section.body.visibility==4,'section header reopens settings')
check(theme.heroContainer.visibility==1,'home artwork hides on settings pages')
for _,item in ipairs(theme.navHover)do
 item.button.OnClicked:emit();e.frames(80)
 check(state.runtime.floating_error==nil and state.runtime.last_error==nil,'tab opens: '..tostring(item.label))
 check(theme.title:GetText()==item.label,'header matches active tab')
end
local singlePages=0;local aligned=true;local spans=true;local widths=true
for id,group in pairs(theme.groups)do
 if #group.sections>0 then
  if #group.sections==1 then
   singlePages=singlePages+1
   widths=widths and group.sections[1].fullWidth and group.sections[1].contentWidth>=860 and group.columns[2].visibility==1
  else
   widths=widths and group.columns[1].Slot.Size.SizeRule==1 and group.columns[2].Slot.Size.SizeRule==1
  end
  for _,card in ipairs(group.sections)do
   aligned=aligned and card.card.Slot.VerticalAlignment==1 and card.header.Slot.VerticalAlignment==1 and card.body.Slot.VerticalAlignment==1
   if #group.sections>1 then for _,child in ipairs(card.body.children)do spans=spans and child.Slot.ColumnSpan==2 and child.Slot.Column==0 end end
  end
 end
end
check(singlePages>=2 and widths,'ESP/FPS single-group pages use all available width; multi-group columns share width')
check(aligned,'all cards and card contents align at the top')
check(spans,'half-width cards stack complete controls without squeezing label/switch pairs')
local realFonts=true;local fittedButtons=0;local wrapped=true
for widget,meta in pairs(theme.fonts)do realFonts=realFonts and meta.scale==1 and widget.RenderScale.X==1 and widget.Font.Size>=14 end
for widget,meta in pairs(theme.controls)do
 if meta.kind=='button'and meta.width then
  fittedButtons=fittedButtons+1;wrapped=wrapped and meta.wrap<=meta.width-20 and meta.text.AutoWrapText==true and meta.text.Slot.VerticalAlignment==2
 end
end
check(realFonts,'font measurement and rendering use the same real font size')
check(fittedButtons>20 and wrapped,'button labels wrap inside centered content with reserved padding')
local hud=state.environment.NVHMOD_LAUNCHER_STATE
check(hud and hud.width>=500,'launcher is enlarged for descriptive counters')
check(hud.humanLabel:find('NGƯỜI: ',1,true)==1 and hud.botLabel:find('BOT: ',1,true)==1,'launcher uses full human/bot captions')
check(hud.humanSlot.Position.X+hud.humanSlot.Size.X<hud.botSlot.Position.X,'human and bot label bounds do not overlap')
check(hud.hitSlot.Size.X>=hud.width and hud.hitSlot.Size.Y>=76,'whole enlarged launcher remains clickable')
launcher.OnClicked:emit();e.frames(20)
local stoppedFrames=theme.frames;e.frames(60)
check(theme.frames==stoppedFrames,'cyber animation pauses while menu is closed')
launcher.OnClicked:emit();e.frames(60)
check(theme.frames>stoppedFrames,'cyber animation resumes when menu reopens')
local oldVersion=false
for _,w in ipairs(e.widgets)do if w.text and w.text:lower():find('v11',1,true)then oldVersion=true end end
check(not oldVersion,'all displayed version labels use V1')
if arg[6]then
 local function quote(s)return '"'..tostring(s):gsub('\\','\\\\'):gsub('"','\\"'):gsub('\n','\\n'):gsub('\r','\\r'):gsub('\t','\\t')..'"'end
 local function json(v)
  local kind=type(v);if kind=='string'then return quote(v)elseif kind=='number'or kind=='boolean'then return tostring(v)elseif kind=='nil'then return 'null'end
  local out={};for key,value in pairs(v)do out[#out+1]=quote(key)..':'..json(value)end;return '{'..table.concat(out,',')..'}'
 end
 local function snapshot(w,depth)
  if depth>15 then return {}end
  local meta=theme.controls[w];local node={kind=w.kind,label=meta and meta.label,size=w.Font and w.Font.Size or 20,control=meta and meta.kind,width=meta and meta.width,wrap=meta and meta.wrap,children={}}
  if meta and (meta.kind=='toggle'or meta.kind=='button')then
   if meta.text then node.label=theme.controls[meta.text]and theme.controls[meta.text].label or meta.label;node.size=meta.text.Font.Size end
   return node
  end
  if w.kind=='DFTextBlock'or w.kind=='TextBlock'then node.label=w.text or node.label end
  local height=rawget(w,'SetHeightOverride_args');if height then node.height=height[1]end
  for i,child in ipairs(w.children or {})do
   local value=snapshot(child,depth+1);local slot=child.Slot
   value.row=slot and slot.Row or 0;value.column=slot and slot.Column or 0;value.span=slot and slot.ColumnSpan or 1
   node.children[tostring(i)]=value
  end
  return node
 end
 local pages={}
 for id,group in pairs(theme.groups)do
  local page={sections={}};pages[tostring(id)]=page
  for i,section in ipairs(group.sections)do page.sections[tostring(i)]={title=section.title,column=section.column,width=section.contentWidth,full=section.fullWidth,body=snapshot(section.body,0)}end
 end
 local f=assert(io.open(arg[6],'w'));f:write(json({pages=pages,launcher={width=hud.width,height=hud.height,human=hud.humanLabel,bot=hud.botLabel}}));f:close()
end
e.NVHMOD_KEY_PASSED=false
local unauthorized=bridge.new({host=e,root='/DFM/',factory=function()error('must not load without key')end,isAuthorized=function()return false end})
check(unauthorized.phase=='key_required','wrong/missing parent key blocks initializer')
print('V1 adapter PASS: '..n..' assertions ('..arg[1]..')')
