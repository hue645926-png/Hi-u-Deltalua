-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4SOL
-- Debug sources: @GunsmithSolutionProcessor4SOL.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithSolutionProcessor4SOL = {}

-- Original source @GunsmithSolutionProcessor4SOL.lua, lines 20-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4SOL][string:Ctor]
GunsmithSolutionProcessor4SOL.Ctor = function(self)
end

-- Original source @GunsmithSolutionProcessor4SOL.lua, lines 24-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4SOL][string:_GetShareSourceType]
GunsmithSolutionProcessor4SOL.GetShareSourceType = function(self, bIsRange)
  if bIsRange then
    return EGunsmtihSolutionShareSourceType.GunsmithSOLRangeInspector
  end
  return EGunsmtihSolutionShareSourceType.GunsmithSOLInspector
end

-- Original source @GunsmithSolutionProcessor4SOL.lua, lines 33-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4SOL][string:OnProcessSolutionSync]
GunsmithSolutionProcessor4SOL.OnProcessSolutionSync = function(self)
  local propinfo4Server = GunsmithUIContextLogic._InternalGetInventoryPropInfo()
  Module.ArmedForce:SetAssemblyCompletePropInfo(propinfo4Server)
end

-- Original source @GunsmithSolutionProcessor4SOL.lua, lines 40-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4SOL][string:OnProcessForeachIDsContainedFromDescriptionPartNode]
GunsmithSolutionProcessor4SOL.OnProcessForeachIDsContainedFromDescriptionPartNode = function(self, param)
  self:_InternalForeachIDsContainedFromDescriptionPartNode_FindIDsFromServer(param)
  self:_InternalForeachIDsContainedFromDescriptionPartNode_FindIDsFromServerLast(param)
  self:_InternalForeachIDsContainedFromDescriptionPartNode_FindIDsFromInventory(param)
end

-- Original source @GunsmithSolutionProcessor4SOL.lua, lines 46-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4SOL][string:_InternalForeachIDsContainedFromDescriptionPartNode_FindIDsFromServerLast]
GunsmithSolutionProcessor4SOL.InternalForeachIDsContainedFromDescriptionPartNode_FindIDsFromServerLast = function(self, param)
  local socketGUID2IDs = param:GetSocketGUID2IDs()
  local bIsEmpty = table.isempty(socketGUID2IDs)
  if bIsEmpty then
    return
  end
  local lastID2SocketGUIDsServer = self:GetLastID2SocketGUIDsServer(param)
  local bEmptyLastServer = table.isempty(lastID2SocketGUIDsServer)
  if bEmptyLastServer then
    return
  end
  local cacheServer = {}
  for socketGUID, itemID in pairs(socketGUID2IDs) do
    self:_InternalForeachIDsContainedFromDescriptionPartNode_FindIDFromServerLast(param, socketGUID, itemID, cacheServer, lastID2SocketGUIDsServer)
  end
  local lastSocketGUID2IDs = param:GetLastSocketGUID2IDs()
  local bNoLast = table.isempty(lastSocketGUID2IDs)
  param:SetSocketGUID2IDs(lastSocketGUID2IDs)
  param:SetLastSocketGUID2IDs({})
end

-- Original source @GunsmithSolutionProcessor4SOL.lua, lines 73-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4SOL][string:_InternalForeachIDsContainedFromDescriptionPartNode_FindIDFromServerLast]
GunsmithSolutionProcessor4SOL.InternalForeachIDsContainedFromDescriptionPartNode_FindIDFromServerLast = function(self, param, socketGUID, itemID, cacheServer, lastID2SocketGUIDsServer)
  local lastSocketGUIDsServer = lastID2SocketGUIDsServer[itemID]
  local bEmpty = table.isempty(lastSocketGUIDsServer)
  if bEmpty then
    param:AddItemID4LastSocketGUID2IDs(socketGUID, itemID)
    return
  end
  local index = setdefault(cacheServer[itemID], 1)
  local socketGUIDServer = lastSocketGUIDsServer[index]
  index = index + 1
  cacheServer[itemID] = index
  local weaponDescription4Server = param:GetWeaponDescription4Server()
  local serverItemID, itemGUID = GPModularWeaponDescLogic.GetWeaponPartNodeIDFromSocketGUID(weaponDescription4Server, socketGUIDServer)
  local bIsValid = serverItemID == itemID and itemGUID and itemGUID ~= 0
  if bIsValid then
    param:InvokeSuccessCallback(socketGUID, itemID, itemGUID)
    return
  end
  param:AddItemID4LastSocketGUID2IDs(socketGUID, itemID)
end

-- Original source @GunsmithSolutionProcessor4SOL.lua, lines 97-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4SOL][string:GetLastID2SocketGUIDsServer]
GunsmithSolutionProcessor4SOL.GetLastID2SocketGUIDsServer = function(self, param)
  local lastID2SocketGUIDsServer = {}
  local weaponDescription4Server = param:GetWeaponDescription4Server()
  local socketGUID2IDsServer = WeaponAssemblyTool.Desc_To_SocketGUID2IDs(weaponDescription4Server)
  local bEmptyServer = table.isempty(socketGUID2IDsServer)
  if bEmptyServer then
    return lastID2SocketGUIDsServer
  end
  local usedSocketGUID2IDsServer = param:GetUsedSocketGUID2IDsServer()
  for socketGUID, itemID in pairs(socketGUID2IDsServer) do
    local usedIDServer = usedSocketGUID2IDsServer[socketGUID]
    local bUsed = usedIDServer and usedIDServer == itemID
    if not bUsed then
      if lastID2SocketGUIDsServer[itemID] == nil then
        lastID2SocketGUIDsServer[itemID] = {}
      end
      table.insert(lastID2SocketGUIDsServer[itemID], socketGUID)
    end
  end
  return lastID2SocketGUIDsServer
end

-- Original source @GunsmithSolutionProcessor4SOL.lua, lines 121-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4SOL][string:_InternalForeachIDsContainedFromDescriptionPartNode_FindIDsFromInventory]
GunsmithSolutionProcessor4SOL.InternalForeachIDsContainedFromDescriptionPartNode_FindIDsFromInventory = function(self, param)
  local socketGUID2IDs = param:GetSocketGUID2IDs()
  local bIsEmpty = table.isempty(socketGUID2IDs)
  if bIsEmpty then
    return
  end
  local bContainsFromInventory = param:GetBContainsFromInventory()
  if not bContainsFromInventory then
    for socketGUID, itemID in pairs(socketGUID2IDs) do
      param:InvokeFailedCallback(socketGUID, itemID, 0)
    end
    return
  end
  local lastID2SocketGUIDs = {}
  for socketGUID, itemID in pairs(socketGUID2IDs) do
    if lastID2SocketGUIDs[itemID] == nil then
      lastID2SocketGUIDs[itemID] = {}
    end
    table.insert(lastID2SocketGUIDs[itemID], socketGUID)
  end
  for itemID, socketGUIDs in pairs(lastID2SocketGUIDs) do
    self:_InternalForeachIDsContainedFromDescriptionPartNode_FindIDFromInventory(param, itemID, socketGUIDs)
  end
end

-- Original source @GunsmithSolutionProcessor4SOL.lua, lines 149-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4SOL][string:_InternalForeachIDsContainedFromDescriptionPartNode_FindIDFromInventory]
GunsmithSolutionProcessor4SOL.InternalForeachIDsContainedFromDescriptionPartNode_FindIDFromInventory = function(self, param, itemID, socketGUIDs)
  local itemGUID
  local bEmpty = table.isempty(socketGUIDs)
  if bEmpty then
    return
  end
  local cache = param:GetCache()
  local groupID = param:GetGroupID()
  local bindGUIDs, unbindGUIDs = self:GetBindGUIDsAndUnbindGUIDs(itemID, groupID)
  local index = setdefault(cache[itemID], 1)
  for _, socketGUID in ipairs(socketGUIDs) do
    itemGUID, index = self:GetValidItemGUID(bindGUIDs, unbindGUIDs, index)
    local bIsValid = itemGUID and itemGUID ~= 0
    if bIsValid then
      param:InvokeSuccessCallback(socketGUID, itemID, itemGUID, true)
    else
      param:InvokeFailedCallback(socketGUID, itemID, 0)
    end
  end
  param:AddItemID4Cache(itemID, index)
end

-- Original source @GunsmithSolutionProcessor4SOL.lua, lines 171-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4SOL][string:GetValidItemGUID]
GunsmithSolutionProcessor4SOL.GetValidItemGUID = function(self, bindGUIDs, unbindGUIDs, index)
  local itemGUID
  local bindGUIDNum = table.nums(bindGUIDs)
  local unbindGUIDNum = table.nums(unbindGUIDs)
  if index > bindGUIDNum + unbindGUIDNum then
    return itemGUID, index
  end
  while index <= bindGUIDNum + unbindGUIDNum and (itemGUID == nil or itemGUID == 0) do
    if index <= bindGUIDNum then
      itemGUID = bindGUIDs[index]
    elseif index <= bindGUIDNum + unbindGUIDNum then
      itemGUID = unbindGUIDs[index - bindGUIDNum]
    end
    index = index + 1
  end
  return itemGUID, index
end

-- Original source @GunsmithSolutionProcessor4SOL.lua, lines 190-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4SOL][string:GetBindGUIDsAndUnbindGUIDs]
GunsmithSolutionProcessor4SOL.GetBindGUIDsAndUnbindGUIDs = function(self, itemID, groupID)
  local bindGUIDs = {}
  local unbindGUIDs = {}

  local function fReturnFunc()
    return bindGUIDs, unbindGUIDs
  end

  local allMatchItems = self:GetItemsById(itemID, groupID)
  local bEmpty = table.isempty(allMatchItems)
  if bEmpty then
    return fReturnFunc()
  end
  for _, itemBase in ipairs(allMatchItems) do
    local bIsValid = isvalid(itemBase) and itemBase.id == itemID and itemBase.gid ~= 0
    if bIsValid then
      local bIsBind = itemBase:CheckIsBind()
      if bIsBind then
        table.insert(bindGUIDs, itemBase.gid)
      else
        table.insert(unbindGUIDs, itemBase.gid)
      end
    end
  end
  return fReturnFunc()
end

-- Original source @GunsmithSolutionProcessor4SOL.lua, lines 216-218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4SOL][string:GetItemsById]
GunsmithSolutionProcessor4SOL.GetItemsById = function(self, itemID, groupID)
  return GunsmithUIContextLogic.GetItemList(itemID, groupID)
end

-- Original source @GunsmithSolutionProcessor4SOL.lua, lines 223-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4SOL][string:InternalGetGunsmithUIParam]
GunsmithSolutionProcessor4SOL.InternalGetGunsmithUIParam = function(self, propinfoFromImport, bIsSameWeapon, weaponGUID, groupID)
  local bIsValidWeaponGUID = weaponGUID and weaponGUID ~= 0
  if bIsSameWeapon and bIsValidWeaponGUID then
    local itembase = GunsmithUIContextLogic.GetItemByGid(weaponGUID, groupID)
    local bIsValid = isvalid(itembase)
    if bIsValid then
      return self:SetUIParamByItembase(propinfoFromImport, itembase, weaponGUID, groupID)
    end
  end
  local propInfo = WeaponAssemblyTool.GetGunPresetPropInfoByPropInfo(propinfoFromImport, groupID)
  propInfo = GunsmithSolutionMainLogic.ClearPropInfoGUIDsForSolution(propInfo)
  local uiParam = GunsmithUIParam.SetFromUserPropInfo(propInfo)
  uiParam:SetGroupID(groupID)
  local propInfoFromImport = GunsmithSolutionMainLogic.ClearPropInfoGUIDsForSolution(propinfoFromImport)
  uiParam:SetPropinfoFromImport(propInfoFromImport)
  uiParam:SetForceSycn(true)
  return true, uiParam
end

-- Original source @GunsmithSolutionProcessor4SOL.lua, lines 245-271.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4SOL][string:GetValidWeaponPropInfo]
GunsmithSolutionProcessor4SOL.GetValidWeaponPropInfo = function(self, propInfoEnterRange, handheldPropInfo, groupID)
  local propInfo = handheldPropInfo
  local bIsNotValid = not WeaponAssemblyTool.IsValidWeaponPropInfo(propInfo)
  if bIsNotValid then
    propInfo = propInfoEnterRange
  end
  bIsNotValid = not WeaponAssemblyTool.IsValidWeaponPropInfo(propInfo)
  if bIsNotValid then
    logerror("GunsmithSolutionProcessor4SOL:GetValidWeaponPropInfo -- propInfo: ", propInfo, " is not valid")
    return propInfo
  end
  local weaponGUID = propInfo.gid
  propInfo = WeaponAssemblyTool.RemovePropInfoGID(propInfo)
  local itembase = GunsmithUIContextLogic.GetItem(nil, weaponGUID, groupID)
  bIsNotValid = isinvalid(itembase)
  if bIsNotValid then
    propInfo = WeaponAssemblyTool.ResetSkinInfo(propInfo)
    propInfo = WeaponAssemblyTool.ResetPendantInfo(propInfo)
    return propInfo
  end
  WeaponAssemblyTool.SetPropInfoWeaponGID(propInfo, weaponGUID)
  local serverPropInfo = itembase:GetRawPropInfo()
  WeaponAssemblyTool.OverrideAppearanceInfoByPropInfo(propInfo, serverPropInfo)
  return propInfo
end

return GunsmithSolutionProcessor4SOL
