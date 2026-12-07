-- Dữ liệu skin được đọc từ bảng game, giữ nguyên quan hệ skin -> vũ khí/nhân vật.
local Catalog = {}
Catalog.__index = Catalog

local TABLES = {
    gun = { path = "WeaponSkin/WeaponSkinDataTable", ownerField = "BaseWeaponId" },
    knife = { path = "WeaponSkin/MeleeWeaponSkinDataTable", ownerField = "MeleeWeaponID" },
    character = { path = "Hero/HeroFashionData", ownerField = "BelongedHeroID" },
}

function Catalog.new(engine)
    return setmetatable({ engine = engine, cache = {}, revision = 0 }, Catalog)
end

function Catalog:clear()
    self.cache = {};self.nameCache={};self.itemData=nil
    self.revision = self.revision + 1
end

function Catalog:setWorld(world)
    if world ~= self.world then
        self.world = world
        self:clear()
    end
end

function Catalog:itemName(itemId)
    local engine = self.engine
    self.nameCache=self.nameCache or{}
    local saved=self.nameCache[itemId];local clock=engine.clock or 0
    if saved and clock-saved.time<1 then return saved.value end
    local loaded = engine:read(engine:read(engine.environment, "package"), "loaded")
    local helper = engine:read(loaded, "DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
    local name=engine:text(engine:staticValue(helper,"GetItemName",itemId))
    if name==""then
        self.itemData=self.itemData or engine:gameTable("GameItem")
        name=engine:text(engine:rowField(self.itemData,itemId,"Name")or engine:rowField(self.itemData,itemId,"ShortName"))
    end
    if name~=""then self.nameCache[itemId]={value=name,time=clock}end
    return name
end

function Catalog:read(category)
    local specification = TABLES[category]
    if not specification then return nil, "Danh mục không hợp lệ" end
    if self.cache[category] then return self.cache[category] end

    local engine = self.engine
    local data = engine:gameTable(specification.path)
    if type(data) ~= "table" then
        return nil, "Chưa đọc được bảng " .. specification.path
    end
    local records, byId, byOwner = {}, {}, {}
    for key, row in pairs(data) do
        local skinId = category=="character"and engine:id(engine:read(row,"FashionID"))or engine:id(engine:read(row, "ID"))
            or engine:id(engine:read(row, "Id")) or engine:id(key)
        local ownerId = engine:id(engine:read(row, specification.ownerField))
        if skinId and ownerId and not byId[skinId] then
            local name = engine:text(engine:read(row, "Name"))
            if name == "" then name = self:itemName(skinId) end
            if name == "" then name = "Skin " .. tostring(skinId) end
            local record = { id = skinId, ownerId = ownerId, name = name,
                category = category, sourceTable = specification.path }
            records[#records + 1] = record
            byId[skinId] = record
            local ownerRecords = byOwner[ownerId] or {}
            byOwner[ownerId] = ownerRecords
            ownerRecords[#ownerRecords + 1] = record
        end
    end
    local function byIdentifier(first, second) return first.id < second.id end
    table.sort(records, byIdentifier)
    for _, ownerRecords in pairs(byOwner) do table.sort(ownerRecords, byIdentifier) end
    local result = { records = records, byId = byId, byOwner = byOwner }
    self.cache[category] = result
    return result
end

function Catalog:variants(kind,skinId)
    if kind~="color" and kind~="mystical" then return nil,"Mẫu không hợp lệ" end
    local path=kind=="color" and "WeaponSkin/WeaponFancyColorSkinTable" or "WeaponSkin/MysticalSkinColorMaterial"
    local data=self.engine:gameTable(path)
    if type(data)~="table" then return {},"Chưa đọc được bảng mẫu" end
    local result={}
    for key,row in pairs(data) do
        local parent=self.engine:id(self.engine:read(row,"SkinId")) or self.engine:id(self.engine:read(row,"SkinID"))
        if parent==self.engine:id(skinId) then
            local id=self.engine:id(self.engine:read(row,kind=="color" and "FancyColorID" or "AppearanceID")) or self.engine:id(key)
            if id then
                local name=self.engine:text(self.engine:read(row,"Name"))
                result[#result+1]={id=id,name=name~="" and name or ("Mẫu "..tostring(id))}
            end
        end
    end
    table.sort(result,function(a,b)return a.id<b.id end);return result
end

function Catalog:isKnife(owner)
    local data=self:read("knife")
    if data and data.byOwner[self.engine:id(owner)]then return true end
    local helper=self.engine:module("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
        or self.engine:module("DFM.StandaloneLua.BusinessTool.StructTool.ItemHelperTool")
    local config=self.engine:read(self.engine.environment,"ItemConfig")
    local kind=self.engine:read(self.engine:read(config,"EWeaponItemType"),"Melee")
    return kind~=nil and self.engine:staticValue(helper,"GetSubTypeById",owner)==kind
end

function Catalog:forOwner(category, ownerId)
    local id = self.engine:id(ownerId)
    if not id then return nil, "ID chủ sở hữu không hợp lệ" end
    local data, errorMessage = self:read(category)
    if not data then return nil, errorMessage end
    if category=="knife"and self:isKnife(id)then return data.records end
    return data.byOwner[id] or {}
end

function Catalog:find(category, skinId, ownerId)
    local id = self.engine:id(skinId)
    if not id then return nil, "ID skin phải là số nguyên dương" end
    local data, errorMessage = self:read(category)
    if not data then return nil, errorMessage end
    local skin = data.byId[id]
    if not skin then return nil, "Không có ID skin này trong dữ liệu game" end
    if ownerId ~= nil and skin.ownerId ~= self.engine:id(ownerId) and not(category=="knife"and self:isKnife(ownerId))then
        return nil, "Skin này không thuộc vũ khí hoặc nhân vật đã chọn"
    end
    return skin
end

return Catalog
