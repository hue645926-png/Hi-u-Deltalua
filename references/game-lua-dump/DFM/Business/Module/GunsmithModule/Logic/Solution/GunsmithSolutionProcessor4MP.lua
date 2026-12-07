-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP
-- Debug sources: @GunsmithSolutionProcessor4MP.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithSolutionProcessor4MP = {}

-- Original source @GunsmithSolutionProcessor4MP.lua, lines 20-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:Ctor]
GunsmithSolutionProcessor4MP.Ctor = function(self)
end

-- Original source @GunsmithSolutionProcessor4MP.lua, lines 24-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:HasExtraRangeUnsyncReason]
GunsmithSolutionProcessor4MP.HasExtraRangeUnsyncReason = function(self)
  local bIsSameWeapon = GunsmithUIContextLogic.GetIsSameWeaponWithEnterRange()
  return not bIsSameWeapon
end

-- Original source @GunsmithSolutionProcessor4MP.lua, lines 30-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:TryProcessSimulateSyncContext4Part]
GunsmithSolutionProcessor4MP.TryProcessSimulateSyncContext4Part = function(self)
  local bSimulate = GunsmithUIContextLogic.GetIsSimulateState()
  if not bSimulate then
    return
  end
  local bIsRange = GunsmithUIContextLogic.GetGroupIDIsRange()
  if bIsRange then
    return
  end
  GunsmithUIContextLogic.ProcessSimulateSyncContext4PartFromFrontend()
end

-- Original source @GunsmithSolutionProcessor4MP.lua, lines 43-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:OnMainUIClosedSyncSolution]
GunsmithSolutionProcessor4MP.OnMainUIClosedSyncSolution = function(self, groupID)
  local bIsRange = GunsmithUIContextLogic.GetGroupIDIsRange(groupID)
  if bIsRange then
    GunsmithSolutionProcessor.OnMainUIClosedSyncSolution(self, groupID)
    return
  end
  GunsmithUIContextLogic.ResetSycnSolutionInfo()
end

-- Original source @GunsmithSolutionProcessor4MP.lua, lines 54-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:_GetShareSourceType]
GunsmithSolutionProcessor4MP.GetShareSourceType = function(self, bIsRange)
  if bIsRange then
    return EGunsmtihSolutionShareSourceType.GunsmithMPRangeInspector
  end
  return EGunsmtihSolutionShareSourceType.GunsmithSOLInspector
end

-- Original source @GunsmithSolutionProcessor4MP.lua, lines 63-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:GetModelString]
GunsmithSolutionProcessor4MP.GetModelString = function(self, groupID)
  return Module.Gunsmith.Config.Loc.GunsmithSolutionSaveConfirmUIMPTitle
end

-- Original source @GunsmithSolutionProcessor4MP.lua, lines 72-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:_PickSuggestionPresetArrayFromConfig]
GunsmithSolutionProcessor4MP.PickSuggestionPresetArrayFromConfig = function(self, suggestionPresetConfig)
  return suggestionPresetConfig.MPSuggestionPresetInfos
end

-- Original source @GunsmithSolutionProcessor4MP.lua, lines 78-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:OnPostProcessContext4OverrideSolution]
GunsmithSolutionProcessor4MP.OnPostProcessContext4OverrideSolution = function(self)
  local bIsRange = GunsmithUIContextLogic.GetGroupIDIsRange()
  if not bIsRange then
    GunsmithUIContextLogic.ProcessSimulateSyncContext4PartFromFrontend()
  end
end

-- Original source @GunsmithSolutionProcessor4MP.lua, lines 88-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:OnProcessSolutionSync]
GunsmithSolutionProcessor4MP.OnProcessSolutionSync = function(self)
  self:ProcessChangeArmedForce()
end

-- Original source @GunsmithSolutionProcessor4MP.lua, lines 92-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:ProcessChangeArmedForce]
GunsmithSolutionProcessor4MP.ProcessChangeArmedForce = function(self)
  self:ProcessChangeWeapon()
end

-- Original source @GunsmithSolutionProcessor4MP.lua, lines 96-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:ProcessChangeWeapon]
GunsmithSolutionProcessor4MP.ProcessChangeWeapon = function(self)
  local expertBagId = self:_InternalGetMPExpertBagID()
  if expertBagId == 0 then
    logerror("GunsmithSolutionProcessor4MP:ProcessChangeMPWeapon: expertBagId is 0")
    return
  end
  local slotType = self:_InternalGetMPSlotType()
  local itembase = self:_InternalGetMPWeaponItembase()

  local function fOnUpdatePresetCallback(res)
    if res.result == 0 then
      self:ProcessChangeMPHero()
      Module.Gunsmith.Config.Events.evtParseCodeEquipItemChanged:Invoke()
    else
      logerror("GunsmithSolutionProcessor4MP:ProcessChangeMPWeapon: res.result ~= 0")
    end
  end

  Server.ArmedForceServer:DoSaveMPPresetItemByBagIdAndSlotTypeReq(expertBagId, slotType, itembase, fOnUpdatePresetCallback)
end

-- Original source @GunsmithSolutionProcessor4MP.lua, lines 116-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:_InternalGetMPExpertBagID]
GunsmithSolutionProcessor4MP.InternalGetMPExpertBagID = function(self)
  local weaponItemID = GunsmithUIContextLogic.GetItemID()
  local slotType = self:_InternalGetMPSlotType()
  local heroId = Module.ArmedForce:TryGetHeroId4GunMP(weaponItemID, slotType)
  if heroId then
    local armId = HeroHelperTool.GetHeroCategoryId(heroId)
    local expertId = SkillHelperTool.GetExpertID(heroId)
    local pageIdx = Server.ArmedForceServer:GetMPDefaultPageIdx(armId, expertId)
    local expertBagId = Server.ArmedForceServer:GenMPBagId(armId, pageIdx, expertId)
    return expertBagId or 0
  else
    return 0
  end
end

-- Original source @GunsmithSolutionProcessor4MP.lua, lines 133-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:_InternalGetMPSlotType]
GunsmithSolutionProcessor4MP.InternalGetMPSlotType = function(self)
  local weaponItemID = GunsmithUIContextLogic.GetItemID()
  local bIsPistolWeapon = WeaponAssemblyTool.IsPistolWeapon(weaponItemID)
  if bIsPistolWeapon then
    return ESlotType.MP_SecondaryWeapon
  end
  return ESlotType.MP_MainWeapon
end

-- Original source @GunsmithSolutionProcessor4MP.lua, lines 142-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:_InternalGetMPWeaponItembase]
GunsmithSolutionProcessor4MP.InternalGetMPWeaponItembase = function(self)
  local weaponGUID = GunsmithUIContextLogic.GetGUID()
  local groupID = GunsmithUIContextLogic.GetGroupID()
  local itembase = GunsmithUIContextLogic.GetItem(nil, weaponGUID, groupID)
  return itembase
end

-- Original source @GunsmithSolutionProcessor4MP.lua, lines 149-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:ProcessChangeMPHero]
GunsmithSolutionProcessor4MP.ProcessChangeMPHero = function(self)
  local weaponItemID = GunsmithUIContextLogic.GetItemID()
  local slotType = self:_InternalGetMPSlotType()
  local heroId = Module.ArmedForce:TryGetHeroId4GunMP(weaponItemID, slotType)
  if heroId then
    Module.ArmedForce:TryUseHeroIdAfterGunAssemblyMP(heroId)
  else
    logerror("GunsmithSolutionProcessor4MP:ProcessChangeMPHero: heroId is nil")
  end
end

-- Original source @GunsmithSolutionProcessor4MP.lua, lines 162-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:_InternalForeachIDsContainedFromDescriptionPartNode_FindIDsFromInventory]
GunsmithSolutionProcessor4MP.InternalForeachIDsContainedFromDescriptionPartNode_FindIDsFromInventory = function(self, param)
  local socketGUID2IDs = param:GetSocketGUID2IDs()
  local bIsEmpty = table.isempty(socketGUID2IDs)
  if bIsEmpty then
    return
  end
  local bContainsFromInventory = param:GetBContainsFromInventory()
  if not bContainsFromInventory then
    for socketGUID, itemID in pairs(socketGUID2IDs) do
      param:InvokeFailedCallback(socketGUID, itemID, 0)
    end
    return
  end
  for socketGUID, itemID in pairs(socketGUID2IDs) do
    self:_InternalForeachIDsContainedFromDescriptionPartNode_FindIDFromInventory(param, socketGUID, itemID)
  end
end

-- Original source @GunsmithSolutionProcessor4MP.lua, lines 181-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:_InternalForeachIDsContainedFromDescriptionPartNode_FindIDFromInventory]
GunsmithSolutionProcessor4MP.InternalForeachIDsContainedFromDescriptionPartNode_FindIDFromInventory = function(self, param, socketGUID, itemID)
  local groupID = param:GetGroupID()
  local weaponItemID = param:GetWeaponItemID()
  local skinID = param:GetSkinID()
  local bContained, itemBase = self:ContainsFromInventory(itemID, groupID, nil, weaponItemID, skinID)
  local itemGUID = itemBase == nil and 0 or itemBase.gid
  if bContained then
    param:InvokeSuccessCallback(socketGUID, itemID, itemGUID, true)
    return
  end
  param:InvokeFailedCallback(socketGUID, itemID, 0)
end

-- Original source @GunsmithSolutionProcessor4MP.lua, lines 196-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:InternalInvokeReceiverPart]
GunsmithSolutionProcessor4MP.InternalInvokeReceiverPart = function(self, param, socketGUID, itemID)
  return false
end

-- Original source @GunsmithSolutionProcessor4MP.lua, lines 200-207.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:ContainsFromInventory]
GunsmithSolutionProcessor4MP.ContainsFromInventory = function(self, itemID, groupID, index, weaponItemID, skinID)
  local bIsUnlockMPWeapon2Part = WeaponAssemblyTool.IsUnlockMPWeapon2PartIncludeSkin(weaponItemID, itemID, skinID)
  if not bIsUnlockMPWeapon2Part then
    return false, nil
  end
  return GunsmithSolutionProcessor.ContainsFromInventory(self, itemID, groupID, index, weaponItemID, skinID)
end

-- Original source @GunsmithSolutionProcessor4MP.lua, lines 214-232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:InternalGetGunsmithUIParam]
GunsmithSolutionProcessor4MP.InternalGetGunsmithUIParam = function(self, propinfoFromImport, bIsSameWeapon, weaponGUID, groupID)
  local weaponID = WeaponAssemblyTool.GetWeaponIDByPropInfo(propinfoFromImport)
  local bIsLock = WeaponAssemblyTool.IsLockedWeaponWithMP(weaponID)
  if bIsLock then
    logerror("GunsmithSolutionProcessor4MP:InternalGetGunsmithUIParam -- weaponID: ", weaponID, ", not in Inventory!!!")
    Module.CommonTips:ShowSimpleTip(Module.Gunsmith.Config.Loc.GunsmithSolutionShareUILockForMP)
    return false
  end
  weaponGUID = WeaponAssemblyTool.GetMPWeaponGUIDByWeaponID(weaponID)
  local itembase = GunsmithUIContextLogic.GetItemByGid(weaponGUID, groupID)
  local bIsNotValid = isinvalid(itembase)
  if bIsNotValid then
    logerror("GunsmithSolutionProcessor4MP:InternalGetGunsmithUIParam -- weaponGUID: ", weaponGUID, ", not in Inventory!!!")
    Module.CommonTips:ShowSimpleTip(Module.Gunsmith.Config.Loc.GunsmithSolutionShareUILockForMP)
    return false
  end
  return self:SetUIParamByItembase(propinfoFromImport, itembase, weaponGUID, groupID)
end

-- Original source @GunsmithSolutionProcessor4MP.lua, lines 236-265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:GetValidWeaponPropInfo]
GunsmithSolutionProcessor4MP.GetValidWeaponPropInfo = function(self, propInfoEnterRange, handheldPropInfo, groupID)
  local propInfo = handheldPropInfo
  local bIsNotValid = not WeaponAssemblyTool.IsValidWeaponPropInfo(propInfo) or self:_InternalIsLockedWithMP(propInfo)
  if bIsNotValid then
    propInfo = propInfoEnterRange
  end
  bIsNotValid = not WeaponAssemblyTool.IsValidWeaponPropInfo(propInfo)
  if bIsNotValid then
    logerror("GunsmithSolutionProcessor4MP:GetValidWeaponPropInfo -- propInfo: ", propInfo, " is not valid")
    return propInfo
  end
  local weaponGUID = propInfo.gid
  local itembase = GunsmithUIContextLogic.GetItem(nil, weaponGUID, groupID)
  bIsNotValid = isinvalid(itembase)
  if bIsNotValid then
    weaponGUID = self:_InternalGetMPWeaponGUIDByPropInfo(propInfo)
  end
  itembase = GunsmithUIContextLogic.GetItem(nil, weaponGUID, groupID)
  bIsNotValid = isinvalid(itembase)
  if bIsNotValid then
    logerror("GunsmithSolutionProcessor4MP:GetValidWeaponPropInfo -- weaponGUID: ", weaponGUID, ", not in Inventory!!!")
    return nil
  end
  propInfo = WeaponAssemblyTool.RemovePropInfoGID(propInfo)
  WeaponAssemblyTool.SetPropInfoWeaponGID(propInfo, weaponGUID)
  local serverPropInfo = itembase:GetRawPropInfo()
  WeaponAssemblyTool.OverrideAppearanceInfoByPropInfo(propInfo, serverPropInfo)
  return propInfo
end

-- Original source @GunsmithSolutionProcessor4MP.lua, lines 267-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:_InternalIsLockedWithMP]
GunsmithSolutionProcessor4MP.InternalIsLockedWithMP = function(self, propInfo)
  local bIsValid = isvalid(propInfo)
  if not bIsValid then
    return true
  end
  local weaponID = propInfo.id
  return WeaponAssemblyTool.IsLockedWeaponWithMP(weaponID)
end

-- Original source @GunsmithSolutionProcessor4MP.lua, lines 276-284.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:_InternalGetMPWeaponGUIDByPropInfo]
GunsmithSolutionProcessor4MP.InternalGetMPWeaponGUIDByPropInfo = function(self, propInfo)
  local weaponGUID = 0
  local bIsValid = isvalid(propInfo)
  if not bIsValid then
    return weaponGUID
  end
  local weaponID = propInfo.id
  return WeaponAssemblyTool.GetMPWeaponGUIDByWeaponID(weaponID)
end

return GunsmithSolutionProcessor4MP
