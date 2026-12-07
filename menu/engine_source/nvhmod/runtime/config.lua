local Settings=require("nvhmod.settings")
local JSON=require("nvhmod.json")
local Config={}
Config.__index=Config

function Config.new(engine,root)
    return setmetatable({engine=engine,path=root.."NVHMOD_ENGINE_CONFIG.json",values=Settings.new(),revision=0,
        skins={gun={},knife={},character={}},status="Chưa lưu cấu hình"},Config)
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
    self.revision=self.revision+1;self.status="Đã lưu cấu hình";return true
end

function Config:load()
    local ioLibrary=self.engine:read(self.engine.environment,"io")
    local open=self.engine:read(ioLibrary,"open")
    if type(open)~="function" then return false,"Không có API đọc file" end
    local file=open(self.path,"rb")
    if not file then return false,"Chưa có cấu hình đã lưu" end
    local ok,data=pcall(function()local content=file:read(32769);file:close();return content end)
    if not ok or type(data)~="string" or #data>32768 then return false,"Cấu hình lỗi hoặc quá lớn" end
    local decoded,payload=pcall(JSON.decode,data)
    if not decoded or type(payload)~="table" or payload.schema~=1 then return false,"Sai phiên bản cấu hình" end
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
    self.skins=skins;self.revision=self.revision+1;self.status="Đã tải cấu hình";return true
end
return Config
