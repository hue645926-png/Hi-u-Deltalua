-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker
-- Debug sources: @GunsmithUIContextLogic_Processor.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithUIContextLogic_Linker = {}

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 12-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ProcessContext]
GunsmithUIContextLogic_Linker.ProcessContext = function()
  local processor = GunsmithUIContextLogic._GetActiveUIContextProcessor()
  processor:OverrideContext()
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 17-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:OverrrideFrontend]
GunsmithUIContextLogic_Linker.OverrrideFrontend = function()
  local processor = GunsmithUIContextLogic._GetActiveUIContextProcessor()
  processor:OverrrideFrontend()
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 22-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ProcessOverrrideFrontend]
GunsmithUIContextLogic_Linker.ProcessOverrrideFrontend = function()
  GunsmithUIContextLogic.SetUIStateDefault()
  GunsmithUIContextLogic.OverrrideFrontend()
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 27-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ProcessContextFromDefaultProcessor]
GunsmithUIContextLogic_Linker.ProcessContextFromDefaultProcessor = function()
  GunsmithUIContextLogic.SetUIStateDefault()
  GunsmithUIContextLogic.ProcessContext()
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 32-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SyncPart2ServerFromFrontendWithoutLockParts]
GunsmithUIContextLogic_Linker.SyncPart2ServerFromFrontendWithoutLockParts = function()
  local bIsRange = GunsmithUIContextLogic.GetGroupIDIsRange()
  if bIsRange then
    GunsmithUIContextLogic.ProcessRangeSyncContext4PartFromFrontend()
  else
    GunsmithUIContextLogic.ProcessSyncContext4PartFromFrontend()
  end
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 41-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ProcessSyncContext4PartFromFrontend]
GunsmithUIContextLogic_Linker.ProcessSyncContext4PartFromFrontend = function()
  local processor = GunsmithUIContextLogic._GetContextProcessor(EGunsmithUIState.Default)
  processor:SyncPart2ServerFromFrontend()
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 46-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ProcessRangeSyncContext4PartFromFrontend]
GunsmithUIContextLogic_Linker.ProcessRangeSyncContext4PartFromFrontend = function()
  local processor = GunsmithUIContextLogic._GetContextProcessor(EGunsmithUIState.Range)
  processor:SyncPart2ServerFromFrontend()
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 51-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ProcessSimulateSyncContext4PartFromFrontend]
GunsmithUIContextLogic_Linker.ProcessSimulateSyncContext4PartFromFrontend = function()
  local bSimulate = GunsmithUIContextLogic.GetIsSimulateState()
  if not bSimulate then
    logerror("GunsmithUIContextLogic.ProcessSimulateSyncContext4PartFromFrontend: not simulate state")
    return
  end
  local processor = GunsmithUIContextLogic._GetActiveUIContextProcessor()
  processor:SyncPart2ServerFromFrontend()
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 62-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SyncPart2ServerFromFrontend]
GunsmithUIContextLogic_Linker.SyncPart2ServerFromFrontend = function()
  local bIsRange = GunsmithUIContextLogic.GetGroupIDIsRange()
  if bIsRange then
    GunsmithUIContextLogic.ProcessRangeSyncContext4PartFromFrontend()
    return
  end
  local processor = GunsmithUIContextLogic._GetActiveUIContextProcessor()
  processor:SyncPart2ServerFromFrontend()
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 72-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:RangeSetSkinID]
GunsmithUIContextLogic_Linker.RangeSetSkinID = function(skinID, skinGUID, bApplyAll)
  local processor = GunsmithUIContextLogic._GetContextProcessor(EGunsmithUIState.Range)
  processor:RangeSetSkinID(skinID, skinGUID, bApplyAll)
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 77-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:RangeSetPendantID]
GunsmithUIContextLogic_Linker.RangeSetPendantID = function(pendantID, pendantGUID, bApplyAll)
  local processor = GunsmithUIContextLogic._GetContextProcessor(EGunsmithUIState.Range)
  processor:RangeSetPendantID(pendantID, pendantGUID, bApplyAll)
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 82-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:AddAssembleWeapon]
GunsmithUIContextLogic_Linker.AddAssembleWeapon = function(propInfo)
  local processor = GunsmithUIContextLogic._GetContextProcessor(EGunsmithUIState.Range)
  return processor:InteralRefreshOrAddAssembleWeapon(propInfo)
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 87-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:InternalSetDefaultSkinInfo]
GunsmithUIContextLogic_Linker.InternalSetDefaultSkinInfo = function(propInfo)
  local processor = GunsmithUIContextLogic._GetContextProcessor(EGunsmithUIState.Range)
  return processor:SetDefaultSkinInfo(propInfo)
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 92-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ProcessSyncContext4PartFinetuneFromFrontend]
GunsmithUIContextLogic_Linker.ProcessSyncContext4PartFinetuneFromFrontend = function()
  local socketGUID = GunsmithUIContextLogic.GetFocusSocketGUID()
  local key = GunsmithUIContextLogic.GetUIState()
  local bIsRange = GunsmithUIContextLogic.GetGroupIDIsRange()
  if bIsRange then
    key = EGunsmithUIState.Range
  end
  local opreationProcessor = GunsmithUIContextLogic._GetContextProcessor(key)
  opreationProcessor:PreProcessSyncTuneNodeValue(socketGUID)
  opreationProcessor:SyncTuneNodeValue(socketGUID)
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 118-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:AddPartNode]
GunsmithUIContextLogic_Linker.AddPartNode = function(itemID, itemGUID, socketGUID)
  local processor = GunsmithUIContextLogic._GetActiveUIContextProcessor()
  processor:ProcessAddPartNode(itemID, itemGUID, socketGUID)
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 123-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:RemovePartNode]
GunsmithUIContextLogic_Linker.RemovePartNode = function(socketGUID)
  local processor = GunsmithUIContextLogic._GetActiveUIContextProcessor()
  processor:ProcessRemovePartNode(socketGUID)
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 128-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ProcessSetSkinID]
GunsmithUIContextLogic_Linker.ProcessSetSkinID = function(skinID)
  local processor = GunsmithUIContextLogic._GetActiveUIContextProcessor()
  processor:ProcessSetSkinID(skinID)
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 134-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ProcessSetSkinInfoParam]
GunsmithUIContextLogic_Linker.ProcessSetSkinInfoParam = function(skinInfoParam)
  local processor = GunsmithUIContextLogic._GetActiveUIContextProcessor()
  processor:ProcessSetSkinInfoParam(skinInfoParam)
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 139-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ProcessSetPendantInfo]
GunsmithUIContextLogic_Linker.ProcessSetPendantInfo = function(pendantInfo)
  local processor = GunsmithUIContextLogic._GetActiveUIContextProcessor()
  processor:ProcessSetPendantInfo(pendantInfo)
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 144-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ProcessSetSkinLockAllAppearance]
GunsmithUIContextLogic_Linker.ProcessSetSkinLockAllAppearance = function(bLockAllAppearance)
  local processor = GunsmithUIContextLogic._GetActiveUIContextProcessor()
  processor:ProcessSetSkinLockAllAppearance(bLockAllAppearance)
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 149-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SetFrontendFromWeaponDescription]
GunsmithUIContextLogic_Linker.SetFrontendFromWeaponDescription = function(inWeaponDescription)
  local processor = GunsmithUIContextLogic._GetActiveUIContextProcessor()
  processor:ProcessSetDescription(inWeaponDescription)
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 154-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ProcessSyncAddPartNode]
GunsmithUIContextLogic_Linker.ProcessSyncAddPartNode = function(itemID, itemGUID, socketGUID, bUnlock)
  GunsmithUIContextLogic.PlayUIAudio(true, true, itemID, socketGUID)
  local processor = GunsmithUIContextLogic.GetSyncPartNodeProcessor(bUnlock, socketGUID)
  processor:SyncAddPartNode(itemID, itemGUID, socketGUID, bUnlock)
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 160-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ProcessSyncRemovePartNode]
GunsmithUIContextLogic_Linker.ProcessSyncRemovePartNode = function(socketGUID, bUnlock)
  local weaponDescription4Frontend = GunsmithUIContextLogic.GetWeaponDescription4Frontend()
  local itemID = GunsmithUIContextLogic.GetWeaponDescriptionSocketItemIDs(weaponDescription4Frontend, socketGUID)
  GunsmithUIContextLogic.PlayUIAudio(false, true, itemID, socketGUID)
  GunsmithUIContextLogic.SetFastEquipResult(nil)
  local processor = GunsmithUIContextLogic.GetSyncPartNodeProcessor(bUnlock, socketGUID)
  processor:SyncRemovePartNode(socketGUID, bUnlock)
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 170-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetSyncPartNodeProcessor]
GunsmithUIContextLogic_Linker.GetSyncPartNodeProcessor = function(bUnlock, socketGUID)
  local bSimulate = GunsmithUIContextLogic.GetIsSimulateState()
  local weaponDescription4Backup = GunsmithUIContextLogic.GetWeaponDescription4Backup()
  local bIsSocketSimulate = GPModularWeaponDescLogic.IsSimulateStateBySocketGUID(weaponDescription4Backup, socketGUID)
  local key = EGunsmithUIState.Simulate
  local bIsDefault = bUnlock and not bSimulate and not bIsSocketSimulate
  if bIsDefault then
    key = EGunsmithUIState.Default
  end
  local bIsRange = GunsmithUIContextLogic.GetGroupIDIsRange()
  if bIsRange then
    key = EGunsmithUIState.Range
  end
  local processor = GunsmithUIContextLogic._GetContextProcessor(key)
  return processor
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 192-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:OverrideContextBackupFromDescription]
GunsmithUIContextLogic_Linker.OverrideContextBackupFromDescription = function(inWeaponDescription, bOverrideSkinInfo, bOverridePendantInfo)
  bOverrideSkinInfo = setdefault(bOverrideSkinInfo, true)
  local processor = GunsmithUIContextLogic._GetActiveUIContextProcessor()
  processor:OverrideContextBackupFromDescription(inWeaponDescription, bOverrideSkinInfo, bOverridePendantInfo)
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 198-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:OverrideContextFromServerSkinUpdated]
GunsmithUIContextLogic_Linker.OverrideContextFromServerSkinUpdated = function()
  local processor = GunsmithUIContextLogic._GetActiveUIContextProcessor()
  processor:OverrideContextFromServerSkinUpdated()
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 203-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SetTuneNodeValue]
GunsmithUIContextLogic_Linker.SetTuneNodeValue = function(socketGUID, inTuneID, inValue)
  local processor = GunsmithUIContextLogic._GetActiveUIContextProcessor()
  processor:SetTuneNodeValue(socketGUID, inTuneID, inValue)
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 208-211.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:RemovePartNodeFromweaponDescription]
GunsmithUIContextLogic_Linker.RemovePartNodeFromweaponDescription = function(socketGUID, weaponDescription)
  local processor = GunsmithUIContextLogic._GetActiveUIContextProcessor()
  processor:ProcessRemovePartNodeFromweaponDescription(socketGUID, weaponDescription)
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 213-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ProcessLinkWeaponDescriptionNodeGUID]
GunsmithUIContextLogic_Linker.ProcessLinkWeaponDescriptionNodeGUID = function(weaponDescription, bContainsFromInventory, bOverrideSkinInfo)
  local processor = GunsmithUIContextLogic._GetActiveUIContextProcessor()
  return processor:ProcessLinkWeaponDescriptionNodeGUID(weaponDescription, bContainsFromInventory, bOverrideSkinInfo)
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 221-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetShortcutProcessor]
GunsmithUIContextLogic_Linker.GetShortcutProcessor = function()
  return Module.Gunsmith.Field:GetShortcutProcessor()
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 225-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SetShortcutFocusSocket]
GunsmithUIContextLogic_Linker.SetShortcutFocusSocket = function(socket)
  local shortcutProcessor = GunsmithUIContextLogic.GetShortcutProcessor()
  shortcutProcessor:SetShortcutFocusSocket(socket)
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 230-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetShortcutFocusSocket]
GunsmithUIContextLogic_Linker.GetShortcutFocusSocket = function()
  local shortcutProcessor = GunsmithUIContextLogic.GetShortcutProcessor()
  return shortcutProcessor:GetShortcutFocusSocket()
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 235-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ProcessShortcutRemoveAllPart]
GunsmithUIContextLogic_Linker.ProcessShortcutRemoveAllPart = function()
  local shortcutProcessor = GunsmithUIContextLogic.GetShortcutProcessor()
  shortcutProcessor:OnEventRemoveAllPart()
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 240-243.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ProcessShortcutRemovePart]
GunsmithUIContextLogic_Linker.ProcessShortcutRemovePart = function()
  local shortcutProcessor = GunsmithUIContextLogic.GetShortcutProcessor()
  shortcutProcessor:OnEventRemovePart()
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 245-249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ProcessRemoveAllPart]
GunsmithUIContextLogic_Linker.ProcessRemoveAllPart = function()
  GunsmithUIContextLogic.PlayUIAudio(false)
  local processor = GunsmithUIContextLogic._GetActiveUIContextProcessor()
  processor:ProcessRemoveAllPart()
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 253-256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:CSWAssemblyDepositPropUpdateReq]
GunsmithUIContextLogic_Linker.CSWAssemblyDepositPropUpdateReq = function(newPropInfo, fCallBack, local_prop, pass_through)
  local processor = GunsmithUIContextLogic.GetServerProcessor()
  processor:CSWAssemblyDepositPropUpdateReq(newPropInfo, fCallBack, local_prop, pass_through)
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 258-261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:IsApplySkinByPropInfo]
GunsmithUIContextLogic_Linker.IsApplySkinByPropInfo = function(newPropInfo)
  local processor = GunsmithUIContextLogic.GetServerProcessor()
  return processor:IsApplySkinByPropInfo(newPropInfo)
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 263-266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SetWeaponItemGUIDFormUserByCSCheapBuyRes]
GunsmithUIContextLogic_Linker.SetWeaponItemGUIDFormUserByCSCheapBuyRes = function(dataChange)
  local processor = GunsmithUIContextLogic.GetServerProcessor()
  processor:SetWeaponItemGUIDFormUserByCSCheapBuyRes(dataChange)
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 268-270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetServerProcessor]
GunsmithUIContextLogic_Linker.GetServerProcessor = function()
  return Module.Gunsmith.Field:GetServerProcessor()
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 272-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:OnProcessRangetoGunsmith]
GunsmithUIContextLogic_Linker.OnProcessRangetoGunsmith = function()
  local propinfoFromRange = GunsmithUIContextLogic.GetPropinfoFromRange()
  local bIsValid = isvalid(propinfoFromRange)
  if not bIsValid then
    return
  end
  local groupID = GunsmithUIContextLogic.GetGroupIDFromRange()
  local bIsEqual, propinfo = GunsmithUIContextLogic.IsEqualServerPropinfo(propinfoFromRange, groupID)
  if bIsEqual then
    return
  end
  local uiParam = GunsmithUIParam.SetFromPropInfoForRange(propinfo, groupID)
  GunsmithUIContextLogic.OnForceOverrideContext(uiParam, propinfoFromRange)
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 292-296.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:OnForceOverrideContext]
GunsmithUIContextLogic_Linker.OnForceOverrideContext = function(uiParam, inPropinfo)
  GunsmithUIContextLogic.ProcessContextFromUIParam(uiParam, true)
  GunsmithUIContextLogic.OverrideContextWithSimulate(inPropinfo)
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 298-302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:OverrideContextWithSimulate]
GunsmithUIContextLogic_Linker.OverrideContextWithSimulate = function(inPropinfo)
  GunsmithUIContextLogic.SetUIState(EGunsmithUIState.Simulate)
  local processor = GunsmithUIContextLogic._GetActiveUIContextProcessor()
  processor:OverrideContextFromServerPartUpdated(inPropinfo)
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 304-316.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:OverrideContextByPropInfo]
GunsmithUIContextLogic_Linker.OverrideContextByPropInfo = function(uiParam, inPropinfo)
  local bIsValid = isvalid(uiParam)
  if not bIsValid then
    return
  end
  local groupID = uiParam:GetGroupID()
  local bIsRange = GunsmithUIContextLogic.GetGroupIDIsRange(groupID)
  if bIsRange then
    GunsmithUIContextLogic.OverrideContextByPropInfo4Range(inPropinfo)
    return
  end
  GunsmithUIContextLogic.OverrideContextWithSimulate(inPropinfo)
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 319-328.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:OverrideContextByPropInfo4Range]
GunsmithUIContextLogic_Linker.OverrideContextByPropInfo4Range = function(inPropinfo)
  local processor = GunsmithUIContextLogic._GetContextProcessor(EGunsmithUIState.Range)
  processor:SyncPropInfo2Server(inPropinfo)
  local bIsValid = isvalid(inPropinfo) and inPropinfo.gid and inPropinfo.gid ~= 0
  if not bIsValid then
    return
  end
  GunsmithUIContextLogic.SetWeaponGUID4sycnSolution(inPropinfo.gid)
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 330-334.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:_InternalGetInventoryPropInfo]
GunsmithUIContextLogic_Linker.InternalGetInventoryPropInfo = function(weaponGUID, groupID)
  weaponGUID = weaponGUID or GunsmithUIContextLogic.GetGUID()
  groupID = groupID or GunsmithUIContextLogic.GetGroupID()
  return GunsmithUIContextLogic.GetWeaponPropInfoByWeaponGUID(weaponGUID, groupID)
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 336-339.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:OnBackupUpdated]
GunsmithUIContextLogic_Linker.OnBackupUpdated = function(inWeaponDescription)
  local processor = GunsmithUIContextLogic._GetActiveUIContextProcessor()
  processor:OnBackupUpdated(inWeaponDescription)
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 341-345.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:OverrideContextByPresetPropinfo]
GunsmithUIContextLogic_Linker.OverrideContextByPresetPropinfo = function()
  local weaponID = GunsmithUIContextLogic.GetItemID()
  local presetPropinfo = GunsmithUIContextLogic.GetPresetPropinfo(weaponID)
  GunsmithUIContextLogic.OverrideContextWithSimulate(presetPropinfo)
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 351-355.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:_GetActiveUIContextProcessor]
GunsmithUIContextLogic_Linker.GetActiveUIContextProcessor = function()
  local uistate = GunsmithUIContextLogic.GetUIState()
  local processor = GunsmithUIContextLogic._GetContextProcessor(uistate)
  return processor
end

-- Original source @GunsmithUIContextLogic_Processor.lua, lines 357-360.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:_GetContextProcessor]
GunsmithUIContextLogic_Linker.GetContextProcessor = function(uiState)
  local processor = Module.Gunsmith.Field:GetUIContextProcessor(uiState)
  return processor
end

return GunsmithUIContextLogic_Linker
