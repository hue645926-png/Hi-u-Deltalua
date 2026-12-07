-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponPresetLogic
-- Debug sources: @WeaponPresetLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WeaponPresetLogic = {}

-- Original source @WeaponPresetLogic.lua, lines 11-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponPresetLogic][string:AttachInventoryGID]
WeaponPresetLogic.AttachInventoryGID = function(propInfo)
  if not propInfo then
    return nil
  end
  local gidMap = {}

  local function fAttachGID(propInfo)
    propInfo.gid = 0
    if propInfo.InventoryGid and 0 < propInfo.InventoryGid then
      propInfo.gid = propInfo.InventoryGid
      table.insert(gidMap, propInfo.gid)
    else
      local slotGroup = Server.ArmedForceServer:GetCurArmedForceMode() == EArmedForceMode.SOL and ESlotGroup.Player or ESlotGroup.MPApply
      for key, value in pairs(Server.InventoryServer:GetAllWeaponParts(slotGroup)) do
        if value.id == propInfo.id and not table.contains(gidMap, key) then
          propInfo.gid = key
          table.insert(gidMap, key)
          break
        end
      end
    end
    for index, child in ipairs(propInfo.components) do
      fAttachGID(child.prop_data)
    end
  end

  fAttachGID(propInfo)
  return propInfo
end

-- Original source @WeaponPresetLogic.lua, lines 43-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponPresetLogic][string:GenPresetPropInfo]
WeaponPresetLogic.GenPresetPropInfo = function(recId, rootPropInfo, existGun, bContainInventory)
  local index = 0
  bContainInventory = setdefault(bContainInventory, true)

  local function AttachPartInfo(propInfo)
    local num = 0
    index = index + 1
    local bFind = false
    if propInfo.InventoryGid == nil then
      propInfo.InventoryGid = 0
    end
    if propInfo.bIsEnable == nil then
      propInfo.bIsEnable = true
    end
    propInfo.PartIndex = index
    propInfo.bSelected = propInfo.bIsEnable
    propInfo.Price = 0
    propInfo.ShopItemIndex = 0
    local slotGroup = Server.ArmedForceServer:GetCurArmedForceMode() == EArmedForceMode.SOL and ESlotGroup.Player or ESlotGroup.MPApply
    if bContainInventory then
      for key, itembase in pairs(Server.InventoryServer:GetAllWeaponParts(slotGroup)) do
        if itembase.id == propInfo.id then
          if propInfo.InventoryGid == 0 then
            propInfo.InventoryGid = key
            propInfo.bSelected = true
          end
          num = num + 1
          bFind = true
        end
      end
    end
    propInfo.InventoryNum = num
    if propInfo.InventoryGid == 0 then
      for index, value in ipairs(Server.ShopServer:GetShopItems()) do
        local adapterFeature = value.item:GetFeature(EFeatureType.Adapter)
        local weaponFeature = value.item:GetFeature(EFeatureType.Weapon)
        if value.item.rawPropInfo.id == propInfo.id then
          if not adapterFeature or adapterFeature:IsAdapter() then
          end
          if weaponFeature then
            logerror("Fuck !")
          end
          propInfo.Price = value:GetShopPropBuyPrice()
          propInfo.currencyClientType = Server.ShopServer:GetClientCurrencyTypeById(value.item.id)
          propInfo.ShopItemIndex = index
          propInfo.bSelected = true
          propInfo.bIsLock = not value:GetIsUnlock()
          propInfo.LockText = value:GetUnlockLvText()
          propInfo.UnlockInfo = value:GetSafeHouseUnlockInfo()
          if propInfo.bIsLock then
            propInfo.bIsEnable = false
          end
          bFind = true
          break
        end
      end
    end
    if not bFind then
    end
    for index, child in ipairs(propInfo.components) do
      child.prop_data.bBasic = UE.AssembleWeaponDataLibrary.IsBasicSocket(recId, child.slot)
      child.prop_data.bIsEnable = propInfo.bSelected
      if existGun and existGun.design then
        local gid = WeaponAssemblyTool.Find_Gid_InPropInfo(existGun.design, child.prop_data.id, child.slot)
        if 0 < gid then
          child.prop_data.InventoryGid = gid
          child.prop_data.bLack = false
        else
          child.prop_data.InventoryGid = 0
          child.prop_data.bLack = true
        end
      end
      AttachPartInfo(child.prop_data)
    end
  end

  AttachPartInfo(rootPropInfo)
end

-- Original source @WeaponPresetLogic.lua, lines 136-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponPresetLogic][string:GenPresetBuyList]
WeaponPresetLogic.GenPresetBuyList = function(presetPropInfo)
  local bHasLockPart = false
  local buyList = {}
  local priceList = {}
  if not presetPropInfo then
    return buyList, priceList, bHasLockPart
  end
  local totalPrice = 0

  local function fAddBuyList(propInfo, list)
    if propInfo.InventoryGid == 0 then
      if propInfo.bIsLock then
        bHasLockPart = true
      end
      local buyItem = {}
      deepcopy(buyItem, propInfo)
      buyItem.components = {}
      buyItem.gid = 0
      buyItem.slot = nil
      buyItem.num = 1
      table.insert(buyList, {prop_info = buyItem, merchant_id = 1})
      totalPrice = totalPrice + buyItem.Price
    end
    for index, child in ipairs(propInfo.components) do
      fAddBuyList(child.prop_data)
    end
  end

  fAddBuyList(presetPropInfo, buyList)
  return buyList, Server.ShopServer:GenTotalPricesForReq(totalPrice), bHasLockPart
end

-- Original source @WeaponPresetLogic.lua, lines 170-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponPresetLogic][string:GetOrBuyPresetGun]
WeaponPresetLogic.GetOrBuyPresetGun = function(presetPropInfo, fCallback)
  local finalGun
  local buyList, priceList, bHasLock = WeaponPresetLogic.GenPresetBuyList(presetPropInfo)
  if bHasLock then
    Module.CommonTips:ShowSimpleTip(Module.WeaponAssembly.Config.Loc.PresetUse_Lock)
    fCallback(false)
    return
  end
  if 0 < #buyList and 0 < #priceList then
    local shopItemBuyInfoList = {}
    for key, buyItem in pairs(buyList) do
      for key, shopItem in pairs(Server.ShopServer:GetShopItemsByMainType(EItemType.Adapter)) do
        local partId = buyItem.prop_info.id
        local adapterFeature = shopItem.item:GetFeature(EFeatureType.Adapter)
        if shopItem.item.rawPropInfo ~= nil and adapterFeature and adapterFeature:IsAdapter() and shopItem.item.rawPropInfo.id == partId then
          print("assembler need buy item id", shopItem.item.id)
          table.insert(shopItemBuyInfoList, {shopItem = shopItem, buyNum = 1})
        end
      end
    end
    
    local function fOnReqReuslt(multiPropMsg)
      if multiPropMsg.bSuccess then
        finalGun = AssembleGunData.CreateGunFromPropInfo(presetPropInfo)
        if fCallback then
          fCallback(true, finalGun)
        end
      end
    end
    
    if next(shopItemBuyInfoList) then
      local entranceType = LogAnalysisTool.EMallExtranceType.Assembly
      Module.Shop:DoShopMultiProp(shopItemBuyInfoList, fOnReqReuslt, entranceType)
    else
      Module.CommonTips:ShowSimpleTip(Module.WeaponAssembly.Config.Loc.PresetUse_ShopEmpty)
    end
  else
    finalGun = AssembleGunData.CreateGunFromPropInfo(presetPropInfo)
    if fCallback then
      fCallback(true, finalGun)
    end
  end
end

-- Original source @WeaponPresetLogic.lua, lines 214-249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponPresetLogic][string:GenShopItemBuyInfoListByGun]
WeaponPresetLogic.GenShopItemBuyInfoListByGun = function(assembleGun)
  local presetPropInfo = assembleGun:GetPropInfo()
  WeaponPresetLogic.GenPresetPropInfo(assembleGun.Rec, presetPropInfo, nil, false)
  local buyList, priceList, bHasLock = WeaponPresetLogic.GenPresetBuyList(presetPropInfo)
  if bHasLock then
    Module.CommonTips:ShowSimpleTip(Module.WeaponAssembly.Config.Loc.PresetUse_Lock)
    return
  end
  local shopItemBuyInfoList = {}
  if 0 < #buyList and 0 < #priceList then
    for key, buyItem in pairs(buyList) do
      for key, shopItem in pairs(Server.ShopServer:GetShopItems()) do
        local partId = buyItem.prop_info.id
        local adapterFeature = shopItem.item:GetFeature(EFeatureType.Adapter)
        local weaponFeature = shopItem.item:GetFeature(EFeatureType.Weapon)
        if adapterFeature then
          if shopItem.item.rawPropInfo ~= nil and shopItem.item.rawPropInfo.id == partId then
            print("assembler need buy item id", shopItem.item.id)
            table.insert(shopItemBuyInfoList, {shopItem = shopItem, buyNum = 1})
          end
        elseif weaponFeature then
          local recFunctionRow = URecFunctionTableManager:Get():GetRow(partId)
          if recFunctionRow and recFunctionRow.RecFunctionId ~= 0 then
            local defaultPresetId = recFunctionRow.DefaultPreset
            if defaultPresetId == shopItem.presetId then
              table.insert(shopItemBuyInfoList, {shopItem = shopItem, buyNum = 1})
            end
          end
        end
      end
    end
  end
  return shopItemBuyInfoList
end

return WeaponPresetLogic
