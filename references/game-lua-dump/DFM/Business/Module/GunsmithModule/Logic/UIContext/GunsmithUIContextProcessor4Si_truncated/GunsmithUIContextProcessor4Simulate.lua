-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Si<truncated>
-- Debug sources: @GunsmithUIContextProcessor4Simulate.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithUIContextProcessor4Si_truncated = {}

-- Original source @GunsmithUIContextProcessor4Simulate.lua, lines 15-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Si<truncated>][string:Ctor]
GunsmithUIContextProcessor4Si_truncated.Ctor = function(self)
end

-- Original source @GunsmithUIContextProcessor4Simulate.lua, lines 18-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Si<truncated>][string:OverrideContext]
GunsmithUIContextProcessor4Si_truncated.OverrideContext = function(self)
  self:OnBackupUpdated()
  local backup = GunsmithUIContextLogic.GetWeaponDescription4BackupLocal()
  self:OnFrontendUpdated(backup)
end

-- Original source @GunsmithUIContextProcessor4Simulate.lua, lines 31-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Si<truncated>][string:OverrideContextFromServerPartUpdated]
GunsmithUIContextProcessor4Si_truncated.OverrideContextFromServerPartUpdated = function(self, propinfo4Local)
  self:InternalOverridePropinfo()
  local propinfo = GunsmithUIContextLogic.GetPropInfo()
  local weaponDescription4Server = GunsmithUIContextLogic.GetWeaponDescription4BackupServer()
  WeaponAssemblyTool.PropInfo_To_Desc(propinfo, weaponDescription4Server)
  local weaponDescription4BackupLocal = GunsmithUIContextLogic.GetWeaponDescription4BackupLocal()
  WeaponAssemblyTool.PropInfo_To_Desc(propinfo4Local, weaponDescription4BackupLocal)
  GPModularWeaponDescLogic.RefreshSocketNodeFlag(weaponDescription4BackupLocal)
  self:OnBackupUpdated()
end

-- Original source @GunsmithUIContextProcessor4Simulate.lua, lines 46-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Si<truncated>][string:OverrideContextBackupFromDescription]
GunsmithUIContextProcessor4Si_truncated.OverrideContextBackupFromDescription = function(self, inWeaponDescription, bOverrideSkinInfo, bOverridePendantInfo)
  local weaponDescription4BackupLocal = GunsmithUIContextLogic.GetWeaponDescription4BackupLocal()
  self:_InternalOverrideContextBackupFromDescription(weaponDescription4BackupLocal, inWeaponDescription, bOverrideSkinInfo, bOverridePendantInfo)
  self:InternalInvokeSimulateDataUpdated()
end

-- Original source @GunsmithUIContextProcessor4Simulate.lua, lines 57-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Si<truncated>][string:SyncAddPartNode]
GunsmithUIContextProcessor4Si_truncated.SyncAddPartNode = function(self, itemID, itemGUID, socketGUID, bUnlock)
  local weaponDescription4Local = GunsmithUIContextLogic.GetWeaponDescription4BackupLocal()
  if not bUnlock then
    self:InternalAddPartNode(itemID, itemGUID, socketGUID, weaponDescription4Local)
    GPModularWeaponDescLogic.RefreshSocketNodeFlag(weaponDescription4Local)
    self:InternalInvokeSimulateDataUpdated()
    return
  end
  local weaponDescription4Server = GunsmithUIContextLogic.GetWeaponDescription4BackupServer()
  local serverItemID, serverItemGUID, serverFlag = GunsmithUIContextLogic.GetWeaponDescriptionSocketItemIDs(weaponDescription4Server, socketGUID)
  local bIsValid = serverItemGUID == itemGUID and 0 < itemGUID
  if bIsValid then
    self:InternalRevertPartNode(socketGUID)
    self:InternalInvokeSimulateDataUpdated()
    return
  end
  local bSuccess = self:InternalAddPartNode(itemID, itemGUID, socketGUID, weaponDescription4Local)
  if not bSuccess then
    logerror("GunsmithUIContextProcessor4Simulate.SyncAddPartNode, local fail:", itemID, itemGUID, socketGUID)
    return
  end
  GPModularWeaponDescLogic.RefreshSocketNodeFlag(weaponDescription4Local)
  GunsmithUIContextLogic.SetWeaponDescription4SyncFromServer()
  local weaponDescription4Sync = GunsmithUIContextLogic.GetWeaponDescription4Sync()
  local result
  bSuccess, result = self:InternalAddPartNode(itemID, itemGUID, socketGUID, weaponDescription4Sync)
  if not bSuccess then
    logerror("GunsmithUIContextProcessor4Simulate.SyncAddPartNode, sync fail:", itemID, itemGUID, socketGUID)
    return
  end
  self:SyncPart2Server(result, itemID, socketGUID)
end

-- Original source @GunsmithUIContextProcessor4Simulate.lua, lines 106-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Si<truncated>][string:OnPostSyncPart2Server]
GunsmithUIContextProcessor4Si_truncated.OnPostSyncPart2Server = function(self, result, fastEquipResult, operationItemID, operationSocketGUID)
  local bSuccess = self:InternalCheckyFastEquipResult(fastEquipResult)
  if not bSuccess then
    return
  end
  local bIsValid = isvalid(result)
  if not bIsValid then
    return
  end
  local bError = result ~= 0
  if not bError then
    return
  end
  self:InternalRevertPartNode(operationSocketGUID)
  self:InternalInvokeSimulateDataUpdated()
end

-- Original source @GunsmithUIContextProcessor4Simulate.lua, lines 125-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Si<truncated>][string:SyncRemovePartNode]
GunsmithUIContextProcessor4Si_truncated.SyncRemovePartNode = function(self, socketGUID, bUnlock)
  local weaponDescription4Local = GunsmithUIContextLogic.GetWeaponDescription4BackupLocal()
  if not bUnlock then
    self:InternalRevertPartNode(socketGUID)
    self:InternalInvokeSimulateDataUpdated()
    return
  end
  local bSuccess = self:InternalRemovePartNode(socketGUID, weaponDescription4Local)
  GPModularWeaponDescLogic.RefreshSocketNodeFlag(weaponDescription4Local)
  if not bSuccess then
    logerror("GunsmithUIContextProcessor4Simulate.SyncRemovePartNode, local fail:", socketGUID)
    return
  end
  GunsmithUIContextLogic.SetWeaponDescription4SyncFromServer()
  local weaponDescription4Sync = GunsmithUIContextLogic.GetWeaponDescription4Sync()
  local result
  bSuccess, result = self:InternalRemovePartNode(socketGUID, weaponDescription4Sync)
  if not bSuccess then
    logerror("GunsmithUIContextProcessor4Default.SyncRemovePartNode, sync fail:", socketGUID)
    return
  end
  self:SyncPart2Server(result, 0, socketGUID)
end

-- Original source @GunsmithUIContextProcessor4Simulate.lua, lines 151-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Si<truncated>][string:PreProcessSyncTuneNodeValue]
GunsmithUIContextProcessor4Si_truncated.PreProcessSyncTuneNodeValue = function(self, socketGUID)
  local frontend = GunsmithUIContextLogic.GetWeaponDescription4Frontend()
  local backup = GunsmithUIContextLogic.GetWeaponDescription4BackupLocal()
  backup:SeteTuneNodeValueFromDesc(socketGUID, frontend)
end

-- Original source @GunsmithUIContextProcessor4Simulate.lua, lines 157-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Si<truncated>][string:OnSyncTuneNodeValue]
GunsmithUIContextProcessor4Si_truncated.OnSyncTuneNodeValue = function(self, socketGUID)
  local frontend = GunsmithUIContextLogic.GetWeaponDescription4Frontend()
  local bIsSimulate = GPModularWeaponDescLogic.IsSimulateStateBySocketGUID(frontend, socketGUID)
  if bIsSimulate then
    return
  end
  self:SyncPart2Server()
end

-- Original source @GunsmithUIContextProcessor4Simulate.lua, lines 168-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Si<truncated>][string:SyncPart2ServerFromFrontend]
GunsmithUIContextProcessor4Si_truncated.SyncPart2ServerFromFrontend = function(self)
  local frontend = GunsmithUIContextLogic.GetWeaponDescription4Frontend()
  local unlockPartsInfo, lockPartsInfo = GunsmithUIContextLogic.GetIDsContainedFromWeaponDescription(frontend)
  if not table.isempty(unlockPartsInfo) then
    GunsmithUIContextLogic._InternalLinkPartNodeGUIDBySocketGUIDTable(frontend, unlockPartsInfo)
  end
  GunsmithUIContextLogic.SetWeaponDescription4SyncFromServer()
  local sync = GunsmithUIContextLogic.GetWeaponDescription4Sync()
  GPModularWeaponDescLogic.BuildFromModularWeaponDesc(sync, frontend)
  if not table.isempty(lockPartsInfo) then
    GunsmithUIContextLogic._InternalRemovePartNodeBySocketGUIDTable(sync, lockPartsInfo)
  end
  self:InternalRelinkWeaponDescriptionRootNodeGUID(sync)
  local propinfo4Sync = WeaponAssemblyTool.Desc_To_PropInfo(sync)
  local propinfo4Frontend = WeaponAssemblyTool.Desc_To_PropInfo(frontend)
  self:CSWAssemblyDepositPropUpdateReq(propinfo4Sync, nil, propinfo4Frontend)
end

-- Original source @GunsmithUIContextProcessor4Simulate.lua, lines 200-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Si<truncated>][string:OnUIStateUpdated]
GunsmithUIContextProcessor4Si_truncated.OnUIStateUpdated = function(self)
  local weaponDesctipntion4Server = GunsmithUIContextLogic.GetWeaponDescription4BackupServer()
  local backup = GunsmithUIContextLogic.GetBackup()
  backup:SetWeaponDescription(weaponDesctipntion4Server)
end

-- Original source @GunsmithUIContextProcessor4Simulate.lua, lines 206-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Si<truncated>][string:OnOverrideContextFromServerSkinUpdated]
GunsmithUIContextProcessor4Si_truncated.OnOverrideContextFromServerSkinUpdated = function(self, skinInfoParam)
  local weaponDescription4Server = GunsmithUIContextLogic.GetWeaponDescription4BackupServer()
  GPModularWeaponDescLogic.SetSkinFromPbWeaponSkinInfoParam(weaponDescription4Server, skinInfoParam)
end

-- Original source @GunsmithUIContextProcessor4Simulate.lua, lines 211-218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Si<truncated>][string:InteralFormatParam4SyncContext]
GunsmithUIContextProcessor4Si_truncated.InteralFormatParam4SyncContext = function(self)
  local weapinDescription4Sync = GunsmithUIContextLogic.GetWeaponDescription4Sync()
  local propinfo4Sync = WeaponAssemblyTool.Desc_To_PropInfo(weapinDescription4Sync)
  local weaponDescription4BackupLocal = GunsmithUIContextLogic.GetWeaponDescription4BackupLocal()
  local propinfo4Local = WeaponAssemblyTool.Desc_To_PropInfo(weaponDescription4BackupLocal)
  return propinfo4Sync, propinfo4Local
end

-- Original source @GunsmithUIContextProcessor4Simulate.lua, lines 220-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Si<truncated>][string:InternalInvokeSimulateDataUpdated]
GunsmithUIContextProcessor4Si_truncated.InternalInvokeSimulateDataUpdated = function(self, bBroadcastEvent)
  self:OnBackupUpdated()
  bBroadcastEvent = setdefault(bBroadcastEvent, true)
  if not bBroadcastEvent then
    return
  end
  Module.Gunsmith.Config.Events.evtGunsmithOnSimulateDataUpdated:Invoke()
end

-- Original source @GunsmithUIContextProcessor4Simulate.lua, lines 230-248.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Si<truncated>][string:InternalRevertPartNode]
GunsmithUIContextProcessor4Si_truncated.InternalRevertPartNode = function(self, socketGUID)
  local weaponDescription4Server = GunsmithUIContextLogic.GetWeaponDescription4BackupServer()
  local weaponDescription4Local = GunsmithUIContextLogic.GetWeaponDescription4BackupLocal()
  local servetID, servertGUID, serverFlag = GunsmithUIContextLogic.GetWeaponDescriptionSocketItemIDs(weaponDescription4Server, socketGUID)
  if servetID ~= 0 and servertGUID == 0 then
    self:InternalRemovePartNode(socketGUID, weaponDescription4Server)
  end
  if servetID == 0 or servertGUID == 0 then
    self:InternalRemovePartNode(socketGUID, weaponDescription4Local)
    GPModularWeaponDescLogic.RefreshSocketNodeFlag(weaponDescription4Local)
    return
  end
  local itemInfoContext = GPModularWeaponDescLogic.GetPartsDefaultItemInfoFromDesc(servetID, servertGUID, socketGUID, weaponDescription4Server)
  self:InternalAddPartNode(servetID, servertGUID, socketGUID, weaponDescription4Local, itemInfoContext)
  GPModularWeaponDescLogic.RefreshSocketNodeFlag(weaponDescription4Local)
end

return GunsmithUIContextProcessor4Si_truncated
