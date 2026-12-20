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
    return setmetatable({engine=engine,path=root..filename,backupPath=root..filename:gsub("%.json$","_backup.json"),
        kvPath=root..kvFilename,scope=scope,values=Settings.new(),revision=0,generation=0,storageMode="json-dual-slot",
        skins={gun={},knife={},character={}},status="Chưa lưu cấu hình"},Config)
end

local function encodeKeyValue(values,generation)
    local keys={}
    for k in pairs(Settings.defaults) do keys[#keys+1]=k end
    table.sort(keys)
    local lines={"# NVHMOD Config (key=value) — 0/false = tat, 1/true = bat"}
    if generation then lines[#lines+1]="# NVHMOD generation="..generation end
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
    if type(payload)~="table" or payload.schema~=1 or type(payload.values)~="table" or payload.values==JSON.null then
        return false,"Sai phiên bản cấu hình"
    end
    local values=Settings.new()
    for key,value in pairs(type(payload.values)=="table" and payload.values or {}) do Settings.assign(values,key,value) end
    if not values.combat_button then values.combat_mode=false end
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

-- Hai file JSON luân phiên: luôn ghi vào slot không giữ bản hợp lệ mới nhất.
-- Không phụ thuộc quyền tạo .tmp hoặc os.rename trên runtime game.
local function detail(err)
    return tostring(err or "I/O không trả lý do"):gsub("[\r\n]"," "):sub(1,180)
end

function Config:result(operation,ok,message)
    self.lastOperation=operation;self.lastOK=ok;self.status=message
    self.lastError=ok and nil or message
    return ok,message
end

function Config:openFile(path,mode)
    local library,ioMode=self.engine:fileIO()
    self.ioMode=ioMode
    local open=self.engine:read(library,"open")
    if type(open)~="function" then return nil,"Không có API io.open",false end
    local lastError,missing
    -- Một số host chỉ nhận mode text; JSON/INI đều là UTF-8 text.
    for _,candidate in ipairs({mode.."b",mode}) do
        local ok,file,err,code=pcall(open,path,candidate)
        if ok and file then return file end
        lastError=ok and err or file
        self.lastIOCode=code
        missing=ok and (code==2 or (err==nil and code==nil))
    end
    -- io.open thường đặt cả đường dẫn dài trước lý do lỗi; giữ lý do ở footer.
    if type(lastError)=="string" then
        local prefix=path..": "
        if lastError:sub(1,#prefix)==prefix then lastError=lastError:sub(#prefix+1) end
    end
    return nil,detail(lastError)..(self.lastIOCode and " (mã "..tostring(self.lastIOCode)..")" or ""),missing
end

function Config:readText(path,limit)
    local file,err,missing=self:openFile(path,"r")
    if not file then return nil,err,missing end
    local ok,data,reason=pcall(function()return file:read(limit+1)end)
    local closed,result,closeError=pcall(function()return file:close()end)
    if not ok or type(data)~="string" then return nil,detail(ok and reason or data),false end
    if not closed or not result then return nil,detail(closed and closeError or result),false end
    if #data>limit then return nil,"File cấu hình quá lớn",false end
    return data
end

function Config:writeText(path,data)
    local file,err=self:openFile(path,"w")
    if not file then return false,"Không mở được file cấu hình: "..err end
    local ok,result,reason=pcall(function()return file:write(data)end)
    local closed,closeResult,closeError=pcall(function()return file:close()end)
    if not ok or not result then return false,"Lỗi ghi cấu hình: "..detail(ok and reason or result) end
    if not closed or not closeResult then return false,"Lỗi đóng file cấu hình: "..detail(closed and closeError or closeResult) end
    local actual,readError=self:readText(path,#data)
    if actual~=data then return false,"Không xác minh được file đã ghi: "..detail(readError or "nội dung không khớp") end
    return true
end

function Config:readSlot(path)
    local data,err,missing=self:readText(path,32768)
    if not data then return nil,err,missing end
    local ok,payload=pcall(JSON.decode,data)
    if not ok or type(payload)~="table" or payload.schema~=1 or type(payload.values)~="table" or payload.values==JSON.null then
        return nil,"JSON cấu hình không hợp lệ",false
    end
    local generation=payload.generation
    if generation==nil then generation=0 end -- File V20.5 và cũ hơn.
    if type(generation)~="number" or generation<0 or generation>2147483646 or math.tointeger(generation)==nil then
        return nil,"Số phiên bản cấu hình không hợp lệ",false
    end
    return {payload=payload,generation=generation,path=path}
end

function Config:slots()
    local first,firstError,firstMissing=self:readSlot(self.path)
    local second,secondError,secondMissing=self:readSlot(self.backupPath)
    local newest=first
    if second and (not newest or second.generation>newest.generation) then newest=second end
    return newest,firstError,secondError,firstMissing and secondMissing
end

function Config:save()
    local current=self:slots()
    local generation=(current and current.generation or 0)+1
    local encoded,data=pcall(JSON.encode,{schema=1,generation=generation,values=self.values,skins=self.skins})
    if not encoded then return self:result("save",false,"Không mã hóa được cấu hình: "..detail(data)) end
    if #data>32768 or generation>2147483646 then return self:result("save",false,"Cấu hình vượt giới hạn lưu") end
    local target=current and current.path==self.path and self.backupPath or self.path
    local ok,err=self:writeText(target,data)
    if not ok then return self:result("save",false,err) end
    self.generation=generation;self.revision=self.revision+1;self.activePath=target
    -- INI là bản chỉnh tay; chỉ nạp cùng generation để INI cũ không đè JSON mới.
    local exported,exportError=self:writeText(self.kvPath,encodeKeyValue(self.values,generation))
    self.iniWarning=exported and nil or exportError
    return self:result("save",true,exported and "Đã lưu cấu hình riêng của key" or "Đã lưu JSON; chưa cập nhật được INI: "..detail(exportError))
end

function Config:load()
    local current,firstError,secondError,missing=self:slots()
    local ini,iniError,iniMissing=self:readText(self.kvPath,16384)
    local values=Settings.new()
    local iniGeneration=ini and ini:match("# NVHMOD generation=(%d+)")
    local matching=not current or (current.generation==0 and not iniGeneration)
        or (iniGeneration and tonumber(iniGeneration)==current.generation)
    local applied=ini and matching and applyKeyValueText(values,ini) or 0
    if current then
        local ok,err=self:applyPayload(current.payload)
        if not ok then return self:result("load",false,err) end
        if applied>0 then applyKeyValueText(self.values,ini) end
        if not self.values.combat_button then self.values.combat_mode=false end
        self.generation=current.generation;self.activePath=current.path
        self.iniWarning=ini and not matching and "Bỏ qua INI của lần lưu cũ" or (not iniMissing and iniError or nil)
        local recovered=current.path==self.backupPath
        return self:result("load",true,recovered and "Đã tải cấu hình từ slot dự phòng" or "Đã tải cấu hình riêng của key")
    end
    if applied>0 then
        for key,value in pairs(values) do self.values[key]=value end
        if not self.values.combat_button then self.values.combat_mode=false end
        self.revision=self.revision+1;self.generation=0;self.activePath=self.kvPath
        return self:result("load",true,"Đã tải cấu hình INI; không có JSON hợp lệ")
    end
    local message=missing and iniMissing and "Chưa có cấu hình đã lưu"
        or "Không đọc được cấu hình: "..detail(firstError or secondError or iniError or "INI không có giá trị hợp lệ")
    return self:result("load",false,message)
end
return Config

