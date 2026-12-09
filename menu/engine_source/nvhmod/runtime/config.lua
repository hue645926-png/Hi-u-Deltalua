local Settings=require("nvhmod.settings")
local JSON=require("nvhmod.json")
local Config={}
Config.__index=Config

function Config.new(engine,root)
    local scope=engine:read(engine.environment,"NVHMOD_CONFIG_SCOPE")
    local filename="NVHMOD_ENGINE_CONFIG.json"
    local kvFilename="NVHMOD_CONFIG.ini"
    if type(scope)=="string" and scope:match("^[A-Za-z0-9]+$") and #scope>=6 then
        filename="NVHMOD_CFG_"..scope..".json"
        kvFilename="NVHMOD_CFG_"..scope..".ini"
    end
    return setmetatable({engine=engine,path=root..filename,kvPath=root..kvFilename,scope=scope,values=Settings.new(),revision=0,
        skins={gun={},knife={},character={}},status="Chưa lưu cấu hình"},Config)
end

local function encodeKeyValue(values)
    local keys={}
    for k in pairs(Settings.defaults) do keys[#keys+1]=k end
    table.sort(keys)
    local lines={"# NVHMOD Config (key=value) — 0/false = tat, 1/true = bat"}
    for _,k in ipairs(keys) do
        local v=values[k]
        if type(v)=="boolean" then lines[#lines+1]=k.."="..(v and "1" or "0")
        elseif type(v)=="number" or type(v)=="string" then lines[#lines+1]=k.."="..tostring(v) end
    end
    return table.concat(lines,"\n").."\n"
end

local function applyKeyValueText(values,text)
    local applied=0
    for line in (text.."\n"):gmatch("([^\r\n]*)\r?\n") do
        local trimmed=line:match("^%s*(.-)%s*$")
        if trimmed~="" and trimmed:sub(1,1)~="#" and trimmed:sub(1,2)~="//" then
            local key,raw=trimmed:match("^([%w_]+)%s*=%s*(.-)%s*$")
            if key and raw and Settings.defaults[key]~=nil then
                local defType=type(Settings.defaults[key])
                local parsed
                if defType=="boolean" then
                    local low=raw:lower()
                    if low=="1" or low=="true" or low=="on" then parsed=true
                    elseif low=="0" or low=="false" or low=="off" then parsed=false end
                elseif defType=="number" then
                    parsed=tonumber(raw)
                elseif defType=="string" then
                    parsed=raw
                end
                if parsed~=nil and Settings.assign(values,key,parsed) then applied=applied+1 end
            end
        end
    end
    return applied
end

function Config:applyPayload(payload)
    if type(payload)~="table" or payload.schema~=1 then return false,"Sai phiên bản cấu hình" end
    local values=Settings.new()
    for key,value in pairs(type(payload.values)=="table" and payload.values or {}) do Settings.assign(values,key,value) end
    -- Chỉ nhận cấu trúc ID đã biết, không nạp code hay dùng load() để đọc cấu hình.
    local skins={gun={},knife={},character={}}
    for category,records in pairs(type(payload.skins)=="table" and payload.skins or {}) do
        if skins[category] and type(records)=="table" then
            for owner,selection in pairs(records) do
                if self.engine:id(owner) and type(selection)=="table" and self.engine:id(selection.id) then
                    skins[category][tostring(self.engine:id(owner))]={id=self.engine:id(selection.id),
                        color=math.max(0,math.tointeger(tonumber(selection.color)) or 0),
                        mystical=math.max(0,math.tointeger(tonumber(selection.mystical)) or 0),
                        seed=math.max(0,math.min(2147483647,math.tointeger(tonumber(selection.seed))or 0)),
                        wear=math.max(0,math.min(1,tonumber(selection.wear) or 0))}
                end
            end
        end
    end
    for key,value in pairs(values) do self.values[key]=value end
    self.skins=skins;self.revision=self.revision+1;return true
end

function Config:save()
    local ioLibrary=self.engine:read(self.engine.environment,"io")
    local open=self.engine:read(ioLibrary,"open")
    if type(open)~="function" then return false,"Không có API lưu file" end
    local data=JSON.encode({schema=1,values=self.values,skins=self.skins})
    local file=open(self.path..".tmp","wb")
    if not file then return false,"Không mở được file cấu hình" end
    local ok,err=pcall(function()assert(file:write(data));file:close()end)
    if not ok then pcall(function()file:close()end);return false,tostring(err) end
    local renamed,result=self.engine:static(self.engine:read(self.engine.environment,"os"),"rename",self.path..".tmp",self.path)
    if not renamed or not result then return false,"Không hoàn tất ghi cấu hình" end
    -- Đồng thời xuất file text thuần key=value tại Saved/LuaDebug/LuaSource/DFM/ để người dùng có thể chỉnh tay.
    pcall(function()
        local kv=open(self.kvPath,"wb")
        if kv then kv:write(encodeKeyValue(self.values));kv:close() end
    end)
    self.revision=self.revision+1;self.status="Đã lưu cấu hình riêng của key";return true,self.status
end

function Config:load()
    local ioLibrary=self.engine:read(self.engine.environment,"io")
    local open=self.engine:read(ioLibrary,"open")
    if type(open)~="function" then return false,"Không có API đọc file" end
    local loadedAny=false
    local file=open(self.path,"rb")
    if file then
        local ok,data=pcall(function()local content=file:read(32769);file:close();return content end)
        if not ok or type(data)~="string" or #data>32768 then return false,"Cấu hình lỗi hoặc quá lớn" end
        local decoded,payload=pcall(JSON.decode,data)
        if not decoded then return false,"Sai phiên bản cấu hình" end
        local applied,err=self:applyPayload(payload)
        if not applied then return false,err end
        loadedAny=true
    end
    local kvFile=open(self.kvPath,"rb")
    if kvFile then
        local ok,kvData=pcall(function()local content=kvFile:read(16385);kvFile:close();return content end)
        if ok and type(kvData)=="string" and #kvData<=16384 then
            if applyKeyValueText(self.values,kvData)>0 then
                self.revision=self.revision+1
                loadedAny=true
            end
        end
    end
    if not loadedAny then return false,"Chưa có cấu hình đã lưu" end
    self.status="Đã tải cấu hình riêng của key";return true,self.status
end
return Config
