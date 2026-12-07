-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.StandaloneLua.BusinessTool.ItemHelperTool
-- Debug sources: @ItemHelperTool.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemHelperTool = {}

-- Original source @ItemHelperTool.lua, lines 11-13.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:IsPresetSlotType]
ItemHelperTool.IsPresetSlotType = function(targetSlotType)
  return ItemHelperTool.IsEquipmentSlotType(targetSlotType) or ItemHelperTool.IsContainerSlotType(targetSlotType)
end

-- Original source @ItemHelperTool.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:IsEquipmentSlotType]
ItemHelperTool.IsEquipmentSlotType = function(targetSlotType)
  return targetSlotType > ESlotType.EquipmentStart and targetSlotType < ESlotType.EquipmentEnd
end

-- Original source @ItemHelperTool.lua, lines 19-21.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:IsContainerSlotType]
ItemHelperTool.IsContainerSlotType = function(targetSlotType)
  return targetSlotType > ESlotType.ContainerStart and targetSlotType < ESlotType.ContainerEnd
end

-- Original source @ItemHelperTool.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:IsBagSlotType]
ItemHelperTool.IsBagSlotType = function(targetSlotType)
  return targetSlotType == ESlotType.ChestHanging or targetSlotType == ESlotType.Bag or targetSlotType == ESlotType.SafeBox
end

-- Original source @ItemHelperTool.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:IsBuyToSlotType]
ItemHelperTool.IsBuyToSlotType = function(targetSlotType)
  return targetSlotType and (targetSlotType < ESlotType.DepositoryStart or targetSlotType > ESlotType.DepositoryEnd)
end

-- Original source @ItemHelperTool.lua, lines 31-35.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:IsMainWeaponSlotType]
ItemHelperTool.IsMainWeaponSlotType = function(targetSlotType)
  return targetSlotType >= ESlotType.MainWeaponLeft and targetSlotType <= ESlotType.MainWeaponRight or targetSlotType >= ESlotType.PVEMainWeaponLeft and targetSlotType <= ESlotType.PVEMainWeaponRight or targetSlotType >= ESlotType.MP_MainWeapon and targetSlotType <= ESlotType.MP_SecondaryWeapon
end

-- Original source @ItemHelperTool.lua, lines 37-39.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:IsSOLWeaponSlotType]
ItemHelperTool.IsSOLWeaponSlotType = function(targetSlotType)
  return targetSlotType == ESlotType.MainWeaponLeft or targetSlotType == ESlotType.MainWeaponRight or targetSlotType == ESlotType.Pistrol
end

-- Original source @ItemHelperTool.lua, lines 41-43.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:IsMpWeaponSlotType]
ItemHelperTool.IsMpWeaponSlotType = function(targetSlotType)
  return targetSlotType >= ESlotType.MP_MainWeapon and targetSlotType <= ESlotType.MP_SecondaryWeapon
end

-- Original source @ItemHelperTool.lua, lines 45-47.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:IsStackSlotType]
ItemHelperTool.IsStackSlotType = function(targetSlotType)
  return targetSlotType >= ESlotType.Medicine and targetSlotType <= ESlotType.Medicine
end

-- Original source @ItemHelperTool.lua, lines 49-51.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:IsMPEquipmentSlotType]
ItemHelperTool.IsMPEquipmentSlotType = function(targetSlotType)
  return targetSlotType > ESlotType.MP_Begin and targetSlotType < ESlotType.MP_End
end

-- Original source @ItemHelperTool.lua, lines 61-64.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:IsArmedForceWithTDMSlotType]
ItemHelperTool.IsArmedForceWithTDMSlotType = function(targetSlotType)
  return targetSlotType >= ESlotType.MP_ArmedForceProp1 and targetSlotType <= ESlotType.MP_ArmedForceProp2 or targetSlotType == ESlotType.MP_ArmedForceTDMProp
end

-- Original source @ItemHelperTool.lua, lines 69-71.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:IsArmedForceProp1SlotType]
ItemHelperTool.IsArmedForceProp1SlotType = function(targetSlotType)
  return targetSlotType == ESlotType.MP_ArmedForceProp1 or targetSlotType == ESlotType.MP_ArmedForceTDMProp
end

-- Original source @ItemHelperTool.lua, lines 76-78.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:IsArmedForceProp2SlotType]
ItemHelperTool.IsArmedForceProp2SlotType = function(targetSlotType)
  return targetSlotType == ESlotType.MP_ArmedForceProp2 or targetSlotType == ESlotType.MP_ArmedForceTDMProp
end

-- Original source @ItemHelperTool.lua, lines 83-85.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:IsSOLArmedForceSlotType]
ItemHelperTool.IsSOLArmedForceSlotType = function(targetSlotType)
  return false
end

-- Original source @ItemHelperTool.lua, lines 90-92.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:IsMPArmedForceSlotType]
ItemHelperTool.IsMPArmedForceSlotType = function(targetSlotType)
  return targetSlotType >= ESlotType.MP_ArmedForceProp1 and targetSlotType <= ESlotType.MP_ArmedForceProp2
end

-- Original source @ItemHelperTool.lua, lines 97-99.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:IsBulletSlotType]
ItemHelperTool.IsBulletSlotType = function(targetSlotType)
  return targetSlotType >= ESlotType.BulletLeft and targetSlotType <= ESlotType.BulletRight
end

-- Original source @ItemHelperTool.lua, lines 109-117.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:IsArmedForceUniquePropById]
ItemHelperTool.IsArmedForceUniquePropById = function(id)
  local itemData = ItemConfigTool.GetItemConfigById(id)
  assertlog(itemData, "itemData is nil, please check item id;[", id, "]")
  local bIsValid = isvalid(itemData) and itemData.GameItemType
  if not bIsValid then
    return false
  end
  return itemData.GameItemType == EExtraGameItemType.ArmedForceProp1 or itemData.GameItemType == EExtraGameItemType.ArmedForceProp2
end

-- Original source @ItemHelperTool.lua, lines 119-121.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:IsArmedForceUniquePropByItem]
ItemHelperTool.IsArmedForceUniquePropByItem = function(item)
  return item.gameItemType == EExtraGameItemType.ArmedForceProp1 or item.gameItemType == EExtraGameItemType.ArmedForceProp2
end

-- Original source @ItemHelperTool.lua, lines 126-134.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:IsArmedForce1PropById]
ItemHelperTool.IsArmedForce1PropById = function(id)
  local itemData = ItemConfigTool.GetItemConfigById(id)
  local bIsValid = isvalid(itemData) and itemData.GameItemType
  if not bIsValid then
    return false
  end
  assertlog(itemData, "itemData is nil, please check item id;[", id, "]")
  return itemData.GameItemType == EExtraGameItemType.ArmedForceProp1
end

-- Original source @ItemHelperTool.lua, lines 136-138.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:IsArmedForce1PropByItem]
ItemHelperTool.IsArmedForce1PropByItem = function(item)
  return item.gameItemType == EExtraGameItemType.ArmedForceProp1
end

-- Original source @ItemHelperTool.lua, lines 142-146.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:IsArmedForce2PropById]
ItemHelperTool.IsArmedForce2PropById = function(id)
  local itemData = ItemConfigTool.GetItemConfigById(id)
  assertlog(itemData, "itemData is nil, please check item id;[", id, "]")
  return itemData.GameItemType == EExtraGameItemType.ArmedForceProp2
end

-- Original source @ItemHelperTool.lua, lines 148-150.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:IsArmedForce2PropByItem]
ItemHelperTool.IsArmedForce2PropByItem = function(item)
  return item.gameItemType == EExtraGameItemType.ArmedForceProp2
end

-- Original source @ItemHelperTool.lua, lines 153-155.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:GetDepositIdByExtId]
ItemHelperTool.GetDepositIdByExtId = function(extId)
  return math.modf(extId / 1000)
end

-- Original source @ItemHelperTool.lua, lines 157-159.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:GetStartExtIdByDepositId]
ItemHelperTool.GetStartExtIdByDepositId = function(depositId)
  return depositId * 1000 + 1
end

-- Original source @ItemHelperTool.lua, lines 162-171.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:CheckIdIsValid]
ItemHelperTool.CheckIdIsValid = function(itemId)
  if itemId == nil then
    return false
  end
  if string.len(itemId) == 11 and string.match(itemId, "^%d+$") then
    return true
  else
    return false
  end
end

-- Original source @ItemHelperTool.lua, lines 173-183.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:GetCombinedTypeById]
ItemHelperTool.GetCombinedTypeById = function(itemId)
  if itemId == nil then
    return
  end
  itemId = tonumber(itemId)
  if itemId == nil then
    return
  end
  return math.floor(tonumber(itemId) / 1.0E7)
end

-- Original source @ItemHelperTool.lua, lines 186-193.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:GetMainTypeById]
ItemHelperTool.GetMainTypeById = function(itemId)
  if itemId == nil then
    return
  end
  return math.floor(tonumber(itemId) / 1.0E9)
end

-- Original source @ItemHelperTool.lua, lines 196-201.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:GetSubTypeById]
ItemHelperTool.GetSubTypeById = function(itemId)
  if itemId == nil then
    return
  end
  return math.floor((itemId - ItemHelperTool.GetMainTypeById(itemId) * 1.0E9) / 1.0E7)
end

-- Original source @ItemHelperTool.lua, lines 204-210.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:GetThirdTypeById]
ItemHelperTool.GetThirdTypeById = function(itemId)
  if itemId == nil then
    return
  end
  local thirdIdStr = string.sub(tostring(itemId), 5, 6)
  return tonumber(thirdIdStr)
end

-- Original source @ItemHelperTool.lua, lines 213-219.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:GetQualityTypeById]
ItemHelperTool.GetQualityTypeById = function(itemId)
  if itemId == nil then
    return
  end
  local qualityIdStr = string.sub(tostring(itemId), 7, 7)
  return tonumber(qualityIdStr) or 0
end

-- Original source @ItemHelperTool.lua, lines 222-228.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:GetMedicalDurableTypeById]
ItemHelperTool.GetMedicalDurableTypeById = function(itemId)
  if itemId == nil then
    return
  end
  local durableIdStr = string.sub(tostring(itemId), 8, 8)
  return tonumber(durableIdStr)
end

-- Original source @ItemHelperTool.lua, lines 230-239.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:GetHealthInfoById]
ItemHelperTool.GetHealthInfoById = function(itemId)
  if itemId == nil then
    return
  end
  local ItemHealthTable = Facade.TableManager:GetTable("ItemHealth")
  if type(itemId) == "number" then
    itemId = tostring(itemId)
  end
  return ItemHealthTable[itemId]
end

-- Original source @ItemHelperTool.lua, lines 242-259.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:GetIsExchangeCostItemById]
ItemHelperTool.GetIsExchangeCostItemById = function(itemId)
  if itemId == nil then
    return
  end
  local mallCfg = Facade.TableManager:GetTable("Mall")
  local exchangeShopItems = Server.ShopServer:GetShopItemsForExchange()
  if exchangeShopItems and next(exchangeShopItems) then
    for k, v in ipairs(exchangeShopItems) do
      for i = 1, MONEY_TYPE_MAX do
        local localInfo = mallCfg[v.exchangeId]
        if localInfo and localInfo["CostItem" .. i .. "ID"] and localInfo["CostItem" .. i .. "ID"] == itemId then
          return true
        end
      end
    end
  end
  return false
end

-- Original source @ItemHelperTool.lua, lines 261-280.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:GetCanExchangeIdListById]
ItemHelperTool.GetCanExchangeIdListById = function(itemId)
  if itemId == nil then
    return
  end
  if ItemHelperTool.CacheExchangeList[itemId] == nil then
    ItemHelperTool.CacheExchangeList = {}
    local canExchangeIdList = {}
    local exchangeShopItems = Server.ShopServer:GetShopItemsForExchange()
    if exchangeShopItems and next(exchangeShopItems) then
      for k, v in ipairs(exchangeShopItems) do
        if v:CheckIsInCostList(itemId) then
          table.insert(canExchangeIdList, v.exchangeId)
        end
      end
    end
    ItemHelperTool.CacheExchangeList[itemId] = canExchangeIdList
  end
  return ItemHelperTool.CacheExchangeList[itemId]
end

-- Original source @ItemHelperTool.lua, lines 282-289.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:GetIconByExtItemId_Selected]
ItemHelperTool.GetIconByExtItemId_Selected = function(extItemId)
  local itemMainType = ItemHelperTool.GetMainTypeById(extItemId)
  local itemSubType = ItemHelperTool.GetSubTypeById(extItemId)
  ensure(itemMainType == EItemType.ExtendItem)
  return ItemConfig.MapExtSubType2IconPath_Selected[itemSubType]
end

-- Original source @ItemHelperTool.lua, lines 291-298.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:GetIconByExtItemId_NonSelected]
ItemHelperTool.GetIconByExtItemId_NonSelected = function(extItemId)
  local itemMainType = ItemHelperTool.GetMainTypeById(extItemId)
  local itemSubType = ItemHelperTool.GetSubTypeById(extItemId)
  ensure(itemMainType == EItemType.ExtendItem)
  return ItemConfig.MapExtSubType2IconPath_NonSelected[itemSubType]
end

-- Original source @ItemHelperTool.lua, lines 300-314.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:GetTypeIconAndTipsByExtItemId]
ItemHelperTool.GetTypeIconAndTipsByExtItemId = function(extItemId)
  local extensionBoxDescTable = Facade.TableManager:GetTable("ExtensionBoxDesc")
  local itemCfg
  for _, cfg in ipairs(extensionBoxDescTable) do
    if extItemId == cfg.ItemID then
      itemCfg = cfg
      break
    end
  end
  if not itemCfg then
    logerror("ExtensionBoxDesc表格中传入的extItemId没有对应的配置，请检查")
    return
  end
  return itemCfg.TypeIcon, itemCfg.TypeTips
end

-- Original source @ItemHelperTool.lua, lines 345-364.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:GetBagCapacityExtendValue]
ItemHelperTool.GetBagCapacityExtendValue = function(id)
  local itemMainType = ItemHelperTool.GetMainTypeById(id)
  if itemMainType == EItemType.Equipment then
    local itemSubType = ItemHelperTool.GetSubTypeById(id)
    local row
    if itemSubType == EEquipmentType.Bag then
      row = ItemConfigTool.GetBagFuncTable(id)
    elseif itemSubType == EEquipmentType.ChestHanging then
      row = ItemConfigTool.GetChestHangingFuncTable(id)
    elseif itemSubType == EEquipmentType.SafeBox then
      row = ItemConfigTool.GetSafeBoxFuncTable(id)
    end
    if row then
      return row.BagIncrementY
    end
  end
  return 0, 0
end

-- Original source @ItemHelperTool.lua, lines 366-372.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:IsCantIntoDsItemById]
ItemHelperTool.IsCantIntoDsItemById = function(id)
  local idstr = string.sub(id, 1, 4)
  local cantIntoDSstr = DFMGlobalConst.GetGlobalConst("ItemNotAllowedIntoDS", 1)
  local strList = string.split(cantIntoDSstr, ",")
  return table.contains(strList or {}, idstr)
end

-- Original source @ItemHelperTool.lua, lines 374-383.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:IsExposureItem]
ItemHelperTool.IsExposureItem = function(id)
  local idstr = string.sub(id, 1, 4)
  if idstr == "1611" then
    return true
  else
    return false
  end
end

-- Original source @ItemHelperTool.lua, lines 385-394.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:FindPermissonInfo]
ItemHelperTool.FindPermissonInfo = function(id)
  local permissionInfo = Facade.TableManager:GetTable("SafeAndCardPackConfig")
  if permissionInfo then
    for _, permissionItemInfo in ipairs(permissionInfo) do
      if tonumber(permissionItemInfo.VirtualItemID) == id then
        return permissionItemInfo
      end
    end
  end
end

-- Original source @ItemHelperTool.lua, lines 396-407.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:FindPermissonArray]
ItemHelperTool.FindPermissonArray = function(type)
  local permissionInfo = Facade.TableManager:GetTable("SafeAndCardPackConfig")
  local itemArr = {}
  if permissionInfo then
    for _, permissionItemInfo in ipairs(permissionInfo) do
      if permissionItemInfo.Type == type then
        itemArr[permissionItemInfo.VirtualItemID] = permissionItemInfo
      end
    end
  end
  return itemArr
end

-- Original source @ItemHelperTool.lua, lines 410-420.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:FindSafeBoxSkinData]
ItemHelperTool.FindSafeBoxSkinData = function()
  local safeboxSkinInfos = Facade.TableManager:GetTable("SafeBoxSkin")
  local safeboxSkinArr = {}
  if safeboxSkinInfos then
    for _, skinInfo in ipairs(safeboxSkinInfos) do
      local skinItem = ItemBase:New(tonumber(skinInfo.SkinID))
      table.insert(safeboxSkinArr, skinItem)
    end
  end
  return safeboxSkinArr
end

-- Original source @ItemHelperTool.lua, lines 422-431.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:FindSafeBoxSkinByID]
ItemHelperTool.FindSafeBoxSkinByID = function(SkinID)
  local safeboxSkinInfo = Facade.TableManager:GetTable("SafeBoxSkin")
  if safeboxSkinInfo then
    for _, safeboxSkin in ipairs(safeboxSkinInfo) do
      if SkinID == tonumber(safeboxSkin.SkinID) then
        return safeboxSkin
      end
    end
  end
end

-- Original source @ItemHelperTool.lua, lines 434-443.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:GetSeasonBySeasonID]
ItemHelperTool.GetSeasonBySeasonID = function(seasonid)
  if not seasonid then
    return nil
  end
  local seasonData = Facade.TableManager:GetTable("Season")
  if seasonData and seasonData[seasonid] then
    return seasonData[seasonid].Index
  end
  return nil
end

-- Original source @ItemHelperTool.lua, lines 445-458.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:IsDecipheredBrickTypeById]
ItemHelperTool.IsDecipheredBrickTypeById = function(itemID)
  local itemMainType = ItemHelperTool.GetMainTypeById(itemID)
  local itemSubType = ItemHelperTool.GetSubTypeById(itemID)
  local itemThirdType = ItemHelperTool.GetThirdTypeById(itemID)
  local bIsGift = itemMainType and itemMainType == EItemType.Gift
  local bIsBlindBoxGift = itemSubType and itemSubType == EGiftType.BlindBoxGift
  local bIsDecipheredBrick = itemThirdType and itemThirdType == EMandelBrickType.DecipheredBrick
  if bIsGift and bIsBlindBoxGift and bIsDecipheredBrick then
    return true
  end
  return false
end

-- Original source @ItemHelperTool.lua, lines 460-462.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:IsMasterSkinPattern]
ItemHelperTool.IsMasterSkinPattern = function(patternId)
  return 20000 <= patternId
end

-- Original source @ItemHelperTool.lua, lines 464-472.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:IsMysticalSkin]
ItemHelperTool.IsMysticalSkin = function(itemID)
  local itemMainType = ItemHelperTool.GetMainTypeById(itemID)
  if itemMainType ~= EItemType.WeaponSkin then
    return false
  end
  local itemThirdType = ItemHelperTool.GetThirdTypeById(itemID)
  return itemThirdType == 0
end

-- Original source @ItemHelperTool.lua, lines 475-478.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:IsMysticalSkinType]
ItemHelperTool.IsMysticalSkinType = function(itemID)
  return ItemHelperTool.GetMainTypeById(itemID) == EItemType.WeaponSkin and ItemHelperTool.GetThirdTypeById(itemID) == 0
end

-- Original source @ItemHelperTool.lua, lines 481-490.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:IsMysticalPendant]
ItemHelperTool.IsMysticalPendant = function(itemID)
  local itemMainType = ItemHelperTool.GetMainTypeById(itemID)
  local itemSubType = ItemHelperTool.GetSubTypeById(itemID)
  if itemMainType ~= EItemType.Adapter or itemSubType ~= ItemConfig.EAdapterItemType.Pendant then
    return false
  end
  local itemThirdType = ItemHelperTool.GetThirdTypeById(itemID)
  return itemThirdType == 64
end

-- Original source @ItemHelperTool.lua, lines 492-501.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:IsHiddenMysticalPendant]
ItemHelperTool.IsHiddenMysticalPendant = function(itemID)
  if not itemID then
    return false
  end
  if not ItemHelperTool.IsMysticalPendant(itemID) then
    return false
  end
  local level = ItemHelperTool.GetQualityTypeById(itemID)
  return level == Module.ItemDetail.Config.MysticalPendantPlusId
end

-- Original source @ItemHelperTool.lua, lines 503-505.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:CreateItemByPropInfo]
ItemHelperTool.CreateItemByPropInfo = function(propInfo, dataChange, bShouldSetSkinInfo)
  return ItemHelperTool._InternalCreateItemByPropInfo(nil, propInfo, dataChange, bShouldSetSkinInfo)
end

-- Original source @ItemHelperTool.lua, lines 507-510.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:LazyCreateCreateItemByPropInfo]
ItemHelperTool.LazyCreateCreateItemByPropInfo = function(propInfo, dataChange, bShouldSetSkinInfo)
  local lazyObj = LazyObject.CreateLazyObject(ItemHelperTool._InternalCreateItemByPropInfo, propInfo, dataChange, bShouldSetSkinInfo)
  return lazyObj
end

-- Original source @ItemHelperTool.lua, lines 512-569.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:_InternalCreateItemByPropInfo]
ItemHelperTool.InternalCreateItemByPropInfo = function(t, propInfo, dataChange, bShouldSetSkinInfo)
  local item = t
  if propInfo then
    propInfo.num = propInfo.num or 1
    propInfo.gid = propInfo.gid or 0
    propInfo.weapon = propInfo.weapon or {}
    if item then
      item = ItemBase:NewFromOutIns(t, propInfo.id, propInfo.num or 1, propInfo.gid)
    else
      item = ItemBase:NewIns(propInfo.id, propInfo.num or 1, propInfo.gid)
    end
    if item.itemMainType == EItemType.WeaponSkin then
      if item.itemSubType == ItemConfig.EWeaponItemType.Melee then
        local WeaponHelperTool = require("DFM.StandaloneLua.BusinessTool.WeaponHelperTool")
        local weaponDescription = WeaponHelperTool.GetWeaponDescriptionFromSkinID(item.id)
        if weaponDescription == nil then
          weaponDescription = item:GetRawDescObj()
        end
        local WeaponAssemblyTool = require("DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool")
        propInfo = WeaponAssemblyTool.Desc_To_PropInfo(weaponDescription)
        if propInfo ~= nil and propInfo.weapon ~= nil and propInfo.weapon.skinInfo ~= nil then
          propInfo.weapon.skinInfo.color = item.quality
        end
      elseif (item.itemSubType < 10 or item.itemSubType == 15) and ItemHelperTool.IsMysticalSkin(item.id) or bShouldSetSkinInfo then
        local skinInfo = pb.WeaponSkinInfo:New()
        skinInfo.skin_id = propInfo.id
        skinInfo.skin_gid = propInfo.gid
        ItemBase.SetWeaponSkinInfo2PropInfo(propInfo, skinInfo)
        item:SetSkinDescFromrPropInfo(propInfo, true)
        if dataChange then
          item.exceedPercent = dataChange.exceed_percent
        end
      end
    end
    if item.itemMainType ~= EItemType.Weapon then
      item:SetRawPropInfo(propInfo)
    elseif propInfo.bind_type then
      item:ForceSetBindType(propInfo.bind_type)
    end
  end
  return item
end

-- Original source @ItemHelperTool.lua, lines 571-583.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:IsRequireAmmoWeapon]
ItemHelperTool.IsRequireAmmoWeapon = function(itemID)
  local itemMainType = ItemHelperTool.GetMainTypeById(itemID)
  if itemMainType == EItemType.Weapon or itemMainType == EItemType.Receiver then
    local itemSubType = ItemHelperTool.GetSubTypeById(itemID)
    if itemSubType == ItemConfig.EWeaponItemType.EmptyHand or itemSubType == ItemConfig.EWeaponItemType.Melee or itemSubType == ItemConfig.EWeaponItemType.Bow then
      return false
    end
    return true
  end
  return false
end

-- Original source @ItemHelperTool.lua, lines 592-605.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:GetSpecialExchangeInfo]
ItemHelperTool.GetSpecialExchangeInfo = function(inItemID)
  local specialExchangeConfigTable = Facade.TableManager:GetTable("SpecialExchangeConfig")
  if isinvalid(specialExchangeConfigTable) then
    return
  end
  for _, exchangeConfig in pairs(specialExchangeConfigTable) do
    local itemID = tonumber(exchangeConfig.ItemID)
    if itemID == inItemID then
      return exchangeConfig
    end
  end
  return nil
end

-- Original source @ItemHelperTool.lua, lines 608-614.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:GetSpecialExchangeType]
ItemHelperTool.GetSpecialExchangeType = function(inItemID)
  local exchangeConfig = ItemHelperTool.GetSpecialExchangeInfo(inItemID)
  if isinvalid(exchangeConfig) then
    return nil
  end
  return tonumber(exchangeConfig.Type)
end

-- Original source @ItemHelperTool.lua, lines 616-622.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:GetSpecialExchangeID]
ItemHelperTool.GetSpecialExchangeID = function(inItemID)
  local exchangeConfig = ItemHelperTool.GetSpecialExchangeInfo(inItemID)
  if isinvalid(exchangeConfig) then
    return nil
  end
  return tonumber(exchangeConfig.ExchangeID)
end

-- Original source @ItemHelperTool.lua, lines 626-631.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:IsMPHeroItemSkinId]
ItemHelperTool.IsMPHeroItemSkinId = function(inSkinId)
  if string.starts_with(tostring(inSkinId), "2880") then
    return true
  end
  return false
end

-- Original source @ItemHelperTool.lua, lines 633-656.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:MPSkinItemToItemSkin]
ItemHelperTool.MPSkinItemToItemSkin = function(Item)
  if not Item then
    logerror("[ItemHelperTool.MPSkinItemToItemSkin] Item is nil")
    return nil
  end
  if not ItemHelperTool.IsMPHeroItemSkinId(Item.id) then
    logerror("[ItemHelperTool.MPSkinItemToItemSkin] Item is not MPHeroItemSkinId. Item id:" .. tostring(Item.id))
    return nil
  end
  local armedSkinDataRow = Facade.TableManager:GetRowByKey("ArmProp/ArmedPropSkinDataTable", tostring(Item.id))
  local Ret
  if armedSkinDataRow then
    local ItemId = armedSkinDataRow.BaseArmedPropID
    local equipItem = Server.InventoryServer:GetMPItemByID(ItemId)
    Ret = ItemBase:NewIns(ItemId, 1, equipItem.gid)
    local newPropinfo = clone(equipItem:GetRawPropInfo())
    Ret:SetRawPropInfo(newPropinfo)
    ItemBase.SetWeaponSkinID2PropInfo(Ret:GetRawPropInfo(), Item.id)
  else
    logerror("[ItemHelperTool.MPSkinItemToItemSkin] no config ArmedPropSkinDataTable. Item id:" .. tostring(Item.id))
  end
  return Ret
end

-- Original source @ItemHelperTool.lua, lines 658-666.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:GetStashExpireConfigRaw]
ItemHelperTool.GetStashExpireConfigRaw = function(itemID)
  local stashExpireTable = Facade.TableManager:GetTable("StashExpireConfig")
  if not stashExpireTable then
    return nil
  end
  local row = stashExpireTable:GetRowByColumn("PropID", itemID)
  return row
end

-- Original source @ItemHelperTool.lua, lines 669-686.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:IsExpiredItem4WeaponPartID]
ItemHelperTool.IsExpiredItem4WeaponPartID = function(partID)
  local row = ItemHelperTool.GetStashExpireConfigRaw(partID)
  local bIsValid = isvalid(row)
  if not bIsValid then
    return false, 0
  end
  local expireType = row.ExpireType or 0
  if expireType == 2 then
    local expireTime = Time.ParseTime(row.TheDateTime)
    if expireTime then
      return true, expireTime
    end
  else
    logerror("ItemHelperTool.IsExpiredItem4WeaponPartID --- partID: ", partID, " expireType: ", expireType, " is not 2!!!")
  end
  return false, 0
end

-- Original source @ItemHelperTool.lua, lines 688-691.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:IsExpiredByWeaponPartID]
ItemHelperTool.IsExpiredByWeaponPartID = function(partID)
  local bIsExpiredItem, expiredTime = ItemHelperTool.IsExpiredItem4WeaponPartID(partID)
  return ItemHelperTool._InternalIsExpired(bIsExpiredItem, expiredTime)
end

-- Original source @ItemHelperTool.lua, lines 693-701.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:IsExpiredByItemBase]
ItemHelperTool.IsExpiredByItemBase = function(itemBase)
  local bIsValid = isvalid(itemBase) and itemBase.IsExpiredItem
  if not bIsValid then
    return false
  end
  local bIsExpiredItem, expiredTime = itemBase:IsExpiredItem()
  return ItemHelperTool._InternalIsExpired(bIsExpiredItem, expiredTime)
end

-- Original source @ItemHelperTool.lua, lines 703-707.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:_InternalIsExpired]
ItemHelperTool.InternalIsExpired = function(bIsExpiredItem, expiredTime)
  local serverTimestamp = Facade.ClockManager:GetServerTimestamp()
  local bIsExpired = bIsExpiredItem and expiredTime and expiredTime ~= 0 and expiredTime < serverTimestamp
  return bIsExpired
end

-- Original source @ItemHelperTool.lua, lines 709-721.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:CreateItembaseByPropInfo]
ItemHelperTool.CreateItembaseByPropInfo = function(propInfo)
  local bIsValid = isvalid(propInfo) and propInfo.id and propInfo.id ~= 0
  if not bIsValid then
    return false
  end
  local itemBase = ItemBase:New(propInfo.id)
  bIsValid = isvalid(propInfo) and itemBase.SetRawPropInfo
  if not bIsValid then
    return false
  end
  itemBase:SetRawPropInfo(propInfo)
  return itemBase
end

-- Original source @ItemHelperTool.lua, lines 723-730.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:IsExpiredItemByPropInfo]
ItemHelperTool.IsExpiredItemByPropInfo = function(propInfo)
  local itemBase = ItemHelperTool.CreateItembaseByPropInfo(propInfo)
  local bIsValid = isvalid(itemBase) and itemBase.IsExpiredItem
  if not bIsValid then
    return false
  end
  return itemBase:IsExpiredItem()
end

-- Original source @ItemHelperTool.lua, lines 732-735.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:IsExpiredByPropInfo]
ItemHelperTool.IsExpiredByPropInfo = function(propInfo)
  local itemBase = ItemHelperTool.CreateItembaseByPropInfo(propInfo)
  return ItemHelperTool.IsExpiredByItemBase(itemBase)
end

-- Original source @ItemHelperTool.lua, lines 738-750.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:CheckItemIdInRange]
ItemHelperTool.CheckItemIdInRange = function(itemId, itemIdPrefix)
  local ITEM_ID_LENGTH = 11
  local prefix = tonumber(itemIdPrefix)
  if not prefix then
    return false
  end
  local prefixLength = string.len(tostring(prefix))
  local start = prefix * 10 ^ (ITEM_ID_LENGTH - prefixLength)
  local stop = (prefix + 1) * 10 ^ (ITEM_ID_LENGTH - prefixLength) - 1
  return itemId >= start and itemId <= stop
end

-- Original source @ItemHelperTool.lua, lines 753-767.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:CheckItemIdInMultiRange]
ItemHelperTool.CheckItemIdInMultiRange = function(itemId, multiIdPrefix)
  if not multiIdPrefix or multiIdPrefix == "" then
    return false
  end
  local prefixes = string.split(tostring(multiIdPrefix), ",")
  if not prefixes then
    return false
  end
  for _, prefix in ipairs(prefixes) do
    if ItemHelperTool.CheckItemIdInRange(itemId, prefix) then
      return true
    end
  end
  return false
end

-- Original source @ItemHelperTool.lua, lines 770-799.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemHelperTool][string:CheckIsHighValueItem]
ItemHelperTool.CheckIsHighValueItem = function(item)
  local weaponPartsTable = Facade.TableManager:GetTable("UncarryableItem")
  if not weaponPartsTable then
    return false
  end
  local partRow
  for _, row in pairs(weaponPartsTable) do
    if row.ItemId and ItemHelperTool.CheckItemIdInRange(item.id, row.ItemId) then
      partRow = row
      break
    end
  end
  if partRow then
    if partRow.WhiteIDList and ItemHelperTool.CheckItemIdInMultiRange(item.id, partRow.WhiteIDList) then
      return false
    end
    local qualityFilter = partRow.QualityFilter and tonumber(partRow.QualityFilter) or 0
    local valueFilter = partRow.ValueFilter and tonumber(partRow.ValueFilter) or 0
    if qualityFilter > (item.quality or 0) or valueFilter > (item:GetTotalMallSellPrice() or 0) then
      return false
    end
    return partRow.IsCarryInActive
  end
  return false
end

return ItemHelperTool
