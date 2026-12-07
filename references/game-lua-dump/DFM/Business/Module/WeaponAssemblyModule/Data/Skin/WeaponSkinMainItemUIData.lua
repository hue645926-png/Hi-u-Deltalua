-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.WeaponAssemblyModule.Data.Skin.WeaponSkinMainItemUIData
-- Debug sources: @WeaponSkinMainItemUIData.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WeaponSkinMainItemUIData = {}

-- Original source @WeaponSkinMainItemUIData.lua, lines 15-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.Skin.WeaponSkinMainItemUIData][string:Ctor]
WeaponSkinMainItemUIData.Ctor = function(self, item)
  self.item = item
  self.moduleDesc = nil
  self.config = nil
  self.id = 0
  self.index = -1
  self.bFocus = false
  self.bEquipped = false
  self.bIsWeapon = false
  self.name = nil
  self._weaponSkinInfo = nil
  self:_OnInitialize()
end

-- Original source @WeaponSkinMainItemUIData.lua, lines 31-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.Skin.WeaponSkinMainItemUIData][string:Destroy]
WeaponSkinMainItemUIData.Destroy = function(self)
  self.moduleDesc = nil
end

-- Original source @WeaponSkinMainItemUIData.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.Skin.WeaponSkinMainItemUIData][string:SetFocus]
WeaponSkinMainItemUIData.SetFocus = function(self, inbFocus)
  self.bFocus = inbFocus
end

-- Original source @WeaponSkinMainItemUIData.lua, lines 39-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.Skin.WeaponSkinMainItemUIData][string:SetIndex]
WeaponSkinMainItemUIData.SetIndex = function(self, inIndex)
  self.index = inIndex
end

-- Original source @WeaponSkinMainItemUIData.lua, lines 43-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.Skin.WeaponSkinMainItemUIData][string:SetEquipped]
WeaponSkinMainItemUIData.SetEquipped = function(self, inbEquipped)
  self.bEquipped = inbEquipped
end

-- Original source @WeaponSkinMainItemUIData.lua, lines 47-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.Skin.WeaponSkinMainItemUIData][string:SetModuleDesc]
WeaponSkinMainItemUIData.SetModuleDesc = function(self, moduleDesc)
end

-- Original source @WeaponSkinMainItemUIData.lua, lines 51-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.Skin.WeaponSkinMainItemUIData][string:GetSkinID]
WeaponSkinMainItemUIData.GetSkinID = function(self)
  if self.bIsWeapon then
    return 0
  end
  return self.id
end

-- Original source @WeaponSkinMainItemUIData.lua, lines 58-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.Skin.WeaponSkinMainItemUIData][string:GetSkinColorID]
WeaponSkinMainItemUIData.GetSkinColorID = function(self)
  if self._weaponSkinInfo == nil then
    return 0
  end
  return self._weaponSkinInfo.color
end

-- Original source @WeaponSkinMainItemUIData.lua, lines 65-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.Skin.WeaponSkinMainItemUIData][string:_OnInitialize]
WeaponSkinMainItemUIData.OnInitialize = function(self)
  if not isvalid(self.item) then
    return
  end
  self.id = self.item.id
  self.config = Module.WeaponAssembly.Config.WeaponSkinDataTable[tostring(self.id)]
  self.bIsWeapon = ItemHelperTool.GetMainTypeById(self.id) == EItemType.Receiver
  self:_OnResetName()
  local skinID = self:GetSkinID()
  self._weaponSkinInfo = Server.WeaponAssemblyServer:GetWeaponSkinInfoFromSkinID(skinID)
end

-- Original source @WeaponSkinMainItemUIData.lua, lines 80-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.Skin.WeaponSkinMainItemUIData][string:_OnResetName]
WeaponSkinMainItemUIData.OnResetName = function(self)
  local name = WeaponCommonLogic.GetSkinName(self.id)
  self.name = name
end

return WeaponSkinMainItemUIData
