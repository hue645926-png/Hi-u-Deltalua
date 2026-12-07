local Renderer={}
Renderer.__index=Renderer
function Renderer.new(widgets,root)
    return setmetatable({widgets=widgets,engine=widgets.engine,root=root,pools={line={},text={},rect={}},used={},created=0,labelRects={}},Renderer)
end
function Renderer:beginFrame()
    self.used={line=0,text=0,rect=0};self.created=0;self.labelRects={};self.labelsSkipped=0
end
function Renderer:acquire(kind)
    local index=self.used[kind]+1;self.used[kind]=index
    if index>1400 then return nil end
    local pool=self.pools[kind]
    local item=pool[index]
    if not item then
        if self.created>=8 then return nil end
        self.created=self.created+1
        local widget=self.widgets:make(kind=="text" and "TextBlock" or "Border")
        local slot=self.widgets:place(self.root,widget,0,0,1,1,kind=="text" and 4 or 2)
        self.widgets:visibility(widget,true,false)
        if kind~="text"then
            local margin=self.engine:resolve("Margin")or self.engine:read(self.engine.environment,"FMargin")
            if margin then local ok,value=pcall(margin,0,0,0,0);if ok then self.widgets:call(widget,"SetPadding",value) end end
        else
            self.widgets:call(widget,"SetAutoWrapText",false)
            self.widgets:call(widget,"SetClipping",1)
            self.widgets:call(widget,"SetShadowColorAndOpacity",self.engine:color(0,0,0,1))
            self.widgets:call(widget,"SetShadowOffset",self.engine:vector2(1,1))
        end
        item={widget=widget,slot=slot};pool[index]=item
    end
    self.widgets:visibility(item.widget,true,false)
    return item
end
function Renderer:rect(x,y,width,height,color)
    if width<=0 or height<=0 then return end
    local item=self:acquire("rect");if not item then return end
    if item.x~=x or item.y~=y then self.widgets:call(item.slot,"SetPosition",self.engine:vector2(x,y));item.x,item.y=x,y end
    if item.w~=width or item.h~=height then self.widgets:call(item.slot,"SetSize",self.engine:vector2(width,height));item.w,item.h=width,height end
    if item.color~=color then self.widgets:call(item.widget,"SetBrushColor",color);item.color=color end
end
function Renderer:line(x1,y1,x2,y2,color,thickness)
    local length=math.sqrt((x2-x1)^2+(y2-y1)^2)
    if length<.01 then return end
    local item=self:acquire("line");if not item then return end
    thickness=thickness or 1
    if item.x1~=x1 or item.y1~=y1 or item.x2~=x2 or item.y2~=y2 or item.thickness~=thickness then
        self.widgets:transformSegment(item.widget,item.slot,x1,y1,x2,y2,thickness)
        item.x1,item.y1,item.x2,item.y2,item.thickness=x1,y1,x2,y2,thickness
    end
    self.lineAPI="SetRenderTransformAngle"
    if item.color~=color then self.widgets:call(item.widget,"SetBrushColor",color);item.color=color end
end
function Renderer:text(value,x,y,color,size)
    local item=self:acquire("text");if not item then return end
    self.widgets:setText(item.widget,value);self.widgets:font(item.widget,size or 18)
    self.widgets:call(item.widget,"SetJustification",0)
    self.widgets:textColor(item.widget,color)
    self.widgets:call(item.slot,"SetPosition",self.engine:vector2(x,y))
    self.widgets:call(item.slot,"SetSize",self.engine:vector2(440,50))
    self.widgets:fitText(item.widget,440,50)
end
function Renderer:label(value,center,y,color,size,maxWidth)
    size=size or 18
    local count=(utf8 and utf8.len and utf8.len(value))or #value
    local width=math.min(maxWidth or 240,math.max(40,count*size*.58+10))
    local height=size+5;local x=center-width/2
    for attempt=0,4 do
        local top=y+attempt*height;local clear=true
        for _,rect in ipairs(self.labelRects)do
            if x<rect.x+rect.w and x+width>rect.x and top<rect.y+rect.h and top+height>rect.y then clear=false;break end
        end
        if clear then
            self.labelRects[#self.labelRects+1]={x=x,y=top,w=width,h=height}
            local item=self:acquire("text");if not item then return end
            self.widgets:setText(item.widget,value);self.widgets:font(item.widget,size);self.widgets:textColor(item.widget,color)
            self.widgets:call(item.widget,"SetJustification",1)
            self.widgets:call(item.slot,"SetPosition",self.engine:vector2(x,top));self.widgets:call(item.slot,"SetSize",self.engine:vector2(width,height))
            self.widgets:fitText(item.widget,width,height)
            return true
        end
    end
    self.labelsSkipped=self.labelsSkipped+1;return false
end
function Renderer:box(x,y,width,height,color,thickness)
    local t=thickness or 1
    self:rect(x,y,width,t,color);self:rect(x+width-t,y,t,height,color)
    self:rect(x,y+height-t,width,t,color);self:rect(x,y,t,height,color)
end
function Renderer:circle(x,y,radius,color)
    local firstLine=self.used.line
    local segments=math.max(64,math.min(128,math.ceil(radius*.7)))
    for index=0,segments-1 do
        local first,second=index*2*math.pi/segments,(index+1)*2*math.pi/segments
        self:line(x+math.cos(first)*radius,y+math.sin(first)*radius,
            x+math.cos(second)*radius,y+math.sin(second)*radius,color,1)
    end
    local complete=true
    for i=firstLine+1,self.used.line do if not self.pools.line[i]then complete=false;break end end
    if not complete then for i=firstLine+1,self.used.line do local item=self.pools.line[i];if item then self.widgets:visibility(item.widget,false)end end end
end
function Renderer:endFrame()
    for kind,pool in pairs(self.pools) do
        for index,item in pairs(pool) do if index>self.used[kind] then self.widgets:visibility(item.widget,false) end end
    end
    self.widgets:flushFits(8)
end
function Renderer:clear()
    self:beginFrame();self:endFrame()
end
return Renderer
