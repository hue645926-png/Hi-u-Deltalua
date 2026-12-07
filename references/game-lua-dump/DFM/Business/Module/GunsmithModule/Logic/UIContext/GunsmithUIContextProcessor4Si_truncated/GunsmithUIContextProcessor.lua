-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Si<truncated>
-- Debug sources: @GunsmithUIContextProcessor.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithUIContextProcessor4Si_truncated = {}

-- Original source @GunsmithUIContextProcessor.lua, lines 139-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Si<truncated>][string:SyncTuneNodeValue]
GunsmithUIContextProcessor4Si_truncated.SyncTuneNodeValue = function(self, socketGUID)
  local frontend = GunsmithUIContextLogic.GetWeaponDescription4Frontend()
  local backup = GunsmithUIContextLogic.GetWeaponDescription4BackupServer()
  backup:SeteTuneNodeValueFromDesc(socketGUID, frontend)
  GunsmithUIContextLogic.SetWeaponDescription4SyncFromServer()
  local sync = GunsmithUIContextLogic.GetWeaponDescription4Sync()
  sync:SeteTuneNodeValueFromDesc(socketGUID, frontend)
  self:OnSyncTuneNodeValue(socketGUID)
end

-- Original source @GunsmithUIContextProcessor.lua, lines 189-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Si<truncated>][string:OnBackupUpdated]
GunsmithUIContextProcessor4Si_truncated.OnBackupUpdated = function(self, inWeaponDescription)
  local backup = GunsmithUIContextLogic.GetBackup()
  if backup == nil then
    return
  end
  local backupWeaponDescription = backup:GetWeaponDescription()
  if isvalid(inWeaponDescription) then
    GPModularWeaponDescLogic.BuildFromModularWeaponDesc(backupWeaponDescription, inWeaponDescription)
  end
  GPModularWeaponDescLogic.RefreshSocketNodeFlag(backupWeaponDescription)
  backup:SetWeaponSocketSnapshot()
  local snapshot = GunsmithUIContextLogic.GetWeaponSocketSnapshot4Backup()
  local uiState = snapshot:GetUIState()
  GunsmithUIContextLogic.SetUIState(uiState, true)
end

-- Original source @GunsmithUIContextProcessor.lua, lines 408-422.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Si<truncated>][string:InternalOverridePropinfo]
GunsmithUIContextProcessor4Si_truncated.InternalOverridePropinfo = function(self)
  local bUser, userPropInfo = GunsmithUIContextLogic.GetIsFromUserPropInfo()
  local propinfo
  if bUser then
    propinfo = userPropInfo
  else
    local weaponID = GunsmithUIContextLogic.GetItemID()
    local guid = GunsmithUIContextLogic.GetGUID()
    local groupID = GunsmithUIContextLogic.GetGroupID()
    propinfo = GunsmithUIContextLogic.GetWeaponPropInfo(weaponID, guid, groupID)
  end
  GunsmithUIContextLogic.SetPropInfo(propinfo)
  return propinfo
end

-- Original source @GunsmithUIContextProcessor.lua, lines 424-437.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Si<truncated>][string:ProcessRemoveAllPart]
GunsmithUIContextProcessor4Si_truncated.ProcessRemoveAllPart = function(self)
  local bIsFromUserPropInfo = GunsmithUIContextLogic.GetIsFromUserPropInfo()
  local weaponItemGUID = GunsmithUIContextLogic.GetWeaponItemGUIDFormUser()
  local bIsLockInventory = weaponItemGUID == nil or weaponItemGUID == 0
  if bIsFromUserPropInfo and bIsLockInventory then
    GunsmithUIContextLogic.OverrideContextByPresetPropinfo()
    Module.Gunsmith.Config.Events.evtGunsmithShortcutPropUpdate:Invoke()
    return
  end
  self:InternalRemoveAllPart()
end

-- Original source @GunsmithUIContextProcessor.lua, lines 454-458.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Si<truncated>][string:SyncPropInfo2Server]
GunsmithUIContextProcessor4Si_truncated.SyncPropInfo2Server = function(self, propinfo, fCallBack)
  local propinfo4Sync = self:InteralFormatParam4SyncContext()
  self:CSWAssemblyDepositPropUpdateReq(propinfo, fCallBack, propinfo4Sync)
end

-- Original source @GunsmithUIContextProcessor.lua, lines 497-502.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Si<truncated>][string:ProcessLinkWeaponDescriptionNodeGUID]
GunsmithUIContextProcessor4Si_truncated.ProcessLinkWeaponDescriptionNodeGUID = function(self, weaponDescription, bContainsFromInventory, bOverrideSkinInfo)
  local unlockedSocketGUID2GUIDs, locked = self:InternalRelinkWeaponDescriptionNodeGUID(weaponDescription, bContainsFromInventory, bOverrideSkinInfo)
  self:InternalRelinkWeaponDescriptionRootNodeGUID(weaponDescription)
  return unlockedSocketGUID2GUIDs, locked
end

return GunsmithUIContextProcessor4Si_truncated
