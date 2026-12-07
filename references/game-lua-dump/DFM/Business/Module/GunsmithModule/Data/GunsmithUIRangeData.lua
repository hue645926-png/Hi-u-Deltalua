-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Data.GunsmithUIRangeData
-- Debug sources: @GunsmithUIRangeData.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithUIRangeData = {}

-- Original source @GunsmithUIRangeData.lua, lines 22-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIRangeData][string:Destroy]
GunsmithUIRangeData.Destroy = function(self)
  self._rangeGUID = nil
  self._weaponSkinIDSetups = nil
  self._weaponSkinGUIDSetups = nil
  self._weaponSkinSetups4Pendant = nil
  self._weaponSkinGUIDSetups4Pendant = nil
end

-- Original source @GunsmithUIRangeData.lua, lines 30-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIRangeData][string:Reset]
GunsmithUIRangeData.Reset = function(self)
  self._rangeGUID = RANGE_GUID_MIN
  self._weaponSkinIDSetups = {}
  self._weaponSkinGUIDSetups = {}
  self._weaponSkinSetups4Pendant = {}
  self._weaponSkinGUIDSetups4Pendant = {}
end

-- Original source @GunsmithUIRangeData.lua, lines 38-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIRangeData][string:GetRangeGUID]
GunsmithUIRangeData.GetRangeGUID = function(self)
  local newGUID = self._rangeGUID
  if self._rangeGUID + 1 >= RANGE_GUID_MAX then
    self._rangeGUID = RANGE_GUID_MIN
  else
    self._rangeGUID = self._rangeGUID + 1
  end
  return newGUID
end

-- Original source @GunsmithUIRangeData.lua, lines 48-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIRangeData][string:GetSOLWeaponSkinIDFromBaseWeaponID]
GunsmithUIRangeData.GetSOLWeaponSkinIDFromBaseWeaponID = function(self, weaponID)
  if table.isempty(self._weaponSkinIDSetups) then
    self._weaponSkinIDSetups = {}
  end
  return self._weaponSkinIDSetups[weaponID]
end

-- Original source @GunsmithUIRangeData.lua, lines 55-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIRangeData][string:GetSOLWeaponSkinGUIDFromBaseWeaponID]
GunsmithUIRangeData.GetSOLWeaponSkinGUIDFromBaseWeaponID = function(self, weaponID)
  if table.isempty(self._weaponSkinGUIDSetups) then
    self._weaponSkinGUIDSetups = {}
  end
  return self._weaponSkinGUIDSetups[weaponID]
end

-- Original source @GunsmithUIRangeData.lua, lines 62-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIRangeData][string:SetSOLWeaponSkinID]
GunsmithUIRangeData.SetSOLWeaponSkinID = function(self, weaponID, skinID, skinGUID)
  if table.isempty(self._weaponSkinIDSetups) then
    self._weaponSkinIDSetups = {}
  end
  self._weaponSkinIDSetups[weaponID] = skinID
  if table.isempty(self._weaponSkinGUIDSetups) then
    self._weaponSkinGUIDSetups = {}
  end
  self._weaponSkinGUIDSetups[weaponID] = skinGUID
end

-- Original source @GunsmithUIRangeData.lua, lines 74-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIRangeData][string:GetSOLWeaponPendantIDFromBaseWeaponID]
GunsmithUIRangeData.GetSOLWeaponPendantIDFromBaseWeaponID = function(self, weaponID)
  if table.isempty(self._weaponSkinSetups4Pendant) then
    self._weaponSkinSetups4Pendant = {}
  end
  return self._weaponSkinSetups4Pendant[weaponID]
end

-- Original source @GunsmithUIRangeData.lua, lines 81-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIRangeData][string:GetSOLWeaponPendantGUIDFromBaseWeaponID]
GunsmithUIRangeData.GetSOLWeaponPendantGUIDFromBaseWeaponID = function(self, weaponID)
  if table.isempty(self._weaponSkinGUIDSetups4Pendant) then
    self._weaponSkinGUIDSetups4Pendant = {}
  end
  return self._weaponSkinGUIDSetups4Pendant[weaponID]
end

-- Original source @GunsmithUIRangeData.lua, lines 88-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIRangeData][string:SetSOLWeaponPendantID]
GunsmithUIRangeData.SetSOLWeaponPendantID = function(self, weaponID, pendantID, pendantGUID)
  if table.isempty(self._weaponSkinSetups4Pendant) then
    self._weaponSkinSetups4Pendant = {}
  end
  self._weaponSkinSetups4Pendant[weaponID] = pendantID
  if table.isempty(self._weaponSkinGUIDSetups4Pendant) then
    self._weaponSkinGUIDSetups4Pendant = {}
  end
  self._weaponSkinGUIDSetups4Pendant[weaponID] = pendantGUID
end

return GunsmithUIRangeData
