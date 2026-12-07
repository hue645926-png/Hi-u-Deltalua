-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.Mission.GunsmithMissionLogic
-- Debug sources: @GunsmithMissionLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithMissionLogic = {}

-- Original source @GunsmithMissionLogic.lua, lines 16-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Mission.GunsmithMissionLogic][string:UpdateMissionData]
GunsmithMissionLogic.UpdateMissionData = function()
  local bHasMission = GunsmithUIContextLogic.HasMission(groupID)
  local missionData = GunsmithUIContextLogic.GetMissionData()
  if not bHasMission then
    missionData:SetCanShowMission(false)
    return
  end
  local missionID = GunsmithUIContextLogic.GetMissionID()
  local weaponID = GunsmithUIContextLogic.GetItemID()
  local bCanShowMission, missiontitle, missionDes, missionRawItemIDList, missionObjective = Module.Quest:GetRelatedSubmitQuestInfoByMissionIDAndWeaponID(missionID, weaponID)
  missionData:SetMissionWeaponID(weaponID)
  missionData:SetCanShowMission(bCanShowMission)
  if not bCanShowMission then
    return
  end
  missionData:SetMissionTitle(missiontitle)
  missionData:SetMissionDes(missionDes)
  missionData:SetMissionRawItemIDList(missionRawItemIDList)
  missionData:SetMissionRawObjective(missionObjective)
end

-- Original source @GunsmithMissionLogic.lua, lines 44-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Mission.GunsmithMissionLogic][string:UpdateMissionEquippedAndUnequippedPartList]
GunsmithMissionLogic.UpdateMissionEquippedAndUnequippedPartList = function()
  local bCanShowMission = GunsmithUIContextLogic.CanShowMission()
  if not bCanShowMission then
    return
  end
  local missionRawItemIDList = GunsmithUIContextLogic.GetMissionRawItemIDList()
  local allEquippedPartItemID = GunsmithMissionLogic.GetWeaponDescAllItemID()
  local intersection, difference = WeaponAssemblyTool.GetArrayIntersectionAndDifference(missionRawItemIDList, allEquippedPartItemID)
  GunsmithUIContextLogic.SetEquippedPartItemIDList(intersection)
  GunsmithUIContextLogic.SetUnequippedPartItemIDList(difference)
  GunsmithMissionLogic.OnPostUpdateMissionEquippedAndUnequippedPartList()
end

-- Original source @GunsmithMissionLogic.lua, lines 59-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Mission.GunsmithMissionLogic][string:OnPostUpdateMissionEquippedAndUnequippedPartList]
GunsmithMissionLogic.OnPostUpdateMissionEquippedAndUnequippedPartList = function()
  local missionItemBase = GunsmithMissionLogic.GetMissionItemBase()
  Module.Gunsmith.Config.Events.evtGunsmithOnMissionEquippedAndUnequippedPartListRefresh:Invoke(missionItemBase)
end

-- Original source @GunsmithMissionLogic.lua, lines 64-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Mission.GunsmithMissionLogic][string:GetWeaponDescAllItemID]
GunsmithMissionLogic.GetWeaponDescAllItemID = function()
  local weaponDescription = GunsmithUIContextLogic.GetWeaponDescription4Frontend()
  local allEquippedPartItemID = WeaponAssemblyTool.GetAllEquippedPartItemIDs(weaponDescription)
  return allEquippedPartItemID
end

-- Original source @GunsmithMissionLogic.lua, lines 70-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Mission.GunsmithMissionLogic][string:GetMissionItemListUIData]
GunsmithMissionLogic.GetMissionItemListUIData = function(dataContainer)
  if dataContainer == nil then
    return
  end
  dataContainer:Reset()
  local missionRawItemIDList = GunsmithUIContextLogic.GetMissionRawItemIDList()
  if table.isempty(missionRawItemIDList) then
    logwarning("GunsmithMissionLogic.GetMissionItemListUIData -- missionRawItemIDList is nil !!!")
    return
  end
  local allEquippedPartItemIDList = GunsmithUIContextLogic.GetEquippedPartItemIDList()
  local count = {}
  if not table.isempty(allEquippedPartItemIDList) then
    for _, itemID in ipairs(allEquippedPartItemIDList) do
      count[itemID] = (count[itemID] or 0) + 1
    end
  end
  for _, itemID in ipairs(missionRawItemIDList) do
    if itemID and itemID ~= 0 then
      local missionItemUIData = dataContainer:Add()
      missionItemUIData:SetItemID(itemID)
      local bEquipped = false
      if count[itemID] and 0 < count[itemID] then
        bEquipped = true
        count[itemID] = count[itemID] - 1
      end
      missionItemUIData:SetIsEquipped(bEquipped)
    end
  end
  dataContainer:SortFromSortID()
end

-- Original source @GunsmithMissionLogic.lua, lines 106-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Mission.GunsmithMissionLogic][string:GetSocketMissionState]
GunsmithMissionLogic.GetSocketMissionState = function(socketData)
  if isinvalid(socketData) then
    return EGunsmithSceneSocketItemMissionState.Unknow
  end
  local missionRawItemIDList = GunsmithUIContextLogic.GetMissionRawItemIDList()
  if table.isempty(missionRawItemIDList) then
    return EGunsmithSceneSocketItemMissionState.Unknow
  end
  local equippedItemID = socketData:GetItemID()
  local validList = socketData:GetValidPartItemList()
  if table.isempty(validList) then
    logwarning("GunsmithMissionLogic.GetSocketMissionState socketData.ValidPartItemList is nil!!! SocketID: ", socketData:GetSocketID())
    return EGunsmithSceneSocketItemMissionState.Unknow
  end
  local intersection = {}
  local rawItemIDCount = {}
  local partItemIDCount = {}
  for _, itemID in pairs(missionRawItemIDList) do
    rawItemIDCount[itemID] = (rawItemIDCount[itemID] or 0) + 1
  end
  for _, itemID in pairs(validList) do
    local bVirtual = UAssembleWeaponDataLibrary.IsVirutalPartItem(itemID)
    if not bVirtual then
      partItemIDCount[itemID] = (partItemIDCount[itemID] or 0) + 1
    end
  end
  for itemID, num in pairs(rawItemIDCount) do
    if partItemIDCount[itemID] then
      for i = 1, math.min(num, partItemIDCount[itemID]) do
        table.insert(intersection, itemID)
      end
    end
  end
  if table.isempty(intersection) then
    return EGunsmithSceneSocketItemMissionState.Unknow
  end
  if equippedItemID and equippedItemID ~= 0 and table.contains(intersection, equippedItemID) then
    return EGunsmithSceneSocketItemMissionState.Right
  end

  local function IsArrayContained(array1, array2)
    if table.isempty(array2) then
      return true
    end
    if table.isempty(array1) then
      return false
    end
    local count1 = {}
    local count2 = {}
    for _, v in pairs(array1) do
      count1[v] = (count1[v] or 0) + 1
    end
    for _, v in pairs(array2) do
      count2[v] = (count2[v] or 0) + 1
    end
    for k, v in pairs(count2) do
      if not count1[k] or v > count1[k] then
        return false
      end
    end
    return true
  end

  local equippedPartItemIDList = GunsmithUIContextLogic.GetEquippedPartItemIDList()
  local bAlreadyEquipped = IsArrayContained(equippedPartItemIDList, intersection)
  if bAlreadyEquipped then
    return EGunsmithSceneSocketItemMissionState.Unknow
  end
  return EGunsmithSceneSocketItemMissionState.Red
end

-- Original source @GunsmithMissionLogic.lua, lines 200-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Mission.GunsmithMissionLogic][string:GetWeaponEquippedPartListAndUnequipPartList]
GunsmithMissionLogic.GetWeaponEquippedPartListAndUnequipPartList = function(missionRawItemIDList, weaponID, weaponGUID, groupID)
  local equippedPartItemIDList = GunsmithMissionLogic.GetWeaponEquippedpartItemIDList(weaponID, weaponGUID, groupID)
  return WeaponAssemblyTool.GetArrayIntersectionAndDifference(missionRawItemIDList, equippedPartItemIDList)
end

-- Original source @GunsmithMissionLogic.lua, lines 205-239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Mission.GunsmithMissionLogic][string:GetWeaponEquippedpartItemIDList]
GunsmithMissionLogic.GetWeaponEquippedpartItemIDList = function(weaponID, weaponGUID, groupID)
  groupID = setdefault(groupID, ESlotGroup.Player)
  local propinfo = GunsmithUIContextLogic.GetWeaponPropInfo(weaponID, weaponGUID, groupID)
  if table.isempty(propinfo) then
    return {}
  end
  local partItemIDList = {}
  local checkComponents

  local function checkComponent(component)
    if table.isempty(component) or table.isempty(component.prop_data) then
      return false
    end
    if component.prop_data.id == 0 or component.prop_data.gid == 0 then
      return false
    end
    if checkComponents then
      checkComponents(component.prop_data.components)
    end
    return true
  end

  function checkComponents(components)
    if not table.isempty(propinfo.components) then
      for _, component in pairs(components) do
        if checkComponent(component) then
          table.insert(partItemIDList, component.prop_data.id)
        end
      end
    end
  end

  checkComponents(propinfo.components)
  return partItemIDList
end

-- Original source @GunsmithMissionLogic.lua, lines 241-266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Mission.GunsmithMissionLogic][string:IsWeaponEquippedWithOneOfTargetComponents]
GunsmithMissionLogic.IsWeaponEquippedWithOneOfTargetComponents = function(partItemIDList, weaponDescription)
  if table.isempty(partItemIDList) then
    return false
  end
  if isinvalid(weaponDescription) then
    return false
  end
  local socketGUID2IDs = WeaponAssemblyTool.Desc_To_SocketGUID2IDs(weaponDescription)
  if table.isempty(socketGUID2IDs) then
    return false
  end
  local equippedPartItemIDs = {}
  for _, itemID in pairs(socketGUID2IDs) do
    equippedPartItemIDs[itemID] = true
  end
  for _, itemID in pairs(partItemIDList) do
    if equippedPartItemIDs[itemID] then
      return true
    end
  end
  return false
end

-- Original source @GunsmithMissionLogic.lua, lines 268-284.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Mission.GunsmithMissionLogic][string:GetMissionItemBase]
GunsmithMissionLogic.GetMissionItemBase = function()
  local missionItemBase = GunsmithUIContextLogic.GetMissionItemBase()
  local WeaponID = GunsmithUIContextLogic.GetItemID()
  local WeaponGUID = GunsmithUIContextLogic.GetGUID()
  missionItemBase:SetFakeIDs(WeaponID, WeaponGUID)
  local weaponDescription = GunsmithUIContextLogic.GetWeaponDescription4Frontend()
  missionItemBase:SetRawDescObjOnly(weaponDescription)
  local weaponFeature = missionItemBase:GetFeature(EFeatureType.Weapon)
  if isvalid(weaponFeature) then
    weaponFeature:SetRawDescObj(weaponDescription)
  end
  return missionItemBase
end

return GunsmithMissionLogic
