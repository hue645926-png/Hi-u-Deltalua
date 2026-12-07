-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool
-- Debug sources: @ItemConfigTool.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemConfigTool = {}

-- Original source @ItemConfigTool.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:CheckItemHasConfig]
ItemConfigTool.CheckItemHasConfig = function(itemId)
  return ItemConfigTool.GetItemConfigById(itemId) ~= nil
end

-- Original source @ItemConfigTool.lua, lines 17-38.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetBuffById]
ItemConfigTool.GetBuffById = function(id)
  local itemBuffTable = Facade.TableManager:GetTable("BuffEffect")
  if type(id) == "number" then
    id = tostring(id)
  end
  local buffRow = itemBuffTable[id]
  if buffRow then
    return buffRow
  else
    logerror(string.format("Buff ID [%d] not configured, please check!", id))
  end
end

-- Original source @ItemConfigTool.lua, lines 42-55.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetBuffPerformanceByType]
ItemConfigTool.GetBuffPerformanceByType = function(buffId)
  local itemBuffPerformanceTable = Facade.TableManager:GetTable("BuffClientPerformance")
  if type(buffId) ~= "string" then
    buffId = tostring(buffId)
  end
  local buffRow = itemBuffPerformanceTable[buffId]
  if buffRow then
    return buffRow
  else
    logerror(string.format("Buff ID [%s] not configured, please check!", buffId))
  end
end

-- Original source @ItemConfigTool.lua, lines 59-67.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetBuffPerformanceByTypeEnum]
ItemConfigTool.GetBuffPerformanceByTypeEnum = function(buffType)
  local itemBuffPerformanceTable = Facade.TableManager:GetTable("BuffClientPerformance")
  local buffRow = itemBuffPerformanceTable:GetRowByColumn("BuffType", buffType)
  if buffRow then
    return buffRow
  else
    logerror(string.format("Buff Type [%s] not configured, please check!", buffType))
  end
end

-- Original source @ItemConfigTool.lua, lines 71-84.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetLabelById]
ItemConfigTool.GetLabelById = function(id)
  local itemLabelTable = Facade.TableManager:GetTable("ItemLabel")
  if type(id) == "number" then
    id = tostring(id)
  end
  local labelRow = itemLabelTable[id]
  if labelRow then
    return labelRow
  else
    logbox(string.format("配置了不合法的道具标签ID[%d]，需要检查配置@策划", id))
  end
end

-- Original source @ItemConfigTool.lua, lines 88-98.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetItemConfigById]
ItemConfigTool.GetItemConfigById = function(id)
  local itemTable = Facade.TableManager:GetTable("GameItem")
  if id == nil then
    loginfo("传入的itemId为空，请检查")
    return
  end
  if type(id) == "number" then
    id = tostring(id)
  end
  return itemTable[id]
end

-- Original source @ItemConfigTool.lua, lines 105-122.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetNamePrefix]
ItemConfigTool.GetNamePrefix = function(itemMainType, itemSubType)
  if type(itemMainType) ~= "number" or type(itemSubType) ~= "number" then
    logerror("传入的类型错误，请检查 itemMainType itemSubType : ", itemMainType, itemSubType)
    return nil
  end
  if mapCombineType2PrefixNameInitialized == false then
    local GameItemNamePrefixTable = Facade.TableManager:GetTable("GameItemNamePrefix") or {}
    for k, v in pairs(GameItemNamePrefixTable) do
      local firstFourDigit = v.MainType * 100 + v.SubType
      mapCombineType2PrefixName[firstFourDigit] = v.PrefixName
    end
    mapCombineType2PrefixNameInitialized = true
  end
  local firstFourDigit = itemMainType * 100 + itemSubType
  return mapCombineType2PrefixName[firstFourDigit]
end

-- Original source @ItemConfigTool.lua, lines 126-137.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetItemName]
ItemConfigTool.GetItemName = function(id)
  local config = ItemConfigTool.GetItemConfigById(id)
  if config == nil then
    return ""
  end
  local itemName = config.Name
  if not CloseModuleType.bIsCloseDebugItemInfomation then
    return string.format("%s-%d", itemName, id)
  end
  return itemName
end

-- Original source @ItemConfigTool.lua, lines 141-149.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetItemSubName]
ItemConfigTool.GetItemSubName = function(id)
  local config = ItemConfigTool.GetItemConfigById(id)
  if config == nil then
    return ""
  end
  local itemSubName = config.SubName
  return itemSubName
end

-- Original source @ItemConfigTool.lua, lines 153-161.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetItemQuality]
ItemConfigTool.GetItemQuality = function(id)
  local config = ItemConfigTool.GetItemConfigById(id)
  if config == nil then
    return 0
  end
  local quality = config.Quality
  return quality
end

-- Original source @ItemConfigTool.lua, lines 165-173.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetItemSubTagID]
ItemConfigTool.GetItemSubTagID = function(id)
  local config = ItemConfigTool.GetItemConfigById(id)
  if config == nil then
    return 0
  end
  local itemSubTagID = config.TagFilterSub
  return itemSubTagID
end

-- Original source @ItemConfigTool.lua, lines 177-190.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetItemValueById]
ItemConfigTool.GetItemValueById = function(id)
  local itemPriceTable = Facade.TableManager:GetTable("ItemPriceTable")
  if type(id) == "number" then
    id = tostring(id)
  end
  local valueInfo = itemPriceTable[id]
  if valueInfo then
    return valueInfo.Price
  else
    return 0
  end
end

-- Original source @ItemConfigTool.lua, lines 192-198.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetBodyArmorFunctionById]
ItemConfigTool.GetBodyArmorFunctionById = function(id)
  local bodyArmorFunctionTable = Facade.TableManager:GetTable("Armor/BodyArmorFunction")
  if type(id) == "number" then
    id = tostring(id)
  end
  return bodyArmorFunctionTable[id]
end

-- Original source @ItemConfigTool.lua, lines 200-206.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetHelmetArmorFunctionById]
ItemConfigTool.GetHelmetArmorFunctionById = function(id)
  local helmetArmorFunctionTable = Facade.TableManager:GetTable("Armor/HelmetArmorFunction")
  if type(id) == "number" then
    id = tostring(id)
  end
  return helmetArmorFunctionTable[id]
end

-- Original source @ItemConfigTool.lua, lines 210-221.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetItemAssetById]
ItemConfigTool.GetItemAssetById = function(id)
  if not id or id == 0 or string.isempty(id) then
    return nil
  end
  local itemAssetTable = Facade.TableManager:GetTable("CommonItemAsset")
  if type(id) == "number" then
    id = tostring(id)
  end
  return itemAssetTable and itemAssetTable[id] or nil
end

-- Original source @ItemConfigTool.lua, lines 225-231.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetItemIconFromID]
ItemConfigTool.GetItemIconFromID = function(id)
  local itemAsseet = ItemConfigTool.GetItemAssetById(id)
  if itemAsseet == nil then
    return nil
  end
  return itemAsseet.ItemIconPath
end

-- Original source @ItemConfigTool.lua, lines 236-244.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetHealthInfoById]
ItemConfigTool.GetHealthInfoById = function(id)
  local itemHealthTable = Facade.TableManager:GetTable("ItemHealth")
  if type(id) == "number" then
    id = tostring(id)
  end
  return itemHealthTable[id]
end

-- Original source @ItemConfigTool.lua, lines 247-263.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetHudQualityLinearColor]
ItemConfigTool.GetHudQualityLinearColor = function(quality)
  local rowName = HUD_QUALITY_PREFIX .. quality
  local linerColor = Facade.ColorManager:GetLinerColor(rowName)
  if linerColor then
    return linerColor
  else
  end
end

-- Original source @ItemConfigTool.lua, lines 278-296.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetItemQualityLinearColor]
ItemConfigTool.GetItemQualityLinearColor = function(quality, opacity)
  local colorKey = ItemConfigTool.EQualityPrefix[quality] and ItemConfigTool.EQualityPrefix[quality] or nil
  if colorKey then
    return Facade.ColorManager:GetLinerColor(COLORKEY .. colorKey, opacity)
  else
    loginfo(string.format("Linear color for quality [%d] not found.", quality))
  end
end

-- Original source @ItemConfigTool.lua, lines 298-316.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetItemQualitySlateColor]
ItemConfigTool.GetItemQualitySlateColor = function(quality)
  local colorKey = ItemConfigTool.EQualityPrefix[quality] and ItemConfigTool.EQualityPrefix[quality] or nil
  if colorKey then
    return Facade.ColorManager:GetSlateColor(COLORKEY .. colorKey)
  else
    loginfo(string.format("Linear color for quality [%d] not found.", quality))
  end
end

-- Original source @ItemConfigTool.lua, lines 318-332.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetItemQualityColor]
ItemConfigTool.GetItemQualityColor = function(quality)
  local rowName = QUALITY_PREFIX .. quality
  local linerColor = Facade.ColorManager:GetLinerColorByRowName(rowName)
  if linerColor and linerColor.ToFColor then
    return linerColor:ToFColor(true)
  end
end

-- Original source @ItemConfigTool.lua, lines 335-345.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:SetQualityColorByQuality]
ItemConfigTool.SetQualityColorByQuality = function(uiImage, quality)
  local qualityColor = ItemConfigTool.GetItemQualityLinearColor(quality)
  if qualityColor then
    uiImage:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    uiImage:SetColorAndOpacity(qualityColor)
    return true
  else
    uiImage:SetVisibility(ESlateVisibility.Collapsed)
    return false
  end
end

-- Original source @ItemConfigTool.lua, lines 347-356.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetMaxStacksNumById]
ItemConfigTool.GetMaxStacksNumById = function(id)
  local itemConfig = Facade.TableManager:GetTable("GameItem")[tostring(id)]
  if itemConfig then
    local stackNum = itemConfig.MaxStackCount
    return stackNum == 0 and 1 or stackNum
  else
    logwarning(id)
    return 1
  end
end

-- Original source @ItemConfigTool.lua, lines 360-368.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetHeroInfoById]
ItemConfigTool.GetHeroInfoById = function(id)
  local heroDataTable = Facade.TableManager:GetTable("Hero/HeroData")
  if type(id) == "number" then
    id = tostring(id)
  end
  return heroDataTable[id]
end

-- Original source @ItemConfigTool.lua, lines 372-380.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetWeaponPerkInfoById]
ItemConfigTool.GetWeaponPerkInfoById = function(id)
  local weaponPerkTable = Facade.TableManager:GetTable("WeaponPart/WeaponPerkTable")
  if type(id) == "number" then
    id = tostring(id)
  end
  return weaponPerkTable[id]
end

-- Original source @ItemConfigTool.lua, lines 384-386.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetWeaponTypeNameByType]
ItemConfigTool.GetWeaponTypeNameByType = function(type)
  return ItemConfig.MapWeaponItemType2Name[type]
end

-- Original source @ItemConfigTool.lua, lines 389-396.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetTokenItemPathById]
ItemConfigTool.GetTokenItemPathById = function(tokenId)
  local currencyType = MapCurrencyId2ClientType[tokenId]
  if currencyType then
    return ECurrencyClientType2ImgPath[currencyType]
  end
  return nil
end

-- Original source @ItemConfigTool.lua, lines 398-409.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetKeyCellUnlockItemId]
ItemConfigTool.GetKeyCellUnlockItemId = function(keyChainId, mapId, lvl)
  local keyUnlockTb = Facade.TableManager:GetTable("Key/KeyBoxUnlock")
  if keyUnlockTb then
    for key, row in pairs(keyUnlockTb) do
      if tonumber(row.KeyBoxID) == keyChainId and row.MapID == mapId and row.SlotLevel == lvl then
        return tonumber(key)
      end
    end
  end
  return 0
end

-- Original source @ItemConfigTool.lua, lines 411-419.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetKeyBoxUnlockItemRowById]
ItemConfigTool.GetKeyBoxUnlockItemRowById = function(id)
  local keyBoxUnlockTb = Facade.TableManager:GetTable("Key/KeyBoxUnlock")
  if type(id) == "number" then
    id = tostring(id)
  end
  return keyBoxUnlockTb[id]
end

-- Original source @ItemConfigTool.lua, lines 421-436.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetKeyBoxCfgListId]
ItemConfigTool.GetKeyBoxCfgListId = function(id)
  local keyBoxTable = Facade.TableManager:GetTable("Key/KeyBox")
  local ret = {}
  if type(id) == "number" then
    id = tostring(id)
  end
  for _, cfg in pairs(keyBoxTable) do
    if cfg.ItemID == id then
      table.insert(ret, cfg)
    end
  end
  return ret
end

-- Original source @ItemConfigTool.lua, lines 439-459.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetKeyBoxSpaceOrder]
ItemConfigTool.GetKeyBoxSpaceOrder = function(keyChainId, spaceIndex)
  if not spaceOrderMapping then
    spaceOrderMapping = {}
    local keyBoxTable = Facade.TableManager:GetTable("Key/KeyBox")
    for key, row in pairs(keyBoxTable) do
      local id = tonumber(row.ItemID)
      local mapId = row.MapID
      if not spaceOrderMapping[id] then
        spaceOrderMapping[id] = {}
      end
      spaceOrderMapping[id][mapId] = row.Index
    end
  end
  local tmp = spaceOrderMapping[keyChainId]
  if tmp then
    return tmp[spaceIndex]
  end
  return 0
end

-- Original source @ItemConfigTool.lua, lines 461-464.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetExtentionBoxDescRowById]
ItemConfigTool.GetExtentionBoxDescRowById = function(id)
  local extentionBoxDescTb = Facade.TableManager:GetTable("ExtensionBoxDesc")
  return extentionBoxDescTb:GetRowByColumn("ItemID", id)
end

-- Original source @ItemConfigTool.lua, lines 466-474.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetExtItemLevelUpItemId]
ItemConfigTool.GetExtItemLevelUpItemId = function(id)
  local extDesRow = ItemConfigTool.GetExtentionBoxDescRowById(id)
  if not extDesRow or extDesRow.NextLvItemID <= 0 then
    return 0
  end
  return extDesRow.NextLvItemID
end

-- Original source @ItemConfigTool.lua, lines 476-504.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetExtItemLevelUpMaterialList]
ItemConfigTool.GetExtItemLevelUpMaterialList = function(id)
  local ret = {}
  local extDesRow = ItemConfigTool.GetExtentionBoxDescRowById(id)
  if not extDesRow or extDesRow.NextLvItemID <= 0 then
    return ret
  end
  local nextLvExtDesRow = ItemConfigTool.GetExtentionBoxDescRowById(extDesRow.NextLvItemID)
  if not nextLvExtDesRow then
    return ret
  end
  for i = 1, ItemConfig.MAX_LEVEL_UP_MATERIAL_NUM do
    local key1 = string.format("MaterialItemID%d", i)
    local key2 = string.format("MaterialNum%d", i)
    local materialId = nextLvExtDesRow[key1]
    local materialNum = nextLvExtDesRow[key2]
    if 0 < materialId then
      ret[materialId] = materialNum
    else
      break
    end
  end
  return ret
end

-- Original source @ItemConfigTool.lua, lines 509-519.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetItemTagName]
ItemConfigTool.GetItemTagName = function(id)
  if mapId2TagNameInitialized == false then
    local itemTagFilterMapTable = Facade.TableManager:GetTable("ItemTagFilterMap")
    for k, v in pairs(itemTagFilterMapTable) do
      mapId2TagName[tonumber(k)] = v.desc
    end
    mapId2TagNameInitialized = true
  end
  return mapId2TagName[id] or ItemConfig.Loc.DeafultTag
end

-- Original source @ItemConfigTool.lua, lines 522-531.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetItemArmedForceCfgNew]
ItemConfigTool.GetItemArmedForceCfgNew = function(id)
  local armedForceItemTable = Facade.TableManager:GetTable("ArmedForceProps")
  local itemCfg = armedForceItemTable:GetRowByColumn("ItemID", id)
  if itemCfg == nil then
    logwarning("ItemConfigTool.GetItemArmedForceCfgNew nil, item id:", id)
  end
  return itemCfg
end

-- Original source @ItemConfigTool.lua, lines 533-542.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetBagFuncTable]
ItemConfigTool.GetBagFuncTable = function(id)
  local table = Facade.TableManager:GetTable("BagFunc")
  local row = table[id]
  if row then
    return row
  else
    logerror(string.format("Bag Func ID [%d] not configured, please check!", id))
  end
end

-- Original source @ItemConfigTool.lua, lines 544-553.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetChestHangingFuncTable]
ItemConfigTool.GetChestHangingFuncTable = function(id)
  local table = Facade.TableManager:GetTable("ChestHangingFunc")
  local row = table[id]
  if row then
    return row
  else
    logerror(string.format("ChestHanging Func ID [%d] not configured, please check!", id))
  end
end

-- Original source @ItemConfigTool.lua, lines 555-564.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetSafeBoxFuncTable]
ItemConfigTool.GetSafeBoxFuncTable = function(id)
  local table = Facade.TableManager:GetTable("SafeBoxFunc")
  local row = table[id]
  if row then
    return row
  else
    logerror(string.format("SafeBox Func ID [%d] not configured, please check!", id))
  end
end

-- Original source @ItemConfigTool.lua, lines 566-575.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetMeleeAttributeTable]
ItemConfigTool.GetMeleeAttributeTable = function(id)
  local table = Facade.TableManager:GetTable("WeaponMelee/WeaponMeleeAttributeTable")
  local itemCfg = table:GetRowByColumn("ItemId", id)
  if itemCfg == nil then
    logwarning("ItemConfigTool.GetMeleeAttributeTable nil, item id:", id)
  end
  return itemCfg
end

-- Original source @ItemConfigTool.lua, lines 579-590.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:SortByBuffDebuffType]
ItemConfigTool.SortByBuffDebuffType = function(a, b)
  if a.buffDebuffType ~= b.buffDebuffType then
    if a.buffDebuffType == 1 then
      return true
    elseif b.buffDebuffType == 1 then
      return false
    else
      return a.buffDebuffType < b.buffDebuffType
    end
  end
  return a.insertIDX < b.insertIDX
end

-- Original source @ItemConfigTool.lua, lines 593-626.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:FindPermissionActivateCard]
ItemConfigTool.FindPermissionActivateCard = function(id)
  if not Facade.GameFlowManager:CheckIsInFrontEnd() then
    return nil
  end
  local activateCardTable = {}
  local index = 0
  local table = Facade.TableManager:GetTable("SafeAndCardPackActivatingConfig")
  local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
  local itemSubId = ItemHelperTool.GetSubTypeById(id)
  local itemLastNum = id % 10

  local function matchItemCard(cardID)
    local cardSubID = ItemHelperTool.GetSubTypeById(tonumber(cardID))
    local cardLastNum = tonumber(cardID) % 10
    local bSameType = (itemSubId == 9 and cardSubID == 30 or itemSubId == 12 and cardSubID == 31) and true or false
    return bSameType and itemLastNum - cardLastNum == 1
  end

  for _, config in ipairs(table) do
    if matchItemCard(config.TheActivating) and (config.SeasonID == Server.BattlePassServer:GetSeasonID() or config.SeasonID == 0) then
      local activeTime = 0
      activeTime = config.ActiveTime
      if activeTime == 0 and 0 < config.EndTime then
        activeTime = config.EndTime > Facade.ClockManager:GetServerTimestamp() and config.EndTime or 0
      end
      if 0 < activeTime or activeTime == -1 then
        index = index + 1
        activateCardTable[index] = tonumber(config.TheActivating)
      end
    end
  end
  return activateCardTable
end

-- Original source @ItemConfigTool.lua, lines 629-637.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetMysticalWearConfig]
ItemConfigTool.GetMysticalWearConfig = function(wearNum)
  local wearConfig = Facade.TableManager:GetTable("WeaponSkin/MysticalSkinWear")
  for _, value in ipairs(wearConfig) do
    if wearNum > value.WearMin and wearNum <= value.WearMax then
      return value.WearName
    end
  end
  loginfo("未找到对应的磨损度，请检查。")
end

-- Original source @ItemConfigTool.lua, lines 640-648.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetMysticalWearRangeByIndex]
ItemConfigTool.GetMysticalWearRangeByIndex = function(index)
  local wearConfig = Facade.TableManager:GetTable("WeaponSkin/MysticalSkinWear")
  for key, value in ipairs(wearConfig) do
    if key == index then
      return value.WearMin, value.WearMax
    end
  end
  loginfo("未找到对应的磨损度间隔范围，请检查。")
end

-- Original source @ItemConfigTool.lua, lines 651-661.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetMysticalMaxWear]
ItemConfigTool.GetMysticalMaxWear = function()
  local wearConfig = Facade.TableManager:GetTable("WeaponSkin/MysticalSkinWear")
  local wearMax = wearConfig and wearConfig[1] and wearConfig[1].WearMax
  for _, value in ipairs(wearConfig) do
    wearMax = math.max(wearMax, value.WearMax)
  end
  if wearMax then
    return wearMax
  end
  loginfo("未找到对应的磨损度最大值，请检查。")
end

-- Original source @ItemConfigTool.lua, lines 664-671.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetMysticalWearRate]
ItemConfigTool.GetMysticalWearRate = function()
  local wearConfig = Facade.TableManager:GetTable("WeaponSkin/MysticalSkinBasicPara")
  for _, value in pairs(wearConfig) do
    return value.WearCalculator or 1
  end
  loginfo("未找到对应的磨损度比例，请检查。")
  return 1
end

-- Original source @ItemConfigTool.lua, lines 673-680.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetItemRatityID]
ItemConfigTool.GetItemRatityID = function(mysticalId)
  local ratityConfig = Facade.TableManager:GetTable("WeaponSkin/MysticalSkinInfoDataTable")
  local rarity = ratityConfig:GetRowFieldByColumn("MysticalId", mysticalId, "Rarity")
  if rarity then
    return rarity
  end
  loginfo("未找到对应的稀有度，请检查。")
end

-- Original source @ItemConfigTool.lua, lines 682-689.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetItembHasKillCnter]
ItemConfigTool.GetItembHasKillCnter = function(mysticalId)
  local ratityConfig = Facade.TableManager:GetTable("WeaponSkin/MysticalSkinInfoDataTable")
  local bHasKillCnter = ratityConfig:GetRowFieldByColumn("MysticalId", mysticalId, "bHasKillCnter")
  if bHasKillCnter then
    return bHasKillCnter
  end
  loginfo("未找到对应的稀有度，请检查。")
end

-- Original source @ItemConfigTool.lua, lines 691-698.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetCommercializeIconPath]
ItemConfigTool.GetCommercializeIconPath = function(itemType)
  local commercializeConfig = Facade.TableManager:GetTable("CommercializeData")
  local path = commercializeConfig:GetRowByColumn("CommercializeType", itemType, "CommercializeImage")
  if path then
    return path
  end
  loginfo("config is nil, plz check CommercializeData")
end

-- Original source @ItemConfigTool.lua, lines 700-706.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:IsHeroSkinItem]
ItemConfigTool.IsHeroSkinItem = function(id)
  local heroSkinId = tostring(id)
  if string.sub(heroSkinId, 1, 4) == "3000" then
    return true
  end
  return false
end

-- Original source @ItemConfigTool.lua, lines 707-716.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetPendantMysticalTable]
ItemConfigTool.GetPendantMysticalTable = function(mysticalId)
  local pendantMysticalTable = Facade.TableManager:GetTable("WeaponSkin/PendantMysticalSkinTable")
  if pendantMysticalTable and type(mysticalId) == "number" then
    mysticalId = tostring(mysticalId)
    return pendantMysticalTable[mysticalId]
  end
  return nil
end

-- Original source @ItemConfigTool.lua, lines 718-727.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetPendantMysticalDetailInfoTable]
ItemConfigTool.GetPendantMysticalDetailInfoTable = function(detailId)
  local pendantMysticalTable = Facade.TableManager:GetTable("WeaponSkin/MysticalPendantDetailInfoTable")
  if pendantMysticalTable and type(detailId) == "number" then
    detailId = tostring(detailId)
    return pendantMysticalTable[detailId]
  end
  return nil
end

-- Original source @ItemConfigTool.lua, lines 729-732.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetCustomizedDogTagName]
ItemConfigTool.GetCustomizedDogTagName = function(customID)
  local row = Facade.TableManager:GetRowByKey("DogTagCustomInfo", tostring(customID))
  return row and row.ItemName or nil
end

-- Original source @ItemConfigTool.lua, lines 734-737.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetCustomizedDogTagDesc]
ItemConfigTool.GetCustomizedDogTagDesc = function(customID)
  local row = Facade.TableManager:GetRowByKey("DogTagCustomInfo", tostring(customID))
  return row and row.ItemDesc or nil
end

-- Original source @ItemConfigTool.lua, lines 739-742.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetCustomizedDogTagMajorRankID]
ItemConfigTool.GetCustomizedDogTagMajorRankID = function(customID)
  local row = Facade.TableManager:GetRowByKey("DogTagCustomInfo", tostring(customID))
  return row and row.MajorRankID or 0
end

-- Original source @ItemConfigTool.lua, lines 744-747.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetCannotRecycle]
ItemConfigTool.GetCannotRecycle = function(itemID)
  local row = ItemConfigTool.GetItemConfigById(itemID)
  return isvalid(row) and row.CannotRecycle or false
end

-- Original source @ItemConfigTool.lua, lines 749-755.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetMysticalSkinFeatureInfo]
ItemConfigTool.GetMysticalSkinFeatureInfo = function(apperanceId)
  if not apperanceId or type(apperanceId) ~= "number" then
    return
  end
  local MysticalSkinFeatureRow = Facade.TableManager:GetRowByKey("MysticalTemplateTypeTable", apperanceId)
  return MysticalSkinFeatureRow or nil
end

-- Original source @ItemConfigTool.lua, lines 757-764.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetMysticalSkinFeatureParams]
ItemConfigTool.GetMysticalSkinFeatureParams = function(apperanceId)
  local mysticalSkinFeatureRow = ItemConfigTool.GetMysticalSkinFeatureInfo(apperanceId)
  local bIsValid = isvalid(mysticalSkinFeatureRow)
  if not bIsValid then
    return nil
  end
  return mysticalSkinFeatureRow.materialId1, mysticalSkinFeatureRow.materialId2, mysticalSkinFeatureRow.colorId1, mysticalSkinFeatureRow.colorId2, mysticalSkinFeatureRow.specialTypeId
end

-- Original source @ItemConfigTool.lua, lines 766-795.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:IsMandelBrickOrRedBrick]
ItemConfigTool.IsMandelBrickOrRedBrick = function(itemId)
  if not ItemConfigTool.MandelBrickIDSet then
    local dataTable = Facade.TableManager:GetTable("MandelBricksConnections")
    if dataTable then
      ItemConfigTool.MandelBrickIDSet = {}
      for _, config in pairs(dataTable) do
        ItemConfigTool.MandelBrickIDSet[config.ProtoBrickID] = true
        ItemConfigTool.MandelBrickIDSet[config.WastedBrickID] = true
        ItemConfigTool.MandelBrickIDSet[config.RealBrickID] = true
      end
    end
  end
  if ItemConfigTool.MandelBrickIDSet and ItemConfigTool.MandelBrickIDSet[itemId] then
    return true
  end
  if not ItemConfigTool.RedBrickIDSet then
    local dataTable = Facade.TableManager:GetTable("RedBrickRealIDPool")
    if dataTable then
      ItemConfigTool.RedBrickIDSet = {}
      for _, config in pairs(dataTable) do
        ItemConfigTool.RedBrickIDSet[config.UnDecipheredItemID] = true
        ItemConfigTool.RedBrickIDSet[config.RealItemID] = true
      end
    end
  end
  if ItemConfigTool.RedBrickIDSet and ItemConfigTool.RedBrickIDSet[itemId] then
    return true
  end
  return false
end

-- Original source @ItemConfigTool.lua, lines 797-810.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool][string:GetExposureText]
ItemConfigTool.GetExposureText = function(ItemID)
  if not ItemConfigTool.ExposureTextConfig then
    local gameState = InGameController:Get():GetGameState()
    if isvalid(gameState) and gameState.WantedItemExposeTextConfig then
      ItemConfigTool.ExposureTextConfig = {}
      for _, config in pairs(gameState.WantedItemExposeTextConfig) do
        ItemConfigTool.ExposureTextConfig[config.ItemIDName] = config.ExposeText
      end
    end
  end
  if ItemConfigTool.ExposureTextConfig then
    return ItemConfigTool.ExposureTextConfig[tostring(ItemID)]
  end
end

return ItemConfigTool
