-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.Helper.GunsmithHelperLogic
-- Debug sources: @GunsmithHelperLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithHelperLogic = {}

-- Original source @GunsmithHelperLogic.lua, lines 15-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Helper.GunsmithHelperLogic][string:GetSkinName]
GunsmithHelperLogic.GetSkinName = function(itemID)
  local name = ItemConfigTool.GetItemName(itemID)
  local bSkin = GunsmithHelperLogic.GetIsSkin(itemID)
  if bSkin then
    return name
  end
  name = string.format(Module.Gunsmith.Config.Loc.GunsmithSkinBaseWeaponNameFormat, name)
  return name
end

-- Original source @GunsmithHelperLogic.lua, lines 25-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Helper.GunsmithHelperLogic][string:GetIsSkin]
GunsmithHelperLogic.GetIsSkin = function(itemID)
  local itemType = ItemHelperTool.GetMainTypeById(itemID)
  return itemType == EItemType.WeaponSkin
end

-- Original source @GunsmithHelperLogic.lua, lines 30-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Helper.GunsmithHelperLogic][string:GetPendantName]
GunsmithHelperLogic.GetPendantName = function(itemID)
  local name = ItemConfigTool.GetItemName(itemID)
  local bPendant = WeaponAssemblyTool.IsPendantPart(itemID)
  if bPendant then
    return name
  end
  name = string.format(Module.Gunsmith.Config.Loc.GunsmithSkinBaseWeaponName4PendantFormat, name)
  return name
end

-- Original source @GunsmithHelperLogic.lua, lines 40-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Helper.GunsmithHelperLogic][string:GetItemListNameStr]
GunsmithHelperLogic.GetItemListNameStr = function(itemIDs)
  local nameList = {}

  local function fcollect(itemID)
    local bIsVirtualPart = UAssembleWeaponDataLibrary.IsVirutalPartItem(itemID)
    if bIsVirtualPart then
      return
    end
    local name = ItemConfigTool.GetItemName(itemID)
    table.insert(nameList, tostring(name))
  end

  local itemsNameStr
  local bIsvalid = isvalid(itemIDs)
  if not bIsvalid then
    return itemsNameStr
  end
  for _, itemID in pairs(itemIDs) do
    fcollect(itemID)
  end
  if 0 < #nameList then
    itemsNameStr = table.concat(nameList, tostring(Module.FastEquip.Config.Loc.PartItemRemoveSplit))
  end
  return itemsNameStr
end

return GunsmithHelperLogic
