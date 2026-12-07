-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Data.GunsmithUIContextBackup
-- Debug sources: @GunsmithUIContextBackup.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithUIContextBackup = {}

-- Original source @GunsmithUIContextBackup.lua, lines 14-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContextBackup][string:Ctor]
GunsmithUIContextBackup.Ctor = function(self)
  self._weaponDescription4Local = nil
  self._weaponDescription4Server = nil
  self._weaponDescription4Sync = nil
  self._weaponSocketSnapshot = GunsmithWeaponSocketSnapshotData:NewIns()
end

-- Original source @GunsmithUIContextBackup.lua, lines 22-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContextBackup][string:Destroy]
GunsmithUIContextBackup.Destroy = function(self)
  self._weaponDescription4Local = nil
  self._weaponDescription4Server = nil
  self._weaponDescription4Sync = nil
  releaseobject(self._weaponSocketSnapshot)
  self._weaponSocketSnapshot = nil
end

-- Original source @GunsmithUIContextBackup.lua, lines 31-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContextBackup][string:SetWeaponDescription]
GunsmithUIContextBackup.SetWeaponDescription = function(self, inWeaponDescription)
  local weaponDescription = self:GetWeaponDescription()
  if isinvalid(inWeaponDescription) then
    GPModularWeaponDescLogic.ClearTree(weaponDescription)
    self._weaponSocketSnapshot:Reset()
    return
  end
  GPModularWeaponDescLogic.BuildFromModularWeaponDesc(weaponDescription, inWeaponDescription)
end

-- Original source @GunsmithUIContextBackup.lua, lines 41-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContextBackup][string:SetWeaponSocketSnapshot]
GunsmithUIContextBackup.SetWeaponSocketSnapshot = function(self)
  local weaponDescription = self:GetWeaponDescription()
  self._weaponSocketSnapshot:ReBuild(weaponDescription, true)
end

-- Original source @GunsmithUIContextBackup.lua, lines 46-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContextBackup][string:SetWeaponDescription4SyncFromServer]
GunsmithUIContextBackup.SetWeaponDescription4SyncFromServer = function(self)
  if isinvalid(self._weaponDescription4Sync) then
    self._weaponDescription4Sync = GPModularWeaponDescLogic.Malloc()
  end
  GPModularWeaponDescLogic.BuildFromModularWeaponDesc(self._weaponDescription4Sync, self._weaponDescription4Server)
end

-- Original source @GunsmithUIContextBackup.lua, lines 53-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContextBackup][string:GetWeaponDescription]
GunsmithUIContextBackup.GetWeaponDescription = function(self)
  local weaponDescription = self:_InternalGetWeaponDescription()
  if isinvalid(weaponDescription) then
    weaponDescription = GPModularWeaponDescLogic.Malloc()
    self:_InternalSetWeaponDescription(weaponDescription)
  end
  return weaponDescription
end

-- Original source @GunsmithUIContextBackup.lua, lines 62-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContextBackup][string:GetWeaponDescription4Server]
GunsmithUIContextBackup.GetWeaponDescription4Server = function(self)
  return self._weaponDescription4Server
end

-- Original source @GunsmithUIContextBackup.lua, lines 66-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContextBackup][string:GetWeaponDescription4Local]
GunsmithUIContextBackup.GetWeaponDescription4Local = function(self)
  return self._weaponDescription4Local
end

-- Original source @GunsmithUIContextBackup.lua, lines 70-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContextBackup][string:GetWeaponDescription4Sync]
GunsmithUIContextBackup.GetWeaponDescription4Sync = function(self)
  return self._weaponDescription4Sync
end

-- Original source @GunsmithUIContextBackup.lua, lines 74-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContextBackup][string:GetWeaponSocketSnapshot]
GunsmithUIContextBackup.GetWeaponSocketSnapshot = function(self)
  return self._weaponSocketSnapshot
end

-- Original source @GunsmithUIContextBackup.lua, lines 78-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContextBackup][string:_InternalSetWeaponDescription]
GunsmithUIContextBackup.InternalSetWeaponDescription = function(self, weaponDescription)
  local bUseLocal = self:_InternalGetUseLocalSnapshot()
  if bUseLocal then
    self._weaponDescription4Local = weaponDescription
    return
  end
  self._weaponDescription4Server = weaponDescription
end

-- Original source @GunsmithUIContextBackup.lua, lines 87-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContextBackup][string:_InternalGetWeaponDescription]
GunsmithUIContextBackup.InternalGetWeaponDescription = function(self)
  local bUseLocal = self:_InternalGetUseLocalSnapshot()
  if bUseLocal then
    return self._weaponDescription4Local
  end
  return self._weaponDescription4Server
end

-- Original source @GunsmithUIContextBackup.lua, lines 95-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContextBackup][string:_InternalGetUseLocalSnapshot]
GunsmithUIContextBackup.InternalGetUseLocalSnapshot = function(self)
  local bIsSimulateState = GunsmithUIContextLogic.GetIsSimulateState()
  return bIsSimulateState
end

return GunsmithUIContextBackup
