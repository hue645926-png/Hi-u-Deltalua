-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4Ch<truncated>
-- Debug sources: @GunsmithInspectorProcessor4Challenge.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithInspectorProcessor4Ch_truncated = {}

-- Original source @GunsmithInspectorProcessor4Challenge.lua, lines 15-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4Ch<truncated>][string:Ctor]
GunsmithInspectorProcessor4Ch_truncated.Ctor = function(self)
end

-- Original source @GunsmithInspectorProcessor4Challenge.lua, lines 19-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4Ch<truncated>][string:ComputeInspectorMainItemUIShowLockUI]
GunsmithInspectorProcessor4Ch_truncated.ComputeInspectorMainItemUIShowLockUI = function(self, itemUIData, groupID)
  local bIsRange = GunsmithUIContextLogic.GetGroupIDIsRange(groupID)
  return not bIsRange
end

-- Original source @GunsmithInspectorProcessor4Challenge.lua, lines 25-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4Ch<truncated>][string:ComputeInspectorMainItemUIShowPrice]
GunsmithInspectorProcessor4Ch_truncated.ComputeInspectorMainItemUIShowPrice = function(self, itemUIData, groupID)
  if not isvalid(itemUIData) then
    return false
  end
  local bIsRange = GunsmithUIContextLogic.GetGroupIDIsRange(groupID)
  if bIsRange then
    return false
  end
  local bUnlock4Inventory = itemUIData:GetUnlock4Inventory()
  local bLocked = itemUIData:GetStateLocked()
  return not bUnlock4Inventory and not bLocked
end

-- Original source @GunsmithInspectorProcessor4Challenge.lua, lines 39-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4Ch<truncated>][string:_OnForceToInspectorUI]
GunsmithInspectorProcessor4Ch_truncated.OnForceToInspectorUI = function(self, uiParam)
  local bIsAlreadyOpen = GunsmithUIContextLogic.IsAlreadyOpenUI(UIName2ID.GunsmithSOLInspectorMainUI)
  if bIsAlreadyOpen then
    return
  end
  Module.Gunsmith:OpenInspectorMainUI(uiParam)
end

-- Original source @GunsmithInspectorProcessor4Challenge.lua, lines 47-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4Ch<truncated>][string:InternalGetInspectorGroupList]
GunsmithInspectorProcessor4Ch_truncated.InternalGetInspectorGroupList = function(self)
  return EGunsmithChallengeInspectorGroup
end

-- Original source @GunsmithInspectorProcessor4Challenge.lua, lines 51-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4Ch<truncated>][string:InternalGetRangeInspectorGroupList]
GunsmithInspectorProcessor4Ch_truncated.InternalGetRangeInspectorGroupList = function(self)
  return EGunsmithRangeChallengeInspectorGroup
end

-- Original source @GunsmithInspectorProcessor4Challenge.lua, lines 55-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4Ch<truncated>][string:GetAllRecParts4Inventory]
GunsmithInspectorProcessor4Ch_truncated.GetAllRecParts4Inventory = function(self, slotGroupID)
  local bIsRange = GunsmithUIContextLogic.GetGroupIDIsRange(slotGroupID)
  if bIsRange then
    return Module.Range:GetAllAvailableWeapons()
  end
  return GunsmithUIContextLogic.GetAllRecParts(ESlotGroup.SOLChallenge)
end

-- Original source @GunsmithInspectorProcessor4Challenge.lua, lines 63-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4Ch<truncated>][string:GetPresetIDByPresetData]
GunsmithInspectorProcessor4Ch_truncated.GetPresetIDByPresetData = function(self, presetData, slotGroupID)
  return 0
end

-- Original source @GunsmithInspectorProcessor4Challenge.lua, lines 67-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4Ch<truncated>][string:GetSlotTypeList]
GunsmithInspectorProcessor4Ch_truncated.GetSlotTypeList = function(self, slotGroupID, slotType)
  local bIsRange = GunsmithUIContextLogic.GetGroupIDIsRange(slotGroupID)
  if bIsRange and slotType then
    return {slotType}
  end
  return {
    ESlotType.MainWeaponLeft,
    ESlotType.MainWeaponRight,
    ESlotType.Pistrol
  }
end

-- Original source @GunsmithInspectorProcessor4Challenge.lua, lines 80-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4Ch<truncated>][string:HasMatchWeapon4Purchase]
GunsmithInspectorProcessor4Ch_truncated.HasMatchWeapon4Purchase = function(self, weaponGroupID, slotGroupID, slotTypeList)
  local presetIDs = self:GetChallengeInspectorWeaponPresetIDs(slotTypeList)
  local bIsEmpty = table.isempty(presetIDs)
  if bIsEmpty then
    return false
  end
  for presetID, _ in pairs(presetIDs) do
    local bMatch = self:IsMatchPresetData4Challenge(weaponGroupID, presetID, slotGroupID, slotTypeList)
    if bMatch then
      return true
    end
  end
  return false
end

-- Original source @GunsmithInspectorProcessor4Challenge.lua, lines 96-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4Ch<truncated>][string:IsMatchPresetData4Challenge]
GunsmithInspectorProcessor4Ch_truncated.IsMatchPresetData4Challenge = function(self, weaponGroupID, presetID, slotGroupID, slotTypeList)
  if presetID == nil or presetID == 0 then
    return false
  end
  return self:IsMatchPresetWeapon(presetID, weaponGroupID, slotGroupID, slotTypeList)
end

-- Original source @GunsmithInspectorProcessor4Challenge.lua, lines 104-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4Ch<truncated>][string:BuildItemData4Purchase]
GunsmithInspectorProcessor4Ch_truncated.BuildItemData4Purchase = function(self, mainUIData, slotGroupID, slotType, slotTypeList)
  local presetIDs = self:GetChallengeInspectorWeaponPresetIDs(slotTypeList)
  local bIsEmpty = table.isempty(presetIDs)
  if bIsEmpty then
    return
  end
  for presetID, _ in pairs(presetIDs) do
    self:_AddChallengeItemData4Purchase(mainUIData, presetID, slotGroupID, slotType, slotTypeList)
  end
end

-- Original source @GunsmithInspectorProcessor4Challenge.lua, lines 116-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4Ch<truncated>][string:_AddChallengeItemData4Purchase]
GunsmithInspectorProcessor4Ch_truncated.AddChallengeItemData4Purchase = function(self, mainUIData, inPresetID, slotGroupID, slotType, slotTypeList)
  local armedForceMode
  armedForceMode = GunsmithUIContextLogic.GetArmedForceMode(armedForceMode, slotGroupID)
  local itemID = WeaponAssemblyTool.GetFunctionIdByPresetID(inPresetID, armedForceMode)
  local weaponGroupID = ItemHelperTool.GetSubTypeById(itemID)
  local bMatch = self:IsMatchPresetWeapon(inPresetID, weaponGroupID, slotGroupID, slotTypeList)
  if not bMatch then
    return
  end
  local itemBase = GunsmithUIContextLogic.ItemBaseAlloctorAdd(itemID)
  itemBase:SetWeaponPresetID(inPresetID)
  local itemUIData = mainUIData:_AddItemUIData(itemBase)
  if not isvalid(itemUIData) then
    return
  end
  self:OnExtraAddItemData4Purchase(itemBase, itemUIData, slotGroupID, slotType)
end

-- Original source @GunsmithInspectorProcessor4Challenge.lua, lines 137-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4Ch<truncated>][string:OnExtraAddItemData4Purchase]
GunsmithInspectorProcessor4Ch_truncated.OnExtraAddItemData4Purchase = function(self, itemBase, itemUIData, slotGroupID, slotType)
  local bIsRange = GunsmithUIContextLogic.GetGroupIDIsRange(slotGroupID)
  if bIsRange then
    return
  end
  self:_AddItemData4ShopItem(itemUIData, itemBase.id)
end

-- Original source @GunsmithInspectorProcessor4Challenge.lua, lines 146-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4Ch<truncated>][string:_AddItemData4ShopItem]
GunsmithInspectorProcessor4Ch_truncated.AddItemData4ShopItem = function(self, itemUIData, itemID)
  local shopItem = self:_GetShopItem(itemID)
  local bIsNotValid = isinvalid(shopItem)
  if bIsNotValid then
    itemUIData:SetUnlock4System(false)
    itemUIData:SetLocked(true)
    itemUIData:SetUnlockText(Module.Gunsmith.Config.Loc.GunsmithPartMainUIUnableObtainText)
    logerror("GunsmithInspectorProcessor4Challenge:_AddItemData4ShopItem --- itemID: ", itemID)
    return
  end
  local bIsUnlock = shopItem:GetIsUnlock()
  itemUIData:SetLocked(not bIsUnlock)
  itemUIData:SetUnlock4System(bIsUnlock)
  if bIsUnlock then
    itemUIData:SetCurrencyClientType(shopItem:GetShopPropCurrencyClientType())
    itemUIData:SetPrice(shopItem:GetShopPropBuyPrice())
    return
  end
  itemUIData:SetUnlockText(shopItem:GetRoundUnlockText())
end

-- Original source @GunsmithInspectorProcessor4Challenge.lua, lines 168-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4Ch<truncated>][string:_GetShopItem]
GunsmithInspectorProcessor4Ch_truncated.GetShopItem = function(self, itemID)
  local shopList = Server.ShopServer:GetShopItemsByItermID(itemID)
  local bIsEmpty = table.isempty(shopList)
  if bIsEmpty then
    return nil
  end
  local num = table.nums(shopList)
  if 1 < num then
    logerror("GunsmithInspectorProcessor4Challenge:_GetShopItem --- itemID: ", itemID, ", num : ", num)
  end
  return shopList[1]
end

-- Original source @GunsmithInspectorProcessor4Challenge.lua, lines 181-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4Ch<truncated>][string:GetChallengeInspectorWeaponPresetIDs]
GunsmithInspectorProcessor4Ch_truncated.GetChallengeInspectorWeaponPresetIDs = function(self, slotTypes, armedForceMode)
  local weaponPresetIDs = {}
  local bIsEmpty = table.isempty(slotTypes)
  if bIsEmpty then
    return weaponPresetIDs
  end
  for _, slotType in pairs(slotTypes) do
    self:InternalAddPresetID(slotType, weaponPresetIDs, armedForceMode)
  end
  return weaponPresetIDs
end

-- Original source @GunsmithInspectorProcessor4Challenge.lua, lines 196-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4Ch<truncated>][string:InternalAddPresetID]
GunsmithInspectorProcessor4Ch_truncated.InternalAddPresetID = function(self, slotType, weaponPresetIDs, armedForceMode)
  local typeShopItems = Server.ShopServer:GetShopItemsForSlotType(slotType)
  local bIsEmpty = table.isempty(typeShopItems)
  if bIsEmpty then
    return
  end
  for _, shopItem in pairs(typeShopItems) do
    self:InternalAddPresetIDByItem(shopItem.item, weaponPresetIDs, armedForceMode)
  end
end

-- Original source @GunsmithInspectorProcessor4Challenge.lua, lines 208-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4Ch<truncated>][string:InternalAddPresetIDByItem]
GunsmithInspectorProcessor4Ch_truncated.InternalAddPresetIDByItem = function(self, inItem, weaponPresetIDs, armedForceMode)
  local bIsValid = isvalid(inItem) and inItem.id and inItem.id ~= 0
  if not bIsValid then
    return
  end
  armedForceMode = setdefault(armedForceMode, EArmedForceMode.SOLChallenge)
  local itemID = inItem.id
  local mainType = ItemHelperTool.GetMainTypeById(itemID)
  local bIsWeapon = mainType == EItemType.Weapon
  local bIsReceiver = mainType == EItemType.Receiver
  if bIsWeapon then
    weaponPresetIDs[itemID] = true
  elseif bIsReceiver then
    local presetID = WeaponAssemblyTool.ChangeWeaponItemIDToPresetID(itemID, armedForceMode)
    weaponPresetIDs[presetID] = true
  end
end

return GunsmithInspectorProcessor4Ch_truncated
