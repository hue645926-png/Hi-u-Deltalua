local Renderer={}
Renderer.__index=Renderer
function Renderer.new(widgets,root)
    return setmetatable({widgets=widgets,engine=widgets.engine,root=root,pools={line={},text={},rect={}},used={line=0,text=0,rect=0},visible={line=0,text=0,rect=0},created=0,labelRects={},rectCache={}},Renderer)
end
function Renderer:beginFrame()
    self.used.line,self.used.text,self.used.rect=0,0,0
    self.created,self.labelsSkipped=0,0
    for i=#self.labelRects,1,-1 do self.labelRects[i]=nil end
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
            self.widgets:call(widget,"SetRenderTransformPivot",self.engine:vector2(.5,0))
            self.widgets:call(widget,"SetRenderScale",self.engine:vector2(1,1))
            self.widgets:call(widget,"SetShadowColorAndOpacity",self.engine:color(0,0,0,1))
            self.widgets:call(widget,"SetShadowOffset",self.engine:vector2(1.5,1.5))
        end
        item={widget=widget,slot=slot,scaleLocked=true};pool[index]=item
    end
    if index>self.visible[kind] then self.visible[kind]=index end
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
    local fixed=math.floor((tonumber(size)or 18)+.5)
    local height=math.ceil(fixed*1.45)+4
    if item.cached_text~=value then self.widgets:setText(item.widget,value,true);item.cached_text=value end
    if item.fontSize~=fixed or item.fontFace~=self.widgets.compositeFont then self.widgets:font(item.widget,fixed,true);item.fontSize,item.fontFace=fixed,self.widgets.compositeFont end
    if item.justify~=0 then self.widgets:call(item.widget,"SetJustification",0);item.justify=0 end
    if item.cached_color~=color then self.widgets:textColor(item.widget,color);item.cached_color=color end
    if item.x~=x or item.y~=y then self.widgets:call(item.slot,"SetPosition",self.engine:vector2(x,y));item.x,item.y=x,y end
    if item.w~=440 or item.h~=height then self.widgets:call(item.slot,"SetSize",self.engine:vector2(440,height));item.w,item.h=440,height end
end
function Renderer:label(value,center,y,color,size,maxWidth,direction)
    local fixed=math.floor((tonumber(size)or 18)+.5)
    local count=(utf8 and utf8.len and utf8.len(value))or #value
    -- Khóa cố định cỡ chữ, chiều cao dòng và RenderScale=(1,1) để nhãn xa/gần đều rõ và to bằng nhau.
    local width=math.min(maxWidth or 420,math.max(56,math.ceil(count*fixed*.72)+28))
    local height=math.ceil(fixed*1.45)+4
    local step=direction==-1 and -height or height
    local x=center-width/2
    for attempt=0,4 do
        local top=y+attempt*step;local clear=true
        for _,rect in ipairs(self.labelRects)do
            if x<rect.x+rect.w and x+width>rect.x and top<rect.y+rect.h and top+height>rect.y then clear=false;break end
        end
        if clear then
            local index=#self.labelRects+1
            local rect=self.rectCache[index]
            if not rect then
                rect={}
                if index<=1400 then self.rectCache[index]=rect end
            end
            rect.x,rect.y,rect.w,rect.h=x,top,width,height
            self.labelRects[index]=rect
            local item=self:acquire("text");if not item then return end
            if item.cached_text~=value then self.widgets:setText(item.widget,value,true);item.cached_text=value end
            if item.fontSize~=fixed or item.fontFace~=self.widgets.compositeFont then self.widgets:font(item.widget,fixed,true);item.fontSize,item.fontFace=fixed,self.widgets.compositeFont end
            if item.cached_color~=color then self.widgets:textColor(item.widget,color);item.cached_color=color end
            if item.justify~=1 then self.widgets:call(item.widget,"SetJustification",1);item.justify=1 end
            if item.cached_scale~=1 then self.widgets:call(item.widget,"SetRenderScale",self.engine:vector2(1,1));item.cached_scale=1;item.scaleLocked=true end
            if item.x~=x or item.y~=top then self.widgets:call(item.slot,"SetPosition",self.engine:vector2(x,top));item.x,item.y=x,top end
            if item.w~=width or item.h~=height then self.widgets:call(item.slot,"SetSize",self.engine:vector2(width,height));item.w,item.h=width,height end
            return true,top,height
        end
    end
    self.labelsSkipped=self.labelsSkipped+1;return false
end
function Renderer:box(x,y,width,height,color,thickness)
    local t=thickness or 1
    self:rect(x,y,width,t,color);self:rect(x+width-t,y,t,height,color)
    self:rect(x,y+height-t,width,t,color);self:rect(x,y,t,height,color)
end
function Renderer:ring(x,y,radius,color,thickness,segments)
    local firstLine=self.used.line
    local count=segments or math.max(24,math.min(64,math.ceil(radius*.55)))
    local step=2*math.pi/count
    local prevX,prevY=x+radius,y
    for index=1,count do
        local angle=index*step
        local nx,ny=x+math.cos(angle)*radius,y+math.sin(angle)*radius
        self:line(prevX,prevY,nx,ny,color,thickness or 1)
        prevX,prevY=nx,ny
    end
    local complete=true
    for i=firstLine+1,self.used.line do if not self.pools.line[i]then complete=false;break end end
    if not complete then for i=firstLine+1,self.used.line do local item=self.pools.line[i];if item then self.widgets:visibility(item.widget,false)end end end
end
function Renderer:circle(x,y,radius,color)
    local segments=math.max(48,math.min(84,math.ceil(radius*.55)))
    self:ring(x,y,radius,color,1,segments)
end
function Renderer:endFrame()
    for kind,pool in pairs(self.pools) do
        -- Chỉ ẩn phần vừa rời khỏi vùng dùng. Thử lại nếu widget từ chối đổi trạng thái.
        local last=self.visible[kind]
        local keep=math.min(self.used[kind],last)
        for index=last,keep+1,-1 do
            if not self.widgets:visibility(pool[index].widget,false) and index>keep then keep=index end
        end
        self.visible[kind]=keep
    end
    self.widgets:flushFits(8)
end
function Renderer:clear()
    self:beginFrame();self:endFrame()
end
return Renderer
