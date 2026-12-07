-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartMainLogic
-- Debug sources: @GunsmithPartMainLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithPartMainLogic = {}

-- Original source @GunsmithPartMainLogic.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartMainLogic][string:OpenMainUI]
GunsmithPartMainLogic.OpenMainUI = function(uiParam)
  Module.Gunsmith:OpenStackUIWithParam(UIName2ID.GunsmithPartMainUI, uiParam)
end

-- Original source @GunsmithPartMainLogic.lua, lines 25-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartMainLogic][string:GetWeaponEquippedIDs]
GunsmithPartMainLogic.GetWeaponEquippedIDs = function(weaponDescription, socket)
  local id = 0
  local guid = 0

  local function fcallback()
    return id, guid
  end

  if isinvalid(weaponDescription) or isinvalid(socket) then
    return fcallback()
  end
  local socketGUID = socket:GetSocketGUID()
  id, guid = GunsmithUIContextLogic.GetWeaponDescriptionSocketItemIDs(weaponDescription, socketGUID)
  return fcallback()
end

-- Original source @GunsmithPartMainLogic.lua, lines 42-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartMainLogic][string:GetItemUIDatasSearchParamsFromUIContext]
GunsmithPartMainLogic.GetItemUIDatasSearchParamsFromUIContext = function(param)
  local bIsValid = isvalid(param)
  if not bIsValid then
    logerror("GunsmithPartMainLogic.GetItemUIDatasSearchParamsFromUIContext failed --  param: ", param)
    return
  end
  local weaponID = GunsmithUIContextLogic.GetItemID()
  param:SetWeaponID(weaponID)
  local socket = GunsmithUIContextLogic.GetFocusSocket()
  param:SetSocket(socket)
  if socket == nil then
    return
  end
  local localID = 0
  local localGUID = 0
  local serverID = 0
  local serverGUID = 0
  local bIsSimulateState = GunsmithUIContextLogic.GetIsSimulateState()
  if bIsSimulateState then
    local weaponDescription4Local = GunsmithUIContextLogic.GetWeaponDescription4BackupLocal()
    localID, localGUID = GunsmithPartMainLogic.GetWeaponEquippedIDs(weaponDescription4Local, socket)
  end
  local weaponDescription4Server = GunsmithUIContextLogic.GetWeaponDescription4BackupServer()
  serverID, serverGUID = GunsmithPartMainLogic.GetWeaponEquippedIDs(weaponDescription4Server, socket)
  param:SetEquippedID4Server(serverID)
  param:SetEquippedGUID4Server(serverGUID)
  param:SetEquippedID4Local(localID)
  param:SetEquippedGUID4Local(localGUID)
end

-- Original source @GunsmithPartMainLogic.lua, lines 83-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartMainLogic][string:GetPartMainListUIDatasFromContext]
GunsmithPartMainLogic.GetPartMainListUIDatasFromContext = function(dataContainer, param, missionRecordData)
  GunsmithPartMainLogic.GetItemUIDatasSearchParamsFromUIContext(param)
  GunsmithUIContextLogic.GetPartMainListUIDatas(dataContainer, param, missionRecordData)
end

-- Original source @GunsmithPartMainLogic.lua, lines 88-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartMainLogic][string:IsParentSimulateFromFocusSocket]
GunsmithPartMainLogic.IsParentSimulateFromFocusSocket = function()
  local socket = GunsmithUIContextLogic.GetFocusSocket()
  if socket == nil then
    return
  end
  local socketFlag = GunsmithUIContextLogic.GetSocketFlagBySocket(socket)
  local bIsParentSimulate = GPModularWeaponDescLogic.IsParentSimulateState(socketFlag)
  return bIsParentSimulate
end

-- Original source @GunsmithPartMainLogic.lua, lines 98-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartMainLogic][string:GetItemChangeTypeFromDataChange]
GunsmithPartMainLogic.GetItemChangeTypeFromDataChange = function(dataChange, itemID)
  local propChangeType
  if isinvalid(dataChange) then
    return propChangeType
  end
  local propChangeList = dataChange.prop_changes
  if isinvalid(propChangeList) then
    return propChangeType
  end
  for _, propChange in pairs(propChangeList) do
    if isvalid(propChange) and isvalid(propChange.prop) and propChange.prop.id == itemID then
      propChangeType = propChange.change_type
      break
    end
  end
  return propChangeType
end

-- Original source @GunsmithPartMainLogic.lua, lines 116-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartMainLogic][string:GetItemGUIDFromDataChange]
GunsmithPartMainLogic.GetItemGUIDFromDataChange = function(dataChange, itemID)
  local itemGUID = 0
  if isinvalid(dataChange) then
    return itemGUID
  end
  local propChangeList = dataChange.prop_changes
  if isinvalid(propChangeList) then
    return itemGUID
  end
  for _, propChange in pairs(propChangeList) do
    if isvalid(propChange) and propChange.change_type == PropChangeType.Add then
      local propInfo = propChange.prop
      if isvalid(propInfo) and propInfo.id == itemID then
        itemGUID = propInfo.gid
        break
      end
    end
  end
  return itemGUID
end

-- Original source @GunsmithPartMainLogic.lua, lines 137-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartMainLogic][string:CSCheapBuyReq]
GunsmithPartMainLogic.CSCheapBuyReq = function(req, bShowErrTip)
  Server.GunsmithServer:CSCheapBuyReq(req, bShowErrTip)
end

-- Original source @GunsmithPartMainLogic.lua, lines 141-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartMainLogic][string:CSSerialCheapBuyReq]
GunsmithPartMainLogic.CSSerialCheapBuyReq = function(req, bShowErrTip, fCallback)
  Server.GunsmithServer:CSSerialCheapBuyReq(req, bShowErrTip, fCallback)
end

-- Original source @GunsmithPartMainLogic.lua, lines 145-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartMainLogic][string:GetPartFilterShowBitBySocketID]
GunsmithPartMainLogic.GetPartFilterShowBitBySocketID = function(inSocketID)
  return UPartsFilterTableManager.Get():GetFilterBit(inSocketID)
end

-- Original source @GunsmithPartMainLogic.lua, lines 149-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartMainLogic][string:GetPartFilterBuffNum]
GunsmithPartMainLogic.GetPartFilterBuffNum = function()
  return UPartsFilterTableManager.Get():GetPartsFilterBuffNum()
end

-- Original source @GunsmithPartMainLogic.lua, lines 153-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartMainLogic][string:GetPartFilteTypeNum]
GunsmithPartMainLogic.GetPartFilteTypeNum = function()
  return UPartsFilterTableManager.Get():GetPartsFilterTypeNum()
end

-- Original source @GunsmithPartMainLogic.lua, lines 157-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartMainLogic][string:GetPartFilteBitLength]
GunsmithPartMainLogic.GetPartFilteBitLength = function()
  local buffNum = GunsmithPartMainLogic.GetPartFilterBuffNum()
  local typeNum = GunsmithPartMainLogic.GetPartFilteTypeNum()
  return buffNum + typeNum
end

-- Original source @GunsmithPartMainLogic.lua, lines 163-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartMainLogic][string:GetPartFilteNameByID]
GunsmithPartMainLogic.GetPartFilteNameByID = function(ID)
  local filterDisplayName = WeaponHelperTool.GetFilterDisplayNameByID(ID)
  if filterDisplayName == nil then
    return "None Name"
  end
  return filterDisplayName
end

-- Original source @GunsmithPartMainLogic.lua, lines 171-211.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartMainLogic][string:GetPlayerPartFilterValidList]
GunsmithPartMainLogic.GetPlayerPartFilterValidList = function(validList, param)
  local bIsValid = not table.isempty(validList)
  if not bIsValid then
    return validList
  end
  bIsValid = isvalid(param)
  if not bIsValid then
    return validList
  end
  local filterBit = param:GetFilterBit()
  if filterBit == 0 then
    return validList
  end
  local filterValidList = {}
  local filterIDs = {}
  local filterBitLength = GunsmithPartMainLogic.GetPartFilteBitLength()
  for i = 1, filterBitLength do
    local bit = 1 << i - 1
    if filterBit & bit ~= 0 then
      table.insert(filterIDs, i)
    end
  end

  local function fFilterFunc(itemID)
    for _, filterID in ipairs(filterIDs) do
      local bIsValidPartItemID = UPartsFilterTableManager.Get():IsValidPartItemID(filterID, itemID)
      if bIsValidPartItemID then
        table.insert(filterValidList, itemID)
        return
      end
    end
  end

  for _, itemID in ipairs(validList) do
    fFilterFunc(itemID)
  end
  return filterValidList
end

-- Original source @GunsmithPartMainLogic.lua, lines 213-222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartMainLogic][string:SetForbidData]
GunsmithPartMainLogic.SetForbidData = function(itemID, itemUIData)
  local bIsForbid = GunsmithPartMainLogic.ForbidPartEquip(itemID)
  itemUIData:SetIsForbid(bIsForbid)
  local bIsForbidPart = bIsForbid
  bIsForbidPart = bIsForbidPart or GunsmithPartMainLogic.IsForbidPart(itemID)
  itemUIData:SetIsForbidPart(bIsForbidPart)
end

-- Original source @GunsmithPartMainLogic.lua, lines 224-230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartMainLogic][string:ForbidPartEquip]
GunsmithPartMainLogic.ForbidPartEquip = function(itemID)
  local slotType = GunsmithUIContextLogic.GetCurSlotType()
  local weaponID = GunsmithUIContextLogic.GetItemID()
  local bIsForbidInstall = WeaponAssemblyTool.IsForbidInstallPartByWeaponID(weaponID, itemID, slotType)
  return bIsForbidInstall
end

-- Original source @GunsmithPartMainLogic.lua, lines 232-237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartMainLogic][string:IsForbidPart]
GunsmithPartMainLogic.IsForbidPart = function(itemID)
  local weaponID = GunsmithUIContextLogic.GetItemID()
  local bIsForbidPart = WeaponAssemblyTool.IsForbidPartByWeaponID(weaponID, itemID)
  return bIsForbidPart
end

-- Original source @GunsmithPartMainLogic.lua, lines 239-242.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartMainLogic][string:SetExpiredData]
GunsmithPartMainLogic.SetExpiredData = function(itemID, itemUIData)
  local bIsExpired = GunsmithUIContextLogic.IsExpired4PartID(itemID)
  itemUIData:SetIsExpired(bIsExpired)
end

-- Original source @GunsmithPartMainLogic.lua, lines 244-264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartMainLogic][string:_InternalResolveUnEquipUnlock]
GunsmithPartMainLogic.InternalResolveUnEquipUnlock = function(itemID, socketGUID, flag, bUnlock)
  local bIsSimulate = GPModularWeaponDescLogic.IsSimulateState(flag)
  if bIsSimulate and bUnlock then
    bUnlock = false
  end
  if bUnlock then
    return bUnlock
  end
  local weaponDescription4Backup = GunsmithUIContextLogic.GetWeaponDescription4BackupServer()
  local itemID4Server, _ = GunsmithUIContextLogic.GetWeaponDescriptionSocketItemIDs(weaponDescription4Backup, socketGUID)
  local bIsEquipped = itemID4Server == itemID
  if bIsEquipped then
    return true
  end
  return bUnlock
end

return GunsmithPartMainLogic
