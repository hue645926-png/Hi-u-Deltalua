local Math=require("nvhmod.engine.math3d")
local Projection={}
Projection.__index=Projection
local function xy(engine,value)
    local x,y=engine:read(value,"X"),engine:read(value,"Y")
    if type(x)=="number"and type(y)=="number"and x==x and y==y and math.abs(x)<1e8 and math.abs(y)<1e8 then return x,y end
end
function Projection.new(engine)return setmetatable({engine=engine,width=1280,height=720,scale=1,originX=0,originY=0,centerX=640,centerY=360,measureAt=0},Projection)end
function Projection:map(x,y)
    local m=self.matrix
    if m then return{x=m[1]*x+m[3]*y+m[5],y=m[2]*x+m[4]*y+m[6]}end
    return{x=x,y=y}
end
function Projection:update(snapshot,clock)
    self.snapshot=snapshot
    if clock and self.measuredWorld==snapshot.world and clock<self.measureAt then return end
    self.measuredWorld=snapshot.world;self.measureAt=(clock or 0)+.25
    local engine=self.engine;local library=engine:resolve("WidgetLayoutLibrary")
    local x,y=xy(engine,engine:staticValue(library,"GetViewportSize",snapshot.world))
    local dpi=engine:staticValue(library,"GetViewportScale",snapshot.world)
    if type(dpi)~="number"or dpi<=0 then dpi=1 end;self.scale=dpi
    if not x or x<=0 or y<=0 then return end
    self.pixelWidth,self.pixelHeight=x,y
    local width,height=x/dpi,y/dpi
    self.rootGeometry=engine:methodValue(self.root,"GetCachedGeometry")
    self.viewportGeometry=engine:staticValue(library,"GetViewportWidgetGeometry",snapshot.world)
    self.rootWidth,self.rootHeight=xy(engine,engine:methodValue(self.rootGeometry,"GetLocalSize"))
    self.matrix=nil;self.mode="widget_dpi"
    if self.rootGeometry and self.viewportGeometry then
        local function probe(a,b)
            local absolute=engine:methodValue(self.viewportGeometry,"LocalToAbsolute",engine:vector2(a,b))
            return xy(engine,absolute and engine:methodValue(self.rootGeometry,"AbsoluteToLocal",absolute))
        end
        local ox,oy=probe(0,0);local xx,yx=probe(256,0);local xyValue,yy=probe(0,256)
        if ox and xx and xyValue then
            local a,b,c,d=(xx-ox)/256,(yx-oy)/256,(xyValue-ox)/256,(yy-oy)/256
            if math.abs(a*d-b*c)>1e-8 then self.matrix={a,b,c,d,ox,oy};self.mode="widget_geometry_affine"end
        end
    end
    local first,last=self:map(0,0),self:map(width,height)
    self.originX,self.originY=first.x,first.y
    self.width,self.height=math.abs(last.x-first.x),math.abs(last.y-first.y)
    local center=self:map(width/2,height/2);self.centerX,self.centerY=center.x,center.y
    -- Use the full viewport mapped into Canvas, not a template's constrained
    -- GetLocalSize(). The reported phone Canvas was 1011 high for a 1440 viewport.
end
function Projection:widgetPoint(value)
    local x,y=xy(self.engine,value);if x then return self:map(x,y)end
end
function Projection:pixelPoint(x,y)return self:map(x/self.scale,y/self.scale)end
function Projection:project(position,output,variant)
    local engine=self.engine;local pc=self.snapshot.controller
    local library=self.widgetLayoutLib
    if not library then library=engine:resolve("WidgetLayoutLibrary");self.widgetLayoutLib=library end
    if variant==3 then return engine:static(library,"ProjectWorldLocationToWidgetPosition",pc,position,output)
    elseif variant==2 then return engine:static(library,"ProjectWorldLocationToWidgetPosition",pc,position)
    elseif variant==4 then return engine:static(library,"ProjectWorldLocationToWidgetPosition",pc,position,output,false)
    else return engine:method(pc,"ProjectWorldLocationToScreen",position,output,false)end
end
function Projection:fastWorld(x,y,z)
    if type(x)~="number"or type(y)~="number"or type(z)~="number"then return end
    local vec=self.scratchVec3
    if not vec then
        vec=self.engine:vector(x,y,z)
        self.scratchVec3=vec
    else
        local ok=self.engine:write(vec,"X",x) and self.engine:write(vec,"Y",y) and self.engine:write(vec,"Z",z)
        if not ok then vec=self.engine:vector(x,y,z);self.scratchVec3=nil end
    end
    return self:world(vec)
end
function Projection:worldFast(x,y,z)
    if type(x)~="number" or type(y)~="number" or type(z)~="number" then return nil end
    local v=self.scratchVec3
    if not v then
        v=self.engine:vector(x,y,z)
        self.scratchVec3=v
    else
        local okX=self.engine:write(v,"X",x)
        local okY=okX and self.engine:write(v,"Y",y)
        local okZ=okY and self.engine:write(v,"Z",z)
        if not okZ then v=self.engine:vector(x,y,z);self.scratchVec3=nil end
    end
    return self:world(v)
end
function Projection:world(position)
    if not self.snapshot or not Math.point(position)then return end
    local output=self.scratchVec2
    if not output then
        output=self.engine:vector2(-1e8,-1e8)
        self.scratchVec2=output
    else
        local okX=self.engine:write(output,"X",-1e8)
        local okY=okX and self.engine:write(output,"Y",-1e8)
        if not okY then output=self.engine:vector2(-1e8,-1e8);self.scratchVec2=nil end
    end
    local ok,success,returned
    if self.variant then ok,success,returned=self:project(position,output,self.variant)end
    if not ok then
        self.variant=nil;self.widgetLayoutLib=nil
        for _,variant in ipairs({3,2,4,1})do
            ok,success,returned=self:project(position,output,variant)
            if ok then self.variant=variant;break end
        end
    end
    if not ok then self.error="PROJECT_API_UNAVAILABLE";return end
    if type(returned)=="boolean"and type(success)~="boolean"then success,returned=returned,success end
    if success~=true then return end
    local x,y=xy(self.engine,returned or output)
    if not x then self.error="PROJECT_OUTPUT_MISSING";return end
    self.error=nil
    if self.variant==1 then return self:pixelPoint(x,y)end
    return self:map(x,y)
end
return Projection

