-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.WeaponAssemblyModule.Logic.Skin.WeaponSkinMainLogic
-- Debug sources: @WeaponSkinMainLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WeaponSkinMainLogic = {}

-- Original source @WeaponSkinMainLogic.lua, lines 17-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.Skin.WeaponSkinMainLogic][string:GetWeapinSkinMainItemUIDatas]
WeaponSkinMainLogic.GetWeapinSkinMainItemUIDatas = function(self, weapon, weaponDesc)
  local itemUIDatas = {}
  if weapon == nil then
    return itemUIDatas
  end
  local weaponPropInfo = weapon:GetRawPropInfo()
  if weaponPropInfo == nil then
    return itemUIDatas
  end
  local equippedSkinID = weapon:Get_PropInfo_Weapon_SkinID()
  local weaponItemUIData = WeaponSkinMainItemUIData:NewIns(weapon)
  weaponItemUIData:SetEquipped(equippedSkinID == 0)
  weaponItemUIData:SetModuleDesc(weaponDesc)
  itemUIDatas[1] = weaponItemUIData
  local weaponSkins = Server.CollectionServer:GetOwnedWeaponSkins()
  if not isvalid(weaponSkins) then
    return itemUIDatas
  end
  for key, item in pairs(weaponSkins) do
    self:_ProcessOnCollectionItemUIData(weapon, item, itemUIDatas, equippedSkinID, weaponDesc)
  end
  if 1 < #itemUIDatas then
    table.sort(itemUIDatas, self._SortFunctionOnCollectionItemUIData)
  end
  for index, value in ipairs(itemUIDatas) do
    value:SetIndex(index)
  end
  return itemUIDatas
end

-- Original source @WeaponSkinMainLogic.lua, lines 57-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.Skin.WeaponSkinMainLogic][string:GetWeapinSkinMainItemUIDatasFromUIContext]
WeaponSkinMainLogic.GetWeapinSkinMainItemUIDatasFromUIContext = function(self)
  local itemUIDatas = {}
  local weaponID = WeaponUIContextLogic.GetWeaponID()
  local weaponDesc = WeaponUIContextLogic.GetWeaponDesc()
  local equippedSkinID = WeaponUIContextLogic.GetWeaponSkinID()
  self:_ProcessOnCollectionBaseWeaponUIData(itemUIDatas, equippedSkinID)
  local weaponSkins = Server.CollectionServer:GetOwnedWeaponSkins()
  if not isvalid(weaponSkins) then
    return itemUIDatas
  end
  for key, item in pairs(weaponSkins) do
    self:_ProcessOnCollectionItemUIData(weaponID, item, itemUIDatas, equippedSkinID, weaponDesc)
  end
  if 1 < #itemUIDatas then
    table.sort(itemUIDatas, self._SortFunctionOnCollectionItemUIData)
  end
  for index, value in ipairs(itemUIDatas) do
    value:SetIndex(index)
  end
  return itemUIDatas
end

-- Original source @WeaponSkinMainLogic.lua, lines 84-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.Skin.WeaponSkinMainLogic][string:GetWeapinSkinMainFancyItemUIDatasFromUIContext]
WeaponSkinMainLogic.GetWeapinSkinMainFancyItemUIDatasFromUIContext = function(colorContainer, funcContainer)
  if colorContainer == nil or funcContainer == nil then
    return
  end
  colorContainer:Reset()
  funcContainer:Reset()
  local skinID = WeaponUIContextLogic.GetWeaponSkinIDFromPreview()
  local datas = WeaponSkinMainLogic.GetFancyColorIDsFromSkinID(skinID)
  local skinInfo = WeaponUIContextLogic.GetWeaponSkinInfo()
  for _, value in ipairs(datas) do
    WeaponSkinMainLogic._ProcessOnCollectionFancyItemUIData(value, colorContainer, funcContainer, skinInfo)
  end
end

-- Original source @WeaponSkinMainLogic.lua, lines 102-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.Skin.WeaponSkinMainLogic][string:GetFancyItemEquipped]
WeaponSkinMainLogic.GetFancyItemEquipped = function(weaponSkinInfo, itemID)
  if weaponSkinInfo == nil then
    return false
  end
  if weaponSkinInfo.color == itemID then
    return true
  end
  for _, id in ipairs(weaponSkinInfo.funcs) do
    if id == itemID then
      return true
    end
  end
  return false
end

-- Original source @WeaponSkinMainLogic.lua, lines 119-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.Skin.WeaponSkinMainLogic][string:GetFancyItemLocked]
WeaponSkinMainLogic.GetFancyItemLocked = function(weaponSkinInfo, itemID)
  if itemID == 0 then
    return false
  end
  if weaponSkinInfo == nil then
    return true
  end
  for _, id in ipairs(weaponSkinInfo.unlocked_funcs) do
    if id == itemID then
      return false
    end
  end
  return true
end

-- Original source @WeaponSkinMainLogic.lua, lines 136-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.Skin.WeaponSkinMainLogic][string:ContainsFancyColorIDs]
WeaponSkinMainLogic.ContainsFancyColorIDs = function(skinID)
  local ids = WeaponSkinMainLogic.GetFancyColorIDsFromSkinID(skinID)
  if ids == nil then
    return false
  end
  for _, value in ipairs(ids) do
    if value.FancyColorID ~= 0 then
      return true
    end
  end
  return false
end

-- Original source @WeaponSkinMainLogic.lua, lines 149-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.Skin.WeaponSkinMainLogic][string:GetFancyColorIDsFromSkinID]
WeaponSkinMainLogic.GetFancyColorIDsFromSkinID = function(skinID)
  local dataTable = Facade.TableManager:GetTable("WeaponSkin/WeaponFancyColorSkinTable")
  local datas = {}
  for key, value in pairs(dataTable) do
    local id = tonumber(value.SkinId)
    if id == 0 or id == skinID then
      table.insert(datas, value)
    end
  end
  return datas
end

-- Original source @WeaponSkinMainLogic.lua, lines 166-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.Skin.WeaponSkinMainLogic][string:GetPBWeaponApplySkinCmdFromMainUIData]
WeaponSkinMainLogic.GetPBWeaponApplySkinCmdFromMainUIData = function(self, skinID, bApplyAll)
  local weaponID = WeaponUIContextLogic.GetWeaponID()
  local weaponGUID = WeaponUIContextLogic.GetWeaponGUID()
  local bagID = WeaponUIContextLogic.GetBagID()
  local commond = pb.WeaponApplySkinCmd:New()
  commond.weapon_id = weaponID
  commond.weapon_gid = weaponGUID
  commond.skin_id = skinID
  commond.apply_all = bApplyAll
  commond.bag_id = bagID
  local dataType = 0
  local bMPSlotGroup = WeaponUIContextLogic.GetIsMPSlotGroup()
  if bMPSlotGroup then
    dataType = 1
  end
  return commond, dataType
end

-- Original source @WeaponSkinMainLogic.lua, lines 188-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.Skin.WeaponSkinMainLogic][string:IsWeaponContainsSkinID]
WeaponSkinMainLogic.IsWeaponContainsSkinID = function(self, weaponID, skinID)
  local skinConfig = Module.WeaponAssembly.Config.WeaponSkinDataTable[tostring(skinID)]
  if skinConfig == nil then
    return false
  end
  local contains = skinConfig.BaseWeaponId == weaponID
  return contains
end

-- Original source @WeaponSkinMainLogic.lua, lines 198-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.Skin.WeaponSkinMainLogic][string:_ProcessOnCollectionBaseWeaponUIData]
WeaponSkinMainLogic.ProcessOnCollectionBaseWeaponUIData = function(self, collections, equippedSkinID)
  local weaponID = WeaponUIContextLogic.GetWeaponID()
  local weaponDesc = WeaponUIContextLogic.GetWeaponDesc()
  local item = ItemBase:NewIns(weaponID)
  local itemUIData = WeaponSkinMainItemUIData:NewIns(item, weaponDesc)
  itemUIData:SetEquipped(equippedSkinID == 0)
  itemUIData:SetModuleDesc(weaponDesc)
  table.insert(collections, itemUIData)
end

-- Original source @WeaponSkinMainLogic.lua, lines 208-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.Skin.WeaponSkinMainLogic][string:_ProcessOnCollectionItemUIData]
WeaponSkinMainLogic.ProcessOnCollectionItemUIData = function(self, weaponID, item, collections, equippedSkinID, weaponDesc)
  if item == nil then
    return
  end
  local skinID = item.id
  local matched = self:IsWeaponContainsSkinID(weaponID, skinID)
  if not matched then
    return
  end
  local itemUIData = WeaponSkinMainItemUIData:NewIns(item, weaponDesc)
  itemUIData:SetEquipped(skinID == equippedSkinID)
  itemUIData:SetModuleDesc(weaponDesc)
  table.insert(collections, itemUIData)
end

-- Original source @WeaponSkinMainLogic.lua, lines 225-247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.Skin.WeaponSkinMainLogic][string:_ProcessOnCollectionFancyItemUIData]
WeaponSkinMainLogic.ProcessOnCollectionFancyItemUIData = function(item, colorContainer, funcContainer, skinInfo)
  if item == nil then
    return
  end
  local uiData
  local type = item.FuncType
  if type == EWeaponSkinFancyItemType.Color then
    uiData = colorContainer:Add()
  else
    uiData = funcContainer:Add()
  end
  local itemID = item.FancyColorID
  uiData:SetData(item)
  uiData:SetID(itemID)
  local bEquipped = WeaponSkinMainLogic.GetFancyItemEquipped(skinInfo, itemID)
  uiData:SetEquipped(bEquipped)
  local bLocked = WeaponSkinMainLogic.GetFancyItemLocked(skinInfo, itemID)
  uiData:SetLocked(bLocked)
end

-- Original source @WeaponSkinMainLogic.lua, lines 249-259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.Skin.WeaponSkinMainLogic][string:_SortFunctionOnCollectionItemUIData]
WeaponSkinMainLogic.SortFunctionOnCollectionItemUIData = function(lhs, rhs)
  if lhs.bEquipped ~= rhs.bEquipped then
    return lhs.bEquipped
  end
  if lhs.bIsWeapon ~= rhs.bIsWeapon then
    return lhs.bIsWeapon
  end
  return lhs.id < rhs.id
end

return WeaponSkinMainLogic
