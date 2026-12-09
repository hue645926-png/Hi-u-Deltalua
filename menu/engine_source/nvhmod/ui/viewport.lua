-- CanvasPanel là UWidget, không có AddToViewport. Một UserWidget của game sở hữu cây UI.
local Viewport={}
Viewport.__index=Viewport
local HOST_CLASS="/Game/BluePrints/UI/UMG/Common/Library/WBP_TitleWithLine.WBP_TitleWithLine_C"

function Viewport.new(engine,resources,canvas)
    return setmetatable({engine=engine,resources=resources,canvas=canvas,active=true,ready=false,
        clock=0,retryAt=0,ticket=0,phase="waiting_class",mounts=0},Viewport)
end

function Viewport:detach()
    local engine=self.engine
    if self.owner then
        if engine:isValid(self.canvas) then engine:method(self.canvas,"RemoveFromParent") end
        if engine:isValid(self.owner) then engine:method(self.owner,"RemoveFromParent") end
        engine:release(self.owner)
    end
    self.owner=nil;self.world=nil;self.ready=false;self.layoutKey=nil
end

function Viewport:requestClass()
    if self.class or self.pending or self.clock<self.retryAt then return end
    self.pending=true;self.requestedAt=self.clock;self.ticket=self.ticket+1
    local ticket=self.ticket
    local ok=self.resources:load(HOST_CLASS,function(class)
        -- Native resource completion only supplies the class. Mount on the app tick.
        if not self.active or ticket~=self.ticket then return end
        self.class=class;self.pending=false
    end)
    if not ok then self.pending=false;self.retryAt=self.clock+2;self.error="VIEWPORT_CLASS_REQUEST_FAILED" end
end

function Viewport:fit(world)
    local engine=self.engine;local library=engine:resolve("WidgetLayoutLibrary")
    local size=engine:staticValue(library,"GetViewportSize",world)
    local dpi=engine:staticValue(library,"GetViewportScale",world)
    if type(dpi)~="number" or dpi<=0 then dpi=1 end
    local width,height=engine:read(size,"X"),engine:read(size,"Y")
    assert(type(width)=="number" and type(height)=="number" and width>0 and height>0,"VIEWPORT_SIZE_UNAVAILABLE")
    local key=width..":"..height..":"..dpi
    if self.layoutKey==key then return end
    width,height=width/dpi,height/dpi
    local function required(object,name,...)
        local ok,result=engine:method(object,name,...);assert(ok and result~=false,"VIEWPORT_"..name.."_FAILED")
    end
    required(self.owner,"SetDesiredSizeInViewport",engine:vector2(width,height))
    required(self.owner,"SetAlignmentInViewport",engine:vector2(0,0))
    required(self.owner,"SetPositionInViewport",engine:vector2(0,0),false)
    engine:method(self.owner,"SetRenderTransformPivot",engine:vector2(0,0))
    engine:method(self.owner,"SetRenderScale",engine:vector2(1,1))
    engine:method(self.container,"SetWidthOverride",width)
    engine:method(self.container,"SetHeightOverride",height)
    self.layoutKey=key;self.width=width;self.height=height
end

function Viewport:mount(world)
    local engine=self.engine
    local ok,owner=engine:static(engine:resolve("WidgetBlueprintLibrary"),"Create",world,self.class,nil)
    assert(ok and engine:isValid(owner),"VIEWPORT_OWNER_CREATE_FAILED")
    self.owner=owner;engine:retain(owner)
    local container=engine:methodValue(owner,"GetRootWidget")
        or engine:read(engine:read(owner,"WidgetTree"),"RootWidget")
    assert(container,"VIEWPORT_OWNER_ROOT_MISSING")
    -- Lấy FontObject đa ngôn ngữ (Việt/Trung/Hàn/Thái/Latin) từ DFTextBlock gốc của game trước khi ClearChildren.
    if not self.fontObject then
        local sample=engine:read(owner,"wtDFTextBlockTitle") or engine:methodValue(owner,"GetWidgetFromName","wtDFTextBlockTitle")
        local sampleFont=sample and engine:read(sample,"Font")
        local fontObj=sampleFont and engine:read(sampleFont,"FontObject")
        if fontObj then
            self.fontObject=fontObj;self.fontSource="host_title"
            engine:retain(fontObj)
        end
    end
    local cleared,result=engine:method(container,"ClearChildren")
    assert(cleared and result~=false,"VIEWPORT_OWNER_ROOT_NOT_WRITABLE")
    self.container=container
    engine:method(container,"SetBrushColor",engine:color(0,0,0,0))
    local padding=engine:resolve("Margin") or engine:read(engine.environment,"FMargin")
    if padding then local good,value=pcall(padding,0,0,0,0);if good then engine:method(container,"SetPadding",value) end end
    local attached,slot=engine:method(container,"AddChild",self.canvas)
    assert(attached and slot,"VIEWPORT_CANVAS_ATTACH_FAILED")
    engine:method(slot,"SetHorizontalAlignment",0);engine:method(slot,"SetVerticalAlignment",0)
    for _,widget in ipairs({owner,container,self.canvas}) do
        engine:method(widget,"SetClipping",0)
        local visibility=widget==self.canvas and engine:read(widget,"Visibility") or 4
        if widget==self.canvas then visibility=engine:methodValue(widget,"GetVisibility")or visibility or 4 end
        local shown,value=engine:method(widget,"SetVisibility",visibility)
        assert(shown and value~=false,"VIEWPORT_VISIBILITY_FAILED")
    end
    self:fit(world)
    local shown,value=engine:method(owner,"AddToViewport",2147482000)
    assert(shown and value~=false,"VIEWPORT_ADD_FAILED")
    local checked,present=engine:method(owner,"IsInViewport")
    assert(not checked or present~=false,"VIEWPORT_NOT_ATTACHED")
    self.world=world;self.ready=true;self.phase="visible";self.error=nil;self.mounts=self.mounts+1
end

function Viewport:tick(delta)
    if not self.active then return false end
    self.clock=self.clock+(delta or .016)
    local world=self.engine:world()
    if self.owner then
        local checked,present=self.engine:method(self.owner,"IsInViewport")
        if world~=self.world or not self.engine:isValid(self.owner) or (checked and present==false) then self:detach() end
    end
    if not world then self.phase="waiting_world";return false end
    if self.pending and self.clock-self.requestedAt>=10 then
        self.pending=false;self.ticket=self.ticket+1;self.retryAt=self.clock+1;self.error="VIEWPORT_CLASS_TIMEOUT"
    end
    if not self.class then self.phase="waiting_class";self:requestClass() end
    if not self.class or self.clock<self.retryAt then return false end
    local ok,message=pcall(function()if self.owner then self:fit(world) else self:mount(world) end end)
    if not ok then
        self:detach();self.phase="retrying";self.error=tostring(message);self.retryAt=self.clock+1
    end
    return self.ready
end

function Viewport:stop()
    self.active=false;self.ticket=self.ticket+1;self.pending=false;self:detach();self.phase="stopped"
    if self.fontObject then self.engine:release(self.fontObject);self.fontObject=nil end
end
return Viewport
