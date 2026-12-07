-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.VehicleModule.Logic.Part.VehiclePartLogic
-- Debug sources: @VehiclePartLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local VehiclePartLogic = {}

-- Original source @VehiclePartLogic.lua, lines 19-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.Part.VehiclePartLogic][string:GetAllVehiclePartDatas]
VehiclePartLogic.GetAllVehiclePartDatas = function(dataContainer, tabIndex)
  if dataContainer == nil then
    return
  end
  dataContainer:Reset()
  local vehicleItemID = VehicleUIContextLogic.GetItemID()
  local vehiclePartMainTabs = VehiclePartLogic.GetVehiclePartMainTabs(vehicleItemID)
  local tabID = vehiclePartMainTabs[tabIndex]
  local vehiclePartSlotList = VehicleUIContextLogic.GetModificationSlotIDListByTabID(tabID)
  if table.isempty(vehiclePartSlotList) then
    logerror("VehiclePartLogic.GetAllVehiclePartDatas -- vehicleItemID: ", vehicleItemID, ", tabIndex: ", tabIndex, ", vehiclePartSlotList: ", vehiclePartSlotList, " is empty!!!")
    return
  end
  VehiclePartLogic._InternalGetVehiclePartUIDatas(dataContainer, vehicleItemID, vehiclePartSlotList)
  dataContainer:SortFromSortID()
  local subTabNumByTable = #vehiclePartSlotList
  local bCanAddSubTab = 1 < subTabNumByTable
  if not bCanAddSubTab then
    return
  end
  local subTabNum = VehiclePartLogic._InternalGetPartSubTabNum(dataContainer)
  bCanAddSubTab = subTabNum and 1 < subTabNum
  if not bCanAddSubTab then
    return
  end
  VehiclePartLogic._AddPartSubTabInfo(dataContainer)
end

-- Original source @VehiclePartLogic.lua, lines 54-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.Part.VehiclePartLogic][string:GetVehiclePartMainTabs]
VehiclePartLogic.GetVehiclePartMainTabs = function(vehicleItemID)
  local vehicleSlotIDs = VehicleHelperTool.GetVehicleSlotIDs(vehicleItemID)
  local tabIDs = VehicleHelperTool.GetTabIDListBySlotIDList(vehicleSlotIDs)
  local vehiclePartMainStandardTabs = VehicleUIContextLogic.GetModificationTabList()
  local vehiclePartMainTabs = {}
  for _, tabID in ipairs(vehiclePartMainStandardTabs) do
    if tabIDs[tabID] then
      table.insert(vehiclePartMainTabs, tabID)
    end
  end
  return vehiclePartMainTabs
end

-- Original source @VehiclePartLogic.lua, lines 67-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.Part.VehiclePartLogic][string:CouldModificationPart]
VehiclePartLogic.CouldModificationPart = function(vehicleItemID)
  local vehicleSlotIDs = VehicleHelperTool.GetVehicleSlotIDs(vehicleItemID)
  return not table.isempty(vehicleSlotIDs)
end

-- Original source @VehiclePartLogic.lua, lines 72-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.Part.VehiclePartLogic][string:GetVehiclePartMainTabTexts]
VehiclePartLogic.GetVehiclePartMainTabTexts = function(vehicleItemID)
  local vehiclePartMainTabs = VehiclePartLogic.GetVehiclePartMainTabs(vehicleItemID)
  local vehiclePartMainTabTexts = {}
  for index, tabID in ipairs(vehiclePartMainTabs) do
    local tabName = VehicleHelperTool.GetVehicleModificationTabNameByTabID(tabID)
    if tabName then
      vehiclePartMainTabTexts[index] = tabName
    end
  end
  return vehiclePartMainTabTexts
end

-- Original source @VehiclePartLogic.lua, lines 84-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.Part.VehiclePartLogic][string:GetVehiclePartMainTabImages]
VehiclePartLogic.GetVehiclePartMainTabImages = function(vehicleItemID)
  local vehiclePartMainTabs = VehiclePartLogic.GetVehiclePartMainTabs(vehicleItemID)
  local vehiclePartMainTabImages = {}
  for index, tabID in ipairs(vehiclePartMainTabs) do
    local tabImgPath = VehicleHelperTool.GetVehicleModificationTabImgPathByTabID(tabID)
    if tabImgPath then
      vehiclePartMainTabImages[index] = tabImgPath
    end
  end
  return vehiclePartMainTabImages
end

-- Original source @VehiclePartLogic.lua, lines 96-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.Part.VehiclePartLogic][string:_InternalGetVehiclePartUIDatas]
VehiclePartLogic.InternalGetVehiclePartUIDatas = function(dataContainer, vehicleItemID, vehiclePartSlotList)
  local vehicleModificationRulesDataTable = Facade.TableManager:GetTable("Vehicle/VehicleModificationRules")
  if isinvalid(vehicleModificationRulesDataTable) then
    logerror("Vehicle/VehicleModificationRules is nil")
    return
  end
  local equippedPartIDList = VehiclePartLogic.GetEquippedPartListByVehicleItemID(vehicleItemID)
  for _, vehicleModificationRulesInfo in pairs(vehicleModificationRulesDataTable) do
    local vehicleID = tonumber(vehicleModificationRulesInfo.VehicleItemID)
    local bIsSame = vehicleItemID == vehicleID
    local slotID = tonumber(vehicleModificationRulesInfo.SlotID)
    local bIsContain = table.contains(vehiclePartSlotList, slotID)
    if bIsSame and bIsContain then
      VehiclePartLogic._InternalGetVehiclePartListUIDatas(dataContainer, vehicleModificationRulesInfo, equippedPartIDList)
    end
  end
end

-- Original source @VehiclePartLogic.lua, lines 114-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.Part.VehiclePartLogic][string:_InternalGetVehiclePartListUIDatas]
VehiclePartLogic.InternalGetVehiclePartListUIDatas = function(dataContainer, vehicleModificationRulesTableInfo, equippedPartIDList)
  local id = tonumber(vehicleModificationRulesTableInfo.PartItemID)
  local guid = id
  local name = vehicleModificationRulesTableInfo.PartName
  local bIsEquipped = false
  if table.contains(equippedPartIDList, id) then
    bIsEquipped = true
  end
  local bIsLock = not Server.VehicleServer:IsUnlockMPVehicleUnLockPartByID(id)
  local bHasUnlockTask = VehiclePartLogic.HasUnlockTask(id)
  local unLockText
  if bIsLock then
    local unlockType = tonumber(vehicleModificationRulesTableInfo.UnlockType)
    local unlockPara = tonumber(vehicleModificationRulesTableInfo.UnlockPara)
    if unlockType == EVehiclePartUnlockType.VehicleLevel then
      unLockText = Module.Vehicle.Config.Loc.VehiclePartMainVehicleLevelUnlockText
    elseif unlockType == EVehiclePartUnlockType.Level then
      local level = Server.RoleInfoServer.accountLevel
      if unlockPara <= level then
        logwarning("VehicleInspectorLogic._InternalGetPartMainListUIDatas ---Error  level: ", level, " >= unlockPara: ", unlockPara)
      end
      unLockText = Module.Vehicle.Config.Loc.VehiclePartMainLevelUnlockText
    else
      bIsLock = false
      unLockText = Module.Vehicle.Config.Loc.VehicleInspectorMainDefaultUnlockText
    end
    local UnlockTaskStr = ""
    if bHasUnlockTask then
      UnlockTaskStr = Module.Vehicle.Config.Loc.VehiclePartMainChallengeUnlockText
    end
    unLockText = string.format(unLockText, unlockPara, UnlockTaskStr)
  end
  local slotID = tonumber(vehicleModificationRulesTableInfo.SlotID)
  local partDescription = vehicleModificationRulesTableInfo.PartDescription
  local sortID = tonumber(vehicleModificationRulesTableInfo.SortID)
  if sortID == nil then
    sortID = id
  end
  local itemUIData = dataContainer:Add()
  itemUIData:SetID(id)
  itemUIData:SetGUID(guid)
  itemUIData:SetName(name)
  itemUIData:SetEquipped(bIsEquipped)
  itemUIData:SetLocked(bIsLock)
  itemUIData:SetUnlockText(unLockText)
  itemUIData:SetVehicleSlot(slotID)
  itemUIData:SetPartDescription(partDescription)
  itemUIData:SetVehiclePartSortID(sortID)
  itemUIData:SetHasUnlockTask(bHasUnlockTask)
end

-- Original source @VehiclePartLogic.lua, lines 175-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.Part.VehiclePartLogic][string:_InternalGetPartSubTabNum]
VehiclePartLogic.InternalGetPartSubTabNum = function(dataContainer)
  local subTabNum = 0
  local count = dataContainer:GetCount()
  if count < 1 then
    return subTabNum
  end
  local lastSlotID, curSlotID
  for i = 1, count do
    local itemUIData = dataContainer:Get(i)
    curSlotID = itemUIData:GetVehicleSlot()
    if lastSlotID == nil or lastSlotID ~= curSlotID then
      subTabNum = subTabNum + 1
      lastSlotID = curSlotID
    end
  end
  return subTabNum
end

-- Original source @VehiclePartLogic.lua, lines 197-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.Part.VehiclePartLogic][string:_AddPartSubTabInfo]
VehiclePartLogic.AddPartSubTabInfo = function(dataContainer)
  local count = dataContainer:GetCount()
  if count < 1 then
    return
  end
  local lastSlotID, curSlotID, text
  for i = 1, count do
    local itemUIData = dataContainer:Get(i)
    curSlotID = itemUIData:GetVehicleSlot()
    if lastSlotID == nil or lastSlotID ~= curSlotID then
      itemUIData:SetIsShowSubTab(true)
      if lastSlotID ~= nil then
        itemUIData:SetSubTabSpacing(Module.Vehicle.Config.Const.VehiclePartMainSubTabSpacing)
      end
      lastSlotID = curSlotID
    end
  end
end

-- Original source @VehiclePartLogic.lua, lines 219-237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.Part.VehiclePartLogic][string:GetEquippedPartListByVehicleItemID]
VehiclePartLogic.GetEquippedPartListByVehicleItemID = function(vehicleItemID)
  local equippedPartIDList = {}
  local vehicleInfo = Server.VehicleServer:GetMPVehicleUnLockedInfoByID(vehicleItemID)
  local bIsValid = isvalid(vehicleInfo)
  if not bIsValid then
    return equippedPartIDList
  end

  local function fAddEquippedPartID(slots)
    local bIsValidSlots = isvalid(slots)
    if not bIsValidSlots then
      return
    end
    for _, vehicleSlot in pairs(slots) do
      table.insert(equippedPartIDList, vehicleSlot.part_id)
    end
  end

  fAddEquippedPartID(vehicleInfo.slots)
  return equippedPartIDList
end

-- Original source @VehiclePartLogic.lua, lines 239-243.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.Part.VehiclePartLogic][string:CSMPModifyVehicleReq]
VehiclePartLogic.CSMPModifyVehicleReq = function(partItemID, bIsUnmount)
  bIsUnmount = setdefault(bIsUnmount, false)
  local vehicleItemID = VehicleUIContextLogic.GetItemID()
  Server.VehicleServer:CSMPModifyVehicleReq(vehicleItemID, partItemID, bIsUnmount)
end

-- Original source @VehiclePartLogic.lua, lines 245-262.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.Part.VehiclePartLogic][string:GetMissionUnlockProgressData]
VehiclePartLogic.GetMissionUnlockProgressData = function(itemID, missionUnlockProgressData)
  local bIsValid = isvalid(missionUnlockProgressData)
  if not bIsValid then
    return
  end
  missionUnlockProgressData:Reset()
  local vehicleItemID = VehicleUIContextLogic.GetItemID()
  local curProgress = 0
  local progressLimit = 0
  local vehicleUnlockTaskInfo = Server.VehicleServer:GetVehicleUnlockTaskInfo(vehicleItemID, itemID)
  bIsValid = isvalid(vehicleUnlockTaskInfo)
  if bIsValid then
    curProgress = vehicleUnlockTaskInfo.curr_value or 0
    progressLimit = vehicleUnlockTaskInfo.max_value or 0
  end
  local bPlayedFinishAnimation = VehiclePartLogic.GetPartPlayedFinishAnimation(vehicleItemID, itemID)
  missionUnlockProgressData:SetMissionInfo(vehicleItemID, itemID, curProgress, progressLimit, bPlayedFinishAnimation)
end

-- Original source @VehiclePartLogic.lua, lines 264-268.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.Part.VehiclePartLogic][string:HasUnlockTask]
VehiclePartLogic.HasUnlockTask = function(itemID)
  local vehicleItemID = VehicleUIContextLogic.GetItemID()
  local vehicleUnlockTaskID = VehicleHelperTool.GetVehicleUnlockTaskIDByIDAndPartID(vehicleItemID, itemID)
  return vehicleUnlockTaskID and vehicleUnlockTaskID ~= 0
end

-- Original source @VehiclePartLogic.lua, lines 270-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.Part.VehiclePartLogic][string:SavePartPlayedFinishAnimation]
VehiclePartLogic.SavePartPlayedFinishAnimation = function(vehicleItemID, itemID, bPlayedFinishAnimation)
  bPlayedFinishAnimation = setdefault(bPlayedFinishAnimation, true)
  local playedAnimationStr = string.format(USER_KEY_VEHICLE_PART_PLAYED_ANIMATION, vehicleItemID, itemID)
  Facade.ConfigManager:SetUserBoolean(playedAnimationStr, bPlayedFinishAnimation)
end

-- Original source @VehiclePartLogic.lua, lines 276-280.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.Part.VehiclePartLogic][string:GetPartPlayedFinishAnimation]
VehiclePartLogic.GetPartPlayedFinishAnimation = function(vehicleItemID, itemID)
  local playedAnimationStr = string.format(USER_KEY_VEHICLE_PART_PLAYED_ANIMATION, vehicleItemID, itemID)
  local bPlayedFinishAnimation = Facade.ConfigManager:GetUserBoolean(playedAnimationStr, false)
  return bPlayedFinishAnimation
end

return VehiclePartLogic
