-- Ranh giới giữa Lua và API UE/SLua của game.
-- Hàm tĩnh và phương thức được gọi riêng để không tự đoán/thêm đối số self.
local Engine = {}
Engine.__index = Engine

local function getField(object,field) return object[field] end
local function setField(object,field,value) object[field]=value end

local function read(object, field)
    if object == nil then return nil end
    local ok, value = pcall(getField,object,field)
    if ok then return value end
    return nil
end

function Engine.new(environment)
    return setmetatable({ environment = environment or _G, classes = {},metrics={calls=0,missing=0} }, Engine)
end

function Engine:read(object, field)
    return read(object, field)
end

-- Runtime đã có đường dẫn DFM tuyệt đối đúng cho Android/iOS.
-- Adapter legacy ánh xạ Documents/* cả khi đường dẫn iOS đã đúng.
-- Chỉ lấy io gốc khi chuỗi environment -> host và io.__index -> host.io
-- khớp cấu trúc adapter đang phát; giữ nguyên IO khác.
function Engine:fileIO()
    local library=read(self.environment,"io")
    local ok,environmentMeta=pcall(getmetatable,self.environment)
    local host=ok and type(environmentMeta)=="table" and rawget(environmentMeta,"__index") or nil
    local native=type(host)=="table" and read(host,"io") or nil
    local got,libraryMeta=pcall(getmetatable,library)
    if native~=library and type(native)=="table" and got and type(libraryMeta)=="table"
        and rawget(libraryMeta,"__index")==native and type(read(native,"open"))=="function" then
        return native,"host-absolute"
    end
    return library,"environment-absolute"
end

function Engine:method(object, methodName, ...)
    local method = read(object, methodName)
    if type(method) ~= "function" then
        self.metrics.missing=self.metrics.missing+1
        return false, "Không có phương thức " .. methodName
    end
    -- Chuyển tiếp toàn bộ đối số và kết quả, kể cả nil ở giữa/cuối.
    self.metrics.calls=self.metrics.calls+1;return pcall(method, object, ...)
end

function Engine:static(library, functionName, ...)
    local callback = read(library, functionName)
    if type(callback) ~= "function" then
        self.metrics.missing=self.metrics.missing+1
        return false, "Không có hàm tĩnh " .. functionName
    end
    self.metrics.calls=self.metrics.calls+1;return pcall(callback, ...)
end

function Engine:methodValue(object, methodName, ...)
    local ok, value = self:method(object, methodName, ...)
    if ok then return value end
    return nil
end

function Engine:staticValue(library, functionName, ...)
    local ok, value = self:static(library, functionName, ...)
    if ok then return value end
    return nil
end

function Engine:resolve(className)
    local cached = self.classes[className]
    if cached ~= nil then return cached end

    local value = read(self.environment, className)
        or read(read(self.environment, "UE"), className)
    local importer = read(self.environment, "import")
    if value == nil and type(importer) == "function" then
        local ok, imported = pcall(importer, className)
        if ok then value = imported end
    end
    -- Không cache nil: lớp có thể chỉ được nạp sau khi chuyển cảnh.
    if value ~= nil then self.classes[className] = value end
    return value
end

function Engine:isValid(object)
    if object == nil or object == false then return false end
    local environment = self.environment
    local isValid = read(environment, "isvalid")
    if type(isValid) == "function" then
        local ok, valid = pcall(isValid, object)
        if ok and type(valid) == "boolean" then return valid end
    end

    local nativeHandle = read(object, "__cppinst")
        or read(object, "_cppIns") or read(object, "_cppinst") or object
    local isCppValid = read(environment, "iscppvalid")
    if type(isCppValid) == "function" then
        local ok, valid = pcall(isCppValid, nativeHandle)
        if ok and type(valid) == "boolean" then return valid end
    end
    return type(object) == "table" or type(object) == "userdata"
end

function Engine:world()
    local getter = read(self.environment, "GetWorld")
    if type(getter) == "function" then
        local ok, world = pcall(getter)
        if ok and self:isValid(world) then return world end
    end

    local flow = read(read(self.environment, "Facade"), "GameFlowManager")
    local world = self:methodValue(flow, "GetWorld")
    if self:isValid(world) then return world end
    return nil
end

function Engine:gameTable(path,keepNative)
    local manager = read(read(self.environment, "Facade"), "TableManager")
        or read(self.environment, "TableManager")
    local data = self:methodValue(manager, "GetTable", path)
    if type(data) == "userdata" and not keepNative then
        data = self:methodValue(data, "TableExtend") or data
    end
    return data
end

function Engine:module(name)
    return self:read(self:read(self:read(self.environment,"package"),"loaded"),name)
end

function Engine:rowField(data,id,field)
    local row=self:read(data,tostring(id))or self:read(data,id)
    local value=self:read(row,field)
    if value~=nil then return value end
    return self:methodValue(data,"GetRowField",tostring(id),field)
end

function Engine:text(value)
    if value == nil or value == false then return "" end
    if type(value) ~= "string" then
        local converted = self:staticValue(
            self:resolve("KismetTextLibrary"), "Conv_TextToString", value
        )
        if type(converted) == "string" then value = converted end
    end
    local ok, text = pcall(tostring, value)
    if not ok or text:match("^table: 0x") or text:match("^userdata: 0x") then
        return ""
    end
    return text:match("^%s*(.-)%s*$")
end

function Engine:name(value)
    if type(value)=="string"then return value end
    local converted=self:methodValue(value,"ToString")
    if type(converted)=="string"then return converted end
    local ok,text=pcall(tostring,value)
    if ok and not text:match("^userdata:")and not text:match("^table:")then return text end
    -- FName is not FText; never pass a bone name to Conv_TextToString.
    local result=self:staticValue(self:resolve("KismetStringLibrary"),"Conv_NameToString",value)
    return type(result)=="string"and result or ""
end

-- ID game dùng số nguyên 64 bit. Không round qua float hoặc chấp nhận ID lẻ.
function Engine:id(value)
    if type(value)=="table" or type(value)=="userdata" then
        local util=self:resolve("ItemIDUtil")
        local converted=self:staticValue(util,"ToUint64",value)
        if type(converted)=="number"or type(converted)=="string"then value=converted end
        local converter=read(self.environment,"ToUint64")
        if type(converter)=="function" then
            local ok,number=pcall(converter,value)
            if ok and (type(number)=="number" or type(number)=="string") then value=number end
        end
        if type(value)=="table" or type(value)=="userdata" then value=self:text(value) end
    end
    if type(value) == "string" and not value:match("^%d+$") then return nil end
    if type(value) ~= "string" and type(value) ~= "number" then return nil end
    local number = tonumber(value)
    local integer = number and math.tointeger(number)
    if integer and integer > 0 then return integer end
end

function Engine:arrayValues(container, maximum)
    local values = {}
    maximum = maximum or 512
    if type(container) == "table" and type(self:read(container,"Num"))~="function" then
        for index, value in ipairs(container) do
            if index > maximum then break end
            values[#values + 1] = value
        end
        return values
    end

    local count = self:methodValue(container, "Num")
    if type(count) ~= "number" then return values end
    count = math.max(0, math.min(maximum, math.floor(count)))
    for index = 0, count - 1 do
        local value = self:methodValue(container, "Get", index) or self:read(container, index)
        if value ~= nil then values[#values + 1] = value end
    end
    return values
end

function Engine:write(object, field, value)
    if object == nil then return false, "Object không còn tồn tại" end
    return pcall(setField,object,field,value)
end

function Engine:construct(name, ...)
    local class = self:resolve(name) or self:read(self.environment, "F" .. name)
    if class == nil then return nil, "Chưa nạp lớp " .. name end
    local ok, value = pcall(class, ...)
    if ok then return value end
    return nil, tostring(value)
end

function Engine:vector(x, y, z)
    local constructor = self:read(self.environment, "FVector") or self:resolve("Vector")
    if constructor then local ok, value = pcall(constructor, x, y, z); if ok then return value end end
    return nil
end

function Engine:vector2(x, y)
    local constructor = self:read(self.environment, "FVector2D") or self:resolve("Vector2D")
    if constructor then local ok, value = pcall(constructor, x, y); if ok then return value end end
    return nil
end

function Engine:color(red, green, blue, alpha)
    local constructor = self:read(self.environment, "FLinearColor") or self:resolve("LinearColor")
    if constructor then local ok, value = pcall(constructor, red, green, blue, alpha or 1); if ok then return value end end
    return nil
end

function Engine:component(actor, name)
    local direct = self:read(actor, name)
    if self:isValid(direct) then return direct end
    local class = self:resolve(name)
    if not class then return nil end
    local componentClass = self:staticValue(class, "StaticClass") or class
    local component = self:methodValue(actor, "GetComponentByClass", componentClass)
    if not self:isValid(component) then
        component = self:staticValue(self:resolve("GameplayBlueprintHelper"),
            "FindComponentByClass", actor, componentClass)
    end
    if self:isValid(component) then return component end
end

function Engine:components(actor,name,maximum)
    local result,seen={},{}
    local class=self:resolve(name)
    if class then
        local componentClass=self:staticValue(class,"StaticClass") or class
        local ok,values,extra=self:method(actor,"GetComponentsByClass",componentClass)
        if ok then
            local container=(type(values)=="table" or type(values)=="userdata") and values or extra
            for _,component in ipairs(self:arrayValues(container,maximum or 32)) do
                if self:isValid(component) and not seen[component] then
                    seen[component]=true;result[#result+1]=component
                end
            end
        end
    end
    local first=self:component(actor,name)
    if first and not seen[first] then result[#result+1]=first end
    return result
end

function Engine:newArray(className)
    local slua = self:read(self.environment, "slua")
    local constructor = self:read(slua, "Array")
    local kinds = self:resolve("EPropertyClass")
    if type(constructor) ~= "function" then return nil end
    local kind = self:read(kinds, "Object") or self:read(kinds, "UObject")
    if not kind then return nil end
    local ok, array = pcall(constructor, kind, self:resolve(className or "Actor"))
    if ok then return array end
end

function Engine:actors(world, classNames, maximum)
    local result, seen, supported = {}, {}, false
    maximum = maximum or 512
    local gameplay = self:resolve("GameplayStatics") or self:resolve("UGameplayStatics")
    for _, name in ipairs(classNames) do
        local class = self:resolve(name)
        if class then
            local out = self:newArray("Actor")
            local actorClass = self:staticValue(class, "StaticClass") or class
            local ok, returned, extra
            if out then ok, returned, extra = self:static(gameplay, "GetAllActorsOfClass", world, actorClass, out)
            else ok, returned, extra = self:static(gameplay, "GetAllActorsOfClass", world, actorClass) end
            if ok then
                supported = true
                local container=(type(returned)=="table"or type(returned)=="userdata")and returned
                    or ((type(extra)=="table"or type(extra)=="userdata")and extra)or out
                local values=self:arrayValues(container,maximum)
                for _, actor in ipairs(values) do
                    if not seen[actor] and self:isValid(actor) then
                        seen[actor] = true
                        result[#result + 1] = actor
                        if #result >= maximum then return result, supported end
                    end
                end
            end
        end
    end
    return result, supported
end

function Engine:recentActors(world, className, tailCount)
    local result, seen = {}, {}
    tailCount = tailCount or 400
    local gameplay = self:resolve("GameplayStatics") or self:resolve("UGameplayStatics")
    local class = self:resolve(className or "Actor") or self:resolve("AActor")
    if not gameplay or not class then return result end
    local out = self:newArray("Actor")
    local actorClass = self:staticValue(class, "StaticClass") or class
    local ok, returned, extra
    if out then ok, returned, extra = self:static(gameplay, "GetAllActorsOfClass", world, actorClass, out)
    else ok, returned, extra = self:static(gameplay, "GetAllActorsOfClass", world, actorClass) end
    if not ok then return result end
    local container = (type(returned) == "table" or type(returned) == "userdata") and returned
        or ((type(extra) == "table" or type(extra) == "userdata") and extra) or out
    if type(container) == "table" and type(self:read(container, "Num")) ~= "function" then
        local total = #container
        local stop = math.max(1, total - tailCount + 1)
        for index = total, stop, -1 do
            local actor = container[index]
            if actor and not seen[actor] and self:isValid(actor) then
                seen[actor] = true; result[#result + 1] = actor
            end
        end
        return result
    end
    local total = self:methodValue(container, "Num")
    if type(total) ~= "number" or total <= 0 then return result end
    total = math.floor(total)
    local stop = math.max(0, total - tailCount)
    for index = total - 1, stop, -1 do
        local actor = self:methodValue(container, "Get", index) or self:read(container, index)
        if actor and not seen[actor] and self:isValid(actor) then
            seen[actor] = true; result[#result + 1] = actor
        end
    end
    return result
end

function Engine:actorSlice(world, className, cursor, limit, tailCount)
    local result, seen = {}, {}
    limit = limit or 600
    tailCount = tailCount or 200
    local gameplay = self:resolve("GameplayStatics") or self:resolve("UGameplayStatics")
    local class = self:resolve(className or "Actor") or self:resolve("AActor")
    if not gameplay or not class then return result, 0, 0 end
    local out = self:newArray("Actor")
    local actorClass = self:staticValue(class, "StaticClass") or class
    local ok, returned, extra
    if out then ok, returned, extra = self:static(gameplay, "GetAllActorsOfClass", world, actorClass, out)
    else ok, returned, extra = self:static(gameplay, "GetAllActorsOfClass", world, actorClass) end
    if not ok then return result, 0, 0 end
    local container = (type(returned) == "table" or type(returned) == "userdata") and returned
        or ((type(extra) == "table" or type(extra) == "userdata") and extra) or out
    local isLuaTable = (type(container) == "table" and type(self:read(container, "Num")) ~= "function")
    local total = isLuaTable and #container or self:methodValue(container, "Num")
    if type(total) ~= "number" or total <= 0 then return result, 0, 0 end
    total = math.floor(total)
    local function getAt(idx)
        if isLuaTable then return container[idx + 1] end
        return self:methodValue(container, "Get", idx) or self:read(container, idx)
    end
    -- 1. Luôn quét phần đuôi (actor vừa mới spawn) trước để bắt ngay lập tức.
    local tailStart = math.max(0, total - tailCount)
    for idx = total - 1, tailStart, -1 do
        local actor = getAt(idx)
        if actor and not seen[actor] and self:isValid(actor) then
            seen[actor] = true; result[#result + 1] = actor
        end
    end
    -- 2. Quét xoay vòng toàn bộ mảng Actor (bắt cả actor được object-pool ở đầu/giữa mảng).
    local startIdx = (cursor or 0) % total
    local endIdx = math.min(total - 1, startIdx + limit - 1)
    for idx = startIdx, endIdx do
        local actor = getAt(idx)
        if actor and not seen[actor] and self:isValid(actor) then
            seen[actor] = true; result[#result + 1] = actor
        end
    end
    local nextCursor = (endIdx + 1 >= total) and 0 or (endIdx + 1)
    return result, nextCursor, total
end

function Engine:retain(object)
    local slua = self:read(self.environment, "slua")
    local addRef = self:read(slua, "addRef")
    if type(addRef)=="function"then local ok,result=pcall(addRef,object);return ok and result~=false end
    return false
end

function Engine:release(object)
    local slua = self:read(self.environment, "slua")
    local removeRef = self:read(slua, "removeRef")
    if type(removeRef) == "function" then pcall(removeRef, object) end
end

return Engine

