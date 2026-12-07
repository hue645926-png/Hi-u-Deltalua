-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.SceneSocket.GunsmithSceneSocketLogic
-- Debug sources: @GunsmithSceneSocketLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithSceneSocketLogic = {}

-- Original source @GunsmithSceneSocketLogic.lua, lines 16-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.SceneSocket.GunsmithSceneSocketLogic][string:IntenalUpdateDatas]
GunsmithSceneSocketLogic.IntenalUpdateDatas = function(focusSocketID, frontendSnapshot, backupSnapshot, dataContainer, bAddNormal)
  dataContainer:Reset()
  if frontendSnapshot == nil then
    return
  end
  local frontendDataContainer = frontendSnapshot:GetSockets()
  local count = frontendDataContainer:GetCount()
  for i = 1, count do
    local socketData = frontendDataContainer:Get(i)
    GunsmithSceneSocketLogic.GetAddItemUIData(focusSocketID, socketData, backupSnapshot, dataContainer, bAddNormal)
  end
  if backupSnapshot == nil then
    return
  end
  local backupDataContainer = backupSnapshot:GetSockets()
  count = backupDataContainer:GetCount()
  for i = 1, count do
    local socketData = backupDataContainer:Get(i)
    GunsmithSceneSocketLogic.GetRemoveItemUIData(focusSocketID, socketData, frontendSnapshot, dataContainer)
  end
end

-- Original source @GunsmithSceneSocketLogic.lua, lines 40-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.SceneSocket.GunsmithSceneSocketLogic][string:GetAddItemUIData]
GunsmithSceneSocketLogic.GetAddItemUIData = function(focusSocketID, socketData, backupSnapshot, dataContainer, bAddNormal)
  if socketData == nil then
    return
  end
  local groupID = GunsmithUIContextLogic.GetGroupID()
  local socketID = socketData:GetSocketID()
  local bEnable = GunsmithSceneSocketLogic._GetIsSocketEnable(socketID, focusSocketID, true, groupID)
  local bVirtualNode = socketData:GetIsVirtualNode()
  local weaponID = GunsmithUIContextLogic.GetItemID()
  local bHiddenNode = socketData:GetIsHiddenNode(groupID, weaponID)
  local bNeed2Add = bEnable and not bVirtualNode and not bHiddenNode
  if not bNeed2Add then
    return
  end
  local itemUIData
  if bAddNormal then
    itemUIData = dataContainer:Add()
    itemUIData:SetData(socketData)
    itemUIData:SetShowName(true)
  end
  local socketGUID = socketData:GetSocketGUID()
  local backupSocket = backupSnapshot:GetSocketFromGUID(socketGUID)
  if backupSocket ~= nil then
    return
  end
  if not bAddNormal then
    itemUIData = dataContainer:Add()
    itemUIData:SetData(socketData)
    itemUIData:SetShowName(true)
  end
  local state = EGunsmithSceneSocketItemUIDataState.Add
  itemUIData:SetState(state)
end

-- Original source @GunsmithSceneSocketLogic.lua, lines 81-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.SceneSocket.GunsmithSceneSocketLogic][string:GetRemoveItemUIData]
GunsmithSceneSocketLogic.GetRemoveItemUIData = function(focusSocketID, socketData, frontendSnapshot, dataContainer)
  if socketData == nil then
    return
  end
  local groupID = GunsmithUIContextLogic.GetGroupID()
  local socketID = socketData:GetSocketID()
  local bEnable = GunsmithSceneSocketLogic._GetIsSocketEnable(socketID, focusSocketID, false, groupID)
  local bVirtualNode = socketData:GetIsVirtualNode()
  local weaponID = GunsmithUIContextLogic.GetItemID()
  local bHiddenNode = socketData:GetIsHiddenNode(groupID, weaponID)
  local bNeed2Add = bEnable and not bVirtualNode and not bHiddenNode
  if not bNeed2Add then
    return
  end
  if focusSocketID == socketID then
    return
  end
  local socketGUID = socketData:GetSocketGUID()
  local frontendSocket = frontendSnapshot:GetSocketFromGUID(socketGUID)
  local NULL_ITEM_ID = -1
  local VIRUTAL_ITEM_ID = 0
  local socketItemID = socketData:GetItemID()
  socketItemID = 0 < socketItemID and UAssembleWeaponDataLibrary.IsVirutalPartItem(socketItemID) and VIRUTAL_ITEM_ID or socketItemID
  local frontendSocketItemID = frontendSocket == nil and NULL_ITEM_ID or frontendSocket:GetItemID()
  frontendSocketItemID = 0 < frontendSocketItemID and UAssembleWeaponDataLibrary.IsVirutalPartItem(frontendSocketItemID) and VIRUTAL_ITEM_ID or frontendSocketItemID
  local bRemoved = socketItemID ~= frontendSocketItemID
  if not bRemoved then
    return
  end
  local itemUIData = dataContainer:Add()
  itemUIData:SetData(socketData)
  itemUIData:SetShowName(true)
  itemUIData:SetState(EGunsmithSceneSocketItemUIDataState.Remove)
end

-- Original source @GunsmithSceneSocketLogic.lua, lines 129-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.SceneSocket.GunsmithSceneSocketLogic][string:_GetIsSocketEnable]
GunsmithSceneSocketLogic.GetIsSocketEnable = function(socketID, focusSocketID, bCompareSocketID, soltGroupID)
  local bEnable = GunsmithWeaponSocketConfig.GetSocketIDEnableFromGroupSocketID(socketID, focusSocketID, bCompareSocketID, soltGroupID)
  return bEnable
end

-- Original source @GunsmithSceneSocketLogic.lua, lines 134-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.SceneSocket.GunsmithSceneSocketLogic][string:GetIsShowNode]
GunsmithSceneSocketLogic.GetIsShowNode = function(validPartItemList, groupID, weaponID)
  local bIsVirtualNode = GunsmithSceneSocketLogic.GetIsVirtualNode(validPartItemList)
  if bIsVirtualNode then
    return false
  end
  local bIsHiddenNode = GunsmithUIContextLogic.GetIsHiddenNode(validPartItemList, weaponID, groupID)
  return not bIsHiddenNode
end

-- Original source @GunsmithSceneSocketLogic.lua, lines 143-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.SceneSocket.GunsmithSceneSocketLogic][string:GetIsVirtualNode]
GunsmithSceneSocketLogic.GetIsVirtualNode = function(validPartItemList)
  if table.isempty(validPartItemList) then
    return false
  end
  for _, itemID in pairs(validPartItemList) do
    local bIsVirtualChild = UAssembleWeaponDataLibrary.IsVirutalPartItem(itemID)
    if not bIsVirtualChild then
      return false
    end
  end
  return true
end

-- Original source @GunsmithSceneSocketLogic.lua, lines 159-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.SceneSocket.GunsmithSceneSocketLogic][string:GetValidListExceptVirtual]
GunsmithSceneSocketLogic.GetValidListExceptVirtual = function(validList)
  local validListByFilter = {}

  local function matchItemID(itemID)
    local bVirtual = UAssembleWeaponDataLibrary.IsVirutalPartItem(itemID)
    if bVirtual then
      return
    end
    if not table.contains(validListByFilter, itemID) then
      table.insert(validListByFilter, itemID)
    end
  end

  if isvalid(validList) then
    for _, itemID in pairs(validList) do
      matchItemID(itemID)
    end
  end
  return validListByFilter
end

-- Original source @GunsmithSceneSocketLogic.lua, lines 183-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.SceneSocket.GunsmithSceneSocketLogic][string:GetValidListExceptHiddenInGunsmith]
GunsmithSceneSocketLogic.GetValidListExceptHiddenInGunsmith = function(validList)
  local validListExceptHiddenInGunsmith = {}

  local function matchItemID(itemID)
    local bIsHiddenInGunsmith = UAssembleWeaponDataLibrary.IsHiddenInGunsmith(itemID)
    if bIsHiddenInGunsmith then
      return
    end
    if not table.contains(validListExceptHiddenInGunsmith, itemID) then
      table.insert(validListExceptHiddenInGunsmith, itemID)
    end
  end

  if isvalid(validList) then
    for _, itemID in pairs(validList) do
      matchItemID(itemID)
    end
  end
  return validListExceptHiddenInGunsmith
end

-- Original source @GunsmithSceneSocketLogic.lua, lines 207-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.SceneSocket.GunsmithSceneSocketLogic][string:GetValidListExceptMPLockParts]
GunsmithSceneSocketLogic.GetValidListExceptMPLockParts = function(validList, weaponID)
  local validListExceptMPLockParts = {}

  local function matchItemID(itemID)
    local bIsValidMPPartID = WeaponAssemblyTool.IsValidMPPartID(weaponID, itemID)
    if not bIsValidMPPartID then
      return
    end
    if not table.contains(validListExceptMPLockParts, itemID) then
      table.insert(validListExceptMPLockParts, itemID)
    end
  end

  if isvalid(validList) then
    for _, itemID in pairs(validList) do
      matchItemID(itemID)
    end
  end
  return validListExceptMPLockParts
end

-- Original source @GunsmithSceneSocketLogic.lua, lines 231-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.SceneSocket.GunsmithSceneSocketLogic][string:IsMPUnlockFromWaponIDAndPartItemID]
GunsmithSceneSocketLogic.IsMPUnlockFromWaponIDAndPartItemID = function(weaponID, itemID)
end

-- Original source @GunsmithSceneSocketLogic.lua, lines 235-253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.SceneSocket.GunsmithSceneSocketLogic][string:GetFocusSocketInfo]
GunsmithSceneSocketLogic.GetFocusSocketInfo = function(focusSocketGUID, frontendSnapshot, dataContainer)
  dataContainer:Reset()
  if frontendSnapshot == nil then
    return
  end
  local frontendDataContainer = frontendSnapshot:GetSockets()
  local count = frontendDataContainer:GetCount()
  for i = 1, count do
    local socketData = frontendDataContainer:Get(i)
    local socketGUID = socketData:GetSocketGUID()
    if focusSocketGUID == socketGUID then
      local itemUIData = dataContainer:Add()
      itemUIData:SetData(socketData)
      itemUIData:SetShowName(true)
      break
    end
  end
end

-- Original source @GunsmithSceneSocketLogic.lua, lines 255-275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.SceneSocket.GunsmithSceneSocketLogic][string:GetAddSocketItemUIData]
GunsmithSceneSocketLogic.GetAddSocketItemUIData = function(dataContainer)
  if isinvalid(dataContainer) then
    return
  end
  dataContainer:Reset()
  local focusSocketID = GunsmithUIContextLogic.GetFocusSocketID()
  local frontendSnapshot = GunsmithUIContextLogic.GetWeaponSocketSnapshot4FrontEnd()
  local backupSnapshot = GunsmithUIContextLogic.GetWeaponSocketSnapshot4Backup()
  local bIsNotValid = isinvalid(frontendSnapshot) or isinvalid(backupSnapshot)
  if bIsNotValid then
    return
  end
  local frontendDataContainer = frontendSnapshot:GetSockets()
  local count = frontendDataContainer:GetCount()
  for i = 1, count do
    local socketData = frontendDataContainer:Get(i)
    GunsmithSceneSocketLogic.GetAddItemUIData(focusSocketID, socketData, backupSnapshot, dataContainer, false)
  end
end

-- Original source @GunsmithSceneSocketLogic.lua, lines 277-297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.SceneSocket.GunsmithSceneSocketLogic][string:GetRemoveSocketItemUIData]
GunsmithSceneSocketLogic.GetRemoveSocketItemUIData = function(dataContainer)
  if isinvalid(dataContainer) then
    return
  end
  dataContainer:Reset()
  local focusSocketID = GunsmithUIContextLogic.GetFocusSocketID()
  local frontendSnapshot = GunsmithUIContextLogic.GetWeaponSocketSnapshot4FrontEnd()
  local backupSnapshot = GunsmithUIContextLogic.GetWeaponSocketSnapshot4Backup()
  local bIsNotValid = isinvalid(frontendSnapshot) or isinvalid(backupSnapshot)
  if bIsNotValid then
    return
  end
  local backupDataContainer = backupSnapshot:GetSockets()
  local count = backupDataContainer:GetCount()
  for i = 1, count do
    local socketData = backupDataContainer:Get(i)
    GunsmithSceneSocketLogic.GetRemoveItemUIData(focusSocketID, socketData, frontendSnapshot, dataContainer)
  end
end

-- Original source @GunsmithSceneSocketLogic.lua, lines 299-317.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.SceneSocket.GunsmithSceneSocketLogic][string:GetGunsmithDebugPartList]
GunsmithSceneSocketLogic.GetGunsmithDebugPartList = function(dataContainer)
  local socket = GunsmithUIContextLogic.GetFocusSocket()
  if socket == nil then
    logerror("GunsmithSceneSocketLogic.GetGunsmithDebugPartList --- FocusSocket is nil!!!")
    return
  end
  local originalList = socket:GetValidPartItemList()
  local weaponID = GunsmithUIContextLogic.GetItemID()
  local validListExceptVirtual = GunsmithSceneSocketLogic.GetValidListExceptVirtual(originalList)
  local validListExceptHiddenInGunsmith = GunsmithSceneSocketLogic.GetValidListExceptHiddenInGunsmith(validListExceptVirtual)
  local validListExceptModeLocks = GunsmithUIContextLogic.GetValidListExceptModeLocks(validListExceptHiddenInGunsmith, weaponID)
  for _, id in pairs(originalList) do
    local itemUIData = dataContainer:Add()
    itemUIData:SetData(id, validListExceptVirtual, validListExceptHiddenInGunsmith, validListExceptModeLocks)
  end
end

return GunsmithSceneSocketLogic
