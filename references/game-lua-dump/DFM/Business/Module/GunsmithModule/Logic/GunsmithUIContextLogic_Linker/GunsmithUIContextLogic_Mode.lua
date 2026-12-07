-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker
-- Debug sources: @GunsmithUIContextLogic_Mode.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithUIContextLogic_Linker = {}

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 15-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetGroupIDIsMP]
GunsmithUIContextLogic_Linker.GetGroupIDIsMP = function(inGroupID)
  local groupID = inGroupID
  if inGroupID == nil then
    groupID = GunsmithUIContextLogic.GetGroupID()
  end
  local bIsMP = groupID == ESlotGroup.MPApply or groupID == ESlotGroup.SafeHouseRangeMP
  return bIsMP
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 24-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetGroupIDIsSOL]
GunsmithUIContextLogic_Linker.GetGroupIDIsSOL = function(inGroupID)
  local groupID = inGroupID
  if inGroupID == nil then
    groupID = GunsmithUIContextLogic.GetGroupID()
  end
  local bIsSOL = groupID == ESlotGroup.Player or groupID == ESlotGroup.SafeHouseRange
  return bIsSOL
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 33-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetIsSOLWithoutRange]
GunsmithUIContextLogic_Linker.GetIsSOLWithoutRange = function(inGroupID)
  local groupID = inGroupID
  if inGroupID == nil then
    groupID = GunsmithUIContextLogic.GetGroupID()
  end
  return groupID == ESlotGroup.Player
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 41-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetGroupIDIsChallenge]
GunsmithUIContextLogic_Linker.GetGroupIDIsChallenge = function(inGroupID)
  local groupID = inGroupID
  if inGroupID == nil then
    groupID = GunsmithUIContextLogic.GetGroupID()
  end
  local bIsChallenge = groupID == ESlotGroup.SOLChallengeRange
  bIsChallenge = bIsChallenge or ItemOperaTool.CheckRunSolChallengeMode()
  return bIsChallenge
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 56-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetDepositWAssemblyType]
GunsmithUIContextLogic_Linker.GetDepositWAssemblyType = function(groupID)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:GetDepositWAssemblyType(groupID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 61-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetCurrencyClientType]
GunsmithUIContextLogic_Linker.GetCurrencyClientType = function()
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:GetCurrencyClientType()
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 66-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetCurrencyItemId]
GunsmithUIContextLogic_Linker.GetCurrencyItemId = function()
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:GetCurrencyItemId()
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 79-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetInventorySlotGroup]
GunsmithUIContextLogic_Linker.GetInventorySlotGroup = function(groupID)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:GetInventorySlotGroup(groupID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 85-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetRangeSlotGroup]
GunsmithUIContextLogic_Linker.GetRangeSlotGroup = function(groupID)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:GetRangeSlotGroup(groupID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 92-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetSolutionStorageSlotGroup]
GunsmithUIContextLogic_Linker.GetSolutionStorageSlotGroup = function(groupID)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:GetSolutionStorageSlotGroup(groupID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 102-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetSlotGroupByWAssemblyType]
GunsmithUIContextLogic_Linker.GetSlotGroupByWAssemblyType = function(inWAssemblyType)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:GetSlotGroupByWAssemblyType(inWAssemblyType)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 112-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetModeBase]
GunsmithUIContextLogic_Linker.GetModeBase = function(inGroupID)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:GetModeBase(inGroupID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 131-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetItem]
GunsmithUIContextLogic_Linker.GetItem = function(itemID, itemGUID, groupID, ...)
  local modeBase = GunsmithUIContextLogic.GetModeBase(groupID)
  if not isvalid(modeBase) then
    return nil
  end
  return modeBase:GetItem(itemID, itemGUID, groupID, ...)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 140-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetItemFromID]
GunsmithUIContextLogic_Linker.GetItemFromID = function(itemID, groupID, index, ...)
  local modeBase = GunsmithUIContextLogic.GetModeBase(groupID)
  if not isvalid(modeBase) then
    return nil
  end
  return modeBase:GetItemFromID(itemID, groupID, index, ...)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 149-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetItemList]
GunsmithUIContextLogic_Linker.GetItemList = function(itemID, groupID, ...)
  local modeBase = GunsmithUIContextLogic.GetModeBase(groupID)
  if not isvalid(modeBase) then
    return nil
  end
  return modeBase:GetItemList(itemID, groupID, ...)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 159-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetWeaponPropInfo]
GunsmithUIContextLogic_Linker.GetWeaponPropInfo = function(itemID, itemGUID, groupID, ...)
  local modeBase = GunsmithUIContextLogic.GetModeBase(groupID)
  if not isvalid(modeBase) then
    return nil
  end
  return modeBase:GetPropInfo(itemID, itemGUID, groupID, ...)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 168-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetAllWeaponParts]
GunsmithUIContextLogic_Linker.GetAllWeaponParts = function(groupID, ...)
  local modeBase = GunsmithUIContextLogic.GetModeBase(groupID)
  if not isvalid(modeBase) then
    return nil
  end
  return modeBase:GetAllWeaponParts(groupID, ...)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 177-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetAllRecParts]
GunsmithUIContextLogic_Linker.GetAllRecParts = function(groupID, ...)
  local modeBase = GunsmithUIContextLogic.GetModeBase(groupID)
  if not isvalid(modeBase) then
    return nil
  end
  return modeBase:GetAllRecParts(groupID, ...)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 186-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetSlot]
GunsmithUIContextLogic_Linker.GetSlot = function(slotType, groupID, ...)
  local modeBase = GunsmithUIContextLogic.GetModeBase(groupID)
  if not isvalid(modeBase) then
    return nil
  end
  return modeBase:GetSlot(slotType, groupID, ...)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 197-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ModeProcessorReset]
GunsmithUIContextLogic_Linker.ModeProcessorReset = function()
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  modeProcessor:Reset()
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 203-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:HasInspectorUI]
GunsmithUIContextLogic_Linker.HasInspectorUI = function(groupID)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:HasInspectorUI(groupID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 209-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetSlotTypeMinMax]
GunsmithUIContextLogic_Linker.GetSlotTypeMinMax = function(groupID)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:GetSlotTypeMinMax(groupID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 215-218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:CheckItemMatchConditionByType]
GunsmithUIContextLogic_Linker.CheckItemMatchConditionByType = function(slotGroupID, itemBase, slotType, subType, bIgnorePartsCheck)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:CheckItemMatchConditionByType(slotGroupID, itemBase, slotType, subType, bIgnorePartsCheck)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 223-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ForceToInspectorUI]
GunsmithUIContextLogic_Linker.ForceToInspectorUI = function(uiParam)
  Module.CommonTips:ShowSimpleTip(Module.Gunsmith.Config.Loc.GunsmithMainUIPakNoDownloadTipsText)
  local groupID = Server.ArmedForceServer:GetGroupIDFromUIContext()
  if isvalid(uiParam) then
    groupID = uiParam:GetGroupID()
  end
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  modeProcessor:ForceToInspectorUI(groupID, uiParam)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 235-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetInspectorMainUIData]
GunsmithUIContextLogic_Linker.GetInspectorMainUIData = function(groupID)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:GetInspectorMainUIData(groupID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 240-243.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetCurInspectorGroupList]
GunsmithUIContextLogic_Linker.GetCurInspectorGroupList = function(groupID, slotType)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:GetCurInspectorGroupList(groupID, slotType)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 245-248.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:BuildInspectorMainUIData]
GunsmithUIContextLogic_Linker.BuildInspectorMainUIData = function(mainUIData, groupID, slotType)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  modeProcessor:BuildInspectorMainUIData(mainUIData, groupID, slotType)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 255-267.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:RefreshInspectorMainItemUIByMode]
GunsmithUIContextLogic_Linker.RefreshInspectorMainItemUIByMode = function(itemUIData, groupID)
  if not isvalid(itemUIData) then
    return
  end
  if not itemUIData:IsByModeDirty() then
    return
  end
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  local bShowLockUI = modeProcessor:ComputeInspectorMainItemUIShowLockUI(itemUIData, groupID)
  local bShowEquipped = modeProcessor:ComputeInspectorMainItemUIShowEquipped(itemUIData, groupID)
  local bShowPrice = modeProcessor:ComputeInspectorMainItemUIShowPrice(itemUIData, groupID)
  itemUIData:SetByModeCache(bShowLockUI, bShowEquipped, bShowPrice)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 271-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetMainTabConfig]
GunsmithUIContextLogic_Linker.GetMainTabConfig = function(groupID)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:GetMainTabConfig(groupID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 277-280.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:IsSimulatePromptVisible]
GunsmithUIContextLogic_Linker.IsSimulatePromptVisible = function(groupID)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:IsSimulatePromptVisible(groupID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 284-287.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ComputeSOLUnlockButton]
GunsmithUIContextLogic_Linker.ComputeSOLUnlockButton = function(groupID)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:ComputeSOLUnlockButton(groupID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 291-294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ComputeMPUnlockButton]
GunsmithUIContextLogic_Linker.ComputeMPUnlockButton = function(groupID)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:ComputeMPUnlockButton(groupID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 297-300.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:IsMPWeaponLevelUIVisible]
GunsmithUIContextLogic_Linker.IsMPWeaponLevelUIVisible = function(groupID)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:IsMPWeaponLevelUIVisible(groupID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 303-306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetCurrentWeaponLevel]
GunsmithUIContextLogic_Linker.GetCurrentWeaponLevel = function(groupID)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:GetCurrentWeaponLevel(groupID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 309-312.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetCurrentWeaponStarNum]
GunsmithUIContextLogic_Linker.GetCurrentWeaponStarNum = function(groupID)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:GetCurrentWeaponStarNum(groupID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 316-319.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetPartMainListUIDatas]
GunsmithUIContextLogic_Linker.GetPartMainListUIDatas = function(dataContainer, param, missionRecordData)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  modeProcessor:GetPartMainListUIDatas(dataContainer, param, missionRecordData)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 321-324.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:OnFetchingSingleItemPrice]
GunsmithUIContextLogic_Linker.OnFetchingSingleItemPrice = function(itemUIData)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  modeProcessor:OnFetchingSingleItemPrice(itemUIData)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 327-331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:HasMission]
GunsmithUIContextLogic_Linker.HasMission = function(groupID)
  groupID = groupID or GunsmithUIContextLogic.GetGroupID()
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:HasMission(groupID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 334-338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetIsHiddenNode]
GunsmithUIContextLogic_Linker.GetIsHiddenNode = function(validPartItemList, weaponID, groupID)
  groupID = setdefault(groupID, ESlotGroup.Player)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:GetIsHiddenNode(validPartItemList, weaponID, groupID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 342-345.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetValidListExceptModeLocks]
GunsmithUIContextLogic_Linker.GetValidListExceptModeLocks = function(validPartItemList, weaponID, groupID)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:GetValidListExceptModeLocks(validPartItemList, weaponID, groupID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 351-362.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:RefreshPartMainItemUIByMode]
GunsmithUIContextLogic_Linker.RefreshPartMainItemUIByMode = function(itemUIData, groupID)
  if not isvalid(itemUIData) then
    return
  end
  if not itemUIData:IsByModeDirty() then
    return
  end
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  local bShowLockedDesc = modeProcessor:ComputePartMainItemUIShowLockedDesc(itemUIData, groupID)
  local bShowPrice = modeProcessor:ComputePartMainItemUIShowPrice(itemUIData, groupID)
  itemUIData:SetByModeCache(bShowLockedDesc, bShowPrice)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 371-381.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:RefreshPartFocusCacheByMode]
GunsmithUIContextLogic_Linker.RefreshPartFocusCacheByMode = function(itemUIData, groupID)
  if not isvalid(itemUIData) then
    return
  end
  if not itemUIData:IsFocusCacheDirty() then
    return
  end
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  modeProcessor:ComputePartFocusCache(itemUIData, groupID)
  itemUIData:ClearFocusCacheDirty()
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 385-388.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ProcessSinglePartBuy]
GunsmithUIContextLogic_Linker.ProcessSinglePartBuy = function(itemUIData, socketGUID)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  modeProcessor:ProcessSinglePartBuy(itemUIData, socketGUID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 390-393.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ProcessPartBuy]
GunsmithUIContextLogic_Linker.ProcessPartBuy = function(dataList, socketGUIDMap, fCallback)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  modeProcessor:ProcessPartBuy(dataList, socketGUIDMap, fCallback)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 398-401.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetShareSourceType]
GunsmithUIContextLogic_Linker.GetShareSourceType = function(groupID)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:GetShareSourceType(groupID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 404-408.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetModelString]
GunsmithUIContextLogic_Linker.GetModelString = function(groupID)
  groupID = groupID or GunsmithUIContextLogic.GetGroupID()
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:GetModelString(groupID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 412-416.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetSolutionWAssemblyType]
GunsmithUIContextLogic_Linker.GetSolutionWAssemblyType = function(groupID)
  groupID = groupID or GunsmithUIContextLogic.GetGroupID()
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:GetSolutionWAssemblyType(groupID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 420-424.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetSolutionArmedForceMode]
GunsmithUIContextLogic_Linker.GetSolutionArmedForceMode = function(groupID)
  groupID = groupID or GunsmithUIContextLogic.GetGroupID()
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:GetSolutionArmedForceMode(groupID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 428-432.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetDepositArmedForceMode]
GunsmithUIContextLogic_Linker.GetDepositArmedForceMode = function(groupID)
  groupID = groupID or GunsmithUIContextLogic.GetGroupID()
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:GetDepositArmedForceMode(groupID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 437-440.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetArmedForceMode]
GunsmithUIContextLogic_Linker.GetArmedForceMode = function(armedForceMode, groupID)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:GetArmedForceMode(armedForceMode, groupID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 443-447.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetSuggestionPresetArray]
GunsmithUIContextLogic_Linker.GetSuggestionPresetArray = function(weaponID, groupID)
  groupID = groupID or GunsmithUIContextLogic.GetGroupID()
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:GetSuggestionPresetArray(weaponID, groupID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 449-452.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ProcessContext4PartFromPropinfo]
GunsmithUIContextLogic_Linker.ProcessContext4PartFromPropinfo = function(propinfo)
  local weaponDescription = WeaponAssemblyTool.PropInfo_To_Desc(propinfo)
  GunsmithUIContextLogic.ProcessContext4OverrideSolution(weaponDescription)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 454-457.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ProcessContext4OverrideSolution]
GunsmithUIContextLogic_Linker.ProcessContext4OverrideSolution = function(weaponDescription, bOverrideSkinInfo, bOverridePendantInfo)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  modeProcessor:ProcessContext4OverrideSolution(weaponDescription, bOverrideSkinInfo, bOverridePendantInfo)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 459-462.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ProcessSolutionSync]
GunsmithUIContextLogic_Linker.ProcessSolutionSync = function(res)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  modeProcessor:ProcessSolutionSync(res)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 464-467.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ProcessForeachIDsContainedFromDescriptionPartNode]
GunsmithUIContextLogic_Linker.ProcessForeachIDsContainedFromDescriptionPartNode = function(weaponDescription, weaponDescription4Server, fOnSuccessCallback, fOnFailedCallback, groupID, skinID, cache, bContainedPendant, bContainsFromInventory)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  modeProcessor:ProcessForeachIDsContainedFromDescriptionPartNode(weaponDescription, weaponDescription4Server, fOnSuccessCallback, fOnFailedCallback, groupID, skinID, cache, bContainedPendant, bContainsFromInventory)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 470-474.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ContainsFromInventory]
GunsmithUIContextLogic_Linker.ContainsFromInventory = function(itemID, groupID, index, weaponItemID, skinID)
  groupID = groupID or GunsmithUIContextLogic.GetGroupID()
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:ContainsFromInventory(itemID, groupID, index, weaponItemID, skinID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 476-479.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetGunsmithUIParam4ImportSolution]
GunsmithUIContextLogic_Linker.GetGunsmithUIParam4ImportSolution = function(propinfoFromImport, bIsSameWeapon, weaponGUID, groupID)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:GetGunsmithUIParam4ImportSolution(propinfoFromImport, bIsSameWeapon, weaponGUID, groupID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 481-484.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ProcessSavePropinfoFromRange]
GunsmithUIContextLogic_Linker.ProcessSavePropinfoFromRange = function(propInfoEnterRange, handheldPropInfo, groupID)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:ProcessSavePropinfoFromRange(propInfoEnterRange, handheldPropInfo, groupID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 487-491.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ResolveSolutionStorageGroupID]
GunsmithUIContextLogic_Linker.ResolveSolutionStorageGroupID = function(slotGroupID)
  slotGroupID = slotGroupID or GunsmithUIContextLogic.GetGroupID()
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:ResolveSolutionStorageGroupID(slotGroupID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 495-498.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:HasExtraRangeUnsyncReason]
GunsmithUIContextLogic_Linker.HasExtraRangeUnsyncReason = function(groupID)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:HasExtraRangeUnsyncReason(groupID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 502-505.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:TryProcessSimulateSyncContext4Part]
GunsmithUIContextLogic_Linker.TryProcessSimulateSyncContext4Part = function(groupID)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  modeProcessor:TryProcessSimulateSyncContext4Part(groupID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 510-513.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:OnMainUIClosedSyncSolution]
GunsmithUIContextLogic_Linker.OnMainUIClosedSyncSolution = function(groupID)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  modeProcessor:OnMainUIClosedSyncSolution(groupID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 522-525.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ComputeApplyAllForBulkEquip]
GunsmithUIContextLogic_Linker.ComputeApplyAllForBulkEquip = function(groupID)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:ComputeApplyAllForBulkEquip(groupID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 527-530.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ComputeAppearanceSimulateFromContext]
GunsmithUIContextLogic_Linker.ComputeAppearanceSimulateFromContext = function(groupID)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:ComputeAppearanceSimulateFromContext(groupID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 533-536.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:IsSkinSingleEquipButtonVisible]
GunsmithUIContextLogic_Linker.IsSkinSingleEquipButtonVisible = function(groupID, bLocked, bIsSimulate, bIsMissionSkin)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:IsSkinSingleEquipButtonVisible(groupID, bLocked, bIsSimulate, bIsMissionSkin)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 538-541.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetSkinRandomRowEquipAllText]
GunsmithUIContextLogic_Linker.GetSkinRandomRowEquipAllText = function(groupID, bIsRandomPoolEnabled)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:GetSkinRandomRowEquipAllText(groupID, bIsRandomPoolEnabled)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 543-546.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetSkinEquipAllUnlockedText]
GunsmithUIContextLogic_Linker.GetSkinEquipAllUnlockedText = function(groupID, bEquippedAllDisabled)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:GetSkinEquipAllUnlockedText(groupID, bEquippedAllDisabled)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 548-551.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ApplySkinSync]
GunsmithUIContextLogic_Linker.ApplySkinSync = function(skinID, skinGUID, bApplyAll, fCancelCallback, groupID)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  modeProcessor:ApplySkinSync(groupID, skinID, skinGUID, bApplyAll, fCancelCallback)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 553-556.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ShouldCancelRandomPoolAfterSkinApply]
GunsmithUIContextLogic_Linker.ShouldCancelRandomPoolAfterSkinApply = function(bApplyAll, groupID)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:ShouldCancelRandomPoolAfterSkinApply(groupID, bApplyAll)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 558-561.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ComputeSkinNonRandomPoolPrereq]
GunsmithUIContextLogic_Linker.ComputeSkinNonRandomPoolPrereq = function(weaponID, groupID)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:ComputeSkinNonRandomPoolPrereq(groupID, weaponID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 563-566.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ComputeSkinEquippedState]
GunsmithUIContextLogic_Linker.ComputeSkinEquippedState = function(focusItemUIData, bPrereq, groupID)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:ComputeSkinEquippedState(groupID, focusItemUIData, bPrereq)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 568-571.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetSkinGamepadEquipAllAction]
GunsmithUIContextLogic_Linker.GetSkinGamepadEquipAllAction = function(bShowSingleEquipButton, groupID)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:GetSkinGamepadEquipAllAction(groupID, bShowSingleEquipButton)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 573-576.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:IsSkinRandomPoolButtonAllowed]
GunsmithUIContextLogic_Linker.IsSkinRandomPoolButtonAllowed = function(groupID)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:IsSkinRandomPoolButtonAllowed(groupID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 578-581.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:IsSkinSOLGlobalBadgeOnRandomRowAllowed]
GunsmithUIContextLogic_Linker.IsSkinSOLGlobalBadgeOnRandomRowAllowed = function(bIsRandomEnabled, groupID)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:IsSkinSOLGlobalBadgeOnRandomRowAllowed(groupID, bIsRandomEnabled)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 583-586.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:FillSkinSearchParamSolGlobals]
GunsmithUIContextLogic_Linker.FillSkinSearchParamSolGlobals = function(param, weaponID, groupID)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  modeProcessor:FillSkinSearchParamSolGlobals(groupID, param, weaponID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 588-591.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ShouldBuildSkinRandomRow]
GunsmithUIContextLogic_Linker.ShouldBuildSkinRandomRow = function(groupID)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:ShouldBuildSkinRandomRow(groupID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 593-596.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ApplyBaseWeaponSkinRandomPoolFlag]
GunsmithUIContextLogic_Linker.ApplyBaseWeaponSkinRandomPoolFlag = function(itemUIData, weaponID, groupID)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  modeProcessor:ApplyBaseWeaponSkinRandomPoolFlag(groupID, itemUIData, weaponID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 598-601.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ApplySkinItemRandomPoolFlags]
GunsmithUIContextLogic_Linker.ApplySkinItemRandomPoolFlags = function(itemUIData, weaponID, skinID, skinGUID, groupID)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  modeProcessor:ApplySkinItemRandomPoolFlags(groupID, itemUIData, weaponID, skinID, skinGUID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 604-607.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:IsPendantSingleEquipButtonVisible]
GunsmithUIContextLogic_Linker.IsPendantSingleEquipButtonVisible = function(groupID, bLocked, bIsSimulate)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:IsPendantSingleEquipButtonVisible(groupID, bLocked, bIsSimulate)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 609-612.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetPendantBulkEquipUnlockedTexts]
GunsmithUIContextLogic_Linker.GetPendantBulkEquipUnlockedTexts = function(groupID)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:GetPendantBulkEquipUnlockedTexts(groupID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 614-617.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ApplyPendantSync]
GunsmithUIContextLogic_Linker.ApplyPendantSync = function(pendantID, pendantGUID, bApplyAll, groupID)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  modeProcessor:ApplyPendantSync(groupID, pendantID, pendantGUID, bApplyAll)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 619-622.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:IsPendantAllEquipped]
GunsmithUIContextLogic_Linker.IsPendantAllEquipped = function(focusItemUIData, groupID)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:IsPendantAllEquipped(groupID, focusItemUIData)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 624-627.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ComputePendantEquippedState]
GunsmithUIContextLogic_Linker.ComputePendantEquippedState = function(focusItemUIData, groupID)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:ComputePendantEquippedState(groupID, focusItemUIData)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 629-632.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetPendantGamepadSingleEquipAction]
GunsmithUIContextLogic_Linker.GetPendantGamepadSingleEquipAction = function(groupID)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:GetPendantGamepadSingleEquipAction(groupID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 634-637.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:FillPendantSearchParamSolGlobals]
GunsmithUIContextLogic_Linker.FillPendantSearchParamSolGlobals = function(param, weaponID, groupID)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  modeProcessor:FillPendantSearchParamSolGlobals(groupID, param, weaponID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 643-654.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:RefreshSkinAppearanceByMode]
GunsmithUIContextLogic_Linker.RefreshSkinAppearanceByMode = function(focusItemUIData, missionSkinID, bCanRetrieve, weaponID, groupID)
  if not isvalid(focusItemUIData) then
    return
  end
  if not focusItemUIData:IsAppearanceCacheDirty() then
    return
  end
  weaponID = weaponID or GunsmithUIContextLogic.GetItemID()
  groupID = groupID or GunsmithUIContextLogic.GetGroupID()
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  modeProcessor:ComputeSkinAppearance(groupID, focusItemUIData, missionSkinID, bCanRetrieve, weaponID)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 657-667.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:RefreshPendantAppearanceByMode]
GunsmithUIContextLogic_Linker.RefreshPendantAppearanceByMode = function(focusItemUIData, groupID)
  if not isvalid(focusItemUIData) then
    return
  end
  if not focusItemUIData:IsAppearanceCacheDirty() then
    return
  end
  groupID = groupID or GunsmithUIContextLogic.GetGroupID()
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  modeProcessor:ComputePendantAppearance(groupID, focusItemUIData)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 674-677.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:_GetModeProcessor]
GunsmithUIContextLogic_Linker.GetModeProcessor = function()
  local processor = Module.Gunsmith.Field:GetModeProcessor()
  return processor
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 684-693.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetGroupIDIsRange]
GunsmithUIContextLogic_Linker.GetGroupIDIsRange = function(inGroupID)
  if inGroupID == nil then
    inGroupID = GunsmithUIContextLogic.GetGroupID()
  end
  local bIsInRange = inGroupID == ESlotGroup.SafeHouseRange or inGroupID == ESlotGroup.SafeHouseRangeMP or inGroupID == ESlotGroup.SOLChallengeRange
  if bIsInRange then
    return true
  end
  return false
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 695-702.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetRangeWeaponItemBaseByWeaponGUID]
GunsmithUIContextLogic_Linker.GetRangeWeaponItemBaseByWeaponGUID = function(weaponGUID)
  local allAvailableWeapons = Module.Range:GetAllAvailableWeapons()
  local bIsValid = isvalid(allAvailableWeapons)
  if not bIsValid then
    return nil
  end
  return allAvailableWeapons[weaponGUID]
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 704-711.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetRangeWeaponPropInfoByWeaponGUID]
GunsmithUIContextLogic_Linker.GetRangeWeaponPropInfoByWeaponGUID = function(weaponGUID)
  local weappnItemBase = GunsmithUIContextLogic.GetRangeWeaponItemBaseByWeaponGUID(weaponGUID)
  local bIsValid = isvalid(weappnItemBase)
  if not bIsValid then
    return nil
  end
  return weappnItemBase:GetRawPropInfo()
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 713-720.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetWeaponPropInfoByWeaponGUID]
GunsmithUIContextLogic_Linker.GetWeaponPropInfoByWeaponGUID = function(weaponGUID, groupID)
  local weappnItemBase = GunsmithUIContextLogic.GetItemByGid(weaponGUID, groupID)
  local bIsValid = isvalid(weappnItemBase)
  if not bIsValid then
    return nil
  end
  return weappnItemBase:GetRawPropInfo()
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 722-732.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetItemByGid]
GunsmithUIContextLogic_Linker.GetItemByGid = function(weaponGUID, groupID)
  local bIsRange = GunsmithUIContextLogic.GetGroupIDIsRange(groupID)
  if bIsRange then
    local itemBase = GunsmithUIContextLogic.GetRangeWeaponItemBaseByWeaponGUID(weaponGUID)
    return itemBase
  end
  groupID = groupID or GunsmithUIContextLogic.GetGroupID()
  local itemBase = GunsmithUIContextLogic.GetItem(nil, weaponGUID, groupID)
  return itemBase
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 734-736.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:CloseAllUI]
GunsmithUIContextLogic_Linker.CloseAllUI = function(...)
  Module.CommonBar:OnCloseAllPopUIAndStackUI(...)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 738-749.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:OpenRange]
GunsmithUIContextLogic_Linker.OpenRange = function()
  local weaponDescription4Frontend = GunsmithUIContextLogic.GetWeaponDescription4Frontend()
  local propinfo4Frontend = WeaponAssemblyTool.Desc_To_PropInfo(weaponDescription4Frontend)
  local bSetDefaultSkinInfo = isvalid(propinfo4Frontend) and propinfo4Frontend.gid == 0
  if bSetDefaultSkinInfo then
    propinfo4Frontend = GunsmithUIContextLogic.SetDefaultSkinInfo(propinfo4Frontend)
  end
  Module.Range:EnterRange(true, propinfo4Frontend)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 751-756.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SetDefaultSkinInfo]
GunsmithUIContextLogic_Linker.SetDefaultSkinInfo = function(propinfo)
  propinfo = GunsmithUIContextLogic.InternalSetDefaultSkinInfo(propinfo)
  Server.InventoryServer:OverridePropInfoSkinInfosChecked(propinfo)
  return propinfo
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 758-769.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SetWeaponFromPropInfo]
GunsmithUIContextLogic_Linker.SetWeaponFromPropInfo = function(propinfo, weaponSlotType)
  local weaponItemBase
  local weaponGUID = propinfo.gid
  if weaponGUID == 0 then
    weaponItemBase = GunsmithUIContextLogic.AddAssembleWeapon(propinfo)
  else
    weaponItemBase = GunsmithUIContextLogic.GetRangeWeaponItemBaseByWeaponGUID(weaponGUID)
  end
  Module.Range:SetWeapon(weaponItemBase, weaponSlotType)
  GunsmithUIContextLogic.CloseAllUI(true, true)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 771-775.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SwitchMainWeapons]
GunsmithUIContextLogic_Linker.SwitchMainWeapons = function()
  Module.Range:SwitchMainWeapons()
  GunsmithUIContextLogic.CloseAllUI(true, true)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 777-781.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SwitchWeapons]
GunsmithUIContextLogic_Linker.SwitchWeapons = function(leftSlotType, rightSlotType)
  Module.Range:SwitchWeapons(leftSlotType, rightSlotType)
  GunsmithUIContextLogic.CloseAllUI(true, true)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 783-793.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SetWeaponInRange]
GunsmithUIContextLogic_Linker.SetWeaponInRange = function()
  local processor = GunsmithUIContextLogic._GetActiveUIContextProcessor()
  processor:InternalInvokeRangeDataUpdated()
  local weaponGUID = GunsmithUIContextLogic.GetGUID()
  local weaponPropInfo = GunsmithUIContextLogic.GetRangeWeaponPropInfoByWeaponGUID(weaponGUID)
  local weaponSlotType = GunsmithUIContextLogic.GetSlotType()
  weaponSlotType = GunsmithUIContextLogic.CheckRangeSlotType(weaponPropInfo, weaponSlotType)
  GunsmithUIContextLogic.SetWeaponFromPropInfo(weaponPropInfo, weaponSlotType)
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 795-822.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:CheckRangeSlotType]
GunsmithUIContextLogic_Linker.CheckRangeSlotType = function(weaponPropInfo, weaponSlotType)
  local bIsValid = isvalid(weaponPropInfo) and weaponPropInfo.id and weaponPropInfo.id ~= 0
  if not bIsValid then
    return weaponSlotType
  end
  local bIsWeaponSlotType = GunsmithUIContextLogic.IsSupportedWeaponSlotType(weaponSlotType)
  if bIsWeaponSlotType then
    return weaponSlotType
  end
  local weaponID = weaponPropInfo.id
  local slotGroupID = GunsmithUIContextLogic.GetGroupID()
  local groupID = ItemHelperTool.GetSubTypeById(weaponID)
  local itemBase = ItemBase:NewIns(weaponID)
  itemBase:SetFakeIDs(weaponID, 0)
  local minSlotType, maxSlotType = GunsmithUIContextLogic.GetSlotTypeMinMax()
  if minSlotType == nil or maxSlotType == nil then
    return weaponSlotType
  end
  for slotType = minSlotType, maxSlotType do
    local bMatch = GunsmithUIContextLogic.CheckItemMatchConditionByType(slotGroupID, itemBase, slotType, groupID)
    if bMatch then
      return slotType
    end
  end
  return weaponSlotType
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 826-841.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:IsSupportedWeaponSlotType]
GunsmithUIContextLogic_Linker.IsSupportedWeaponSlotType = function(inSlotType)
  if inSlotType == nil or inSlotType == ESlotType.None then
    return false
  end
  local minSlotType, maxSlotType = GunsmithUIContextLogic.GetSlotTypeMinMax()
  if minSlotType == nil or maxSlotType == nil then
    return false
  end
  for slotType = minSlotType, maxSlotType do
    if slotType == inSlotType then
      return true
    end
  end
  return false
end

-- Original source @GunsmithUIContextLogic_Mode.lua, lines 843-846.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetDefaultRangeGroupIDAndSlotType]
GunsmithUIContextLogic_Linker.GetDefaultRangeGroupIDAndSlotType = function(groupID, slotType)
  local modeProcessor = GunsmithUIContextLogic._GetModeProcessor()
  return modeProcessor:GetDefaultRangeGroupIDAndSlotType(groupID, slotType)
end

return GunsmithUIContextLogic_Linker
