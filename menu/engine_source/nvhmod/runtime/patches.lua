-- Restore only the requested layer; retain records when a native write fails.
local Patches={};Patches.__index=Patches
function Patches.new(engine)return setmetatable({engine=engine,objects={},retained={},sequence=0},Patches)end
function Patches:set(scope,object,field,value)
    if not self.engine:isValid(object)then return false end
    local fields=self.objects[object];local record=fields and fields[field]
    local original=record and record.original or self.engine:read(object,field)
    local ok=self.engine:write(object,field,value)
    if not ok then return false end
    if not fields then
        fields={};self.objects[object]=fields;self.retained[object]=self.engine:retain(object)==true
    end
    if not record then record={original=original,layers={}};fields[field]=record end
    self.sequence=self.sequence+1;record.layers[scope]={value=value,order=self.sequence}
    return true
end
function Patches:restore(scope)
    local failures=0
    for object,fields in pairs(self.objects)do
        for field,record in pairs(fields)do
            if scope==nil or record.layers[scope]~=nil then
                local remaining,latest={},nil
                for key,layer in pairs(record.layers)do
                    if scope~=nil and key~=scope then
                        remaining[key]=layer
                        if not latest or layer.order>latest.order then latest=layer end
                    end
                end
                local value=record.original;if latest then value=latest.value end
                local valid=self.engine:isValid(object)
                if not valid or self.engine:write(object,field,value)then
                    record.layers=remaining;if not latest then fields[field]=nil end
                else failures=failures+1 end
            end
        end
        if next(fields)==nil then
            if self.retained[object]then self.engine:release(object)end
            self.retained[object]=nil;self.objects[object]=nil
        end
    end
    return failures==0,failures
end
return Patches

