-- Dữ liệu skin được đọc từ bảng game, giữ nguyên quan hệ skin -> vũ khí/nhân vật và phân loại thường/đặc biệt.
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
    self.cache = {};self.nameCache={};self.qualityCache={};self.variantMap=nil;self.itemData=nil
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

function Catalog:itemQuality(itemId)
    local engine = self.engine
    self.qualityCache=self.qualityCache or{}
    local saved=self.qualityCache[itemId];local clock=engine.clock or 0
    if saved and clock-saved.time<1 then return saved.value end
    local loaded = engine:read(engine:read(engine.environment, "package"), "loaded")
    local helper = engine:read(loaded, "DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
    local quality=tonumber(engine:staticValue(helper,"GetItemQuality",itemId))
    if not quality or quality<=0 then
        self.itemData=self.itemData or engine:gameTable("GameItem")
        quality=tonumber(engine:rowField(self.itemData,itemId,"Quality"))
    end
    if quality and quality>=1 and quality<=6 then
        quality=math.floor(quality+.5)
        self.qualityCache[itemId]={value=quality,time=clock}
        return quality
    end
    self.qualityCache[itemId]={value=false,time=clock}
    return nil
end

function Catalog:variantIndex()
    if self.variantMap then return self.variantMap end
    local map = {}
    local engine = self.engine
    local function bucket(skinId)
        local entry = map[skinId]
        if not entry then
            entry = { color = {}, mystical = {}, all = {}, seenColor = {}, seenMystical = {} }
            map[skinId] = entry
        end
        return entry
    end
    -- 1. Skin màu đặc biệt (WeaponFancyColorSkinTable)
    local colorTable = engine:gameTable("WeaponSkin/WeaponFancyColorSkinTable")
    if type(colorTable) == "table" then
        local fancyEnum = engine:resolve("EWeaponSkinFancyItemType")
        local colorType = engine:read(fancyEnum, "Color")
        for key, row in pairs(colorTable) do
            local parent = engine:id(engine:read(row, "SkinId")) or engine:id(engine:read(row, "SkinID"))
            local id = engine:id(engine:read(row, "FancyColorID")) or engine:id(key)
            local funcType = engine:read(row, "FuncType")
            local isColor = colorType == nil or funcType == nil or funcType == colorType
            if parent and parent > 0 and id and id > 0 and isColor then
                local b = bucket(parent)
                if not b.seenColor[id] then
                    b.seenColor[id] = true
                    local name = engine:text(engine:read(row, "ColorName"))
                    if name == "" then name = engine:text(engine:read(row, "Name")) end
                    if name == "" then name = engine:text(engine:read(row, "SkinName")) end
                    local item = { kind = "color", id = id, name = name ~= "" and name or ("Màu #" .. tostring(id)) }
                    b.color[#b.color + 1] = item
                    b.all[#b.all + 1] = item
                end
            end
        end
    end
    -- 2. Skin riêng / biến thể đổi màu thực sự (MysticalSkinColorMaterial)
    -- Chỉ giữ các biến thể thực sự đổi màu (c1/c2 khác bản mặc định, mỗi tổ hợp màu giữ 1 đại diện đẹp nhất; bỏ biến thể chỉ khác độ xước/chất liệu).
    local mysticalTable = engine:gameTable("WeaponSkin/MysticalSkinColorMaterial")
    if type(mysticalTable) == "table" then
        local itemHelper = engine:module("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
        local assemblyTool = engine:module("DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool")
        local rawByParent = {}
        for key, row in pairs(mysticalTable) do
            local parent = engine:id(engine:read(row, "SkinID")) or engine:id(engine:read(row, "SkinId"))
            local id = engine:id(engine:read(row, "AppearanceID")) or engine:id(engine:read(row, "MysticalId")) or engine:id(key)
            if parent and parent > 0 and id and id > 0 then
                local list = rawByParent[parent]
                if not list then list = {}; rawByParent[parent] = list end
                local isDefault = engine:read(row, "IsDefault") == 1 or engine:read(row, "IsDefault") == true
                local name = engine:text(engine:read(row, "Name"))
                if name == "" then name = engine:text(engine:read(row, "ColorName")) end
                local rowC1 = tonumber(engine:read(row, "ColorId1") or engine:read(row, "ColorID1") or engine:read(row, "ColorID") or engine:read(row, "ColorId"))
                local rowC2 = tonumber(engine:read(row, "ColorId2") or engine:read(row, "ColorID2"))
                list[#list + 1] = { id = id, isDefault = isDefault, name = name, rowC1 = rowC1, rowC2 = rowC2 }
            end
        end
        for parent, list in pairs(rawByParent) do
            table.sort(list, function(a, c) return a.id < c.id end)
            local bestId = assemblyTool and engine:id(engine:staticValue(assemblyTool, "GetBestAppearanceID", parent)) or nil
            local enriched = {}
            local hasColorMeta = false
            local defaultColorKey = nil
            for _, row in ipairs(list) do
                local c1, c2, sp = row.rowC1, row.rowC2, 0
                if itemHelper then
                    local ok, r1, r2, r3, r4, r5 = engine:static(itemHelper, "GetMysticalSkinFeatureParams", row.id)
                    if ok and (r3 ~= nil or r4 ~= nil or r5 ~= nil) then
                        c1 = tonumber(r3) or c1
                        c2 = tonumber(r4) or c2
                        sp = tonumber(r5) or 0
                    end
                end
                if (c1 and c1 > 0) or (c2 and c2 > 0) then hasColorMeta = true end
                local colorKey = tostring(c1 or 0) .. ":" .. tostring(c2 or 0)
                if row.isDefault and ((c1 and c1 > 0) or (c2 and c2 > 0)) then defaultColorKey = colorKey end
                enriched[#enriched + 1] = {
                    id = row.id, isDefault = row.isDefault, isBest = bestId ~= nil and row.id == bestId,
                    name = row.name, c1 = c1 or 0, c2 = c2 or 0, sp = sp or 0, colorKey = colorKey,
                }
            end
            local b = bucket(parent)
            if hasColorMeta then
                -- Gom theo đúng cặp màu (c1:c2), bỏ màu mặc định và bỏ các bản chỉ khác xước/chất liệu.
                local byColor = {}
                for _, item in ipairs(enriched) do
                    local lowerName = item.name:lower()
                    local wearOnly = lowerName:find("xước", 1, true) or lowerName:find("mòn", 1, true)
                        or lowerName:find("scratch", 1, true) or lowerName:find("wear", 1, true)
                    local realColor = (item.c1 > 0 or item.c2 > 0) and (not defaultColorKey or item.colorKey ~= defaultColorKey)
                    if realColor and not wearOnly and not item.isDefault then
                        local prev = byColor[item.colorKey]
                        local better = not prev
                            or (item.isBest and not prev.isBest)
                            or (item.isBest == prev.isBest and item.sp > prev.sp)
                            or (item.isBest == prev.isBest and item.sp == prev.sp and item.id < prev.id)
                        if better then byColor[item.colorKey] = item end
                    end
                end
                local colorIndex = 0
                local picked = {}
                for _, item in pairs(byColor) do picked[#picked + 1] = item end
                table.sort(picked, function(a, c)
                    if a.isBest ~= c.isBest then return a.isBest == true end
                    if a.c1 ~= c.c1 then return a.c1 < c.c1 end
                    if a.c2 ~= c.c2 then return a.c2 < c.c2 end
                    return a.id < c.id
                end)
                for _, item in ipairs(picked) do
                    if not b.seenMystical[item.id] then
                        b.seenMystical[item.id] = true
                        colorIndex = colorIndex + 1
                        local label = item.name
                        if label == "" then
                            local colorTag = item.c2 > 0 and ("Màu " .. tostring(item.c1) .. "/" .. tostring(item.c2)) or ("Màu " .. tostring(item.c1))
                            label = item.isBest and ("Cực phẩm • " .. colorTag) or ("Đổi màu " .. tostring(colorIndex) .. " • " .. colorTag)
                        end
                        local entry = { kind = "mystical", id = item.id, name = label, isDefault = false, isBest = item.isBest }
                        b.mystical[#b.mystical + 1] = entry
                        b.all[#b.all + 1] = entry
                    end
                end
            else
                -- Bảng rút gọn không có metadata màu: giữ các biến thể hợp lệ không gắn nhãn xước/mòn.
                for _, item in ipairs(enriched) do
                    local lowerName = item.name:lower()
                    local wearOnly = lowerName:find("xước", 1, true) or lowerName:find("mòn", 1, true)
                        or lowerName:find("scratch", 1, true) or lowerName:find("wear", 1, true)
                    if not wearOnly and not b.seenMystical[item.id] then
                        b.seenMystical[item.id] = true
                        local label = item.name ~= "" and item.name or (item.isBest and ("Cực phẩm #" .. tostring(item.id)) or ("Biến thể #" .. tostring(item.id)))
                        local entry = { kind = "mystical", id = item.id, name = label, isDefault = item.isDefault, isBest = item.isBest }
                        b.mystical[#b.mystical + 1] = entry
                        b.all[#b.all + 1] = entry
                    end
                end
            end
        end
    end
    for _, b in pairs(map) do
        table.sort(b.color, function(a, c) return a.id < c.id end)
        table.sort(b.mystical, function(a, c)
            if a.isBest ~= c.isBest then return a.isBest == true end
            if a.isDefault ~= c.isDefault then return a.isDefault == true end
            return a.id < c.id
        end)
        table.sort(b.all, function(a, c)
            if a.kind ~= c.kind then return a.kind == "color" end
            if a.isBest ~= c.isBest then return a.isBest == true end
            if a.isDefault ~= c.isDefault then return a.isDefault == true end
            return a.id < c.id
        end)
    end
    self.variantMap = map
    return map
end

function Catalog:isSpecialSkin(skinId)
    local id = self.engine:id(skinId)
    if not id or id <= 0 then return false end
    -- Chỉ xếp vào SKIN ĐẶC BIỆT khi skin đó thực sự có ít nhất 1 skin riêng / lớp biến thể gắn đúng SkinId của nó.
    local entry = self:variantIndex()[id]
    return entry ~= nil and #entry.all > 0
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
    local variantMap = category ~= "character" and self:variantIndex() or nil
    local records, byId, byOwner = {}, {}, {}
    for key, row in pairs(data) do
        local skinId = category=="character"and engine:id(engine:read(row,"FashionID"))or engine:id(engine:read(row, "ID"))
            or engine:id(engine:read(row, "Id")) or engine:id(key)
        local ownerId = engine:id(engine:read(row, specification.ownerField))
        if skinId and ownerId and not byId[skinId] then
            local name = engine:text(engine:read(row, "Name"))
            if name == "" then name = self:itemName(skinId) end
            if name ~= "" and name:find("[Term#", 1, true) then
                name = name:gsub("%[Term#(%d+)_Name%]", function(refId)
                    local resolved = self:itemName(tonumber(refId))
                    if resolved ~= "" then
                        resolved = resolved:gsub("%s+[Aa]ssault%s+[Rr]ifle$",""):gsub("%s+[Ss]ubmachine%s+[Gg]un$",""):gsub("%s+[Ss]niper%s+[Rr]ifle$",""):gsub("%s+[Mm]arksman%s+[Rr]ifle$","")
                        return resolved
                    end
                    return ""
                end):gsub("^%s*%-+%s*", ""):gsub("%s+", " "):match("^%s*(.-)%s*$") or name
            end
            if name == "" then name = "Skin " .. tostring(skinId) end
            local variants = variantMap and variantMap[skinId] and variantMap[skinId].all or nil
            local special = category ~= "character" and self:isSpecialSkin(skinId) or false
            local record = { id = skinId, ownerId = ownerId, name = name,
                category = category, sourceTable = specification.path,
                special = special, variantCount = variants and #variants or 0 }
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

function Catalog:variants(kind, skinId)
    local id = self.engine:id(skinId)
    if not id then return {}, "ID skin không hợp lệ" end
    local entry = self:variantIndex()[id]
    if kind == "all" or kind == nil then
        return entry and entry.all or {}
    end
    if kind ~= "color" and kind ~= "mystical" then return nil, "Mẫu không hợp lệ" end
    return entry and entry[kind] or {}
end

function Catalog:isKnife(owner)
    local id = self.engine:id(owner)
    if not id then return false end
    local data = self:read("knife")
    if data and data.byOwner[id] then return true end
    local helper = self.engine:module("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
        or self.engine:module("DFM.StandaloneLua.BusinessTool.StructTool.ItemHelperTool")
    local config = self.engine:read(self.engine.environment, "ItemConfig")
    local kind = self.engine:read(self.engine:read(config, "EWeaponItemType"), "Melee")
    return kind ~= nil and self.engine:staticValue(helper, "GetSubTypeById", id) == kind
end

function Catalog:weaponCategory(ownerId)
    return self:isKnife(ownerId) and "knife" or "gun"
end

function Catalog:forOwner(category, ownerId)
    local id = self.engine:id(ownerId)
    if not id then return nil, "ID chủ sở hữu không hợp lệ" end
    local data, errorMessage = self:read(category)
    if not data then return nil, errorMessage end
    if category == "knife" and self:isKnife(id) then return data.records end
    return data.byOwner[id] or {}
end

function Catalog:weaponSkinsForHeld(ownerId, tier)
    local id = self.engine:id(ownerId)
    if not id then return {}, "gun", 0, 0, "Chưa cầm súng hoặc dao" end
    local category = self:weaponCategory(id)
    local list, errorMessage = self:forOwner(category, id)
    if not list then return {}, category, 0, 0, errorMessage end
    local normal, special = {}, {}
    for _, record in ipairs(list) do
        if record.special then special[#special + 1] = record
        else normal[#normal + 1] = record end
    end
    local selected = tier == "special" and special or (tier == "normal" and normal or list)
    return selected, category, #normal, #special, nil
end

function Catalog:find(category, skinId, ownerId)
    local id = self.engine:id(skinId)
    if not id then return nil, "ID skin phải là số nguyên dương" end
    local data, errorMessage = self:read(category)
    if not data then return nil, errorMessage end
    local record = data.byId[id]
    if not record then return nil, "Không tìm thấy ID skin trong danh mục game" end
    if ownerId and category ~= "knife" and record.ownerId ~= self.engine:id(ownerId) then
        return nil, "Skin này không thuộc vật phẩm đang chọn"
    end
    return record
end

return Catalog

