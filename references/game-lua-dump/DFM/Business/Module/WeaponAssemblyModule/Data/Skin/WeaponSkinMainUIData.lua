-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.WeaponAssemblyModule.Data.Skin.WeaponSkinMainUIData
-- Debug sources: @WeaponSkinMainUIData.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WeaponSkinMainUIData = {}

-- Original source @WeaponSkinMainUIData.lua, lines 13-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.Skin.WeaponSkinMainUIData][string:Ctor]
WeaponSkinMainUIData.Ctor = function(self)
  self._weaponID = 0
  self._weaponGUID = 0
  self.slotGroupID = ESlotGroup.None
  self.bagID = -1
  self.weaponData = nil
  self.weaponDesc = nil
end

-- Original source @WeaponSkinMainUIData.lua, lines 22-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.Skin.WeaponSkinMainUIData][string:Destroy]
WeaponSkinMainUIData.Destroy = function(self)
  self.slotGroupID = ESlotGroup.None
  self.bagID = -1
  self.weaponData = nil
  self.weaponDesc = nil
end

-- Original source @WeaponSkinMainUIData.lua, lines 32-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.Skin.WeaponSkinMainUIData][string:Reset]
WeaponSkinMainUIData.Reset = function(self, weaponID, weaponGUID, inSlotGroupID, inBagID)
  self._weaponID = weaponID
  self._weaponGUID = weaponGUID
  self.slotGroupID = inSlotGroupID
  self.bagID = inBagID
  self.weaponData = inWeaponData
  self:_OnReset()
end

-- Original source @WeaponSkinMainUIData.lua, lines 42-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.Skin.WeaponSkinMainUIData][string:Clone]
WeaponSkinMainUIData.Clone = function(self, data)
  self.slotGroupID = data.slotGroupID
  self.bagID = data.bagID
  self.weaponData = data.weaponData
  self.weaponDesc = data.weaponDesc
end

-- Original source @WeaponSkinMainUIData.lua, lines 50-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.Skin.WeaponSkinMainUIData][string:GetBaseWeaponID]
WeaponSkinMainUIData.GetBaseWeaponID = function(self)
  return self._weaponID
end

-- Original source @WeaponSkinMainUIData.lua, lines 55-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.Skin.WeaponSkinMainUIData][string:GetWeaponGID]
WeaponSkinMainUIData.GetWeaponGID = function(self)
  return self._weaponGUID
end

-- Original source @WeaponSkinMainUIData.lua, lines 60-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.Skin.WeaponSkinMainUIData][string:GetWeaponEquippedSkinID]
WeaponSkinMainUIData.GetWeaponEquippedSkinID = function(self)
  return WeaponUIContext.GetWeaponSkinID()
end

-- Original source @WeaponSkinMainUIData.lua, lines 64-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.Skin.WeaponSkinMainUIData][string:_OnReset]
WeaponSkinMainUIData.OnReset = function(self)
  if not isvalid(self.weaponData) then
    return
  end
  if not isvalid(self.weaponDesc) then
    self.weaponDesc = UGPModularWeaponDesc()
  end
  local desc = self.weaponData:GetModularDesc()
  self.weaponDesc:BuildFromModularWeaponDesc(desc)
end

return WeaponSkinMainUIData
