-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor
-- Debug sources: @GunsmithInspectorProcessor.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithInspectorProcessor = {}

-- Original source @GunsmithInspectorProcessor.lua, lines 15-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:Ctor]
GunsmithInspectorProcessor.Ctor = function(self)
  self._CheckItemBase = ItemBase:NewIns()
  self._CurInspectorGroupList = {}
  self._lastInspectorGroupList = nil
  self._lastSlotGroupID = nil
  self._lastSlotTypeList = nil
end

-- Original source @GunsmithInspectorProcessor.lua, lines 24-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:Destroy]
GunsmithInspectorProcessor.Destroy = function(self)
  releaseobject(self._CheckItemBase)
  self._CheckItemBase = nil
  self._CurInspectorGroupList = nil
  self._lastInspectorGroupList = nil
  self._lastSlotGroupID = nil
  self._lastSlotTypeList = nil
end

-- Original source @GunsmithInspectorProcessor.lua, lines 34-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:Reset]
GunsmithInspectorProcessor.Reset = function(self)
  self._CurInspectorGroupList = {}
  self._lastInspectorGroupList = nil
  self._lastSlotGroupID = nil
  self._lastSlotTypeList = nil
end

-- Original source @GunsmithInspectorProcessor.lua, lines 42-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:HasInspectorUI]
GunsmithInspectorProcessor.HasInspectorUI = function(self, groupID)
  return true
end

-- Original source @GunsmithInspectorProcessor.lua, lines 49-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:GetSlotTypeMinMax]
GunsmithInspectorProcessor.GetSlotTypeMinMax = function(self)
  return Module.Gunsmith.Config.Const.GUNSMITH_RANGE_SOL_SLOTMIN, Module.Gunsmith.Config.Const.GUNSMITH_RANGE_SOL_SLOTMAX
end

-- Original source @GunsmithInspectorProcessor.lua, lines 56-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:GetDefaultRangeSlotType]
GunsmithInspectorProcessor.GetDefaultRangeSlotType = function(self)
  return ESlotType.MainWeaponLeft
end

-- Original source @GunsmithInspectorProcessor.lua, lines 62-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:CheckItemMatchConditionByType]
GunsmithInspectorProcessor.CheckItemMatchConditionByType = function(self, itemBase, slotType, subType, bIgnorePartsCheck)
  if not isvalid(itemBase) then
    return false
  end
  bIgnorePartsCheck = setdefault(bIgnorePartsCheck, true)
  return self:_DoCheckItemMatchConditionByType(itemBase, slotType, subType, bIgnorePartsCheck)
end

-- Original source @GunsmithInspectorProcessor.lua, lines 71-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:_DoCheckItemMatchConditionByType]
GunsmithInspectorProcessor.DoCheckItemMatchConditionByType = function(self, itemBase, slotType, subType, bIgnorePartsCheck)
  return ItemMatchConditionTool.CheckItemMatchSOLConditionByType(itemBase, slotType, subType, bIgnorePartsCheck)
end

-- Original source @GunsmithInspectorProcessor.lua, lines 77-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:ComputeInspectorMainItemUIShowLockUI]
GunsmithInspectorProcessor.ComputeInspectorMainItemUIShowLockUI = function(self, itemUIData, groupID)
  return false
end

-- Original source @GunsmithInspectorProcessor.lua, lines 83-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:ComputeInspectorMainItemUIShowEquipped]
GunsmithInspectorProcessor.ComputeInspectorMainItemUIShowEquipped = function(self, itemUIData, groupID)
  return GunsmithUIContextLogic.GetGroupIDIsRange(groupID)
end

-- Original source @GunsmithInspectorProcessor.lua, lines 95-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:GetMainTabConfig]
GunsmithInspectorProcessor.GetMainTabConfig = function(self, groupID)
  return Module.Gunsmith.Config.MainUIConfig.TabText, Module.Gunsmith.Config.MainUIConfig.TabImage
end

-- Original source @GunsmithInspectorProcessor.lua, lines 101-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:IsSimulatePromptVisible]
GunsmithInspectorProcessor.IsSimulatePromptVisible = function(self)
  return not GunsmithUIContextLogic.GetGroupIDIsRange()
end

-- Original source @GunsmithInspectorProcessor.lua, lines 107-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:_IsUnlockButtonActive]
GunsmithInspectorProcessor.IsUnlockButtonActive = function(self)
  if GunsmithUIContextLogic.GetGroupIDIsRange() then
    return false
  end
  return GunsmithUIContextLogic.GetIsSimulateState() or GunsmithUIContextLogic.GetUnSycnRangeSolution()
end

-- Original source @GunsmithInspectorProcessor.lua, lines 117-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:ComputeSOLUnlockButton]
GunsmithInspectorProcessor.ComputeSOLUnlockButton = function(self)
  if not self:_IsUnlockButtonActive() then
    return false, nil
  end
  return true, Module.Gunsmith.Config.Loc.GunsmithMainPreviewUIButtonText
end

-- Original source @GunsmithInspectorProcessor.lua, lines 126-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:ComputeMPUnlockButton]
GunsmithInspectorProcessor.ComputeMPUnlockButton = function(self)
  return false, nil
end

-- Original source @GunsmithInspectorProcessor.lua, lines 132-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:IsMPWeaponLevelUIVisible]
GunsmithInspectorProcessor.IsMPWeaponLevelUIVisible = function(self)
  return false
end

-- Original source @GunsmithInspectorProcessor.lua, lines 142-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:GetCurrentWeaponStarNum]
GunsmithInspectorProcessor.GetCurrentWeaponStarNum = function(self)
  return 0
end

-- Original source @GunsmithInspectorProcessor.lua, lines 149-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:ForceToInspectorUI]
GunsmithInspectorProcessor.ForceToInspectorUI = function(self, slotGroupID, uiParam)
  local bIsInRange = Server.IrisSafeHouseServer.bIsInRange or GunsmithUIContextLogic.GetGroupIDIsRange(slotGroupID)
  if bIsInRange then
    local bIsAlreadyOpen = GunsmithUIContextLogic.IsAlreadyOpenUI(UIName2ID.GunsmithRangeInspectorMainUI)
    if not bIsAlreadyOpen then
      Module.Gunsmith:OpenInspectorMainUI(uiParam)
    end
    return
  end
  self:_OnForceToInspectorUI(uiParam)
end

-- Original source @GunsmithInspectorProcessor.lua, lines 163-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:_OnForceToInspectorUI]
GunsmithInspectorProcessor.OnForceToInspectorUI = function(self, uiParam)
  logerror("GunsmithInspectorProcessor:_OnForceToInspectorUI -- not implemented in subclass")
end

-- Original source @GunsmithInspectorProcessor.lua, lines 168-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:GetInspectorMainUIData]
GunsmithInspectorProcessor.GetInspectorMainUIData = function(self, slotGroupID)
  return GunsmithInspectorMainUIBaseData
end

-- Original source @GunsmithInspectorProcessor.lua, lines 174-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:GetRawInspectorGroupList]
GunsmithInspectorProcessor.GetRawInspectorGroupList = function(self, slotGroupID, slotType)
  local bIsRange = GunsmithUIContextLogic.GetGroupIDIsRange(slotGroupID)
  if bIsRange then
    return self:GetRawInspectorGroupList4Range(slotType)
  end
  local rawInspectorGroupList = self:InternalGetInspectorGroupList()
  local bIsEmpty = table.isempty(rawInspectorGroupList)
  if bIsEmpty then
    return {}
  end
  return rawInspectorGroupList
end

-- Original source @GunsmithInspectorProcessor.lua, lines 187-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:GetRawInspectorGroupList4Range]
GunsmithInspectorProcessor.GetRawInspectorGroupList4Range = function(self, slotType)
  local rawRangeInspectorGroupList = self:InternalGetRangeInspectorGroupList()
  local bIsEmpty = table.isempty(rawRangeInspectorGroupList)
  if bIsEmpty then
    return {}
  end
  local inspectorGroupList = rawRangeInspectorGroupList[slotType]
  if inspectorGroupList == nil then
    inspectorGroupList = {}
  end
  return inspectorGroupList
end

-- Original source @GunsmithInspectorProcessor.lua, lines 200-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:InternalGetInspectorGroupList]
GunsmithInspectorProcessor.InternalGetInspectorGroupList = function(self)
end

-- Original source @GunsmithInspectorProcessor.lua, lines 211-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:GetInspectorGroupList]
GunsmithInspectorProcessor.GetInspectorGroupList = function(self, slotGroupID, slotTypeList, rawInspectorGroupList)
  return self:_InternalGetCurInspectorGroupList(slotGroupID, slotTypeList, rawInspectorGroupList)
end

-- Original source @GunsmithInspectorProcessor.lua, lines 215-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:GetCurInspectorGroupList]
GunsmithInspectorProcessor.GetCurInspectorGroupList = function(self, slotGroupID, slotType)
  local rawInspectorGroupList = self:GetRawInspectorGroupList(slotGroupID, slotType)
  local slotTypeList = self:GetSlotTypeList(slotGroupID, slotType)
  local bUpdate = table.isempty(self._CurInspectorGroupList)
  bUpdate = bUpdate or not self:_IsSameState(slotGroupID, slotTypeList, rawInspectorGroupList)
  if bUpdate then
    self:_SaveState(slotGroupID, slotTypeList, rawInspectorGroupList)
    self._CurInspectorGroupList = self:GetInspectorGroupList(slotGroupID, slotTypeList, rawInspectorGroupList)
  end
  return self._CurInspectorGroupList
end

-- Original source @GunsmithInspectorProcessor.lua, lines 228-237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:_IsSameState]
GunsmithInspectorProcessor.IsSameState = function(self, slotGroupID, slotTypeList, rawInspectorGroupList)
  local bNotInit = self._lastInspectorGroupList == nil or self._lastSlotGroupID == nil or self._lastSlotTypeList == nil
  if bNotInit then
    return false
  end
  local bSame = self._lastInspectorGroupList == rawInspectorGroupList
  bSame = bSame and self._lastSlotGroupID == slotGroupID
  bSame = bSame and self._lastSlotTypeList == slotTypeList
  return bSame
end

-- Original source @GunsmithInspectorProcessor.lua, lines 239-243.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:_SaveState]
GunsmithInspectorProcessor.SaveState = function(self, slotGroupID, slotTypeList, rawInspectorGroupList)
  self._lastInspectorGroupList = rawInspectorGroupList
  self._lastSlotGroupID = slotGroupID
  self._lastSlotTypeList = slotTypeList
end

-- Original source @GunsmithInspectorProcessor.lua, lines 245-263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:_InternalGetCurInspectorGroupList]
GunsmithInspectorProcessor.InternalGetCurInspectorGroupList = function(self, slotGroupID, slotTypeList, rawInspectorGroupList)
  local validList = {}
  local bIsEmpty = table.isempty(rawInspectorGroupList)
  if bIsEmpty then
    return validList
  end
  for _, weaponGroupID in ipairs(rawInspectorGroupList) do
    local bHas = false
    if weaponGroupID == ItemConfig.EWeaponItemType.Unknown then
      bHas = true
    end
    bHas = bHas or self:HasMatchWeapon4Inventory(weaponGroupID, slotGroupID, slotTypeList)
    bHas = bHas or self:HasMatchWeapon4Purchase(weaponGroupID, slotGroupID, slotTypeList)
    if bHas then
      table.insert(validList, weaponGroupID)
    end
  end
  return validList
end

-- Original source @GunsmithInspectorProcessor.lua, lines 265-277.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:HasMatchWeapon4Inventory]
GunsmithInspectorProcessor.HasMatchWeapon4Inventory = function(self, weaponGroupID, slotGroupID, slotTypeList)
  local inventoryItems = self:GetAllRecParts4Inventory(slotGroupID)
  if inventoryItems == nil then
    return false
  end
  for _, itemBase in pairs(inventoryItems) do
    local bMatch = self:_InternalHasMatchWeapon(itemBase, weaponGroupID, slotGroupID, slotTypeList)
    if bMatch then
      return true
    end
  end
  return false
end

-- Original source @GunsmithInspectorProcessor.lua, lines 279-285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:_InternalHasMatchWeapon]
GunsmithInspectorProcessor.InternalHasMatchWeapon = function(self, itemBase, weaponGroupID, slotGroupID, slotTypeList)
  local groupID = ItemHelperTool.GetSubTypeById(itemBase.id)
  if weaponGroupID ~= groupID then
    return false
  end
  return self:_InternalIsValidWeapon4SlotType(itemBase, weaponGroupID, slotGroupID, slotTypeList)
end

-- Original source @GunsmithInspectorProcessor.lua, lines 287-289.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:GetAllRecParts4Inventory]
GunsmithInspectorProcessor.GetAllRecParts4Inventory = function(self, slotGroupID)
  return nil
end

-- Original source @GunsmithInspectorProcessor.lua, lines 291-306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:HasMatchWeapon4Purchase]
GunsmithInspectorProcessor.HasMatchWeapon4Purchase = function(self, weaponGroupID, slotGroupID, slotTypeList)
  local dataStore = Server.GunsmithServer:GetDataStore()
  local presetDatas = dataStore:GetPresetDataFromGroupID(weaponGroupID)
  if presetDatas == nil then
    return false
  end
  for _, presetData in ipairs(presetDatas) do
    local bMatch = self:IsMatchPresetData(weaponGroupID, presetData, slotGroupID, slotTypeList)
    if bMatch then
      return true
    end
  end
  return false
end

-- Original source @GunsmithInspectorProcessor.lua, lines 308-324.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:IsMatchPresetData]
GunsmithInspectorProcessor.IsMatchPresetData = function(self, weaponGroupID, presetData, slotGroupID, slotTypeList)
  if presetData == nil then
    return false
  end
  local bIsBaseWeapon = presetData:GetIsBaseWeapon()
  if not bIsBaseWeapon then
    return false
  end
  local presetID = self:GetPresetIDByPresetData(presetData, slotGroupID)
  if presetID == 0 then
    return false
  end
  return self:IsMatchPresetWeapon(presetID, weaponGroupID, slotGroupID, slotTypeList)
end

-- Original source @GunsmithInspectorProcessor.lua, lines 326-328.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:GetPresetIDByPresetData]
GunsmithInspectorProcessor.GetPresetIDByPresetData = function(self, presetData, slotGroupID)
  return 0
end

-- Original source @GunsmithInspectorProcessor.lua, lines 330-341.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:IsMatchPresetWeapon]
GunsmithInspectorProcessor.IsMatchPresetWeapon = function(self, presetID, weaponGroupID, slotGroupID, slotTypeList)
  local armedForceMode
  armedForceMode = GunsmithUIContextLogic.GetArmedForceMode(armedForceMode, slotGroupID)
  local recID = WeaponAssemblyTool.GetFunctionIdByPresetID(presetID, armedForceMode)
  local groupID = ItemHelperTool.GetSubTypeById(recID)
  if groupID ~= weaponGroupID then
    return false
  end
  self._CheckItemBase:SetFakeIDs(recID, 0)
  return self:_InternalIsValidWeapon4SlotType(self._CheckItemBase, weaponGroupID, slotGroupID, slotTypeList)
end

-- Original source @GunsmithInspectorProcessor.lua, lines 343-355.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:_InternalIsValidWeapon4SlotType]
GunsmithInspectorProcessor.InternalIsValidWeapon4SlotType = function(self, itembase, weaponGroupID, slotGroupID, slotTypeList)
  local bIsEmpty = table.isempty(slotTypeList)
  if bIsEmpty then
    return false
  end
  for _, slotType in pairs(slotTypeList) do
    local bMatch = self:CheckItemMatchConditionByType(itembase, slotType, weaponGroupID)
    if bMatch then
      return true
    end
  end
  return false
end

-- Original source @GunsmithInspectorProcessor.lua, lines 357-359.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:GetSlotTypeList]
GunsmithInspectorProcessor.GetSlotTypeList = function(self, slotGroupID, slotType)
  return {}
end

-- Original source @GunsmithInspectorProcessor.lua, lines 366-373.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:BuildMainUIData]
GunsmithInspectorProcessor.BuildMainUIData = function(self, mainUIData, slotGroupID, slotType)
  if not isvalid(mainUIData) then
    return
  end
  self:BuildGroupData(mainUIData, slotGroupID, slotType)
  self:BuildItemData(mainUIData, slotGroupID, slotType)
  mainUIData:FinalizeItemData()
end

-- Original source @GunsmithInspectorProcessor.lua, lines 375-384.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:BuildGroupData]
GunsmithInspectorProcessor.BuildGroupData = function(self, mainUIData, slotGroupID, slotType)
  local rawInspectorGroupList = self:GetRawInspectorGroupList(slotGroupID, slotType)
  local bIsEmpty = table.isempty(rawInspectorGroupList)
  if bIsEmpty then
    return
  end
  for _, weaponGroupID in ipairs(rawInspectorGroupList) do
    mainUIData:_AddGroupUIData(weaponGroupID)
  end
end

-- Original source @GunsmithInspectorProcessor.lua, lines 386-390.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:BuildItemData]
GunsmithInspectorProcessor.BuildItemData = function(self, mainUIData, slotGroupID, slotType)
  local slotTypeList = self:GetSlotTypeList(slotGroupID, slotType)
  self:BuildItemData4Inventory(mainUIData, slotGroupID, slotType, slotTypeList)
  self:BuildItemData4Purchase(mainUIData, slotGroupID, slotType, slotTypeList)
end

-- Original source @GunsmithInspectorProcessor.lua, lines 392-400.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:BuildItemData4Inventory]
GunsmithInspectorProcessor.BuildItemData4Inventory = function(self, mainUIData, slotGroupID, slotType, slotTypeList)
  local inventoryItems = self:GetAllRecParts4Inventory(slotGroupID)
  if inventoryItems == nil then
    return
  end
  for _, itemBase in pairs(inventoryItems) do
    self:_AddItemData4Inventory(mainUIData, itemBase, slotGroupID, slotType, slotTypeList)
  end
end

-- Original source @GunsmithInspectorProcessor.lua, lines 402-414.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:_AddItemData4Inventory]
GunsmithInspectorProcessor.AddItemData4Inventory = function(self, mainUIData, itemBase, slotGroupID, slotType, slotTypeList)
  local bMatch = self:IsMatchWeapon4Build(itemBase, slotGroupID, slotType, slotTypeList)
  if not bMatch then
    return
  end
  local itemUIData = mainUIData:_AddItemUIData(itemBase)
  if not isvalid(itemUIData) then
    return
  end
  itemUIData:SetUnlock4Inventory(true)
  itemUIData:SetUnlock4System(true)
  self:OnExtraAddItemData4Inventory(itemBase, itemUIData, slotGroupID, slotType)
end

-- Original source @GunsmithInspectorProcessor.lua, lines 417-437.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:IsMatchWeapon4Build]
GunsmithInspectorProcessor.IsMatchWeapon4Build = function(self, itemBase, slotGroupID, slotType, slotTypeList)
  if not isvalid(itemBase) then
    return false
  end
  if ItemHelperTool.IsExpiredByItemBase(itemBase) then
    return false
  end
  local bIsRange = GunsmithUIContextLogic.GetGroupIDIsRange(slotGroupID)
  if not bIsRange then
    return true
  end
  local groupID = ItemHelperTool.GetSubTypeById(itemBase.id)
  local rawInspectorGroupList = self:GetRawInspectorGroupList(slotGroupID, slotType)
  local bIsContain = table.contains(rawInspectorGroupList, groupID)
  if not bIsContain then
    return false
  end
  return self:_InternalIsValidWeapon4SlotType(itemBase, groupID, slotGroupID, slotTypeList)
end

-- Original source @GunsmithInspectorProcessor.lua, lines 440-455.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:OnExtraAddItemData4Inventory]
GunsmithInspectorProcessor.OnExtraAddItemData4Inventory = function(self, itemBase, itemUIData, slotGroupID, slotType)
  local bIsRange = GunsmithUIContextLogic.GetGroupIDIsRange(slotGroupID)
  if not bIsRange then
    return
  end
  local equippedWeaponItemGUIDs = GunsmithInspectorMainLogic.GetAllEquippedWeaponItemGUIDs()
  local bIsEquipped = false
  local equippedSlotType
  if not table.isempty(equippedWeaponItemGUIDs) then
    equippedSlotType = equippedWeaponItemGUIDs[itemBase.gid]
    bIsEquipped = equippedSlotType ~= nil
  end
  itemUIData:SetEquipped(bIsEquipped)
  itemUIData:SetSlotType(equippedSlotType)
end

-- Original source @GunsmithInspectorProcessor.lua, lines 457-469.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:BuildItemData4Purchase]
GunsmithInspectorProcessor.BuildItemData4Purchase = function(self, mainUIData, slotGroupID, slotType, slotTypeList)
  local dataStore = Server.GunsmithServer:GetDataStore()
  local groupCount = mainUIData:_GetGroupUIDataCount()
  for i = 1, groupCount do
    local weaponGroupID = mainUIData:_GetGroupIDByGroupIndex(i)
    local presetDatas = dataStore:GetPresetDataFromGroupID(weaponGroupID)
    if presetDatas ~= nil then
      for _, presetData in ipairs(presetDatas) do
        self:_AddItemData4PurchaseFromPresetData(mainUIData, weaponGroupID, presetData, slotGroupID, slotType, slotTypeList)
      end
    end
  end
end

-- Original source @GunsmithInspectorProcessor.lua, lines 471-486.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:_AddItemData4PurchaseFromPresetData]
GunsmithInspectorProcessor.AddItemData4PurchaseFromPresetData = function(self, mainUIData, weaponGroupID, presetData, slotGroupID, slotType, slotTypeList)
  local bIsAllow, presetID = self:IsAllowPreset4Build(weaponGroupID, presetData, slotGroupID, slotType, slotTypeList)
  if not bIsAllow then
    return
  end
  local itemID = presetData:GetID()
  local itemBase = GunsmithUIContextLogic.ItemBaseAlloctorAdd(itemID)
  itemBase:SetWeaponPresetID(presetID)
  local itemUIData = mainUIData:_AddItemUIData(itemBase)
  if not isvalid(itemUIData) then
    return
  end
  self:OnExtraAddItemData4Purchase(itemBase, itemUIData, slotGroupID, slotType)
end

-- Original source @GunsmithInspectorProcessor.lua, lines 489-509.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:IsAllowPreset4Build]
GunsmithInspectorProcessor.IsAllowPreset4Build = function(self, weaponGroupID, presetData, slotGroupID, slotType, slotTypeList)
  if presetData == nil then
    return false
  end
  if not presetData:GetIsBaseWeapon() then
    return false
  end
  local presetID = self:GetPresetIDByPresetData(presetData, slotGroupID)
  if presetID == 0 then
    return false
  end
  local bIsRange = GunsmithUIContextLogic.GetGroupIDIsRange(slotGroupID)
  if bIsRange then
    local bMatch = self:IsMatchPresetWeapon(presetID, weaponGroupID, slotGroupID, slotTypeList)
    if not bMatch then
      return false
    end
  end
  return true, presetID
end

-- Original source @GunsmithInspectorProcessor.lua, lines 512-513.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor][string:OnExtraAddItemData4Purchase]
GunsmithInspectorProcessor.OnExtraAddItemData4Purchase = function(self, itemBase, itemUIData, slotGroupID, slotType)
end

return GunsmithInspectorProcessor
