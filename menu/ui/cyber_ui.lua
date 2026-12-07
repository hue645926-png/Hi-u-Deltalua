-- NVHMOD V1: red/black/gold UI skin around the preserved native control API.
-- build-menu-source.py inserts the original factory from menu/core.lua into original() below.
local function factory(api,assets)
 local function original(a,b)return _ENV end
 assets.cyber_core=readAsset("cyber/core.png")
 assets.cyber_card=readAsset("cyber/card.png")
 local fx={time=0,elapsed=0,openTime=0,frames=0,hover={},sections={},groups={},buttonPages={},page=nil,home=nil,fonts=setmetatable({},{__mode='k'}),controls=setmetatable({},{__mode='k'}),slots=setmetatable({},{__mode='k'})}
 fx.ownerGroups=setmetatable({},{__mode='k'})
 local rawColor=api.color
 local function color(r,g,b,a)return rawColor(r,g,b,a or 1)end
 local RED=color(.86,.009,.035);local GOLD=color(1,.57,.10)
 local WHITE=color(.92,.91,.89);local DARK=color(.018,.004,.010)
 local function call(object,name,...)
  if object==nil then return false end
  return api.call(object,name,...)
 end
 local styled={};for k,v in pairs(api)do styled[k]=v end
 local function font(widget,size)
  size=math.max(14,math.floor(size+.5))
  local ok=api.call(widget,'SetFontSize',size)
  if not ok then pcall(function()local f=widget.Font;f.Size=size;widget:SetFont(f)end)end
  api.call(widget,'SetRenderScale',api.vec(1,1))
  fx.fonts[widget]={size=size,scale=1}
 end
 styled.call=function(widget,name,...)
  if name=='SetFontSize'then fx.fonts[widget]={size=28,scale=1}end
  if name=='SetRenderScale'and fx.fonts[widget]then
   local scale=...;local x=api.read(scale,'X')or 1
   font(widget,28*x);return true
  end
  return api.call(widget,name,...)
 end
 styled.color=function(r,g,b,a)
  if g>r*1.2 and b>r*1.2 then
   if g>.10 then return color(.78,.008,.025,a)end
   if g>.025 then return color(.20,.012,.027,a)end
   return color(.018,.007,.015,a)
  end
  return rawColor(r,g,b,a)
 end
 local ui=original(styled,assets)
 local function cleanText(value)
  return tostring(value or ''):gsub('：',': '):gsub('％','%%'):gsub('（','('):gsub('）',')')
 end
 local nativeText=ui.text
 ui.text=function(value,size,tint,center)
  value=cleanText(value)
  local inCard=fx.buildId and fx.buildId~=6
  local widget=nativeText(value,inCard and math.min(size or 23,22)or size,tint,center)
  call(widget,'SetAutoWrapText',false);call(widget,'SetWrapTextAt',0)
  fx.controls[widget]={kind='text',label=tostring(value or ''),size=inCard and 22 or(size or 20),groupId=fx.buildId}
  fx.layoutDirty=true
  return widget
 end
 local function owningGroup(widget)
  for _=1,24 do
   if not widget then return end
   if fx.ownerGroups[widget]then return fx.ownerGroups[widget]end
   local ok,parent=call(widget,'GetParent');if not ok then return end;widget=parent
  end
 end
 local nativeSetText=ui.setText
 ui.setText=function(widget,value)
  value=cleanText(value)
  local meta=fx.controls[widget]
  if meta and meta.label~=tostring(value)then
   meta.label=tostring(value)
   local group=owningGroup(widget)or fx.groups[meta.groupId];if group then group.dirty=true end
  end
  return nativeSetText(widget,value)
 end
 local function place(parent,w,x,y,width,height,z)
  local slot=parent:AddChildToCanvas(w)
  slot:SetPosition(api.vec(x,y));slot:SetSize(api.vec(width,height));slot:SetZOrder(z or 5)
  return slot
 end
 local function passive(w)
  call(w,'SetVisibility',api.visibility.HitTestInvisible)
  return w
 end
 local function line(parent,x,y,w,h,tint,z)
  local widget=api.new('Border');call(widget,'SetPadding',api.margin(0,0,0,0));call(widget,'SetBrushColor',tint)
  passive(widget);return widget,place(parent,widget,x,y,w,h,z)
 end
 local function addText(parent,text,x,y,w,h,size,tint)
  local widget=ui.text(text,size or 20,tint or WHITE,false)
  passive(widget);place(parent,widget,x,y,w,h,8);return widget
 end
 local function bindHover(button,face,isNav)
  local item={button=button,face=face,target=0,value=0,nav=isNav};fx.hover[#fx.hover+1]=item
  if isNav then fx.navHover[#fx.navHover+1]=item end
  if not isNav and fx.buildId and fx.groups[fx.buildId]then
   local group=fx.groups[fx.buildId];group.hover[#group.hover+1]=item
  end
  api.bind(button,'OnHovered',function()item.target=1 end)
  api.bind(button,'OnUnhovered',function()item.target=0 end)
 end
 local nativeButton=ui.button
 ui.button=function(...)
  local b,t=nativeButton(...);local data=ui.buttons[b]
  if data then bindHover(b,data.face)end
  local parent=t:GetParent()
  if parent then
   t:RemoveFromParent();local holder=api.new('Overlay')
   local slot=holder:AddChildToOverlay(t);call(slot,'SetHorizontalAlignment',0);call(slot,'SetVerticalAlignment',2)
   api.fill(parent,holder,12,6,12,6,2)
  end
  call(t,'SetAutoWrapText',true);call(t,'SetJustification',1)
  fx.controls[b]={kind='button',text=t,label=tostring((...)),size=20}
  return b,t
 end
 local nativeToggle=ui.toggle
 ui.toggle=function(label,getter,setter)
  local button,refresh=nativeToggle(label,getter,setter)
  fx.controls[button]={kind='toggle',label=tostring(label),size=21}
  return button,refresh
 end
 local nativeMount=ui.mount
 ui.mount=function(...)
  local canvas,drag,body=nativeMount(...)
  fx.title=ui.title
  fx.canvas=canvas;fx.body=body;fx.openTime=0;fx.elapsed=0;fx.hover={};fx.navHover={};fx.sections={};fx.groups={};fx.buttonPages={};fx.bootReady=nil
  fx.ownerGroups=setmetatable({},{__mode='k'});fx.layoutDirty=true
  call(canvas,'SetRenderTransformPivot',api.vec(.5,.5))
  call(canvas,'SetRenderOpacity',0)
  fx.scan,fx.scanSlot=line(canvas,244,110,1004,2,color(.85,.015,.04,.12),12)
  fx.pulse=line(canvas,1248,112,3,685,RED,12)
  fx.glitchA,fx.glitchASlot=line(canvas,256,79,130,2,GOLD,13)
  fx.glitchB,fx.glitchBSlot=line(canvas,365,83,62,1,RED,13)
  -- Keep the native title/footer; extra labels used to overlap their reserved space.
  fx.bootText=nil
  _ENV.NVHMOD_CYBER_UI=fx
  return canvas,drag,body
 end
 local nativeNav=ui.nav
 ui.nav=function(parent,label,index,callback)
  fx.buildId=parent;fx.groups[parent]={id=parent,sections={},hover={}}
  local button=nativeNav(parent,label,index,callback)
  fx.buttonPages[button]=parent
  local glow=line(ui.canvas,16,166+index*90+72,198,2,GOLD,7)
  call(glow,'SetRenderOpacity',0)
  bindHover(button,glow,true);fx.navHover[#fx.navHover].label=label
  return button
 end
 local nativeSelect=ui.selectNav
 ui.selectNav=function(button,selected)
  local result=nativeSelect(button,selected)
  if selected and result then
   local item=ui.navItems[button]
   fx.page=item and item.value;fx.pageId=fx.buttonPages[button];fx.sections=fx.groups[fx.pageId]and fx.groups[fx.pageId].sections or {};fx.pageFade=0
   if item and ui.title then ui.setText(ui.title,item.value)end
   fx.hover={};for _,hover in ipairs(fx.navHover)do fx.hover[#fx.hover+1]=hover end
   local group=fx.groups[fx.pageId];if group then for _,hover in ipairs(group.hover)do fx.hover[#fx.hover+1]=hover end end
   if fx.heroContainer then call(fx.heroContainer,'SetVisibility',fx.pageId==6 and api.visibility.HitTestInvisible or api.visibility.Collapsed)end
   if item then call(item.title,'SetShadowColorAndOpacity',RED);call(item.title,'SetShadowOffset',api.vec(1,0))end
  end
  return result
 end
 local function children(widget)
  local out={};local ok,count=call(widget,'GetChildrenCount')
  if ok then for i=0,count-1 do local good,child=call(widget,'GetChildAt',i);if good and child then out[#out+1]=child end end end
  return out
 end
 local function slotValue(slot,name,default)
  local ok,value=call(slot,'Get'..name);if ok and value~=nil then return value end
  return api.read(slot,name)or default
 end
 local function fillSize(slot)
  local cls=api.resolve('SlateChildSize');local size=cls();size.SizeRule=1;size.Value=1
  call(slot,'SetSize',size)
 end
 local function top(slot)
  call(slot,'SetHorizontalAlignment',0);call(slot,'SetVerticalAlignment',1)
 end
 local function prepareColumns(group)
  if group.layout then return end
  group.layout=api.new('HorizontalBox');group.columns={api.new('VerticalBox'),api.new('VerticalBox')}
  for _,column in ipairs(group.columns)do
   local slot=group.layout:AddChildToHorizontalBox(column);fillSize(slot);top(slot)
  end
  api.grid(group.root,group.layout,0,0,2,api.margin(0,0,0,0));top(group.layout.Slot)
 end
 local nativeSection=ui.section
 ui.section=function(parent,row,title)
  local group=fx.groups[fx.buildId]
  if not group then return nativeSection(parent,row,title)end
  if not group.root then group.root=parent end
  if parent~=group.root then return nativeSection(parent,row,title)end
  local index=#group.sections;local card=api.new('Overlay');call(card,'SetVisibility',api.visibility.SelfHitTestInvisible)
  local background=ui.image('cyber_card',nil,false);passive(background)
  pcall(function()
   local brush=background.Brush;brush.ImageSize=api.vec(1,1);background:SetBrush(brush)
  end)
  local bgSlot=card:AddChildToOverlay(background)
  call(bgSlot,'SetHorizontalAlignment',0);call(bgSlot,'SetVerticalAlignment',0)
  local grid=api.new('GridPanel');local gridSlot=card:AddChildToOverlay(grid)
  call(gridSlot,'SetHorizontalAlignment',0);call(gridSlot,'SetVerticalAlignment',0)
  call(grid,'SetColumnFill',0,1);call(grid,'SetColumnFill',1,1)
  local contents=api.new('GridPanel');call(contents,'SetColumnFill',0,1);call(contents,'SetColumnFill',1,1)
  local open=true
  local header,headerText=ui.button(title,function()
   open=not open;call(contents,'SetVisibility',open and api.visibility.SelfHitTestInvisible or api.visibility.Collapsed)
  end,66)
  local appearance=ui.buttons[header];if appearance then call(appearance.face,'SetColorAndOpacity',RED)end
  api.grid(grid,header,0,0,2,api.margin(4,4,4,6))
  api.grid(grid,contents,1,0,2,api.margin(12,2,12,16))
  top(header.Slot);top(contents.Slot)
  call(parent,'SetColumnFill',0,1);call(parent,'SetColumnFill',1,1)
  prepareColumns(group)
  local column=index%2;local slot=group.columns[column+1]:AddChildToVerticalBox(card)
  top(slot);call(slot,'SetPadding',api.margin(6,6,6,12))
  group.sections[#group.sections+1]={card=card,header=header,body=contents,column=column,row=math.floor(index/2),title=title}
  fx.ownerGroups[contents]=group;fx.ownerGroups[header]=group;fx.ownerGroups[card]=group
  group.dirty=true
  return contents
 end
 local function fitTree(widget,width,seen)
  if not widget or seen[widget]then return end;seen[widget]=true
  local meta=fx.controls[widget]
  if meta and meta.kind=='button'then
   local textMeta=fx.controls[meta.text];local label=textMeta and textMeta.label or meta.label
   local length=(utf8 and utf8.len and utf8.len(label))or #label
   local available=math.max(40,width-24);local size=math.min(20,math.max(15,math.floor(available/math.max(1,length)*1.65)))
   font(meta.text,size);call(meta.text,'SetWrapTextAt',available);call(meta.text,'SetAutoWrapText',true)
   meta.width=width;meta.wrap=available;return
  end
  if meta and meta.kind=='text'then
   call(widget,'SetWrapTextAt',math.max(60,width-8));call(widget,'SetAutoWrapText',true)
   meta.width=width;return
  end
  local list=children(widget);local columns=0
  for _,child in ipairs(list)do local s=child.Slot
   local c=slotValue(s,'Column',nil);if c~=nil then columns=math.max(columns,c+slotValue(s,'ColumnSpan',1))end
  end
  for _,child in ipairs(list)do
   local w=width
   if columns>0 and slotValue(child.Slot,'Column',nil)~=nil then w=width*slotValue(child.Slot,'ColumnSpan',1)/columns-12 end
   fitTree(child,math.max(50,w),seen)
  end
 end
 local function normalizeGroup(group)
  local n=#group.sections;if n==0 then return end
  local single=n==1;call(group.columns[2],'SetVisibility',single and api.visibility.Collapsed or api.visibility.SelfHitTestInvisible)
  local heights={0,0}
  for _,section in ipairs(group.sections)do
   local rows=children(section.body);local uniqueRows={}
   for _,widget in ipairs(rows)do
    local s=widget.Slot;local old=fx.slots[widget]
    if not old then old={row=slotValue(s,'Row',0),column=slotValue(s,'Column',0),span=slotValue(s,'ColumnSpan',1)};fx.slots[widget]=old end
    local row=single and old.row or old.row*2+(old.span==1 and old.column or 0)
    call(s,'SetRow',row);call(s,'SetColumn',single and old.column or 0);call(s,'SetColumnSpan',single and old.span or 2);top(s)
    uniqueRows[row]=true
   end
   local column=single and 0 or(heights[1]<=heights[2]and 0 or 1)
   if section.column~=column or section.card:GetParent()~=group.columns[column+1]then
    section.card:RemoveFromParent();local slot=group.columns[column+1]:AddChildToVerticalBox(section.card);top(slot);call(slot,'SetPadding',api.margin(6,6,6,12))
   end
   section.column=column;section.fullWidth=single;section.contentWidth=single and 896 or 420
   local rowCount=0;for _ in pairs(uniqueRows)do rowCount=rowCount+1 end
   heights[column+1]=heights[column+1]+90+rowCount*58
   fitTree(section.body,section.contentWidth,{})
   fitTree(section.header,single and 920 or 444,{})
  end
  group.columnHeights=heights;group.normalized=true;group.dirty=false
 end
 local nativeHome=ui.home
 ui.home=function(...)
  local results=table.pack(nativeHome(...))
  local container=api.new('CanvasPanel');passive(container);fx.heroContainer=container
  place(ui.body,container,14,220,432,365,1)
  local hero=passive(ui.image('cyber_core',nil,false))
  fx.home=hero;place(container,hero,0,0,432,365,1)
  addText(container,'NVHMOD',26,6,360,45,30,GOLD)
  addText(container,'GIAO DIỆN ĐIỀU KHIỂN // V1',26,328,385,28,18,WHITE)
  fx.heroBar,fx.heroBarSlot=line(container,21,309,90,2,RED,3)
  return table.unpack(results,1,results.n)
 end
 local nativeTick=ui.tick
 ui.tick=function(dt)
  nativeTick(dt)
  if not fx.canvas or not ui.canvas then return end
  local step=math.max(0,math.min(tonumber(dt)or .016,.1));fx.time=fx.time+step;fx.elapsed=fx.elapsed+step
  if fx.elapsed<1/30 then return end
  step=fx.elapsed;fx.elapsed=0;fx.frames=fx.frames+1;fx.openTime=fx.openTime+step
  if fx.frames%6==0 then
   for _,group in pairs(fx.groups)do
    local signature=0;for _,section in ipairs(group.sections)do signature=signature+#children(section.body)end
    if fx.layoutDirty or group.dirty or signature~=group.signature then normalizeGroup(group);group.signature=signature end
   end
   fx.layoutDirty=false
  end
  local opening=math.min(1,fx.openTime/.22);local ease=1-(1-opening)^3
  call(fx.canvas,'SetRenderOpacity',ease);call(fx.canvas,'SetRenderScale',api.vec(.975+.025*ease,.975+.025*ease))
  if fx.pageFade then fx.pageFade=math.min(1,fx.pageFade+step/.14);call(fx.body,'SetRenderOpacity',fx.pageFade)end
  call(fx.scanSlot,'SetPosition',api.vec(244,110+(fx.time%5.5)/5.5*686))
  call(fx.pulse,'SetRenderOpacity',.42+.26*math.sin(fx.time*2))
  local glitch=fx.time%6.2>6.05
  call(fx.glitchA,'SetRenderOpacity',glitch and .95 or .3)
  call(fx.glitchASlot,'SetPosition',api.vec(256+(glitch and 8 or 0),79))
  call(fx.glitchB,'SetRenderOpacity',glitch and .8 or .15)
  for _,item in ipairs(fx.hover)do
   item.value=item.value+(item.target-item.value)*math.min(1,step*15)
   call(item.face,'SetRenderOpacity',item.nav and item.value or (.72+.28*item.value))
  end
  if fx.heroBarSlot and fx.pageId==6 then
   call(fx.heroBarSlot,'SetPosition',api.vec(21+(fx.time%3)/3*270,309))
  end
 end
 local nativeClear=ui.clear
 ui.clear=function()
  fx.canvas=nil;fx.body=nil;fx.home=nil;fx.sections={};fx.hover={};fx.navHover={};fx.groups={};fx.buttonPages={};fx.bootReady=nil;fx.heroBarSlot=nil;fx.heroContainer=nil
  fx.ownerGroups=setmetatable({},{__mode='k'})
  return nativeClear()
 end
 return ui
end
return factory
