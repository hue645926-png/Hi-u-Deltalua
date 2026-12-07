-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponCommonLogic
-- Debug sources: @WeaponCommonLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WeaponCommonLogic = {}

-- Original source @WeaponCommonLogic.lua, lines 12-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponCommonLogic][string:GetSkinName]
WeaponCommonLogic.GetSkinName = function(itemID, weaponID)
  if itemID == 0 and weaponID ~= 0 then
    itemID = weaponID
  end
  local name = ItemConfigTool.GetItemName(itemID)
  local itemType = ItemHelperTool.GetMainTypeById(itemID)
  if itemType == EItemType.WeaponSkin then
    return name
  end
  name = string.format(Module.WeaponAssembly.Config.Loc.WeaponSkinMainItemViewBaseWeaponNameFormat, name)
  return name
end

return WeaponCommonLogic
