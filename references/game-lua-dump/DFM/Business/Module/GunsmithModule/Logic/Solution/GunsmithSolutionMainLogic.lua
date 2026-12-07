-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic
-- Debug sources: @GunsmithSolutionMainLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithSolutionMainLogic = {}

-- Original source @GunsmithSolutionMainLogic.lua, lines 34-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:OpenMainUI]
GunsmithSolutionMainLogic.OpenMainUI = function(uiParam)
  Module.Gunsmith:OpenStackUIWithParam(UIName2ID.GunsmithSolutionMainUI, uiParam)
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 38-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:OpenSaveConfirmUI]
GunsmithSolutionMainLogic.OpenSaveConfirmUI = function()
  Facade.UIManager:AsyncShowUI(UIName2ID.GunsmithSolutionSaveConfirmUI, nil, nil)
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 42-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:OpenSolutionShareUI]
GunsmithSolutionMainLogic.OpenSolutionShareUI = function(shareUIParam)
  local bIsValid = isvalid(shareUIParam)
  if not bIsValid then
    logerror("GunsmithSolutionMainLogic.OpenSolutionShareUI shareUIParam is invalid")
    return
  end
  Facade.UIManager:AsyncShowUI(UIName2ID.GunsmithSolutionShareUI, nil, nil, shareUIParam)
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 52-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:OpenSolutionSynchronizationUI]
GunsmithSolutionMainLogic.OpenSolutionSynchronizationUI = function()
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 57-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:GetMainListItemUIDatas]
GunsmithSolutionMainLogic.GetMainListItemUIDatas = function(dataContainer)
  dataContainer:Reset()
  GunsmithSolutionMainLogic._InternalGetLocalData(dataContainer)
  GunsmithSolutionMainLogic._InternalGetServerData(dataContainer)
  GunsmithSolutionMainLogic._InternalGetSystemRecommendData(dataContainer)
  GunsmithSolutionMainLogic._InternalGetOperatorData(dataContainer)
  GunsmithSolutionMainLogic._InternalGetMicroCommunityData(dataContainer)
  dataContainer:SortFromSortID()
  GunsmithSolutionMainLogic._InternalAddTitleText(dataContainer)
  GunsmithSolutionMainLogic._InternalAddFirstFlag(dataContainer)
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 73-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:GetMainListItemUIFilterDatas]
GunsmithSolutionMainLogic.GetMainListItemUIFilterDatas = function(dataContainer)
  if not IsHD() then
    return
  end
  dataContainer:Reset()
  GunsmithSolutionMainLogic._InternalGetLocalData(dataContainer)
  GunsmithSolutionMainLogic._InternalGetServerData(dataContainer)
  GunsmithSolutionMainLogic._InternalGetBlueprintData(dataContainer)
  dataContainer:SortFromSortID()
  GunsmithSolutionMainLogic._InternalAddTitleText(dataContainer)
  GunsmithSolutionMainLogic._InternalAddFirstFlag(dataContainer)
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 90-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:_InternalAddTitleText]
GunsmithSolutionMainLogic.InternalAddTitleText = function(dataContainer)
  local count = dataContainer:GetCount()
  if count < 1 then
    return
  end
  local lastFlag, curFlag, text
  for i = 1, count do
    local itemUIData = dataContainer:Get(i)
    curFlag = itemUIData:GetFlag()
    if lastFlag == nil or lastFlag ~= curFlag then
      itemUIData:SetIsShowHeader(true)
      text = GunsmithSolutionMainLogic._GetHeaderTitleText(curFlag - 1)
      itemUIData:SetHeaderText(text)
      lastFlag = curFlag
    end
  end
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 111-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:_GetHeaderTitleText]
GunsmithSolutionMainLogic.GetHeaderTitleText = function(flag)
  local title
  if flag == EGunsmithCommonDataFlag.OneTitle then
    title = Module.Gunsmith.Config.Loc.GunsmithSolutionMainTabTitle4Local
  elseif flag == EGunsmithCommonDataFlag.SecondTitle then
    title = Module.Gunsmith.Config.Loc.GunsmithSolutionMainTabTitle4Server
  elseif flag == EGunsmithCommonDataFlag.ThirdTitle then
    title = Module.Gunsmith.Config.Loc.GunsmithSolutionMainTabTitle4Suggestion
  elseif flag == EGunsmithCommonDataFlag.FourthTitle then
    title = Module.Gunsmith.Config.Loc.GunsmithSolutionMainTabTitle4Blueprint
  elseif flag == EGunsmithCommonDataFlag.FifthTitle then
    title = Module.Gunsmith.Config.Loc.GunsmithSolutionMainTabTitle4Operator
  elseif flag == EGunsmithCommonDataFlag.SixthTitle then
    title = Module.Gunsmith.Config.Loc.GunsmithSolutionMainTabTitle4MicroCommunity
  end
  return title
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 129-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:GetConfirmItemUIDatas]
GunsmithSolutionMainLogic.GetConfirmItemUIDatas = function(dataContainer)
  dataContainer:Reset()
  GunsmithSolutionMainLogic._InternalGetServerDataNoRoot(dataContainer)
  GunsmithSolutionMainLogic._InternalGetServerDefaultData(dataContainer)
  GunsmithSolutionMainLogic.SetIsSave4Frontend(dataContainer)
  dataContainer:SortFromSortID()
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 139-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:_InternalAddFirstFlag]
GunsmithSolutionMainLogic.InternalAddFirstFlag = function(dataContainer)
  local count = dataContainer:GetCount()
  if count < 1 then
    return
  end
  local itemUIData = dataContainer:Get(1)
  itemUIData:SetIsFirst(true)
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 150-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:SetIsSave4Frontend]
GunsmithSolutionMainLogic.SetIsSave4Frontend = function(dataContainer)
  local count = dataContainer:GetCount()
  if count < 1 then
    logerror("GunsmithSolutionMainLogic.SetIsSave4Frontend --- dataContainer count must be %d!!!", Module.Gunsmith.Config.Const.GUNSMITH_SOLUTION_SERVER_MAX_COUNT)
    return
  end
  for i = 1, count do
    local data = dataContainer:Get(i)
    data:SetSave4Frontend()
  end
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 162-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:CSWAssemblyUpdateDesignReq]
GunsmithSolutionMainLogic.CSWAssemblyUpdateDesignReq = function(name, itemUIData, bIsDelete)
  if itemUIData == nil then
    LuaGlobalEvents.evtServerShowTip:Invoke(Module.Gunsmith.Config.Loc.GunsmithSolutionSaveErrorTips)
    logerror("GunsmithSolutionMainLogic.CSWAssemblyUpdateDesignReq --- itemUIData is nil!!!")
    return
  end
  local bIsDefault = itemUIData:GetIsDefault()
  local propinfo = itemUIData:GetPropInfo()
  local bIsSave4Frontend = itemUIData:GetIsSave4Frontend()
  if propinfo == nil and bIsDefault or bIsSave4Frontend then
    local description = GunsmithUIContextLogic.GetWeaponDescription4Frontend()
    propinfo = WeaponAssemblyTool.Desc_To_PropInfo(description)
  end
  if propinfo == nil then
    LuaGlobalEvents.evtServerShowTip:Invoke(Module.Gunsmith.Config.Loc.GunsmithSolutionSaveErrorTips)
    logerror("GunsmithSolutionMainLogic.CSWAssemblyUpdateDesignReq --- propinfo is nil!!!, bIsDefault: ", bIsDefault, ", bIsSave4Frontend: ", bIsSave4Frontend)
    return
  end
  propinfo = GunsmithSolutionMainLogic.ClearPropInfoGUIDsForSolution(propinfo)
  local index = itemUIData:GetIndex()
  local slotGroupID = GunsmithUIContextLogic.GetGroupID()
  local data_type = GunsmithUIContextLogic.GetSolutionWAssemblyType(slotGroupID)
  Server.GunsmithServer:CSWAssemblyUpdateDesignReq(name, propinfo, index, data_type, bIsDelete)
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 191-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:ClearPropInfoGUIDsForSolution]
GunsmithSolutionMainLogic.ClearPropInfoGUIDsForSolution = function(propinfo)
  propinfo = GunsmithSolutionMainLogic._InternalResetSkinInfo(propinfo)
  propinfo = GunsmithSolutionMainLogic._InternalResetPendantInfo(propinfo)
  propinfo = GunsmithSolutionMainLogic._InternalResetPartGUIDFromPropInfo(propinfo)
  propinfo = GunsmithSolutionMainLogic._InternalResetPropInfo(propinfo)
  return propinfo
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 204-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:_InternalResetSkinInfo]
GunsmithSolutionMainLogic.InternalResetSkinInfo = function(propInfo)
  return WeaponAssemblyTool.ResetSkinInfo(propInfo)
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 209-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:_InternalResetPendantInfo]
GunsmithSolutionMainLogic.InternalResetPendantInfo = function(propInfo)
  propInfo = WeaponAssemblyTool.ResetPendantInfo(propInfo)
  return propInfo
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 215-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:_InternalResetPartGUIDFromPropInfo]
GunsmithSolutionMainLogic.InternalResetPartGUIDFromPropInfo = function(propInfo)
  return WeaponAssemblyTool.RemovePropInfoGID(propInfo)
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 220-222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:_InternalResetPropInfo]
GunsmithSolutionMainLogic.InternalResetPropInfo = function(propInfo)
  return WeaponAssemblyTool.ResetPropInfo(propInfo)
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 224-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:_InternalResetPartFromWeaponDescription]
GunsmithSolutionMainLogic.InternalResetPartFromWeaponDescription = function(weaponDescription)
  weaponDescription = GunsmithSolutionMainLogic._InternalResetPartGUIDFromWeaponDescription(weaponDescription)
  weaponDescription = GunsmithSolutionMainLogic._InternalResetPartBindInfoFromWeaponDescription(weaponDescription)
  return weaponDescription
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 230-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:_InternalResetPartGUIDFromWeaponDescription]
GunsmithSolutionMainLogic.InternalResetPartGUIDFromWeaponDescription = function(weaponDescription)
  local function fIter(weaponDesc, socketGUID)
    GPModularWeaponDescLogic.SetPartNodeGUID(weaponDesc, socketGUID, 0)
  end

  weaponDescription = GunsmithSolutionMainLogic._InternalIterPartNodeFromWeaponDescription(weaponDescription, fIter)
  return weaponDescription
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 238-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:_InternalResetPartBindInfoFromWeaponDescription]
GunsmithSolutionMainLogic.InternalResetPartBindInfoFromWeaponDescription = function(weaponDescription)
  local function fIter(weaponDesc, socketGUID)
    GPModularWeaponDescLogic.SetPartNodeBindType(weaponDesc, socketGUID, 1)
    
    GPModularWeaponDescLogic.SetPartNodeBindPlayerId(weaponDesc, socketGUID, 0)
  end

  weaponDescription = GunsmithSolutionMainLogic._InternalIterPartNodeFromWeaponDescription(weaponDescription, fIter)
  return weaponDescription
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 247-276.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:_InternalIterPartNodeFromWeaponDescription]
GunsmithSolutionMainLogic.InternalIterPartNodeFromWeaponDescription = function(weaponDescription, fIter)
  local socketGUID2IDs = WeaponAssemblyTool.Desc_To_SocketGUID2IDs(weaponDescription)
  if table.isempty(socketGUID2IDs) then
    return weaponDescription
  end
  local invalid_socket_guid = G_GUNSMITH.SOCKET_GUID_INVALID

  local function fIterPartNode(socketGUID, itemID)
    if socketGUID == invalid_socket_guid then
      return
    end
    if itemID == 0 then
      return
    end
    local bVirutal = UAssembleWeaponDataLibrary.IsVirutalPartItem(itemID)
    if bVirutal then
      return
    end
    if fIter then
      fIter(weaponDescription, socketGUID)
    end
  end

  for socketGUID, itemID in pairs(socketGUID2IDs) do
    fIterPartNode(socketGUID, itemID)
  end
  return weaponDescription
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 278-300.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:_InternalGetLocalData]
GunsmithSolutionMainLogic.InternalGetLocalData = function(dataContainer, nameStr, bIsEquipped, bIsDefault, weaponDesc)
  nameStr = setdefault(nameStr, Module.Gunsmith.Config.Loc.GunsmithSolutionMainTabTitle4Local)
  bIsEquipped = setdefault(bIsEquipped, true)
  bIsDefault = setdefault(bIsDefault, false)
  local itemUIData = dataContainer:Add()
  itemUIData:SetGroupID(EGunsmithSolutionGroup.Local, 0)
  itemUIData:SetName(nameStr)
  local weaponDescription4Frontend = weaponDesc
  local bIsValid = isvalid(weaponDescription4Frontend)
  if not bIsValid then
    weaponDescription4Frontend = GunsmithUIContextLogic.GetWeaponDescription4Frontend()
  end
  weaponDescription4Frontend = GunsmithSolutionMainLogic._InternalResetPartFromWeaponDescription(weaponDescription4Frontend)
  itemUIData:SetWeaponDescription(weaponDescription4Frontend)
  itemUIData:SetEquipped(bIsEquipped)
  if bIsDefault then
    itemUIData:SetDefault()
  end
  itemUIData:SetFlag(EGunsmithCommonDataFlag.OneEntity)
  GunsmithSolutionMainLogic.SetExpiredData(weaponDescription4Frontend, itemUIData)
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 302-324.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:_InternalGetBlueprintData]
GunsmithSolutionMainLogic.InternalGetBlueprintData = function(dataContainer)
  local weaponID = GunsmithUIContextLogic.GetItemID()
  local bContains, skins = WeaponHelperTool.GetWeaponSkinIDs(weaponID)
  if not bContains or table.isempty(skins) then
    return
  end
  table.sort(skins, function(skinIDA, skinIDB)
    local qualityA = ItemConfigTool.GetItemQuality(skinIDA)
    local qualityB = ItemConfigTool.GetItemQuality(skinIDB)
    if qualityA == qualityB then
      return skinIDB < skinIDA
    end
    return qualityA > qualityB
  end)
  for index, value in ipairs(skins) do
    GunsmithSolutionMainLogic._InternalGetBlueprintItemData(dataContainer, index, value)
  end
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 326-349.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:_InternalGetBlueprintItemData]
GunsmithSolutionMainLogic.InternalGetBlueprintItemData = function(dataContainer, index, skinID)
  local bUnlocked = Server.CollectionServer:IsOwnedWeaponSkin(skinID)
  if not bUnlocked then
    return
  end
  local groupID = EGunsmithSolutionGroup.Blueprint
  local itemUIData = dataContainer:Add()
  local name = ItemConfigTool.GetItemName(skinID)
  itemUIData:SetName(name)
  local weaponDescription = GunsmithSolutionMainLogic.GetWeaponDescriptionFromSkinIDWithoutPartGUID(skinID)
  weaponDescription = GunsmithSolutionMainLogic._InternalGetMysticalData4Skin(weaponDescription, skinID)
  itemUIData:SetWeaponDescription(weaponDescription)
  itemUIData:SetGroupID(groupID, index)
  itemUIData:SetLocked(not bUnlocked)
  itemUIData:SetFlag(EGunsmithCommonDataFlag.FourthEntity)
  GunsmithSolutionMainLogic.SetForbidData(weaponDescription, itemUIData)
  GunsmithSolutionMainLogic.SetExpiredData(weaponDescription, itemUIData)
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 351-355.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:GetWeaponDescriptionFromSkinIDWithoutPartGUID]
GunsmithSolutionMainLogic.GetWeaponDescriptionFromSkinIDWithoutPartGUID = function(skinID)
  local weaponDescription = WeaponHelperTool.GetWeaponDescriptionFromSkinID(skinID)
  weaponDescription = GunsmithSolutionMainLogic._InternalResetPartGUIDFromWeaponDescription(weaponDescription)
  return weaponDescription
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 357-387.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:_InternalGetMysticalData4Skin]
GunsmithSolutionMainLogic.InternalGetMysticalData4Skin = function(weaponDescription, skinID)
  local map = Server.CollectionServer:GetWeaponMysticalSkinInfosFromSkinID(skinID)
  if map == nil then
    return weaponDescription
  end
  local bestSkinGUID
  local gainedTime = 0
  for guid, itemBase in pairs(map) do
    local propInfo
    if isvalid(itemBase) then
      propInfo = itemBase:GetRawPropInfo()
    end
    if propInfo and propInfo.gained_time and gainedTime < propInfo.gained_time then
      bestSkinGUID = guid
      gainedTime = propInfo.gained_time
    end
  end
  local bestPropInfo = Server.CollectionServer:GetCollectionPropById(skinID, bestSkinGUID)
  if bestPropInfo == nil then
    return weaponDescription
  end
  local fWeaponSkinInfoParam = WeaponAssemblyTool.GetNewPbWeaponSkinInfoParam()
  fWeaponSkinInfoParam = WeaponAssemblyTool.SetPBMysticalSkinInfo2PbWeaponSkinInfoParam(bestPropInfo.mystical_skin_data, fWeaponSkinInfoParam)
  fWeaponSkinInfoParam.SkinId = setdefault(skinID, 0)
  fWeaponSkinInfoParam.SkinGid = setdefault(bestSkinGUID, 0)
  GPModularWeaponDescLogic.SetSkinFromPbWeaponSkinInfoParam(weaponDescription, fWeaponSkinInfoParam)
  return weaponDescription
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 389-391.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:_InternalGetServerData]
GunsmithSolutionMainLogic.InternalGetServerData = function(dataContainer, weaponID, slotGroupID, fCompareSolution)
  GunsmithSolutionMainLogic._InternalGetServerDataNoRoot(dataContainer, weaponID, slotGroupID, fCompareSolution)
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 393-405.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:_InternalGetServerDataNoRoot]
GunsmithSolutionMainLogic.InternalGetServerDataNoRoot = function(dataContainer, weaponID, slotGroupID, fCompareSolution, bAddForbidData)
  weaponID = weaponID or GunsmithUIContextLogic.GetItemID()
  slotGroupID = GunsmithUIContextLogic.ResolveSolutionStorageGroupID(slotGroupID)
  local solutionData = Server.GunsmithServer:GetDataStore():GetSolutionDataItems(slotGroupID, weaponID)
  if solutionData == nil then
    return
  end
  for _, value in pairs(solutionData) do
    local name, propinfo, data_index = value:GetData()
    GunsmithSolutionMainLogic._InternalGetServerItemData(dataContainer, data_index, data_index, name, propinfo, fCompareSolution, bAddForbidData)
  end
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 407-429.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:_InternalGetServerItemData]
GunsmithSolutionMainLogic.InternalGetServerItemData = function(dataContainer, index, data_index, name, propinfo, fCompareSolution, bAddForbidData)
  bAddForbidData = setdefault(bAddForbidData, true)
  local groupID = EGunsmithSolutionGroup.Server
  local itemUIData = dataContainer:Add()
  itemUIData:SetName(name)
  local weaponDescription = WeaponAssemblyTool.PropInfo_To_Desc(propinfo)
  itemUIData:SetWeaponDescription(weaponDescription, propinfo)
  local bEquipped = false
  if fCompareSolution then
    bEquipped = fCompareSolution(weaponDescription)
  else
    bEquipped = GunsmithSolutionMainLogic.CompareSolutionDescription(weaponDescription)
  end
  itemUIData:SetEquipped(bEquipped)
  itemUIData:SetGroupID(groupID, index)
  itemUIData:SetIndex(data_index)
  itemUIData:SetFlag(EGunsmithCommonDataFlag.SecondEntity)
  if bAddForbidData then
    GunsmithSolutionMainLogic.SetForbidData(weaponDescription, itemUIData)
  end
  GunsmithSolutionMainLogic.SetExpiredData(weaponDescription, itemUIData)
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 431-452.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:_InternalGetServerDefaultData]
GunsmithSolutionMainLogic.InternalGetServerDefaultData = function(dataContainer)
  local count = dataContainer:GetCount()
  local max = Module.Gunsmith.Config.Const.GUNSMITH_SOLUTION_SERVER_MAX_COUNT
  local offset = max - count
  if offset <= 0 then
    return
  end
  local cache = {}
  for i = 1, count do
    local data = dataContainer:Get(i)
    local index = data:GetIndex()
    cache[index] = data
  end
  for i = 1, max do
    local bContained = cache[i] ~= nil
    if not bContained then
      GunsmithSolutionMainLogic._InternalGetServerDefaultItemData(dataContainer, i)
    end
  end
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 454-464.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:_InternalGetServerDefaultItemData]
GunsmithSolutionMainLogic.InternalGetServerDefaultItemData = function(dataContainer, index)
  local groupID = EGunsmithSolutionGroup.Server
  local itemUIData = dataContainer:Add()
  local name = GunsmithSolutionMainLogic._InternalGetServerDefaultItemDataName(index)
  itemUIData:SetName(name)
  itemUIData:SetWeaponDescription(nil)
  itemUIData:SetGroupID(groupID, index)
  itemUIData:SetDefault()
  itemUIData:SetIndex(index)
  itemUIData:SetFlag(EGunsmithCommonDataFlag.SecondEntity)
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 466-484.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:_InternalGetServerDefaultItemDataName]
GunsmithSolutionMainLogic.InternalGetServerDefaultItemDataName = function(index)
  local format = Module.Gunsmith.Config.Loc.GunsmithSolutionServerDefaultNameFormat
  local value = ""
  if index == 1 then
    return Module.Gunsmith.Config.Loc.GunsmithSolutionServerDefaultNameFormat_Index_1
  elseif index == 2 then
    return Module.Gunsmith.Config.Loc.GunsmithSolutionServerDefaultNameFormat_Index_2
  elseif index == 3 then
    return Module.Gunsmith.Config.Loc.GunsmithSolutionServerDefaultNameFormat_Index_3
  elseif index == 4 then
    return Module.Gunsmith.Config.Loc.GunsmithSolutionServerDefaultNameFormat_Index_4
  else
    if index == 5 then
      return Module.Gunsmith.Config.Loc.GunsmithSolutionServerDefaultNameFormat_Index_5
    else
    end
  end
  local result = string.format(format, value)
  return result
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 486-488.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:SaveUseSolutionSkinState]
GunsmithSolutionMainLogic.SaveUseSolutionSkinState = function(bUseSolutionSkin)
  Facade.ConfigManager:SetUserBoolean(USER_KEY_GUNSMITH_SOLUTION_USE_SKIN, bUseSolutionSkin)
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 490-493.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:GetUseSolutionSkinState]
GunsmithSolutionMainLogic.GetUseSolutionSkinState = function()
  local bUseSolutionSkin = Facade.ConfigManager:GetUserBoolean(USER_KEY_GUNSMITH_SOLUTION_USE_SKIN, false)
  return bUseSolutionSkin
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 495-503.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:SetWeaponDescriptionguidFromUnlockSocketGUID2IDs]
GunsmithSolutionMainLogic.SetWeaponDescriptionguidFromUnlockSocketGUID2IDs = function(weaponDescription, unlockedSocketGUID2GUIDs)
  if table.isempty(unlockedSocketGUID2GUIDs) or isinvalid(weaponDescription) then
    return weaponDescription
  end
  for socketGUID, itemGUID in pairs(unlockedSocketGUID2GUIDs) do
    GPModularWeaponDescLogic.SetPartNodeGUID(weaponDescription, socketGUID, itemGUID)
  end
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 505-507.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:GetShareCodeFromPropInfo]
GunsmithSolutionMainLogic.GetShareCodeFromPropInfo = function(propinfo, weaponNameStr, modeStr, modeType, weaponSelfPlayerID, fCallBack)
  Server.GunsmithServer:CSWeaponAssemblyGetSharingCodeReq(propinfo, weaponNameStr, modeStr, modeType, weaponSelfPlayerID, fCallBack)
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 509-511.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:GetPropInfoFromShareCode]
GunsmithSolutionMainLogic.GetPropInfoFromShareCode = function(shareCode, fCallback, bShowErrTip)
  Server.GunsmithServer:CSWeaponAssemblyParseSharingCodeReq(shareCode, fCallback, bShowErrTip)
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 513-522.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:_InternalGetSuggestionData]
GunsmithSolutionMainLogic.InternalGetSuggestionData = function(dataContainer)
  local weaponID = GunsmithUIContextLogic.GetItemID()
  local suggestionPresetArray = GunsmithUIContextLogic.GetSuggestionPresetArray(weaponID)
  if isinvalid(suggestionPresetArray) then
    return
  end
  for index, suggestionPresetInfo in ipairs(suggestionPresetArray) do
    GunsmithSolutionMainLogic._InternalGetSuggestionItemData(dataContainer, index, suggestionPresetInfo, weaponID)
  end
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 524-550.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:_InternalGetSuggestionItemData]
GunsmithSolutionMainLogic.InternalGetSuggestionItemData = function(dataContainer, index, suggestionPresetInfo, weaponID)
  local groupID = EGunsmithSolutionGroup.Suggestion
  local name = suggestionPresetInfo.PresetName
  local bSuggested = suggestionPresetInfo.bSuggested
  local presetID = tonumber(suggestionPresetInfo.PresetID)
  local weaponDescription = WeaponAssemblyTool.PresetRow_to_Desc(presetID)
  weaponDescription = GunsmithSolutionMainLogic._InternalResetPartFromWeaponDescription(weaponDescription)
  local suggestionItemID = GPModularWeaponDescLogic.GetWeaponPartNodeIDFromSocketGUID(weaponDescription, 0)
  if isinvalid(weaponDescription) or suggestionItemID ~= weaponID then
    logerror("GunsmithSolutionMainLogic._InternalGetSuggestionItemData -- error !!! presetID: ", presetID, ", PresetName: ", PresetName, ", suggestionItemID: ", suggestionItemID)
    return
  end
  local itemUIData = dataContainer:Add()
  itemUIData:SetName(name)
  itemUIData:SetWeaponDescription(weaponDescription)
  local bEquipped = GunsmithSolutionMainLogic.CompareSolutionDescription(weaponDescription)
  itemUIData:SetEquipped(bEquipped)
  itemUIData:SetIsSuggested(bSuggested)
  itemUIData:SetGroupID(groupID, index)
  itemUIData:SetIndex(index)
  itemUIData:SetFlag(EGunsmithCommonDataFlag.ThirdEntity)
  GunsmithSolutionMainLogic.SetForbidData(weaponDescription, itemUIData)
  GunsmithSolutionMainLogic.SetExpiredData(weaponDescription, itemUIData)
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 552-555.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:_InternalGetSystemRecommendData]
GunsmithSolutionMainLogic.InternalGetSystemRecommendData = function(dataContainer)
  local systemRecommends = GunsmithUIContextLogic.GetSystemRecommend()
  GunsmithSolutionMainLogic._InternalGetRecommendData(dataContainer, systemRecommends, EGunsmithSolutionGroup.Suggestion, EGunsmithCommonDataFlag.ThirdEntity)
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 557-560.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:_InternalGetOperatorData]
GunsmithSolutionMainLogic.InternalGetOperatorData = function(dataContainer)
  local kolRecommends = GunsmithUIContextLogic.GetKOLRecommend()
  GunsmithSolutionMainLogic._InternalGetRecommendData(dataContainer, kolRecommends, EGunsmithSolutionGroup.Operator, EGunsmithCommonDataFlag.FifthEntity)
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 562-571.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:_InternalGetRecommendData]
GunsmithSolutionMainLogic.InternalGetRecommendData = function(dataContainer, recommends, groupID, flag)
  local bIsEmpty = table.isempty(recommends)
  if bIsEmpty then
    return
  end
  for index, recommend in pairs(recommends) do
    GunsmithSolutionMainLogic._InternalGetRecommendItemData(dataContainer, index, recommend, groupID, flag)
  end
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 574-583.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:IsValidRecommendInfo]
GunsmithSolutionMainLogic.IsValidRecommendInfo = function(SharingCodeDesc)
  local bIsValid = isvalid(SharingCodeDesc) and isvalid(SharingCodeDesc.prop)
  if not bIsValid then
    return false
  end
  local weaponID = GunsmithUIContextLogic.GetItemID()
  local propinfo = SharingCodeDesc.prop
  local itemID = propinfo.id or 0
  return weaponID == itemID
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 585-613.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:_InternalGetRecommendItemData]
GunsmithSolutionMainLogic.InternalGetRecommendItemData = function(dataContainer, index, recommendInfo, groupID, flag)
  local bIsValid = GunsmithSolutionMainLogic.IsValidRecommendInfo(recommendInfo)
  if not bIsValid then
    return
  end
  local name = recommendInfo.name
  local tags = recommendInfo.tags
  local desc = recommendInfo.desc
  local sortIndex = recommendInfo.sort_index
  local propinfo = recommendInfo.prop
  local weaponDescription = WeaponAssemblyTool.PropInfo_To_Desc(propinfo)
  local itemUIData = dataContainer:Add()
  itemUIData:SetName(name)
  itemUIData:SetWeaponDescription(weaponDescription, propinfo)
  local bEquipped = GunsmithSolutionMainLogic.CompareSolutionDescription(weaponDescription)
  itemUIData:SetEquipped(bEquipped)
  itemUIData:SetGroupID(groupID, index)
  itemUIData:SetIndex(index)
  itemUIData:SetFlag(flag)
  itemUIData:SetSortID(sortIndex)
  itemUIData:SetOriginalRecommendTags(tags)
  itemUIData:SetOriginalRecommendDesc(desc)
  GunsmithSolutionMainLogic.SetForbidData(weaponDescription, itemUIData)
  GunsmithSolutionMainLogic.SetExpiredData(weaponDescription, itemUIData)
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 615-633.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:_InternalGetMicroCommunityData]
GunsmithSolutionMainLogic.InternalGetMicroCommunityData = function(dataContainer)
  local bShow = IsMobile() and UGameplayBlueprintHelper.IsRegionCN()
  if not bShow then
    return
  end
  local name = Module.Gunsmith.Config.Loc.GunsmithSolutionMainMicroCommunityTabName
  local groupID = EGunsmithSolutionGroup.MicroCommunity
  local flag = EGunsmithCommonDataFlag.SixthEntity
  local bEquipped = false
  local index = 1
  local itemUIData = dataContainer:Add()
  itemUIData:SetName(name)
  itemUIData:SetEquipped(bEquipped)
  itemUIData:SetGroupID(groupID, index)
  itemUIData:SetIndex(index)
  itemUIData:SetFlag(flag)
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 635-642.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:GetShareSolutionWeaponNameString]
GunsmithSolutionMainLogic.GetShareSolutionWeaponNameString = function(itemID)
  if itemID == 0 then
    return Module.Gunsmith.Config.Loc.GunsmithSolutionShareUIErrorWeaponID
  end
  itemID = itemID or GunsmithUIContextLogic.GetItemID()
  local name = ItemConfigTool.GetItemName(itemID)
  return name
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 644-674.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:GetHadLockedItems]
GunsmithSolutionMainLogic.GetHadLockedItems = function(lockedSocketGUID2IDs)
  if lockedSocketGUID2IDs == nil then
    return false
  end

  local function fReceiverPart(socketGUID, itemID)
    local itemMainType = ItemHelperTool.GetMainTypeById(itemID)
    local bIsReceiver = socketGUID == 0 and itemMainType == EItemType.Receiver
    if not bIsReceiver then
      return false
    end
    local bIsFromUserPropInfo = GunsmithUIContextLogic.GetIsFromUserPropInfo()
    if not bIsFromUserPropInfo then
      logerror("GunsmithSolutionMainLogic.GetHadLockedItems  socketGUID == 0 and bIsFromUserPropInfo == false is Impossible !!! socketGUID: ", socketGUID, ", itemID: ", itemID, ", bIsFromUserPropInfo: ", bIsFromUserPropInfo)
      return false
    end
    local weaponItemGUID = GunsmithUIContextLogic.GetWeaponItemGUIDFormUser()
    local bIsUnlockInventory = weaponItemGUID ~= nil and weaponItemGUID ~= 0
    return bIsUnlockInventory
  end

  for socketGUID, itemID in pairs(lockedSocketGUID2IDs) do
    if not fReceiverPart(socketGUID, itemID) then
      return true
    end
  end
  return false
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 676-692.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:GetItemIDAndModelID4ShareCode]
GunsmithSolutionMainLogic.GetItemIDAndModelID4ShareCode = function(inShareCodeStr)
  local function fGetImportCodeModeStr(str)
    local parts = {}
    
    for part in string.gmatch(str or "", "[^-]+") do
      table.insert(parts, part)
    end
    local length = #parts
    return parts[length]
  end

  local originalShareCodeStr = fGetImportCodeModeStr(inShareCodeStr)
  local bIsBase64 = false
  local itemID = 0
  local modelID = -1
  bIsBase64, itemID, modelID = UAssembleWeaponDataLibrary.GetItemIDAndModelID4ShareCode(originalShareCodeStr, itemID, modelID)
  return bIsBase64, itemID, modelID
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 694-696.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:OpenSkinSolutionUI]
GunsmithSolutionMainLogic.OpenSkinSolutionUI = function(skinID, skinWeaponDescription)
  Facade.UIManager:AsyncShowUI(UIName2ID.GunsmithSkinSolutionUI, nil, nil, skinID, skinWeaponDescription)
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 698-701.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:CompareSolutionDescription]
GunsmithSolutionMainLogic.CompareSolutionDescription = function(focus)
  local snapshot = GunsmithUIContextLogic.GetWeaponDescription4Backup()
  return WeaponHelperTool.CompareWeaponDescription(focus, snapshot, EModularWeaponDescCompare.SolutionCompare)
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 703-729.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:CSWeaponGetRecommendSharingCodeReq]
GunsmithSolutionMainLogic.CSWeaponGetRecommendSharingCodeReq = function(uiParam)
  local bIsValid = isvalid(uiParam)
  if not bIsValid then
    uiParam = GunsmithUIContextLogic.GetUIParam()
    bIsValid = isvalid(uiParam)
  end
  if not bIsValid then
    logerror("GunsmithSolutionMainLogic.CSWeaponGetRecommendSharingCodeReq -- uiParam is nil")
    return
  end
  local inGroupID = GunsmithSolutionMainLogic.GetGroupIDByUIParam(uiParam)
  if inGroupID == nil then
    logerror("GunsmithSolutionMainLogic.CSWeaponGetRecommendSharingCodeReq -- inGroupID is nil")
    return
  end
  local weaponItemID = GunsmithSolutionMainLogic.GetItemIDByUIParam(uiParam)
  if weaponItemID == nil then
    logerror("GunsmithSolutionMainLogic.CSWeaponGetRecommendSharingCodeReq -- weaponItemID is nil")
    return
  end
  local dataType = GunsmithUIContextLogic.GetSolutionWAssemblyType(inGroupID)
  Server.GunsmithServer:CSWeaponGetRecommendSharingCodeReq(dataType, weaponItemID)
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 731-737.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:GetGroupIDByUIParam]
GunsmithSolutionMainLogic.GetGroupIDByUIParam = function(uiParam)
  local bIsValid = isvalid(uiParam) and uiParam.GetGroupID
  if not bIsValid then
    return nil
  end
  return uiParam:GetGroupID()
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 739-745.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:GetItemIDByUIParam]
GunsmithSolutionMainLogic.GetItemIDByUIParam = function(uiParam)
  local bIsValid = isvalid(uiParam) and uiParam.GetItemID
  if not bIsValid then
    return nil
  end
  return uiParam:GetItemID()
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 749-753.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:GetSolutionSynchronizationItemUIDatas]
GunsmithSolutionMainLogic.GetSolutionSynchronizationItemUIDatas = function(dataContainer)
  dataContainer:Reset()
  GunsmithSolutionMainLogic._InternalGetSolutionSynchronizationItemUIDatas(dataContainer)
  dataContainer:SortFromSortID(true)
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 755-770.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:_InternalGetSolutionSynchronizationItemUIDatas]
GunsmithSolutionMainLogic.InternalGetSolutionSynchronizationItemUIDatas = function(dataContainer)
  local heroId2HeroData = Server.HeroServer:GetHeroData()
  local bIsValid = isvalid(heroId2HeroData)
  if not bIsValid then
    logerror("GunsmithSolutionMainLogic._InternalGetSolutionSynchronizationItemUIDatas -- heroId2HeroData is not Valid!!!")
    return
  end
  for _, heroData in pairs(heroId2HeroData) do
    local heroID = tonumber(heroData.hero_id)
    local bIsOwningHero = Server.HeroServer:IsOwningHero(heroID)
    if bIsOwningHero then
      GunsmithSolutionMainLogic._InternalGetSolutionSynchronizationItemUIData(dataContainer, heroID)
    end
  end
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 772-790.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:_InternalGetSolutionSynchronizationItemUIData]
GunsmithSolutionMainLogic.InternalGetSolutionSynchronizationItemUIData = function(dataContainer, heroID)
  local itemUIData = dataContainer:Add()
  itemUIData:SetHeroID(heroID)
  local bIsUsable = GunsmithSolutionMainLogic.GetIsUsable(heroID)
  itemUIData:SetIsUsable(bIsUsable)
  itemUIData:SetIsSelected(bIsUsable)
  local bIsUsing = GunsmithSolutionMainLogic.GetIsUsing(heroID)
  itemUIData:SetIsUsing(bIsUsing)
  local heroDataRow = HeroHelperTool.GetHeroProto(heroID)
  if heroDataRow == nil then
    logerror("GunsmithSolutionMainLogic._InternalGetSolutionSynchronizationItemUIData -- heroID: ", heroID, " heroDataRow is nil")
    return
  end
  local heroIconPath = heroDataRow.Icon
  itemUIData:SetHeroIconPath(heroIconPath)
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 793-797.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:GetIsUsable]
GunsmithSolutionMainLogic.GetIsUsable = function(heroID)
  local weaponID = GunsmithUIContextLogic.GetItemID()
  return true
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 800-804.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:GetIsUsing]
GunsmithSolutionMainLogic.GetIsUsing = function(heroID)
  local weaponID = GunsmithUIContextLogic.GetItemID()
  return false
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 807-857.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:GetComponentReportedDataByPropInfo]
GunsmithSolutionMainLogic.GetComponentReportedDataByPropInfo = function(inPropInfo)
  local Component = ""
  local bIsValid = isvalid(inPropInfo.components) and #inPropInfo.components > 0
  if not bIsValid then
    return Component
  end

  local function fTuneStr(propInfo)
    local tuneStr = ""
    bIsValid = isvalid(propInfo) and isvalid(propInfo.weapon) and isvalid(propInfo.weapon.attr_set)
    if not bIsValid then
      return tuneStr
    end
    for index, attr in pairs(propInfo.weapon.attr_set) do
      tuneStr = string.format("%s:%s:%s", tuneStr, attr.tune_id, attr.value)
    end
    return tuneStr
  end

  local function fCollect(propInfo, ItemId, Slot)
    bIsValid = isvalid(propInfo)
    if not bIsValid then
      return
    end
    local partItemID = propInfo.id
    local tuneStr = fTuneStr(propInfo)
    Component = string.format("%s%s%s,", Component, partItemID, tuneStr)
    local bHasChild = isvalid(propInfo.components) and #propInfo.components > 0
    if not bHasChild then
      return
    end
    for _, child in pairs(propInfo.components) do
      if isvalid(child) and isvalid(child.prop_data) then
        fCollect(child.prop_data)
      end
    end
    return findResult
  end

  for _, child in pairs(inPropInfo.components) do
    if isvalid(child) and isvalid(child.prop_data) then
      fCollect(child.prop_data)
    end
  end
  return Component
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 859-873.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:GetInspectorMainSolutionDatas]
GunsmithSolutionMainLogic.GetInspectorMainSolutionDatas = function(dataContainer, groupID, itemID, weaponDesc)
  dataContainer:Reset()
  GunsmithSolutionMainLogic._InternalGetLocalData(dataContainer, Module.Gunsmith.Config.Loc.GunsmithInspectorSolutionDefaultText, false, true)

  local function fCompareSolution(lWeaponDesc)
    local bIsValid = isvalid(lWeaponDesc) and isvalid(weaponDesc)
    if not bIsValid then
      return false
    end
    return WeaponHelperTool.CompareWeaponDescription(lWeaponDesc, weaponDesc, EModularWeaponDescCompare.SolutionCompare)
  end

  GunsmithSolutionMainLogic._InternalGetServerData(dataContainer, itemID, groupID, fCompareSolution)
  dataContainer:SortFromSortID()
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 875-882.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:ProcessImportSolution]
GunsmithSolutionMainLogic.ProcessImportSolution = function(propinfoFromImport, bIsSameWeapon, weaponGUID, groupID)
  local bSuccess, uiParam = GunsmithUIContextLogic.GetGunsmithUIParam4ImportSolution(propinfoFromImport, bIsSameWeapon, weaponGUID, groupID)
  if not bSuccess then
    return
  end
  Module.Gunsmith:OpenGunsmithMainUI(uiParam)
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 884-914.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:OpenMainUIByShareCode]
GunsmithSolutionMainLogic.OpenMainUIByShareCode = function(shareCodeStr, slotGroupID)
  local bIsValid = GunsmithSolutionMainLogic.IsValidShareCode(shareCodeStr)
  if not bIsValid then
    Module.CommonTips:ShowSimpleTip(Module.Gunsmith.Config.Loc.GunsmithSolutionShareUIErrorShareCode)
    return nil
  end

  local function fCallback(res)
    local bIsValid = isvalid(res)
    if not bIsValid then
      Module.CommonTips:ShowSimpleTip(Module.Gunsmith.Config.Loc.GunsmithSolutionShareUIErrorShareCode)
      logerror("GunsmithSolutionMainLogic.OpenMainUIByShareCode -- fCallback -- res is not valid!!!")
      return
    end
    local propinfoFromImport = res.prop
    bIsValid = isvalid(propinfoFromImport)
    if not bIsValid then
      Module.CommonTips:ShowSimpleTip(Module.Gunsmith.Config.Loc.GunsmithSolutionShareUIErrorShareCode)
      logerror("GunsmithSolutionMainLogic.OpenMainUIByShareCode -- fCallback -- res.prop is not valid!!!")
      return
    end
    GunsmithSolutionMainLogic.ProcessImportSolution(propinfoFromImport, false, 0, slotGroupID)
  end

  local function fOnConfim()
    GunsmithSolutionMainLogic.GetPropInfoFromShareCode(shareCodeStr, fCallback)
  end

  local tipsStr = StringUtil.Key2StrFormat(Module.Gunsmith.Config.Loc.GunsmithSolutionShareCodeImportTips, {sharecode = shareCodeStr})
  Module.CommonTips:ShowConfirmWindow(tipsStr, fOnConfim, nil)
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 916-950.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:TryParseShareCodeByClipboard]
GunsmithSolutionMainLogic.TryParseShareCodeByClipboard = function(slotGroupID)
  if Module.Guide:IsGuidingOrWaitGuide() then
    logwarning("GunsmithSolutionMainLogic.TryParseShareCodeByClipboard -- is guiding or wait guide")
    return
  end
  local shareCode = GunsmithSolutionMainLogic.GetShareCodeByClipboard()
  if shareCode == nil then
    return
  end

  local function fCallback(res)
    local bIsValid = isvalid(res)
    if not bIsValid then
      logerror("GunsmithSolutionMainLogic.TryParseShareCodeByClipboard -- fCallback -- res is not valid!!!")
      return
    end
    local propinfoFromImport = res.prop
    bIsValid = isvalid(propinfoFromImport)
    if not bIsValid then
      logerror("GunsmithSolutionMainLogic.TryParseShareCodeByClipboard -- fCallback -- res.prop is not valid!!!")
      return
    end
    
    local function fOnConfim()
      GunsmithSolutionMainLogic.ProcessImportSolution(propinfoFromImport, false, 0, slotGroupID)
    end
    
    local tipsStr = StringUtil.Key2StrFormat(Module.Gunsmith.Config.Loc.GunsmithSolutionShareUIShareCodeImportTips, {sharecode = shareCode})
    Module.CommonTips:ShowConfirmWindow(tipsStr, fOnConfim, nil)
  end

  GunsmithSolutionMainLogic.GetPropInfoFromShareCode(shareCode, fCallback, false)
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 952-966.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:GetShareCodeByClipboard]
GunsmithSolutionMainLogic.GetShareCodeByClipboard = function()
  local shareCode = ULuautils.ClipboardPaste(shareCode)
  local bIsValid = GunsmithSolutionMainLogic.IsValidShareCode(shareCode)
  if not bIsValid then
    return nil
  end
  local bIsCachedShareCode = GunsmithSolutionMainLogic.IsCachedShareCode(shareCode)
  if bIsCachedShareCode then
    return nil
  end
  return shareCode
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 968-1021.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:IsCachedShareCode]
GunsmithSolutionMainLogic.IsCachedShareCode = function(shareCode)
  local bIsCachedShareCode = false
  local cachedShareCodeList = GunsmithSolutionMainLogic.GetCachedShareCodeList()
  local time = TimeUtil.GetCurrentTime()

  local function fSplitByLastTilde(str)
    local parts = {}
    for part in string.gmatch(str or "", "[^~]+") do
      parts[#parts + 1] = part
    end
    local last = table.remove(parts) or ""
    local first = table.concat(parts, "~")
    return first, last
  end

  local saveTime = 0
  local bIsEmpty = table.isempty(cachedShareCodeList)
  if not bIsEmpty then
    for _, cachedShareCodeStr in pairs(cachedShareCodeList) do
      local cachedShareCode, cachedSaveTime = fSplitByLastTilde(cachedShareCodeStr)
      if cachedShareCode == shareCode then
        saveTime = tonumber(cachedSaveTime) or 0
        break
      end
    end
  end
  local leftTime = time - tonumber(saveTime)
  if leftTime < SHARECODE_CONFIM_CD_TIME then
    bIsCachedShareCode = true
  end
  if bIsCachedShareCode then
    return true
  end
  local newCachedShareCodeList = {}
  if not bIsEmpty then
    for _, cachedShareCodeStr in pairs(cachedShareCodeList) do
      local cachedShareCode, cachedSaveTime = fSplitByLastTilde(cachedShareCodeStr)
      if cachedShareCode ~= shareCode then
        table.insert(newCachedShareCodeList, cachedShareCodeStr)
      end
    end
  end
  cachedShareCodeList = newCachedShareCodeList
  local shareCodeSaveStr = tostring(shareCode) .. USER_KEY_GUNSMITH_SOLUTION_CLIPBOARD_SHARECODE_SEPARATOR .. tostring(time)
  table.insert(cachedShareCodeList, shareCodeSaveStr)
  GunsmithSolutionMainLogic.SaveCachedShareCodeList(cachedShareCodeList)
  return false, shareCode
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 1023-1025.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:SaveCachedShareCodeList]
GunsmithSolutionMainLogic.SaveCachedShareCodeList = function(cachedShareCodeList)
  Facade.ConfigManager:SetArray(USER_KEY_GUNSMITH_SOLUTION_CLIPBOARD_SHARECODE, cachedShareCodeList)
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 1026-1028.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:GetCachedShareCodeList]
GunsmithSolutionMainLogic.GetCachedShareCodeList = function()
  return Facade.ConfigManager:GetArray(USER_KEY_GUNSMITH_SOLUTION_CLIPBOARD_SHARECODE, {})
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 1030-1070.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:IsValidShareCode]
GunsmithSolutionMainLogic.IsValidShareCode = function(shareCode)
  local shareCodeStr = tostring(shareCode)
  if not shareCodeStr or shareCodeStr == "" then
    return false
  end
  local shareCodeTrim = StringUtil.Trim(shareCodeStr)

  local function fGetOriginalShareCodeStr(str)
    local parts = {}
    for part in string.gmatch(str or "", "[^-]+") do
      table.insert(parts, part)
    end
    local length = #parts
    return parts[length]
  end

  local originalShareCodeStr = fGetOriginalShareCodeStr(shareCodeTrim)

  local function fIsValidLength(str)
    if not str or str == "" then
      return false
    end
    local strLength = string.len(str)
    return 20 <= strLength and strLength <= 30
  end

  local bIsValidLength = fIsValidLength(originalShareCodeStr)
  if not bIsValidLength then
    return false
  end

  local function fIsValidShareCode(str)
    return string.match(str, "^[0-9A-V]+$") ~= nil
  end

  return fIsValidShareCode(originalShareCodeStr)
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 1072-1087.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:OpenCommunityLink]
GunsmithSolutionMainLogic.OpenCommunityLink = function()
  local appId = Module.Gunsmith.Config.Const.GUNSMITH_SOLUTIONSHARE_COMMUNITY_APPID
  local weaponID = GunsmithUIContextLogic.GetItemID()
  local armedForceMode = GunsmithUIContextLogic.GetSolutionArmedForceMode()
  local json_info = {
    openModule = "gunModifyList",
    gunId = tostring(weaponID),
    armedForceMode = tostring(armedForceMode)
  }
  local openArgs = Json.encode(json_info)
  if not VersionUtil.IsShipping() then
    logerror("GunsmithSolutionMainLogic.OpenCommunityLink --- appId: ", appId, ", openArgs: ", openArgs)
  end
  Module.Gamelet:ShowGameletStackCB(tostring(appId), openArgs)
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 1089-1097.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:SetForbidData]
GunsmithSolutionMainLogic.SetForbidData = function(weaponDescription, itemUIData)
  local bIsForbid, forbidItemIDs = GunsmithSolutionMainLogic.ForbidSolutionEquip(weaponDescription)
  itemUIData:SetIsForbid(bIsForbid)
  if bIsForbid then
    itemUIData:SetForbidItemIDs(forbidItemIDs)
    local forbidTips = GunsmithSolutionMainLogic._InternalGetForbidTips(forbidItemIDs)
    itemUIData:SetForbidTips(forbidTips)
  end
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 1099-1102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:ForbidSolutionEquip]
GunsmithSolutionMainLogic.ForbidSolutionEquip = function(weaponDesc)
  local slotType = GunsmithUIContextLogic.GetCurSlotType()
  return WeaponAssemblyTool.HasForbidInstallPart(weaponDesc, slotType)
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 1104-1108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:_InternalGetForbidTips]
GunsmithSolutionMainLogic.InternalGetForbidTips = function(forbidItemIDs)
  local nameStr = GunsmithHelperLogic.GetItemListNameStr(forbidItemIDs)
  local tipsStr = StringUtil.Key2StrFormat(Module.Gunsmith.Config.Loc.GunsmithPartMainUISolutionForbidTips, {partsName = nameStr})
  return tipsStr
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 1110-1113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:SetExpiredData]
GunsmithSolutionMainLogic.SetExpiredData = function(weaponDescription, itemUIData)
  local bIsExpired = GunsmithUIContextLogic.IsExpiredByWeaponDescription(weaponDescription)
  itemUIData:SetIsExpired(bIsExpired)
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 1115-1131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:GetSolutionManagementSolutionDatas]
GunsmithSolutionMainLogic.GetSolutionManagementSolutionDatas = function(dataContainer, groupID, itemID, weaponDesc)
  dataContainer:Reset()
  GunsmithSolutionMainLogic._InternalGetLocalData(dataContainer, Module.Gunsmith.Config.Loc.GunsmithSolutionMainTabTitle4Local, false, true, weaponDesc)

  local function fCompareSolution(lWeaponDesc)
    local bIsValid = isvalid(lWeaponDesc) and isvalid(weaponDesc)
    if not bIsValid then
      return false
    end
    return WeaponHelperTool.CompareWeaponDescription(lWeaponDesc, weaponDesc, EModularWeaponDescCompare.SolutionCompare)
  end

  GunsmithSolutionMainLogic._InternalGetServerDataNoRoot(dataContainer, itemID, groupID, fCompareSolution, false)
  GunsmithSolutionMainLogic._InternalSetSlotGroupID(dataContainer, groupID)
end

-- Original source @GunsmithSolutionMainLogic.lua, lines 1133-1142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionMainLogic][string:_InternalSetSlotGroupID]
GunsmithSolutionMainLogic.InternalSetSlotGroupID = function(dataContainer, groupID)
  local count = dataContainer:GetCount()
  if count < 1 then
    return
  end
  for i = 1, count do
    local itemUIData = dataContainer:Get(i)
    itemUIData:SetSlotGroupID(groupID)
  end
end

return GunsmithSolutionMainLogic
