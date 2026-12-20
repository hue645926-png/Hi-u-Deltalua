-- Chỉ lớp này tạo widget UE. Các tính năng vẽ gọi Renderer thay vì tự tạo UI mỗi frame.
local Widgets={}
Widgets.__index=Widgets
function Widgets.new(engine) return setmetatable({engine=engine,bindings={},owned={},textValues={},fontSizes={},appliedFontSizes={},fontObjects={},visibilityValues={},visEnum={},linePivots={},panels={},slateColors={},colorValues={},fitRequests={},fitSizes={},justifications={},bounds={}},Widgets) end
function Widgets:setCompositeFont(fontObject)
    if fontObject and self.compositeFont~=fontObject then self.compositeFont=fontObject end
end
function Widgets:make(class)
    if self.engine.buildYield then self.engine.buildYield() end
    local widget,errorMessage=self.engine:construct(class)
    assert(widget,errorMessage)
    self.owned[#self.owned+1]=widget
    return widget
end
function Widgets:call(object,name,...)
    if name=="SetJustification"then self.justifications[object]=... end
    return self.engine:method(object,name,...)
end
function Widgets:visibility(widget,visible,interactive)
    local key=visible and (interactive and "SelfHitTestInvisible" or "HitTestInvisible") or "Collapsed"
    local value=self.visEnum[key]
    if value==nil then
        local enum=self.visEnum._enum or self.engine:resolve("ESlateVisibility")
        self.visEnum._enum=enum
        value=self.engine:read(enum,key)
        if value~=nil then self.visEnum[key]=value end
    end
    if value~=nil and self.visibilityValues[widget]~=value then
        local ok,result=self:call(widget,"SetVisibility",value)
        if ok and result~=false then self.visibilityValues[widget]=value end
    end
    return value~=nil and self.visibilityValues[widget]==value
end
function Widgets:hiddenForLayout(widget)
    local value=self.engine:read(self.engine:resolve("ESlateVisibility"),"Hidden")
    if value~=nil then
        local ok,result=self:call(widget,"SetVisibility",value)
        if ok and result~=false then self.visibilityValues[widget]=value end
    else self:visibility(widget,false)end
end
function Widgets:place(parent,widget,x,y,width,height,z)
    local slot=self.engine:methodValue(parent,"AddChildToCanvas",widget)
    assert(slot,"Không thêm được widget vào Canvas")
    self:call(slot,"SetPosition",self.engine:vector2(x,y))
    self:call(slot,"SetSize",self.engine:vector2(width,height))
    self:call(slot,"SetZOrder",z or 0)
    self.bounds[widget]={width=width,height=height}
    return slot
end
function Widgets:applyFont(widget,size,useComposite)
    local ok,result=false,nil
    if useComposite and self.compositeFont then
        ok=pcall(function()
            local font=widget.Font
            if font then
                font.FontObject=self.compositeFont
                font.Size=size
                widget:SetFont(font)
            else error("no_font") end
        end)
        if ok then self.fontObjects[widget]=self.compositeFont end
    end
    if not ok then
        ok,result=self:call(widget,"SetFontSize",size)
        if not ok or result==false then ok=pcall(function()local font=widget.Font;font.Size=size;widget:SetFont(font)end)end
    end
    if ok then self.appliedFontSizes[widget]=size else self.fontError="FONT_SET_FAILED"end
    return ok
end
function Widgets:font(widget,size,useComposite)
    size=math.floor((tonumber(size)or 20)+.5)
    local needsComposite=useComposite and self.compositeFont~=nil and self.fontObjects[widget]~=self.compositeFont
    if self.fontSizes[widget]==size and self.appliedFontSizes[widget]==size and not needsComposite then return end
    self:applyFont(widget,size,useComposite)
    self.fontSizes[widget]=size
    self.fitSizes[widget]=nil
end
function Widgets:setText(widget,value,skipFit)
    value=tostring(value or "")
    if self.textValues[widget]==value then return end
    local converted=self.engine:staticValue(self.engine:resolve("KismetTextLibrary"),"Conv_StringToText",value) or value
    local ok,result=self:call(widget,"SetText",converted)
    if ok and result~=false then
        self.textValues[widget]=value;self.fitSizes[widget]=nil
        if self.fontSizes[widget]and self.appliedFontSizes[widget]~=self.fontSizes[widget]then
            self:applyFont(widget,self.fontSizes[widget])
        end
        if not skipFit then
            local bounds=self.bounds[widget];if bounds then self:fitText(widget,bounds.width,bounds.height)end
        end
    else self.textError="TEXT_SET_FAILED"end
end
function Widgets:textColor(widget,color)
    if self.colorValues[widget]==color then return end
    local engine=self.engine
    local r,g,b,a=engine:read(color,"R"),engine:read(color,"G"),engine:read(color,"B"),engine:read(color,"A")
    local key=table.concat({r or 1,g or 1,b or 1,a or 1},":")
    if self.colorValues[widget]==key then return end
    local slate=self.slateColors[key]
    if not slate then
        slate=engine:construct("SlateColor")
        if slate then
            local good=engine:write(slate,"SpecifiedColor",color);local mode=engine:write(slate,"ColorUseRule",0)
            if not good or not mode then slate=nil end
        end
        if slate then self.slateColors[key]=slate end
    end
    -- UTextBlock takes FSlateColor. A successful pcall with FLinearColor can
    -- still produce invalid magenta in this binding, so never send that type.
    local ok,result;local mode="SlateColor"
    if slate then ok,result=self:call(widget,"SetColorAndOpacity",slate)end
    if not ok or result==false then mode="SetTextColor";ok,result=self:call(widget,"SetTextColor",color)end
    if ok and result~=false then self.colorValues[widget]=key;self.colorMode=mode;self.colorError=nil
    else self.colorError="TEXT_COLOR_BINDING_UNAVAILABLE"end
end
function Widgets:fitText(widget,width,height)
    local previous=self.fitSizes[widget]
    if previous and previous.width==width and previous.height==height then return end
    local queued=self.fitRequests[widget];if queued and queued.width==width and queued.height==height then return end
    self.fitRequests[widget]={width=width,height=height,tries=0}
end
function Widgets:flushFits(limit)
    local done=0
    for widget,request in pairs(self.fitRequests)do
        if done>=(limit or 8)then break end;done=done+1
        local desired=self.engine:methodValue(widget,"GetDesiredSize")
        local width,height=self.engine:read(desired,"X"),self.engine:read(desired,"Y")
        if type(width)=="number"and type(height)=="number"and width>0 and height>0 then
            local scale=math.min(1,request.width/width,request.height/height)
            local justify=self.justifications[widget]
            local pivotX=justify==1 and .5 or (justify==2 and 1 or 0)
            self:call(widget,"SetRenderTransformPivot",self.engine:vector2(pivotX,0))
            local current=self.engine:read(self.engine:read(widget,"Font"),"Size")or self.fontSizes[widget]
            if scale<.99 and current then
                local reduced=math.max(8,math.floor(current*scale))
                if self:applyFont(widget,reduced)then scale=1 end
            end
            self:call(widget,"SetRenderScale",self.engine:vector2(scale,scale))
            self.fitSizes[widget]=request;self.fitRequests[widget]=nil
        else
            request.tries=request.tries+1
            if request.tries==1 then self:call(widget,"ForceLayoutPrepass")end
            if request.tries>=4 then self.fitRequests[widget]=nil;self.fontError="TEXT_MEASURE_UNAVAILABLE"end
        end
    end
end
function Widgets:text(parent,value,x,y,width,height,size,color)
    local widget=self:make("TextBlock")
    self:setText(widget,value);self:font(widget,size or 18)
    self:textColor(widget,color)
    self:call(widget,"SetAutoWrapText",false)
    self:call(widget,"SetClipping",1)
    self:visibility(widget,true,false)
    local slot=self:place(parent,widget,x,y,width,height,3)
    self:fitText(widget,width,height)
    return widget,slot
end
function Widgets:transformSegment(widget,slot,x1,y1,x2,y2,thickness)
    thickness=math.max(.5,thickness or 1)
    local dx,dy=x2-x1,y2-y1;local length=math.sqrt(dx*dx+dy*dy)
    local function required(object,name,...)
        local ok,result=self:call(object,name,...);assert(ok and result~=false,"DRAW_"..name.."_FAILED")
    end
    required(slot,"SetPosition",self.engine:vector2(x1,y1-thickness/2))
    required(slot,"SetSize",self.engine:vector2(length,thickness))
    if not self.linePivots[widget] then
        required(widget,"SetRenderTransformPivot",self.engine:vector2(0,.5))
        self.linePivots[widget]=true
    end
    -- This is UWidget's real API. SetRenderAngle does not exist in the game.
    required(widget,"SetRenderTransformAngle",math.deg(math.atan(dy,dx)))
end
function Widgets:segment(parent,x1,y1,x2,y2,color,thickness,z)
    local widget,slot=self:rect(parent,0,0,1,1,color,z)
    self:transformSegment(widget,slot,x1,y1,x2,y2,thickness)
    return widget
end
function Widgets:cutPanel(parent,x,y,width,height,cut,color,stroke,z)
    local panel=self:make("CanvasPanel");self:visibility(panel,true,true)
    self:place(parent,panel,x,y,width,height,z or 0)
    cut=math.min(cut or 12,width/2,height/2)
    local fills={}
    local function fill(a,b,w,h)if w>0 and h>0 then fills[#fills+1]=self:rect(panel,a,b,w,h,color,0) end end
    fill(cut,0,width-2*cut,height);fill(0,cut,cut,height-2*cut);fill(width-cut,cut,cut,height-2*cut)
    for i=0,5 do
        local top=i*cut/6;local inset=cut-top;local band=cut/6+.1
        fill(inset,top,cut-inset,band);fill(width-cut,top,cut-inset,band)
        fill(inset,height-top-band,cut-inset,band);fill(width-cut,height-top-band,cut-inset,band)
    end
    if stroke then
        local points={{cut,0},{width-cut,0},{width,cut},{width,height-cut},{width-cut,height},{cut,height},{0,height-cut},{0,cut}}
        for i,a in ipairs(points)do local b=points[i%#points+1];self:segment(panel,a[1],a[2],b[1],b[2],stroke,1,1) end
    end
    self.panels[panel]=fills;return panel
end
function Widgets:tintPanel(panel,color)
    if not self.panels[panel]then self:call(panel,"SetBrushColor",color);return end
    for _,widget in ipairs(self.panels[panel])do self:call(widget,"SetBrushColor",color)end
end
function Widgets:rect(parent,x,y,width,height,color,z)
    local widget=self:make("Border")
    self:call(widget,"SetBrushColor",color)
    local margin=self.engine:resolve("Margin") or self.engine:read(self.engine.environment,"FMargin")
    if margin then local ok,value=pcall(margin,0,0,0,0);if ok then self:call(widget,"SetPadding",value) end end
    self:visibility(widget,true,false)
    return widget,self:place(parent,widget,x,y,width,height,z or 0)
end
function Widgets:rounded(parent,x,y,width,height,radius,color,z)
    local root=self:make("CanvasPanel")
    self:visibility(root,true,true)
    self:place(parent,root,x,y,width,height,z or 0)
    radius=math.min(radius,width/2,height/2)
    self:rect(root,radius,0,width-2*radius,height,color)
    self:rect(root,0,radius,radius,height-2*radius,color)
    self:rect(root,width-radius,radius,radius,height-2*radius,color)
    local steps=6
    for index=0,steps-1 do
        local yOffset=index*radius/steps
        local inset=radius-math.sqrt(math.max(0,radius^2-(radius-yOffset-radius/(2*steps))^2))
        local band=radius/steps+.15
        self:rect(root,inset,yOffset,radius-inset,band,color)
        self:rect(root,width-radius,yOffset,radius-inset,band,color)
        self:rect(root,inset,height-yOffset-band,radius-inset,band,color)
        self:rect(root,width-radius,height-yOffset-band,radius-inset,band,color)
    end
    return root
end
function Widgets:bind(widget,eventName,callback)
    local event=self.engine:read(widget,eventName)
    local ok,handle=self.engine:method(event,"Add",callback,self)
    if ok then self.bindings[#self.bindings+1]={event=event,callback=callback,handle=handle} end
    return ok
end
function Widgets:clearBindings()
    for _,entry in ipairs(self.bindings) do
        if entry.handle~=nil then self.engine:method(entry.event,"Remove",entry.handle)
        else self.engine:method(entry.event,"Remove",entry.callback,self) end
        if self.engine.buildYield then self.engine.buildYield()end
    end
    self.bindings={}
end
function Widgets:destroy()
    self:clearBindings()
    for index=#self.owned,1,-1 do self:call(self.owned[index],"RemoveFromParent");if self.engine.buildYield then self.engine.buildYield()end end
    self.owned={};self.textValues={};self.fontSizes={};self.appliedFontSizes={};self.fontObjects={};self.visibilityValues={};self.panels={};self.colorValues={};self.slateColors={};self.fitRequests={};self.fitSizes={};self.bounds={};self.justifications={}
end
return Widgets
