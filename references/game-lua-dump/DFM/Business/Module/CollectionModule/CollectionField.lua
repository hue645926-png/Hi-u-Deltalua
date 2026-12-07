-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CollectionModule.CollectionField
-- Debug sources: @CollectionField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CollectionField = {}

-- Original source @CollectionField.lua, lines 11-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:Ctor]
CollectionField.Ctor = function(self)
  self._selectedPos = -1
  self._selectedPropId = nil
  self._mainPanel = nil
  self._collectionTabInfo = {}
  self._sortMode = CollectionConfig.ECollectionSortMode.Default
  self._weaponListMap = nil
  self._boxPrizeMap = nil
  self._filterData = {}
  self._lastFilterData = {}
  self._weaponSkinSeasonIdList = nil
  self._pendantSeasonList = nil
  self._pendantSeasonMap = nil
  self._mysticalPendantSeasonList = nil
  self._weaponSkinList = nil
  self._mysticalWeaponSkinInstances = {}
  self._weaponIds = nil
  self._tempCabinetData = nil
  self._pendantThemeInfoList = nil
  self._itemID2ItemBase = {}
end

-- Original source @CollectionField.lua, lines 34-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:SetIsCollectionVar]
CollectionField.SetIsCollectionVar = function(self, bCollectionVar)
end

-- Original source @CollectionField.lua, lines 42-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:SetMainPanel]
CollectionField.SetMainPanel = function(self, mainPanel)
  self._mainPanel = mainPanel
end

-- Original source @CollectionField.lua, lines 45-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:GetMainPanel]
CollectionField.GetMainPanel = function(self)
  return self._mainPanel
end

-- Original source @CollectionField.lua, lines 56-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:OnClearField]
CollectionField.OnClearField = function(self)
  self._selectedPos = -1
  self._selectedPropId = nil
  self._weaponListMap = nil
  self._weaponSkinList = nil
  self._mysticalWeaponSkinInstances = {}
  self._weaponIds = nil
  self._tempCabinetData = nil
  self._pendantThemeInfoList = nil
end

-- Original source @CollectionField.lua, lines 69-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:OnDestroyField]
CollectionField.OnDestroyField = function(self)
end

-- Original source @CollectionField.lua, lines 72-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:GenTabInfo]
CollectionField.GenTabInfo = function(self)
  self._collectionTabInfo = {}
  local collectionTabConfig = CollectionConfig.CollectionTabConfig
  for id, rowInfo in pairs(collectionTabConfig) do
    if rowInfo.bHide ~= 1 and rowInfo.MainTabId > 0 and rowInfo.SubTabId == 0 then
      declare_if_nil(self._collectionTabInfo, rowInfo.MainTabId, {
        mainTabId = rowInfo.MainTabId,
        mainTabName = rowInfo.MainTabName,
        mainTabOrder = rowInfo.MainTabOrder,
        MainTabToMainTypes = rowInfo.MainTabToMainTypes,
        MainTabToSubTypes = rowInfo.MainTabToSubTypes,
        subTabList = {}
      })
    end
  end
  for id, rowInfo in pairs(collectionTabConfig) do
    if rowInfo.bHide ~= 1 and rowInfo.MainTabId > 0 and 0 < rowInfo.SubTabId and self._collectionTabInfo[rowInfo.MainTabId] then
      declare_if_nil(self._collectionTabInfo[rowInfo.MainTabId].subTabList, rowInfo.SubTabId, {
        subTabId = rowInfo.SubTabId,
        subTabName = rowInfo.SubTabName,
        subTabOrder = rowInfo.SubTabOrder,
        SubTabToMainTypes = rowInfo.SubTabToMainTypes,
        SubTabToSubTypes = rowInfo.SubTabToSubTypes
      })
    end
  end

  local function mainCompare(a, b)
    return a.mainTabOrder < b.mainTabOrder
  end

  self._collectionTabInfo = table.tolist(self._collectionTabInfo)
  table.sort(self._collectionTabInfo, mainCompare)

  local function subCompare(a, b)
    return a.subTabOrder < b.subTabOrder
  end

  for mainTab, info in pairs(self._collectionTabInfo) do
    info.subTabList = table.tolist(info.subTabList)
    table.sort(info.subTabList, subCompare)
  end
end

-- Original source @CollectionField.lua, lines 118-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:GetTabInfo]
CollectionField.GetTabInfo = function(self)
  return self._collectionTabInfo
end

-- Original source @CollectionField.lua, lines 123-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:SetSortMode]
CollectionField.SetSortMode = function(self, mode)
  self._sortMode = mode
end

-- Original source @CollectionField.lua, lines 127-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:GetSortMode]
CollectionField.GetSortMode = function(self)
  return self._sortMode
end

-- Original source @CollectionField.lua, lines 133-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:SetSelectedPos]
CollectionField.SetSelectedPos = function(self, pos)
  self._selectedPos = pos
end

-- Original source @CollectionField.lua, lines 137-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:GetSelectedPos]
CollectionField.GetSelectedPos = function(self)
  return self._selectedPos
end

-- Original source @CollectionField.lua, lines 141-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:SetSelectedPropId]
CollectionField.SetSelectedPropId = function(self, propId)
  self._selectedPropId = propId
end

-- Original source @CollectionField.lua, lines 145-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:GetSelectedPropId]
CollectionField.GetSelectedPropId = function(self)
  return self._selectedPropId
end

-- Original source @CollectionField.lua, lines 149-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:SetWeaponListMap]
CollectionField.SetWeaponListMap = function(self, weaponListMap)
  self._weaponListMap = weaponListMap
end

-- Original source @CollectionField.lua, lines 153-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:GetWeaponListMap]
CollectionField.GetWeaponListMap = function(self)
  return self._weaponListMap or {}
end

-- Original source @CollectionField.lua, lines 157-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:SetWeaponPresentListMap]
CollectionField.SetWeaponPresentListMap = function(self, weaponpresentListMap)
  self._weaponPresentListMap = weaponpresentListMap
end

-- Original source @CollectionField.lua, lines 161-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:GetWeaponPresentListMap]
CollectionField.GetWeaponPresentListMap = function(self)
  return self._weaponPresentListMap
end

-- Original source @CollectionField.lua, lines 165-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:SetBoxPrizeData]
CollectionField.SetBoxPrizeData = function(self, itemId, data)
  self._boxPrizeMap = setdefault(self._boxPrizeMap, {})
  self._boxPrizeMap[itemId] = data
end

-- Original source @CollectionField.lua, lines 170-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:GetBoxPrizeData]
CollectionField.GetBoxPrizeData = function(self, itemId)
  self._boxPrizeMap = setdefault(self._boxPrizeMap, {})
  return self._boxPrizeMap[itemId]
end

-- Original source @CollectionField.lua, lines 175-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:SetFilterData]
CollectionField.SetFilterData = function(self, key, data)
  self._filterData[key] = data
end

-- Original source @CollectionField.lua, lines 179-186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:GetFilterData]
CollectionField.GetFilterData = function(self, key)
  for keyName, data in pairs(self._filterData) do
    if keyName == key then
      return data
    end
  end
  return nil
end

-- Original source @CollectionField.lua, lines 188-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:SetLastFilterData]
CollectionField.SetLastFilterData = function(self, key, data)
  self._lastFilterData[key] = data
end

-- Original source @CollectionField.lua, lines 192-199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:GetLastFilterData]
CollectionField.GetLastFilterData = function(self, key)
  for keyName, data in pairs(self._lastFilterData) do
    if keyName == key then
      return data
    end
  end
  return nil
end

-- Original source @CollectionField.lua, lines 201-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:JumpBuyRecharge]
CollectionField.JumpBuyRecharge = function(self, nick)
  if nick == nil then
    local nick = self._nick
    self._nick = nil
    return nick
  end
  self._nick = nick
end

-- Original source @CollectionField.lua, lines 210-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:SetWeaponSkinSeasonIDList]
CollectionField.SetWeaponSkinSeasonIDList = function(self, seasonIdList)
  self._weaponSkinSeasonIdList = seasonIdList
end

-- Original source @CollectionField.lua, lines 214-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:GetWeaponSkinSeasonIDList]
CollectionField.GetWeaponSkinSeasonIDList = function(self)
  return self._weaponSkinSeasonIdList
end

-- Original source @CollectionField.lua, lines 218-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:SetPendantSeasonList]
CollectionField.SetPendantSeasonList = function(self, seasonIdList)
  self._pendantSeasonList = seasonIdList
end

-- Original source @CollectionField.lua, lines 222-224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:GetPendantSeasonList]
CollectionField.GetPendantSeasonList = function(self)
  return self._pendantSeasonList
end

-- Original source @CollectionField.lua, lines 226-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:SetPendantSeasonMap]
CollectionField.SetPendantSeasonMap = function(self, seasonIdMap)
  self._pendantSeasonMap = seasonIdMap
end

-- Original source @CollectionField.lua, lines 230-232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:GetPendantSeasonMap]
CollectionField.GetPendantSeasonMap = function(self)
  return self._pendantSeasonMap
end

-- Original source @CollectionField.lua, lines 234-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:SetMysticalPendantSeasonList]
CollectionField.SetMysticalPendantSeasonList = function(self, seasonIdList)
  self._mysticalPendantSeasonList = seasonIdList
end

-- Original source @CollectionField.lua, lines 238-240.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:GetMysticalPendantSeasonList]
CollectionField.GetMysticalPendantSeasonList = function(self)
  return self._mysticalPendantSeasonList
end

-- Original source @CollectionField.lua, lines 243-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:SetSkinList]
CollectionField.SetSkinList = function(self, skinList)
  self._weaponSkinList = skinList
end

-- Original source @CollectionField.lua, lines 247-249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:GetSkinList]
CollectionField.GetSkinList = function(self)
  return self._weaponSkinList or {}
end

-- Original source @CollectionField.lua, lines 251-253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:ClearMysticalSkinInstanceList]
CollectionField.ClearMysticalSkinInstanceList = function(self)
  self._mysticalWeaponSkinInstances = {}
end

-- Original source @CollectionField.lua, lines 255-259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:SetMysticalSkinInstanceList]
CollectionField.SetMysticalSkinInstanceList = function(self, skinId, instances)
  if skinId then
    self._mysticalWeaponSkinInstances[skinId] = instances
  end
end

-- Original source @CollectionField.lua, lines 261-266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:GetMysticalSkinInstanceList]
CollectionField.GetMysticalSkinInstanceList = function(self, skinId)
  if skinId then
    return self._mysticalWeaponSkinInstances[skinId] or {}
  end
  return {}
end

-- Original source @CollectionField.lua, lines 268-270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:GetAllMysticalSkinInstanceList]
CollectionField.GetAllMysticalSkinInstanceList = function(self)
  return self._mysticalWeaponSkinInstances or {}
end

-- Original source @CollectionField.lua, lines 272-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:SetWeaponIDList]
CollectionField.SetWeaponIDList = function(self, weaponIds)
  self._weaponIds = weaponIds or {}
end

-- Original source @CollectionField.lua, lines 276-278.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:GetWeaponIDList]
CollectionField.GetWeaponIDList = function(self)
  return self._weaponIds or {}
end

-- Original source @CollectionField.lua, lines 280-282.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:SetTempCabinetData]
CollectionField.SetTempCabinetData = function(self, cabinetData)
  self._tempCabinetData = cabinetData
end

-- Original source @CollectionField.lua, lines 284-286.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:GetTempCabinetData]
CollectionField.GetTempCabinetData = function(self)
  return self._tempCabinetData
end

-- Original source @CollectionField.lua, lines 288-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:SetPendantThemeInfoList]
CollectionField.SetPendantThemeInfoList = function(self, themeInfoList)
  self._pendantThemeInfoList = themeInfoList
end

-- Original source @CollectionField.lua, lines 292-294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:GetPendantThemeInfoList]
CollectionField.GetPendantThemeInfoList = function(self)
  return self._pendantThemeInfoList
end

-- Original source @CollectionField.lua, lines 296-302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionField][string:GetItemBaseByID]
CollectionField.GetItemBaseByID = function(self, itemID)
  if not self._itemID2ItemBase[itemID] then
    self._itemID2ItemBase[itemID] = ItemBase:NewIns(itemID)
  end
  return self._itemID2ItemBase[itemID]
end

return CollectionField
