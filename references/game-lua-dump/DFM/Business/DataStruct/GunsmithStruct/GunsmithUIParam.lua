-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.GunsmithStruct.GunsmithUIParam
-- Debug source: @GunsmithUIParam.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/GunsmithStruct/GunsmithUIParam.lua
-- Native chunk: module_bytecode/000061_GunsmithUIParam.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local GunsmithUIParam = class("GunsmithUIParam", LuaObject)

function GunsmithUIParam:Ctor()
  self._itemID = 0
  self._guid = 0
  self._groupID = ESlotGroup.None
  self._userPropInfo = nil
  self._missionID = nil
  self._focusGUID = 0
  self._weaponSlotType = ESlotType.None
  self._mainTabIndex = nil
  self._propinfoFromImport = nil
  self._bNeedImport = false
  self._bForceSycn = false
end

function GunsmithUIParam:Destroy()
  self._userPropInfo = nil
  self._propinfoFromImport = nil
end

function GunsmithUIParam.Default()
  local uiParam = GunsmithUIParam:NewIns()
  return uiParam
end

function GunsmithUIParam.SetFromItemBase(itemBase, groupID)
  local uiParam = GunsmithUIParam:NewIns()
  groupID = groupID or Server.ArmedForceServer:GetGroupIDFromUIContext()
  uiParam:SetGroupID(groupID)
  if isinvalid(itemBase) then
    return uiParam
  end
  local itemID = itemBase.id
  local guid = itemBase.gid
  uiParam:SetItemID(itemID)
  uiParam:SetGUID(guid)
  return uiParam
end

function GunsmithUIParam.SetFromItemID(itemID, itemGUID, groupID)
  local uiParam = GunsmithUIParam:NewIns()
  groupID = groupID or Server.ArmedForceServer:GetGroupIDFromUIContext()
  uiParam:SetItemID(itemID)
  uiParam:SetGUID(itemGUID)
  uiParam:SetGroupID(groupID)
  return uiParam
end

function GunsmithUIParam.SetFromUserPropInfo(propinfo)
  local uiParam = GunsmithUIParam:NewIns()
  if isinvalid(propinfo) then
    return uiParam
  end
  local groupID = Server.ArmedForceServer:GetGroupIDFromUIContext()
  uiParam:SetUserPropInfo(propinfo)
  uiParam:SetGroupID(groupID)
  return uiParam
end

function GunsmithUIParam.SOLDefault()
  local uiParam = GunsmithUIParam:NewIns()
  uiParam:SetGroupID(ESlotGroup.Player)
  return uiParam
end

function GunsmithUIParam.SetFromPropInfoForRange(porpinfo, groupID)
  local uiParam = GunsmithUIParam:NewIns()
  if isinvalid(porpinfo) then
    return uiParam
  end
  local itemID = porpinfo.id
  uiParam:SetItemID(itemID)
  uiParam:SetGroupID(groupID)
  local guid = porpinfo.gid
  local bIsValid = guid ~= nil and guid ~= 0
  if bIsValid then
    uiParam:SetGUID(guid)
  else
    uiParam:SetUserPropInfo(porpinfo)
  end
  return uiParam
end

function GunsmithUIParam.DefaultRange(groupID, slotType)
  groupID = setdefault(groupID, ESlotGroup.SafeHouseRange)
  if groupID == ESlotGroup.SafeHouseRange or groupID == ESlotGroup.SOLChallengeRange then
    slotType = setdefault(slotType, ESlotType.MainWeaponLeft)
  else
    slotType = setdefault(slotType, ESlotType.MP_MainWeapon)
  end
  local uiParam = GunsmithUIParam:NewIns()
  uiParam:SetGroupID(groupID)
  uiParam:SetSlotType(slotType)
  return uiParam
end

function GunsmithUIParam.DefaultChallenge(groupID, slotType)
  groupID = setdefault(groupID, ESlotGroup.SOLChallenge)
  local uiParam = GunsmithUIParam:NewIns()
  uiParam:SetGroupID(groupID)
  uiParam:SetSlotType(slotType)
  return uiParam
end

function GunsmithUIParam:SetItemID(itemID)
  self._itemID = itemID
end

function GunsmithUIParam:SetGUID(guid)
  self._guid = guid
end

function GunsmithUIParam:SetGroupID(groupID)
  self._groupID = groupID
end

function GunsmithUIParam:SetItemBase(itemBase)
  self:SetUserPropInfo(nil)
  local itemID = 0
  local guid = 0
  if isvalid(itemBase) then
    itemID = itemBase.id
    guid = itemBase.gid
  end
  self:SetItemID(itemID)
  self:SetGUID(guid)
end

function GunsmithUIParam:SetUserPropInfo(propinfo)
  self._userPropInfo = propinfo
  local itemID = 0
  local guid = 0
  if isvalid(propinfo) then
    itemID = propinfo.id
    guid = propinfo.gid
  end
  self:SetItemID(itemID)
  self:SetGUID(guid)
end

function GunsmithUIParam:SetMissionID(missionID)
  self._missionID = missionID
end

function GunsmithUIParam:SetFocusGUID(guid)
  self._focusGUID = guid
end

function GunsmithUIParam:SetFocusGUIDByItembase(itemBase)
  local guid
  if isvalid(itemBase) then
    guid = itemBase.gid
  end
  local bIsValidGUID = guid and guid ~= 0
  if bIsValidGUID then
    self._focusGUID = guid
  end
end

function GunsmithUIParam:SetSlotType(slotType)
  self._weaponSlotType = slotType
end

function GunsmithUIParam:SetMainTabIndex(mainTabIndex)
  self._mainTabIndex = mainTabIndex
end

function GunsmithUIParam:SetPropinfoFromImport(propInfo)
  self._propinfoFromImport = propInfo
  self:SetNeedImport(true)
end

function GunsmithUIParam:SetNeedImport(bNeedImport)
  self._bNeedImport = bNeedImport
end

function GunsmithUIParam:SetForceSycn(bForceSycn)
  self._bForceSycn = bForceSycn
end

function GunsmithUIParam:GetItemID()
  return self._itemID
end

function GunsmithUIParam:GetGUID()
  return self._guid
end

function GunsmithUIParam:GetGroupID()
  return self._groupID
end

function GunsmithUIParam:GetUserPropInfo()
  return self._userPropInfo
end

function GunsmithUIParam:GetMissionID()
  return self._missionID
end

function GunsmithUIParam:GetFocusGUID()
  return self._focusGUID
end

function GunsmithUIParam:GetSlotType()
  return self._weaponSlotType
end

function GunsmithUIParam:GetMainTabIndex()
  return self._mainTabIndex
end

function GunsmithUIParam:GetPropinfoFromImport()
  return self._propinfoFromImport
end

function GunsmithUIParam:GetNeedImport()
  return self._bNeedImport
end

function GunsmithUIParam:GetForceSycn()
  return self._bForceSycn
end

return GunsmithUIParam
