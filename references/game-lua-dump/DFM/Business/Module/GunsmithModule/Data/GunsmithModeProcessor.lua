-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor
-- Debug sources: @GunsmithModeProcessor.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithModeProcessor = {}

-- Original source @GunsmithModeProcessor.lua, lines 38-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:Ctor]
GunsmithModeProcessor.Ctor = function(self)
  self._inspectorProcessors = {}
  self._inspectorProcessors[EGunsmithModuleType.SOL] = GunsmithInspectorProcessor4SOL:NewIns()
  self._inspectorProcessors[EGunsmithModuleType.MP] = GunsmithInspectorProcessor4MP:NewIns()
  self._inspectorProcessors[EGunsmithModuleType.Challenge] = GunsmithInspectorProcessor4Challenge:NewIns()
  self._partProcessors = {}
  self._partProcessors[EGunsmithModuleType.SOL] = GunsmithPartProcessor4SOL:NewIns()
  self._partProcessors[EGunsmithModuleType.MP] = GunsmithPartProcessor4MP:NewIns()
  self._partProcessors[EGunsmithModuleType.Challenge] = GunsmithPartProcessor4Challenge:NewIns()
  self._purchaseProcessors = {}
  self._purchaseProcessors[EGunsmithModuleType.SOL] = GunsmithPurchaseProcessor4SOL:NewIns()
  self._purchaseProcessors[EGunsmithModuleType.Challenge] = GunsmithPurchaseProcessor4Challenge:NewIns()
  self._solutionProcessors = {}
  self._solutionProcessors[EGunsmithModuleType.SOL] = GunsmithSolutionProcessor4SOL:NewIns()
  self._solutionProcessors[EGunsmithModuleType.MP] = GunsmithSolutionProcessor4MP:NewIns()
  self._solutionProcessors[EGunsmithModuleType.Challenge] = GunsmithSolutionProcessor4Challenge:NewIns()
  self._appearanceProcessors = {}
  self._appearanceProcessors[EGunsmithModuleType.SOL] = GunsmithAppearanceProcessor4SOL:NewIns()
  self._appearanceProcessors[EGunsmithModuleType.MP] = GunsmithAppearanceProcessor4MP:NewIns()
  self._appearanceProcessors[EGunsmithModuleType.Challenge] = GunsmithAppearanceProcessor4Challenge:NewIns()
  self._modeBaseProcessors = {}
  self._modeBaseProcessors[EGunsmithModuleType.SOL] = GunsmithModeBaseProcessor4SOL:NewIns()
  self._modeBaseProcessors[EGunsmithModuleType.MP] = GunsmithModeBaseProcessor4MP:NewIns()
  self._modeBaseProcessors[EGunsmithModuleType.Challenge] = GunsmithModeBaseProcessor4Challenge:NewIns()
end

-- Original source @GunsmithModeProcessor.lua, lines 77-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:Destroy]
GunsmithModeProcessor.Destroy = function(self)
  self:OnDestroyProcessors(self._inspectorProcessors)
  self:OnDestroyProcessors(self._partProcessors)
  self:OnDestroyProcessors(self._solutionProcessors)
  self:OnDestroyProcessors(self._purchaseProcessors)
  self:OnDestroyProcessors(self._appearanceProcessors)
  self:OnDestroyProcessors(self._modeBaseProcessors)
end

-- Original source @GunsmithModeProcessor.lua, lines 86-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:OnDestroyProcessors]
GunsmithModeProcessor.OnDestroyProcessors = function(self, inProcessors)
  local bIsEmpty = table.isempty(inProcessors)
  if bIsEmpty then
    inProcessors = nil
    return
  end
  for index, processor in pairs(inProcessors) do
    releaseobject(processor)
    inProcessors[index] = nil
  end
  inProcessors = nil
end

-- Original source @GunsmithModeProcessor.lua, lines 99-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:Reset]
GunsmithModeProcessor.Reset = function(self)
  self:OnResetProcessors(self._inspectorProcessors)
  self:OnResetProcessors(self._partProcessors)
  self:OnResetProcessors(self._solutionProcessors)
  self:OnResetProcessors(self._purchaseProcessors)
  self:OnResetProcessors(self._appearanceProcessors)
  self:OnResetProcessors(self._modeBaseProcessors)
end

-- Original source @GunsmithModeProcessor.lua, lines 108-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:OnResetProcessors]
GunsmithModeProcessor.OnResetProcessors = function(self, inProcessors)
  local bIsEmpty = table.isempty(inProcessors)
  if bIsEmpty then
    return
  end
  for index, processor in pairs(inProcessors) do
    processor:Reset()
  end
end

-- Original source @GunsmithModeProcessor.lua, lines 118-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:_GetModeType]
GunsmithModeProcessor.GetModeType = function(self, inGroupID)
  local bIsMP = GunsmithUIContextLogic.GetGroupIDIsMP(inGroupID)
  local bIsChallenge = GunsmithUIContextLogic.GetGroupIDIsChallenge(inGroupID)
  if bIsMP then
    return EGunsmithModuleType.MP
  elseif bIsChallenge then
    return EGunsmithModuleType.Challenge
  end
  return EGunsmithModuleType.SOL
end

-- Original source @GunsmithModeProcessor.lua, lines 135-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:GetModeBase]
GunsmithModeProcessor.GetModeBase = function(self, inGroupID)
  local modeType = self:_GetModeType(inGroupID)
  return self._modeBaseProcessors[modeType]
end

-- Original source @GunsmithModeProcessor.lua, lines 141-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:GetInventorySlotGroup]
GunsmithModeProcessor.GetInventorySlotGroup = function(self, groupID)
  local processor = self:GetModeBase(groupID)
  if not isvalid(processor) then
    return ESlotGroup.Player
  end
  return processor:GetInventorySlotGroup()
end

-- Original source @GunsmithModeProcessor.lua, lines 150-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:GetRangeSlotGroup]
GunsmithModeProcessor.GetRangeSlotGroup = function(self, groupID)
  local processor = self:GetModeBase(groupID)
  if not isvalid(processor) then
    return ESlotGroup.SafeHouseRange
  end
  return processor:GetRangeSlotGroup()
end

-- Original source @GunsmithModeProcessor.lua, lines 160-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:GetSolutionStorageSlotGroup]
GunsmithModeProcessor.GetSolutionStorageSlotGroup = function(self, groupID)
  local processor = self:GetModeBase(groupID)
  if not isvalid(processor) then
    return ESlotGroup.Player
  end
  return processor:GetSolutionStorageSlotGroup()
end

-- Original source @GunsmithModeProcessor.lua, lines 171-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:GetDepositWAssemblyType]
GunsmithModeProcessor.GetDepositWAssemblyType = function(self, groupID)
  local processor = self:GetModeBase(groupID)
  if not isvalid(processor) then
    return WAssemblyType.WAssemblyTypeSOL
  end
  return processor:GetDepositWAssemblyType()
end

-- Original source @GunsmithModeProcessor.lua, lines 182-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:GetSolutionWAssemblyType]
GunsmithModeProcessor.GetSolutionWAssemblyType = function(self, groupID)
  local processor = self:GetModeBase(groupID)
  if not isvalid(processor) then
    return WAssemblyType.WAssemblyTypeSOL
  end
  return processor:GetSolutionWAssemblyType()
end

-- Original source @GunsmithModeProcessor.lua, lines 199-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:GetSlotGroupByWAssemblyType]
GunsmithModeProcessor.GetSlotGroupByWAssemblyType = function(self, inWAssemblyType)
  if inWAssemblyType == nil then
    return ESlotGroup.None
  end
  for _, modeBase in pairs(self._modeBaseProcessors) do
    if isvalid(modeBase) and modeBase:GetDepositWAssemblyType() == inWAssemblyType then
      return modeBase:GetInventorySlotGroup()
    end
  end
  for _, modeBase in pairs(self._modeBaseProcessors) do
    if isvalid(modeBase) and modeBase:GetSolutionWAssemblyType() == inWAssemblyType then
      return modeBase:GetInventorySlotGroup()
    end
  end
  return ESlotGroup.None
end

-- Original source @GunsmithModeProcessor.lua, lines 218-224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:GetSolutionArmedForceMode]
GunsmithModeProcessor.GetSolutionArmedForceMode = function(self, groupID)
  local processor = self:GetModeBase(groupID)
  if not isvalid(processor) then
    return EArmedForceMode.SOL
  end
  return processor:GetSolutionArmedForceMode()
end

-- Original source @GunsmithModeProcessor.lua, lines 228-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:GetDepositArmedForceMode]
GunsmithModeProcessor.GetDepositArmedForceMode = function(self, groupID)
  local processor = self:GetModeBase(groupID)
  if not isvalid(processor) then
    return EArmedForceMode.SOL
  end
  return processor:GetDepositArmedForceMode()
end

-- Original source @GunsmithModeProcessor.lua, lines 242-249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:GetArmedForceMode]
GunsmithModeProcessor.GetArmedForceMode = function(self, armedForceMode, groupID)
  if armedForceMode == EArmedForceMode.SOL or armedForceMode == EArmedForceMode.MP or armedForceMode == EArmedForceMode.SOLChallenge then
    return armedForceMode
  end
  return self:GetDepositArmedForceMode(groupID)
end

-- Original source @GunsmithModeProcessor.lua, lines 252-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:GetCurrencyClientType]
GunsmithModeProcessor.GetCurrencyClientType = function(self, groupID)
  local processor = self:GetModeBase(groupID)
  if not isvalid(processor) then
    return ECurrencyClientType.OnlyUnBind
  end
  return processor:GetCurrencyClientType()
end

-- Original source @GunsmithModeProcessor.lua, lines 261-267.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:GetCurrencyItemId]
GunsmithModeProcessor.GetCurrencyItemId = function(self, groupID)
  local processor = self:GetModeBase(groupID)
  if not isvalid(processor) then
    return ECurrencyItemId.UnBindBankNote
  end
  return processor:GetCurrencyItemId()
end

-- Original source @GunsmithModeProcessor.lua, lines 278-281.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:GetInspectorProcessor]
GunsmithModeProcessor.GetInspectorProcessor = function(self, groupID)
  local modeType = self:_GetModeType(groupID)
  return self._inspectorProcessors[modeType]
end

-- Original source @GunsmithModeProcessor.lua, lines 283-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:HasInspectorUI]
GunsmithModeProcessor.HasInspectorUI = function(self, groupID)
  local processor = self:GetInspectorProcessor(groupID)
  local bIsValid = isvalid(processor)
  if not bIsValid then
    return false
  end
  return processor:HasInspectorUI(groupID)
end

-- Original source @GunsmithModeProcessor.lua, lines 293-301.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:GetSlotTypeMinMax]
GunsmithModeProcessor.GetSlotTypeMinMax = function(self, groupID)
  local processor = self:GetInspectorProcessor(groupID)
  local bIsValid = isvalid(processor)
  if not bIsValid then
    return Module.Gunsmith.Config.Const.GUNSMITH_RANGE_SOL_SLOTMIN, Module.Gunsmith.Config.Const.GUNSMITH_RANGE_SOL_SLOTMAX
  end
  return processor:GetSlotTypeMinMax()
end

-- Original source @GunsmithModeProcessor.lua, lines 304-312.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:CheckItemMatchConditionByType]
GunsmithModeProcessor.CheckItemMatchConditionByType = function(self, slotGroupID, itemBase, slotType, subType, bIgnorePartsCheck)
  slotGroupID = setdefault(slotGroupID, ESlotGroup.Player)
  local processor = self:GetInspectorProcessor(slotGroupID)
  local bIsValid = isvalid(processor)
  if not bIsValid then
    return false
  end
  return processor:CheckItemMatchConditionByType(itemBase, slotType, subType, bIgnorePartsCheck)
end

-- Original source @GunsmithModeProcessor.lua, lines 316-322.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:GetDefaultRangeGroupIDAndSlotType]
GunsmithModeProcessor.GetDefaultRangeGroupIDAndSlotType = function(self, groupID, slotType)
  groupID = setdefault(groupID, ESlotGroup.SafeHouseRange)
  local processor = self:GetInspectorProcessor(groupID)
  local defaultSlotType = isvalid(processor) and processor:GetDefaultRangeSlotType() or ESlotType.MainWeaponLeft
  slotType = setdefault(slotType, defaultSlotType)
  return groupID, slotType
end

-- Original source @GunsmithModeProcessor.lua, lines 324-331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:ForceToInspectorUI]
GunsmithModeProcessor.ForceToInspectorUI = function(self, groupID, uiParam)
  local processor = self:GetInspectorProcessor(groupID)
  local bIsValid = isvalid(processor)
  if not bIsValid then
    return
  end
  processor:ForceToInspectorUI(groupID, uiParam)
end

-- Original source @GunsmithModeProcessor.lua, lines 333-340.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:GetInspectorMainUIData]
GunsmithModeProcessor.GetInspectorMainUIData = function(self, groupID)
  local processor = self:GetInspectorProcessor(groupID)
  local bIsValid = isvalid(processor)
  if not bIsValid then
    return nil
  end
  return processor:GetInspectorMainUIData(groupID)
end

-- Original source @GunsmithModeProcessor.lua, lines 342-349.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:GetCurInspectorGroupList]
GunsmithModeProcessor.GetCurInspectorGroupList = function(self, groupID, slotType)
  local processor = self:GetInspectorProcessor(groupID)
  local bIsValid = isvalid(processor)
  if not bIsValid then
    return {}
  end
  return processor:GetCurInspectorGroupList(groupID, slotType)
end

-- Original source @GunsmithModeProcessor.lua, lines 351-358.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:BuildInspectorMainUIData]
GunsmithModeProcessor.BuildInspectorMainUIData = function(self, mainUIData, groupID, slotType)
  local processor = self:GetInspectorProcessor(groupID)
  local bIsValid = isvalid(processor)
  if not bIsValid then
    return
  end
  processor:BuildMainUIData(mainUIData, groupID, slotType)
end

-- Original source @GunsmithModeProcessor.lua, lines 362-369.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:ComputeInspectorMainItemUIShowLockUI]
GunsmithModeProcessor.ComputeInspectorMainItemUIShowLockUI = function(self, itemUIData, groupID)
  local processor = self:GetInspectorProcessor(groupID)
  local bIsValid = isvalid(processor)
  if not bIsValid then
    return false
  end
  return processor:ComputeInspectorMainItemUIShowLockUI(itemUIData, groupID)
end

-- Original source @GunsmithModeProcessor.lua, lines 373-380.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:ComputeInspectorMainItemUIShowEquipped]
GunsmithModeProcessor.ComputeInspectorMainItemUIShowEquipped = function(self, itemUIData, groupID)
  local processor = self:GetInspectorProcessor(groupID)
  local bIsValid = isvalid(processor)
  if not bIsValid then
    return false
  end
  return processor:ComputeInspectorMainItemUIShowEquipped(itemUIData, groupID)
end

-- Original source @GunsmithModeProcessor.lua, lines 384-391.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:ComputeInspectorMainItemUIShowPrice]
GunsmithModeProcessor.ComputeInspectorMainItemUIShowPrice = function(self, itemUIData, groupID)
  local processor = self:GetInspectorProcessor(groupID)
  local bIsValid = isvalid(processor)
  if not bIsValid then
    return false
  end
  return processor:ComputeInspectorMainItemUIShowPrice(itemUIData, groupID)
end

-- Original source @GunsmithModeProcessor.lua, lines 395-403.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:GetMainTabConfig]
GunsmithModeProcessor.GetMainTabConfig = function(self, groupID)
  local processor = self:GetInspectorProcessor(groupID)
  local bIsValid = isvalid(processor)
  if not bIsValid then
    return Module.Gunsmith.Config.MainUIConfig.TabText, Module.Gunsmith.Config.MainUIConfig.TabImage
  end
  return processor:GetMainTabConfig(groupID)
end

-- Original source @GunsmithModeProcessor.lua, lines 406-413.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:IsSimulatePromptVisible]
GunsmithModeProcessor.IsSimulatePromptVisible = function(self, groupID)
  local processor = self:GetInspectorProcessor(groupID)
  local bIsValid = isvalid(processor)
  if not bIsValid then
    return false
  end
  return processor:IsSimulatePromptVisible()
end

-- Original source @GunsmithModeProcessor.lua, lines 417-424.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:ComputeSOLUnlockButton]
GunsmithModeProcessor.ComputeSOLUnlockButton = function(self, groupID)
  local processor = self:GetInspectorProcessor(groupID)
  local bIsValid = isvalid(processor)
  if not bIsValid then
    return false, nil
  end
  return processor:ComputeSOLUnlockButton()
end

-- Original source @GunsmithModeProcessor.lua, lines 428-435.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:ComputeMPUnlockButton]
GunsmithModeProcessor.ComputeMPUnlockButton = function(self, groupID)
  local processor = self:GetInspectorProcessor(groupID)
  local bIsValid = isvalid(processor)
  if not bIsValid then
    return false, nil
  end
  return processor:ComputeMPUnlockButton()
end

-- Original source @GunsmithModeProcessor.lua, lines 438-445.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:IsMPWeaponLevelUIVisible]
GunsmithModeProcessor.IsMPWeaponLevelUIVisible = function(self, groupID)
  local processor = self:GetInspectorProcessor(groupID)
  local bIsValid = isvalid(processor)
  if not bIsValid then
    return false
  end
  return processor:IsMPWeaponLevelUIVisible()
end

-- Original source @GunsmithModeProcessor.lua, lines 448-455.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:GetCurrentWeaponLevel]
GunsmithModeProcessor.GetCurrentWeaponLevel = function(self, groupID)
  local processor = self:GetInspectorProcessor(groupID)
  local bIsValid = isvalid(processor)
  if not bIsValid then
    return 0
  end
  return processor:GetCurrentWeaponLevel()
end

-- Original source @GunsmithModeProcessor.lua, lines 458-465.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:GetCurrentWeaponStarNum]
GunsmithModeProcessor.GetCurrentWeaponStarNum = function(self, groupID)
  local processor = self:GetInspectorProcessor(groupID)
  local bIsValid = isvalid(processor)
  if not bIsValid then
    return 0
  end
  return processor:GetCurrentWeaponStarNum()
end

-- Original source @GunsmithModeProcessor.lua, lines 469-472.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:_GetPartProcessor]
GunsmithModeProcessor.GetPartProcessor = function(self, inGroupID)
  local modeType = self:_GetModeType(inGroupID)
  return self._partProcessors[modeType]
end

-- Original source @GunsmithModeProcessor.lua, lines 474-482.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:GetPartMainListUIDatas]
GunsmithModeProcessor.GetPartMainListUIDatas = function(self, dataContainer, param, missionRecordData)
  local partProcessor = self:_GetPartProcessor()
  local bIsValid = isvalid(partProcessor)
  if not bIsValid then
    logerror("GunsmithModeProcessor:GetPartMainListUIDatas partProcessor is nil")
    return
  end
  partProcessor:GetPartMainListUIDatas(dataContainer, param, missionRecordData)
end

-- Original source @GunsmithModeProcessor.lua, lines 484-492.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:OnFetchingSingleItemPrice]
GunsmithModeProcessor.OnFetchingSingleItemPrice = function(self, itemUIData)
  local partProcessor = self:_GetPartProcessor()
  local bIsValid = isvalid(partProcessor)
  if not bIsValid then
    logerror("GunsmithModeProcessor:OnFetchingSingleItemPrice partProcessor is nil")
    return
  end
  partProcessor:OnFetchingSingleItemPrice(itemUIData)
end

-- Original source @GunsmithModeProcessor.lua, lines 494-501.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:HasMission]
GunsmithModeProcessor.HasMission = function(self, groupID)
  local partProcessor = self:_GetPartProcessor(groupID)
  local bIsValid = isvalid(partProcessor)
  if not bIsValid then
    return false
  end
  return partProcessor:HasMission()
end

-- Original source @GunsmithModeProcessor.lua, lines 503-510.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:GetIsHiddenNode]
GunsmithModeProcessor.GetIsHiddenNode = function(self, validPartItemList, weaponID, groupID)
  local partProcessor = self:_GetPartProcessor(groupID)
  local bIsValid = isvalid(partProcessor)
  if not bIsValid then
    return false
  end
  return partProcessor:GetIsHiddenNode(validPartItemList, weaponID)
end

-- Original source @GunsmithModeProcessor.lua, lines 513-520.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:GetValidListExceptModeLocks]
GunsmithModeProcessor.GetValidListExceptModeLocks = function(self, validPartItemList, weaponID, groupID)
  local partProcessor = self:_GetPartProcessor(groupID)
  local bIsValid = isvalid(partProcessor)
  if not bIsValid then
    return nil
  end
  return partProcessor:GetValidListExceptModeLocks(validPartItemList, weaponID)
end

-- Original source @GunsmithModeProcessor.lua, lines 524-531.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:ComputePartMainItemUIShowLockedDesc]
GunsmithModeProcessor.ComputePartMainItemUIShowLockedDesc = function(self, itemUIData, groupID)
  local partProcessor = self:_GetPartProcessor(groupID)
  local bIsValid = isvalid(partProcessor)
  if not bIsValid then
    return false
  end
  return partProcessor:ComputePartMainItemUIShowLockedDesc(itemUIData)
end

-- Original source @GunsmithModeProcessor.lua, lines 537-544.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:ComputePartMainItemUIShowPrice]
GunsmithModeProcessor.ComputePartMainItemUIShowPrice = function(self, itemUIData, groupID)
  local partProcessor = self:_GetPartProcessor(groupID)
  local bIsValid = isvalid(partProcessor)
  if not bIsValid then
    return false
  end
  return partProcessor:ComputePartMainItemUIShowPrice(itemUIData)
end

-- Original source @GunsmithModeProcessor.lua, lines 548-554.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:ComputePartFocusCache]
GunsmithModeProcessor.ComputePartFocusCache = function(self, itemUIData, groupID)
  local partProcessor = self:_GetPartProcessor(groupID)
  if not isvalid(partProcessor) then
    return nil
  end
  return partProcessor:ComputePartFocusCache(itemUIData)
end

-- Original source @GunsmithModeProcessor.lua, lines 558-561.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:_GetPurchaseProcessor]
GunsmithModeProcessor.GetPurchaseProcessor = function(self, inGroupID)
  local modeType = self:_GetModeType(inGroupID)
  return self._purchaseProcessors[modeType]
end

-- Original source @GunsmithModeProcessor.lua, lines 563-571.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:ProcessSinglePartBuy]
GunsmithModeProcessor.ProcessSinglePartBuy = function(self, itemUIData, socketGUID)
  local purchaseProcessor = self:_GetPurchaseProcessor()
  local bIsValid = isvalid(purchaseProcessor)
  if not bIsValid then
    logerror("GunsmithModeProcessor:ProcessSinglePartBuy purchaseProcessor is nil")
    return
  end
  purchaseProcessor:ProcessSinglePartBuy(itemUIData, socketGUID)
end

-- Original source @GunsmithModeProcessor.lua, lines 573-581.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:ProcessPartBuy]
GunsmithModeProcessor.ProcessPartBuy = function(self, dataList, socketGUIDMap, fCallback)
  local purchaseProcessor = self:_GetPurchaseProcessor()
  local bIsValid = isvalid(purchaseProcessor)
  if not bIsValid then
    logerror("GunsmithModeProcessor:ProcessPartBuy purchaseProcessor is nil")
    return
  end
  purchaseProcessor:ProcessPartBuy(dataList, socketGUIDMap, fCallback)
end

-- Original source @GunsmithModeProcessor.lua, lines 585-588.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:_GetSolutionProcessor]
GunsmithModeProcessor.GetSolutionProcessor = function(self, inGroupID)
  local modeType = self:_GetModeType(inGroupID)
  return self._solutionProcessors[modeType]
end

-- Original source @GunsmithModeProcessor.lua, lines 590-597.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:GetShareSourceType]
GunsmithModeProcessor.GetShareSourceType = function(self, groupID)
  local processor = self:_GetSolutionProcessor(groupID)
  local bIsValid = isvalid(processor)
  if not bIsValid then
    return nil
  end
  return processor:GetShareSourceType(groupID)
end

-- Original source @GunsmithModeProcessor.lua, lines 599-606.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:GetModelString]
GunsmithModeProcessor.GetModelString = function(self, groupID)
  local processor = self:_GetSolutionProcessor(groupID)
  local bIsValid = isvalid(processor)
  if not bIsValid then
    return nil
  end
  return processor:GetModelString(groupID)
end

-- Original source @GunsmithModeProcessor.lua, lines 608-615.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:GetSuggestionPresetArray]
GunsmithModeProcessor.GetSuggestionPresetArray = function(self, weaponID, groupID)
  local processor = self:_GetSolutionProcessor(groupID)
  local bIsValid = isvalid(processor)
  if not bIsValid then
    return nil
  end
  return processor:GetSuggestionPresetArray(weaponID)
end

-- Original source @GunsmithModeProcessor.lua, lines 617-625.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:ProcessContext4OverrideSolution]
GunsmithModeProcessor.ProcessContext4OverrideSolution = function(self, weaponDescription, bOverrideSkinInfo, bOverridePendantInfo)
  local solutionProcessor = self:_GetSolutionProcessor()
  local bIsValid = isvalid(solutionProcessor)
  if not bIsValid then
    logerror("GunsmithModeProcessor:ProcessContext4OverrideSolution solutionProcessor is nil")
    return
  end
  solutionProcessor:ProcessContext4OverrideSolution(weaponDescription, bOverrideSkinInfo, bOverridePendantInfo)
end

-- Original source @GunsmithModeProcessor.lua, lines 627-635.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:ProcessSolutionSync]
GunsmithModeProcessor.ProcessSolutionSync = function(self, res)
  local solutionProcessor = self:_GetSolutionProcessor()
  local bIsValid = isvalid(solutionProcessor)
  if not bIsValid then
    logerror("GunsmithModeProcessor:ProcessSolutionSync solutionProcessor is nil")
    return
  end
  solutionProcessor:ProcessSolutionSync(res)
end

-- Original source @GunsmithModeProcessor.lua, lines 637-645.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:ProcessForeachIDsContainedFromDescriptionPartNode]
GunsmithModeProcessor.ProcessForeachIDsContainedFromDescriptionPartNode = function(self, weaponDescription, weaponDescription4Server, fOnSuccessCallback, fOnFailedCallback, groupID, skinID, cache, bContainedPendant, bContainsFromInventory)
  local solutionProcessor = self:_GetSolutionProcessor(groupID)
  local bIsValid = isvalid(solutionProcessor)
  if not bIsValid then
    logerror("GunsmithModeProcessor:ProcessForeachIDsContainedFromDescriptionPartNode solutionProcessor is nil")
    return
  end
  solutionProcessor:ProcessForeachIDsContainedFromDescriptionPartNode(weaponDescription, weaponDescription4Server, fOnSuccessCallback, fOnFailedCallback, groupID, skinID, cache, bContainedPendant, bContainsFromInventory)
end

-- Original source @GunsmithModeProcessor.lua, lines 647-654.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:ContainsFromInventory]
GunsmithModeProcessor.ContainsFromInventory = function(self, itemID, groupID, index, weaponItemID, skinID)
  local solutionProcessor = self:_GetSolutionProcessor(groupID)
  local bIsValid = isvalid(solutionProcessor)
  if not bIsValid then
    return false, nil
  end
  return solutionProcessor:ContainsFromInventory(itemID, groupID, index, weaponItemID, skinID)
end

-- Original source @GunsmithModeProcessor.lua, lines 656-664.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:GetGunsmithUIParam4ImportSolution]
GunsmithModeProcessor.GetGunsmithUIParam4ImportSolution = function(self, propinfoFromImport, bIsSameWeapon, weaponGUID, groupID)
  local solutionProcessor = self:_GetSolutionProcessor(groupID)
  local bIsValid = isvalid(solutionProcessor)
  if not bIsValid then
    logerror("GunsmithModeProcessor:GetGunsmithUIParam4ImportSolution solutionProcessor is nil")
    return false
  end
  return solutionProcessor:GetGunsmithUIParam4ImportSolution(propinfoFromImport, bIsSameWeapon, weaponGUID, groupID)
end

-- Original source @GunsmithModeProcessor.lua, lines 667-674.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:ResolveSolutionStorageGroupID]
GunsmithModeProcessor.ResolveSolutionStorageGroupID = function(self, slotGroupID)
  local solutionProcessor = self:_GetSolutionProcessor(slotGroupID)
  local bIsValid = isvalid(solutionProcessor)
  if not bIsValid then
    return slotGroupID
  end
  return solutionProcessor:ResolveSolutionStorageGroupID(slotGroupID)
end

-- Original source @GunsmithModeProcessor.lua, lines 677-684.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:HasExtraRangeUnsyncReason]
GunsmithModeProcessor.HasExtraRangeUnsyncReason = function(self, groupID)
  local solutionProcessor = self:_GetSolutionProcessor(groupID)
  local bIsValid = isvalid(solutionProcessor)
  if not bIsValid then
    return false
  end
  return solutionProcessor:HasExtraRangeUnsyncReason()
end

-- Original source @GunsmithModeProcessor.lua, lines 687-694.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:TryProcessSimulateSyncContext4Part]
GunsmithModeProcessor.TryProcessSimulateSyncContext4Part = function(self, groupID)
  local solutionProcessor = self:_GetSolutionProcessor(groupID)
  local bIsValid = isvalid(solutionProcessor)
  if not bIsValid then
    return
  end
  solutionProcessor:TryProcessSimulateSyncContext4Part()
end

-- Original source @GunsmithModeProcessor.lua, lines 697-704.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:OnMainUIClosedSyncSolution]
GunsmithModeProcessor.OnMainUIClosedSyncSolution = function(self, groupID)
  local solutionProcessor = self:_GetSolutionProcessor(groupID)
  local bIsValid = isvalid(solutionProcessor)
  if not bIsValid then
    return
  end
  solutionProcessor:OnMainUIClosedSyncSolution(groupID)
end

-- Original source @GunsmithModeProcessor.lua, lines 706-714.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:ProcessSavePropinfoFromRange]
GunsmithModeProcessor.ProcessSavePropinfoFromRange = function(self, propInfoEnterRange, handheldPropInfo, groupID)
  local solutionProcessor = self:_GetSolutionProcessor()
  local bIsValid = isvalid(solutionProcessor)
  if not bIsValid then
    logerror("GunsmithModeProcessor:ProcessSavePropinfoFromRange solutionProcessor is nil")
    return
  end
  solutionProcessor:ProcessSavePropinfoFromRange(propInfoEnterRange, handheldPropInfo, groupID)
end

-- Original source @GunsmithModeProcessor.lua, lines 720-723.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:_GetAppearanceProcessor]
GunsmithModeProcessor.GetAppearanceProcessor = function(self, inGroupID)
  local modeType = self:_GetModeType(inGroupID)
  return self._appearanceProcessors[modeType]
end

-- Original source @GunsmithModeProcessor.lua, lines 726-732.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:ComputeApplyAllForBulkEquip]
GunsmithModeProcessor.ComputeApplyAllForBulkEquip = function(self, groupID)
  local processor = self:_GetAppearanceProcessor(groupID)
  if not isvalid(processor) then
    return true
  end
  return processor:ComputeApplyAllForBulkEquip()
end

-- Original source @GunsmithModeProcessor.lua, lines 734-740.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:ComputeAppearanceSimulateFromContext]
GunsmithModeProcessor.ComputeAppearanceSimulateFromContext = function(self, groupID)
  local processor = self:_GetAppearanceProcessor(groupID)
  if not isvalid(processor) then
    return false
  end
  return processor:ComputeSimulateFromContext()
end

-- Original source @GunsmithModeProcessor.lua, lines 743-749.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:IsSkinSingleEquipButtonVisible]
GunsmithModeProcessor.IsSkinSingleEquipButtonVisible = function(self, groupID, bLocked, bIsSimulate, bIsMissionSkin)
  local processor = self:_GetAppearanceProcessor(groupID)
  if not isvalid(processor) then
    return false
  end
  return processor:IsSkinSingleEquipButtonVisible(bLocked, bIsSimulate, bIsMissionSkin)
end

-- Original source @GunsmithModeProcessor.lua, lines 751-757.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:GetSkinRandomRowEquipAllText]
GunsmithModeProcessor.GetSkinRandomRowEquipAllText = function(self, groupID, bIsRandomPoolEnabled)
  local processor = self:_GetAppearanceProcessor(groupID)
  if not isvalid(processor) then
    return ""
  end
  return processor:GetSkinRandomRowEquipAllText(bIsRandomPoolEnabled)
end

-- Original source @GunsmithModeProcessor.lua, lines 759-765.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:GetSkinEquipAllUnlockedText]
GunsmithModeProcessor.GetSkinEquipAllUnlockedText = function(self, groupID, bEquippedAllDisabled)
  local processor = self:_GetAppearanceProcessor(groupID)
  if not isvalid(processor) then
    return ""
  end
  return processor:GetSkinEquipAllUnlockedText(bEquippedAllDisabled)
end

-- Original source @GunsmithModeProcessor.lua, lines 767-773.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:ApplySkinSync]
GunsmithModeProcessor.ApplySkinSync = function(self, groupID, skinID, skinGUID, bApplyAll, fCancelCallback)
  local processor = self:_GetAppearanceProcessor(groupID)
  if not isvalid(processor) then
    return
  end
  processor:ApplySkinSync(skinID, skinGUID, bApplyAll, fCancelCallback)
end

-- Original source @GunsmithModeProcessor.lua, lines 775-781.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:ShouldCancelRandomPoolAfterSkinApply]
GunsmithModeProcessor.ShouldCancelRandomPoolAfterSkinApply = function(self, groupID, bApplyAll)
  local processor = self:_GetAppearanceProcessor(groupID)
  if not isvalid(processor) then
    return false
  end
  return processor:ShouldCancelRandomPoolAfterSkinApply(bApplyAll)
end

-- Original source @GunsmithModeProcessor.lua, lines 783-789.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:ComputeSkinNonRandomPoolPrereq]
GunsmithModeProcessor.ComputeSkinNonRandomPoolPrereq = function(self, groupID, weaponID)
  local processor = self:_GetAppearanceProcessor(groupID)
  if not isvalid(processor) then
    return true
  end
  return processor:ComputeSkinNonRandomPoolPrereq(weaponID)
end

-- Original source @GunsmithModeProcessor.lua, lines 791-797.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:ComputeSkinEquippedState]
GunsmithModeProcessor.ComputeSkinEquippedState = function(self, groupID, focusItemUIData, bPrereq)
  local processor = self:_GetAppearanceProcessor(groupID)
  if not isvalid(processor) then
    return false, false
  end
  return processor:ComputeSkinEquippedState(focusItemUIData, bPrereq)
end

-- Original source @GunsmithModeProcessor.lua, lines 799-805.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:GetSkinGamepadEquipAllAction]
GunsmithModeProcessor.GetSkinGamepadEquipAllAction = function(self, groupID, bShowSingleEquipButton)
  local processor = self:_GetAppearanceProcessor(groupID)
  if not isvalid(processor) then
    return "Gunsmith_EquipAll_Gamepad"
  end
  return processor:GetSkinGamepadEquipAllAction(bShowSingleEquipButton)
end

-- Original source @GunsmithModeProcessor.lua, lines 807-813.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:IsSkinRandomPoolButtonAllowed]
GunsmithModeProcessor.IsSkinRandomPoolButtonAllowed = function(self, groupID)
  local processor = self:_GetAppearanceProcessor(groupID)
  if not isvalid(processor) then
    return false
  end
  return processor:IsSkinRandomPoolButtonAllowed()
end

-- Original source @GunsmithModeProcessor.lua, lines 815-821.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:IsSkinSOLGlobalBadgeOnRandomRowAllowed]
GunsmithModeProcessor.IsSkinSOLGlobalBadgeOnRandomRowAllowed = function(self, groupID, bIsRandomEnabled)
  local processor = self:_GetAppearanceProcessor(groupID)
  if not isvalid(processor) then
    return false
  end
  return processor:IsSkinSOLGlobalBadgeOnRandomRowAllowed(bIsRandomEnabled)
end

-- Original source @GunsmithModeProcessor.lua, lines 823-829.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:FillSkinSearchParamSolGlobals]
GunsmithModeProcessor.FillSkinSearchParamSolGlobals = function(self, groupID, param, weaponID)
  local processor = self:_GetAppearanceProcessor(groupID)
  if not isvalid(processor) then
    return
  end
  processor:FillSkinSearchParamSolGlobals(param, weaponID)
end

-- Original source @GunsmithModeProcessor.lua, lines 831-837.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:ShouldBuildSkinRandomRow]
GunsmithModeProcessor.ShouldBuildSkinRandomRow = function(self, groupID)
  local processor = self:_GetAppearanceProcessor(groupID)
  if not isvalid(processor) then
    return false
  end
  return processor:ShouldBuildSkinRandomRow()
end

-- Original source @GunsmithModeProcessor.lua, lines 839-845.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:ApplyBaseWeaponSkinRandomPoolFlag]
GunsmithModeProcessor.ApplyBaseWeaponSkinRandomPoolFlag = function(self, groupID, itemUIData, weaponID)
  local processor = self:_GetAppearanceProcessor(groupID)
  if not isvalid(processor) then
    return
  end
  processor:ApplyBaseWeaponSkinRandomPoolFlag(itemUIData, weaponID)
end

-- Original source @GunsmithModeProcessor.lua, lines 847-853.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:ApplySkinItemRandomPoolFlags]
GunsmithModeProcessor.ApplySkinItemRandomPoolFlags = function(self, groupID, itemUIData, weaponID, skinID, skinGUID)
  local processor = self:_GetAppearanceProcessor(groupID)
  if not isvalid(processor) then
    return
  end
  processor:ApplySkinItemRandomPoolFlags(itemUIData, weaponID, skinID, skinGUID)
end

-- Original source @GunsmithModeProcessor.lua, lines 856-862.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:IsPendantSingleEquipButtonVisible]
GunsmithModeProcessor.IsPendantSingleEquipButtonVisible = function(self, groupID, bLocked, bIsSimulate)
  local processor = self:_GetAppearanceProcessor(groupID)
  if not isvalid(processor) then
    return false
  end
  return processor:IsPendantSingleEquipButtonVisible(bLocked, bIsSimulate)
end

-- Original source @GunsmithModeProcessor.lua, lines 864-870.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:GetPendantBulkEquipUnlockedTexts]
GunsmithModeProcessor.GetPendantBulkEquipUnlockedTexts = function(self, groupID)
  local processor = self:_GetAppearanceProcessor(groupID)
  if not isvalid(processor) then
    return "", ""
  end
  return processor:GetPendantBulkEquipUnlockedTexts()
end

-- Original source @GunsmithModeProcessor.lua, lines 872-878.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:ApplyPendantSync]
GunsmithModeProcessor.ApplyPendantSync = function(self, groupID, pendantID, pendantGUID, bApplyAll)
  local processor = self:_GetAppearanceProcessor(groupID)
  if not isvalid(processor) then
    return
  end
  processor:ApplyPendantSync(pendantID, pendantGUID, bApplyAll)
end

-- Original source @GunsmithModeProcessor.lua, lines 880-886.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:IsPendantAllEquipped]
GunsmithModeProcessor.IsPendantAllEquipped = function(self, groupID, focusItemUIData)
  local processor = self:_GetAppearanceProcessor(groupID)
  if not isvalid(processor) then
    return false
  end
  return processor:IsPendantAllEquipped(focusItemUIData)
end

-- Original source @GunsmithModeProcessor.lua, lines 888-894.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:ComputePendantEquippedState]
GunsmithModeProcessor.ComputePendantEquippedState = function(self, groupID, focusItemUIData)
  local processor = self:_GetAppearanceProcessor(groupID)
  if not isvalid(processor) then
    return false, false
  end
  return processor:ComputePendantEquippedState(focusItemUIData)
end

-- Original source @GunsmithModeProcessor.lua, lines 896-902.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:GetPendantGamepadSingleEquipAction]
GunsmithModeProcessor.GetPendantGamepadSingleEquipAction = function(self, groupID)
  local processor = self:_GetAppearanceProcessor(groupID)
  if not isvalid(processor) then
    return "Common_ButtonLeft_Gamepad"
  end
  return processor:GetPendantGamepadSingleEquipAction()
end

-- Original source @GunsmithModeProcessor.lua, lines 904-910.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:FillPendantSearchParamSolGlobals]
GunsmithModeProcessor.FillPendantSearchParamSolGlobals = function(self, groupID, param, weaponID)
  local processor = self:_GetAppearanceProcessor(groupID)
  if not isvalid(processor) then
    return
  end
  processor:FillPendantSearchParamSolGlobals(param, weaponID)
end

-- Original source @GunsmithModeProcessor.lua, lines 914-920.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:ComputeSkinAppearance]
GunsmithModeProcessor.ComputeSkinAppearance = function(self, groupID, focusItemUIData, missionSkinID, bCanRetrieve, weaponID)
  local processor = self:_GetAppearanceProcessor(groupID)
  if not isvalid(processor) then
    return
  end
  processor:ComputeSkinAppearance(focusItemUIData, missionSkinID, bCanRetrieve, weaponID, groupID)
end

-- Original source @GunsmithModeProcessor.lua, lines 922-928.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithModeProcessor][string:ComputePendantAppearance]
GunsmithModeProcessor.ComputePendantAppearance = function(self, groupID, focusItemUIData)
  local processor = self:_GetAppearanceProcessor(groupID)
  if not isvalid(processor) then
    return
  end
  processor:ComputePendantAppearance(focusItemUIData, groupID)
end

return GunsmithModeProcessor
