-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4De<truncated>
-- Debug sources: @GunsmithUIContextProcessor4Default.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithUIContextProcessor4De_truncated = {}

-- Original source @GunsmithUIContextProcessor4Default.lua, lines 15-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4De<truncated>][string:Ctor]
GunsmithUIContextProcessor4De_truncated.Ctor = function(self)
end

-- Original source @GunsmithUIContextProcessor4Default.lua, lines 18-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4De<truncated>][string:OverrideContext]
GunsmithUIContextProcessor4De_truncated.OverrideContext = function(self)
  self:InternalOverridePropinfo()
  self:_InternalSyncFrontend()
  self:_InternalSyncBackup()
end

-- Original source @GunsmithUIContextProcessor4Default.lua, lines 24-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4De<truncated>][string:OverrideContextBackupFromDescription]
GunsmithUIContextProcessor4De_truncated.OverrideContextBackupFromDescription = function(self, weaponDescription, bOverrideSkinInfo, bOverridePendantInfo)
end

-- Original source @GunsmithUIContextProcessor4Default.lua, lines 27-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4De<truncated>][string:OverrrideFrontend]
GunsmithUIContextProcessor4De_truncated.OverrrideFrontend = function(self)
  self:InternalOverridePropinfo()
  self:_InternalSyncFrontend()
end

-- Original source @GunsmithUIContextProcessor4Default.lua, lines 32-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4De<truncated>][string:SyncAddPartNode]
GunsmithUIContextProcessor4De_truncated.SyncAddPartNode = function(self, itemID, itemGUID, socketGUID)
  GunsmithUIContextLogic.SetWeaponDescription4SyncFromServer()
  local syncWeaponDescription = GunsmithUIContextLogic.GetWeaponDescription4Sync()
  local bSuccess, result = self:InternalAddPartNode(itemID, itemGUID, socketGUID, syncWeaponDescription)
  if not bSuccess then
    logerror("GunsmithUIContextProcessor4Default.SyncAddPartNode, fail:", itemID, itemGUID, socketGUID)
    return
  end
  self:SyncPart2Server(result, itemID, socketGUID)
end

-- Original source @GunsmithUIContextProcessor4Default.lua, lines 43-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4De<truncated>][string:SyncRemovePartNode]
GunsmithUIContextProcessor4De_truncated.SyncRemovePartNode = function(self, socketGUID, bUnlock)
  GunsmithUIContextLogic.SetWeaponDescription4SyncFromServer()
  local syncWeaponDescription = GunsmithUIContextLogic.GetWeaponDescription4Sync()
  local bSuccess, result = self:InternalRemovePartNode(socketGUID, syncWeaponDescription)
  if not bSuccess then
    logerror("GunsmithUIContextProcessor4Default.SyncRemovePartNode, fail:", socketGUID)
    return
  end
  self:SyncPart2Server(result, 0, socketGUID)
end

-- Original source @GunsmithUIContextProcessor4Default.lua, lines 54-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4De<truncated>][string:OnSyncTuneNodeValue]
GunsmithUIContextProcessor4De_truncated.OnSyncTuneNodeValue = function(self, socketGUID)
  self:SyncPart2ServerFromFrontend()
end

-- Original source @GunsmithUIContextProcessor4Default.lua, lines 58-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4De<truncated>][string:InteralFormatParam4SyncContext]
GunsmithUIContextProcessor4De_truncated.InteralFormatParam4SyncContext = function(self)
  local weapinDescription4Sync = GunsmithUIContextLogic.GetWeaponDescription4Sync()
  local propinfo4Sync = WeaponAssemblyTool.Desc_To_PropInfo(weapinDescription4Sync)
  return propinfo4Sync
end

-- Original source @GunsmithUIContextProcessor4Default.lua, lines 64-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4De<truncated>][string:_InternalSyncFrontend]
GunsmithUIContextProcessor4De_truncated.InternalSyncFrontend = function(self)
  local frontend = GunsmithUIContextLogic.GetFrontend()
  local propinfo = GunsmithUIContextLogic.GetPropInfo()
  frontend:SetWeaponDescription(propinfo)
  self:OnFrontendUpdated()
end

-- Original source @GunsmithUIContextProcessor4Default.lua, lines 71-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4De<truncated>][string:_InternalSyncBackup]
GunsmithUIContextProcessor4De_truncated.InternalSyncBackup = function(self)
  local description = GunsmithUIContextLogic.GetWeaponDescription4Frontend()
  self:OnBackupUpdated(description)
end

return GunsmithUIContextProcessor4De_truncated
