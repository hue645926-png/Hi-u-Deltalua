-- A bounded UMG/viewport mock for executing the exact original UI bytecode.
return function()
 local e=setmetatable({}, {__index=_G});e._G=e
 e.world={};e.instance={};e.jobs={};e.owners={};e.widgets={};e.files={};e.logs={};e.added=0;e.removed=0
 e.require=function(name)error('floating UI must not require game settings: '..name)end
 e.GetWorld=function()return e.world end;e.GetGameInstance=function()return e.instance end
 e.print=function(...)e.logs[#e.logs+1]=table.concat({...},' ')end;e.logerror=e.print
 local function event()
  local v={handlers={},serial=0}
  function v:Add(fn,owner)self.serial=self.serial+1;self.handlers[self.serial]={fn=fn,owner=owner};e.added=e.added+1;return self.serial end
  function v:Remove(handle,owner)
   if type(handle)=='function'then
    for id,h in pairs(self.handlers)do if h.fn==handle and (owner==nil or owner==h.owner)then self.handlers[id]=nil;e.removed=e.removed+1 end end
   elseif self.handlers[handle]then self.handlers[handle]=nil;e.removed=e.removed+1 end
  end
  function v:emit(...)
   local copy={};for _,h in pairs(self.handlers)do copy[#copy+1]=h end
   for _,h in ipairs(copy)do h.fn(...)end
  end
  return v
 end
 e.event=event
 e.FVector2D=function(x,y)return {X=x,Y=y}end
 e.FVector=function(x,y,z)return {X=x,Y=y,Z=z}end
 e.FLinearColor=function(r,g,b,a)return {R=r,G=g,B=b,A=a}end
 e.FMargin=function(l,t,r,b)return {Left=l,Top=t,Right=r,Bottom=b}end
 local geom={AbsoluteToLocal=function(_,v)return v end,GetLocalSize=function()return {X=1280,Y=720}end}
 local make
 make=function(kind)
  local w={kind=kind,children={},Font={Size=24},visibility=0}
  e.widgets[#e.widgets+1]=w
  function w:AddChild(child)
   self.children[#self.children+1]=child;child.parent=self;child.removed=false
   local slot=make('Slot');slot.Content=child;child.Slot=slot;return slot
  end
  w.AddChildToCanvas=w.AddChild
  function w:ClearChildren()for _,v in ipairs(self.children)do v.parent=nil end;self.children={}end
  function w:RemoveFromParent()
   if self.parent then for i,v in ipairs(self.parent.children)do if v==self then table.remove(self.parent.children,i);break end end end
   self.parent=nil;self.removed=true;self.viewport=false
  end
  function w:GetParent()return self.parent end
  function w:GetRootWidget()return self.root end
  function w:GetWidgetFromName(name)return self[name]end
  function w:GetChildrenCount()return #self.children end
  function w:GetChildAt(i)return self.children[i+1]end
  function w:GetCachedGeometry()return geom end
  function w:SetVisibility(v)self.visibility=v end
  function w:GetVisibility()return self.visibility end
  function w:SetText(v)self.text=tostring(v)end
  function w:SetFontSize(v)self.Font.Size=v end
  function w:SetFont(v)self.Font=v end
  function w:GetDesiredSize()
   local count=(utf8 and utf8.len and utf8.len(self.text or ''))or #(self.text or '')
   return{X=math.max(1,count*self.Font.Size*.55),Y=self.Font.Size*1.2}
  end
  if kind=='TextBlock'or kind=='DFTextBlock'then
   function w:SetColorAndOpacity(value)
    self.SetColorAndOpacity_args=table.pack(value)
    if value.__slate then self.textColor=value.SpecifiedColor;self.invalidTextColor=false
    else self.textColor={R=1,G=0,B=1,A=1};self.invalidTextColor=true end
   end
  end
  for _,field in ipairs({'Row','Column','ColumnSpan','Padding','Size','Position','HorizontalAlignment','VerticalAlignment','RenderScale','WrapTextAt','AutoWrapText','AutoSize'})do
   w['Set'..field]=function(self,v)self[field]=v;self['Set'..field..'_args']=table.pack(v)end
   w['Get'..field]=function(self)return self[field]end
  end
  function w:GetText()return self.text or ''end
  if kind=='TitleOwner'then
   function w:AddToViewport(z)self.viewport=true;self.viewportZ=z end
   function w:IsInViewport()return self.viewport==true end
  end
  function w:SetIsEnabled(v)self.enabled=v end
  function w:SetRenderTransformAngle(value)assert(type(value)=='number'and value==value);self.angle=value;self.SetRenderTransformAngle_args=table.pack(value)end
  setmetatable(w,{__index=function(self,key)
   if key=='SetRenderAngle'then return nil end
   if key:match('^Set')or key:match('^Clear')or key=='ForceLayoutPrepass' then
    local fn=function(self,...)self[key..'_args']=table.pack(...)end;rawset(self,key,fn);return fn
   end
  end})
  if kind=='Button'then for _,name in ipairs({'OnClicked','OnPressed','OnReleased','OnHovered','OnUnhovered'})do w[name]=event()end end
  if kind=='Slider'then w.OnValueChanged=event()end
  if kind=='EditableTextBox'then w.OnTextChanged=event();w.OnTextCommitted=event()end
  return w
 end
 e.make=make
 local classes={ESlateVisibility={Visible=0,Collapsed=1,Hidden=2,HitTestInvisible=3,SelfHitTestInvisible=4},
  EWidgetClipping={ClipToBounds=1},Anchors=function()return {}end,SlateChildSize=function()return {}end}
 for _,name in ipairs({'CanvasPanel','Border','Button','EditableTextBox','TextBlock'})do classes[name]=function()return make(name)end end
 classes.Border=function()
  local w=make('Border');w.Background={}
  function w:SetBrush(value)self.Background=value;self.appliedBrush=value;self.SetBrush_args=table.pack(value)end
  function w:SynchronizeProperties()self.appliedBrush=self.Background;self.SynchronizeProperties_args={}end
  return w
 end
 classes.Image=function()
  local w=make('Image');w.Brush={}
  function w:SetBrushFromTextureDynamic(texture,matchSize)assert(type(matchSize)=='boolean','SetBrushFromTextureDynamic requires bMatchSize');self.Brush={ResourceObject=texture}end
  return w
 end
 classes.EPropertyClass={Byte=1};classes.ESlateBrushDrawType={Box=1};classes.Margin=e.FMargin
 classes.SlateColor=function()return{__slate=true}end
 classes.LuaResourceConverter={ConvertTextureFromBin=function(array)
  assert(array.values[1]==137 and array.values[2]==80,'rounding asset is PNG');return{roundedMask=true}
 end}
 e.slua={Array=function()local a={values={}};function a:Add(v)self.values[#self.values+1]=v end;return a end}
 classes.WidgetLayoutLibrary={GetViewportSize=function()return {X=1280,Y=720}end,GetViewportScale=function()return 1 end}
 classes.WidgetBlueprintLibrary={Create=function(world,class)
  local owner=make('TitleOwner');owner.root=make('SizeBox');owner.wtDFTextBlockTitle=make('DFTextBlock')
  owner.root:AddChild(owner.wtDFTextBlockTitle);owner.Line_113=make('Border')
  owner['Set text']=function(self,text)self.wtDFTextBlockTitle:SetText(text)end
  return owner
 end}
 classes.KismetTextLibrary={Conv_StringToText=function(v)return v end,Conv_TextToString=function(v)return tostring(v)end}
 classes.KismetSystemLibrary={GetConsoleVariableFloatValue=function()return 144 end,ExecuteConsoleCommand=function()return true end}
 classes.DFMGameHudDelegates={Get=function()return {OnHandleKeyUpEvent=e.keyEvent}end}
 classes.KismetInputLibrary={GetKey=function(v)return {KeyName=v}end}
 e.keyEvent=event()
 local controller={RegisterTick=function(_,owner)e.owners[owner]=true;return true end,RemoveTick=function(_,owner)e.owners[owner]=nil end}
 e.LuaTickController={Get=function()return controller end}
 e.import=function(name)return classes[name]end
 e.Facade={ResourceManager={AsyncLoadResource=function(_,owner,path,callback)callback({[path]={}})end}}
 e.Timer={DelayCall=function(delay,fn)e.jobs[#e.jobs+1]={delay=delay,fn=fn};return true end}
 e.io={open=function(path,mode)
  if mode=='rb'or mode=='r'then
   if e.files[path]==nil then return nil end
   return {read=function()return e.files[path]end,close=function()return true end}
  elseif mode=='wb'or mode=='w'then
   e.files[path]='';return {write=function(_,s)e.files[path]=e.files[path]..s;return true end,close=function()return true end}
  end
  error('unexpected file mode '..tostring(mode))
 end}
 e.os={rename=function(from,to)e.files[to]=e.files[from];e.files[from]=nil;return true end,clock=os.clock}
 function e.runJobs(delay)
  local pending=e.jobs;e.jobs={}
  for _,j in ipairs(pending)do if not delay or delay==j.delay then j.fn()else e.jobs[#e.jobs+1]=j end end
 end
 function e.frames(n)
  for i=1,n do
   local owners={};for owner in pairs(e.owners)do owners[#owners+1]=owner end
   for _,owner in ipairs(owners)do if e.owners[owner]then owner:LateUpdate(0.05)end end
  end
 end
 return e
end
