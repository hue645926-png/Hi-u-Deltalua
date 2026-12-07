-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>
-- Debug sources: @GunsmithUIContextProcessor4Range.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithUIContextProcessor4Ra_truncated = {}

-- Original source @GunsmithUIContextProcessor4Range.lua, lines 15-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:Ctor]
GunsmithUIContextProcessor4Ra_truncated.Ctor = function(self)
end

-- Original source @GunsmithUIContextProcessor4Range.lua, lines 18-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:OverrideContext]
GunsmithUIContextProcessor4Ra_truncated.OverrideContext = function(self)
  self:InternalOverridePropinfo()
  self:_InternalSyncFrontend()
  self:_InternalSyncBackup()
end

-- Original source @GunsmithUIContextProcessor4Range.lua, lines 24-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:OverrideContextFromServerPartUpdated]
GunsmithUIContextProcessor4Ra_truncated.OverrideContextFromServerPartUpdated = function(self, propinfo4Local)
end

-- Original source @GunsmithUIContextProcessor4Range.lua, lines 28-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:OverrideContextBackupFromDescription]
GunsmithUIContextProcessor4Ra_truncated.OverrideContextBackupFromDescription = function(self, inWeaponDescription, bOverrideSkinInfo, bOverridePendantInfo)
  GunsmithUIContextLogic.SetWeaponDescription4SyncFromServer()
  local syncWeaponDescription = GunsmithUIContextLogic.GetWeaponDescription4Sync()
  self:_InternalOverrideContextBackupFromDescription(syncWeaponDescription, inWeaponDescription, bOverrideSkinInfo, bOverridePendantInfo)
  local propinfo4Sync = WeaponAssemblyTool.Desc_To_PropInfo(syncWeaponDescription)
  self:InternalInvokeRangeDataUpdated(propinfo4Sync)
end

-- Original source @GunsmithUIContextProcessor4Range.lua, lines 37-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:SyncAddPartNode]
GunsmithUIContextProcessor4Ra_truncated.SyncAddPartNode = function(self, itemID, itemGUID, socketGUID, bUnlock)
  self:InternalInvokeRangeDataUpdated()
end

-- Original source @GunsmithUIContextProcessor4Range.lua, lines 41-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:SyncRemovePartNode]
GunsmithUIContextProcessor4Ra_truncated.SyncRemovePartNode = function(self, socketGUID, bUnlock)
  GunsmithUIContextLogic.SetWeaponDescription4SyncFromServer()
  local syncWeaponDescription = GunsmithUIContextLogic.GetWeaponDescription4Sync()
  local bSuccess, result = self:InternalRemovePartNode(socketGUID, syncWeaponDescription)
  if not bSuccess then
    logerror("GunsmithUIContextProcessor4Range.SyncRemovePartNode, fail:", socketGUID)
    return
  end
  local syncPropinfo = self:InteralFormatParam4SyncContext()
  self:InternalInvokeRangeDataUpdated(syncPropinfo)
end

-- Original source @GunsmithUIContextProcessor4Range.lua, lines 53-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:PreProcessSyncTuneNodeValue]
GunsmithUIContextProcessor4Ra_truncated.PreProcessSyncTuneNodeValue = function(self, socketGUID)
end

-- Original source @GunsmithUIContextProcessor4Range.lua, lines 56-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:SyncTuneNodeValue]
GunsmithUIContextProcessor4Ra_truncated.SyncTuneNodeValue = function(self, socketGUID)
  self:OnSyncTuneNodeValue(socketGUID)
end

-- Original source @GunsmithUIContextProcessor4Range.lua, lines 60-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:OnSyncTuneNodeValue]
GunsmithUIContextProcessor4Ra_truncated.OnSyncTuneNodeValue = function(self, socketGUID)
  self:InternalInvokeRangeDataUpdated()
end

-- Original source @GunsmithUIContextProcessor4Range.lua, lines 64-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:SyncPart2ServerFromFrontend]
GunsmithUIContextProcessor4Ra_truncated.SyncPart2ServerFromFrontend = function(self)
  self:InternalInvokeRangeDataUpdated(nil, nil, false, false)
end

-- Original source @GunsmithUIContextProcessor4Range.lua, lines 68-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:OnUIStateUpdated]
GunsmithUIContextProcessor4Ra_truncated.OnUIStateUpdated = function(self)
  local weaponDesctipntion4Server = GunsmithUIContextLogic.GetWeaponDescription4BackupServer()
  local backup = GunsmithUIContextLogic.GetBackup()
  backup:SetWeaponDescription(weaponDesctipntion4Server)
end

-- Original source @GunsmithUIContextProcessor4Range.lua, lines 74-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:OnOverrideContextFromServerSkinUpdated]
GunsmithUIContextProcessor4Ra_truncated.OnOverrideContextFromServerSkinUpdated = function(self, skinInfoParam)
  local weaponDescription4Server = GunsmithUIContextLogic.GetWeaponDescription4BackupServer()
  GPModularWeaponDescLogic.SetSkinFromPbWeaponSkinInfoParam(weaponDescription4Server, skinInfoParam)
end

-- Original source @GunsmithUIContextProcessor4Range.lua, lines 79-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:InteralFormatParam4SyncContext]
GunsmithUIContextProcessor4Ra_truncated.InteralFormatParam4SyncContext = function(self)
  local weaponDescription4Sync = GunsmithUIContextLogic.GetWeaponDescription4Sync()
  local propinfo4Sync = WeaponAssemblyTool.Desc_To_PropInfo(weaponDescription4Sync)
  return propinfo4Sync
end

-- Original source @GunsmithUIContextProcessor4Range.lua, lines 85-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:InteralFormatParam4FrontendContext]
GunsmithUIContextProcessor4Ra_truncated.InteralFormatParam4FrontendContext = function(self)
  local weaponDescription4Frontend = GunsmithUIContextLogic.GetWeaponDescription4Frontend()
  local propinfo4Frontend = WeaponAssemblyTool.Desc_To_PropInfo(weaponDescription4Frontend)
  return propinfo4Frontend
end

-- Original source @GunsmithUIContextProcessor4Range.lua, lines 91-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:InternalInvokeRangeDataUpdated]
GunsmithUIContextProcessor4Ra_truncated.InternalInvokeRangeDataUpdated = function(self, newPropinfo, bBroadcastEvent, bOverrideSkinInfo, bOverridePendantInfo)
  local uiParam = self:_InternalRangeUpdatePropInfo(newPropinfo, bOverrideSkinInfo, bOverridePendantInfo)
  self:_InternalInvokeRangeDataUpdated(uiParam, bBroadcastEvent)
end

-- Original source @GunsmithUIContextProcessor4Range.lua, lines 97-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:_InternalInvokeRangeDataUpdated]
GunsmithUIContextProcessor4Ra_truncated.InternalInvokeRangeDataUpdated__L97_103 = function(self, uiParam, bBroadcastEvent)
  bBroadcastEvent = setdefault(bBroadcastEvent, true)
  if not bBroadcastEvent then
    return
  end
  Module.Gunsmith.Config.Events.evtGunsmithOnRangeDataUpdated:Invoke(uiParam)
end

-- Original source @GunsmithUIContextProcessor4Range.lua, lines 106-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:_InternalRangeUpdatePropInfo]
GunsmithUIContextProcessor4Ra_truncated.InternalRangeUpdatePropInfo = function(self, newPropinfo, bOverrideSkinInfo, bOverridePendantInfo)
  if isinvalid(newPropinfo) then
    newPropinfo = self:InteralFormatParam4FrontendContext()
  end
  local uiParam = GunsmithUIContextLogic.GetUIParam()
  local itemBase = self:InteralRefreshOrAddAssembleWeapon(newPropinfo, bOverrideSkinInfo, bOverridePendantInfo)
  uiParam:SetItemBase(itemBase)
  return uiParam
end

-- Original source @GunsmithUIContextProcessor4Range.lua, lines 118-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:InternalOverridePropinfo]
GunsmithUIContextProcessor4Ra_truncated.InternalOverridePropinfo = function(self)
  local bUser, userPropInfo = GunsmithUIContextLogic.GetIsFromUserPropInfo()
  local propInfo
  if bUser then
    propInfo = userPropInfo
  else
    local guid = GunsmithUIContextLogic.GetGUID()
    propInfo = GunsmithUIContextLogic.GetRangeWeaponPropInfoByWeaponGUID(guid)
    if isinvalid(propInfo) then
      propInfo = nil
      logerror("GunsmithUIContextProcessor4Range:InternalOverridePropinfo -- propInfo is nil!!! guid: ", guid)
    end
  end
  GunsmithUIContextLogic.SetPropInfo(propInfo)
  return propInfo
end

-- Original source @GunsmithUIContextProcessor4Range.lua, lines 136-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:_InternalSyncFrontend]
GunsmithUIContextProcessor4Ra_truncated.InternalSyncFrontend = function(self)
  local frontend = GunsmithUIContextLogic.GetFrontend()
  local propinfo = GunsmithUIContextLogic.GetPropInfo()
  frontend:SetWeaponDescription(propinfo)
  self:OnFrontendUpdated()
end

-- Original source @GunsmithUIContextProcessor4Range.lua, lines 143-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:_InternalSyncBackup]
GunsmithUIContextProcessor4Ra_truncated.InternalSyncBackup = function(self)
  local description = GunsmithUIContextLogic.GetWeaponDescription4Frontend()
  self:OnBackupUpdated(description)
end

-- Original source @GunsmithUIContextProcessor4Range.lua, lines 148-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:OnBackupUpdated]
GunsmithUIContextProcessor4Ra_truncated.OnBackupUpdated = function(self, inWeaponDescription)
  local backup = GunsmithUIContextLogic.GetBackup()
  if backup == nil then
    return
  end
  local backupWeaponDescription = backup:GetWeaponDescription()
  if isvalid(inWeaponDescription) then
    GPModularWeaponDescLogic.BuildFromModularWeaponDesc(backupWeaponDescription, inWeaponDescription)
  end
  GPModularWeaponDescLogic.RefreshSocketNodeFlag(backupWeaponDescription)
  backup:SetWeaponSocketSnapshot()
end

-- Original source @GunsmithUIContextProcessor4Range.lua, lines 169-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:RangeSetSkinID]
GunsmithUIContextProcessor4Ra_truncated.RangeSetSkinID = function(self, skinID, skinGUID, bApplyAll)
  local uiParam = GunsmithUIContextLogic.GetUIParam()

  local function fCallback()
    self:_InternalInvokeRangeDataUpdated(uiParam, bBroadcastEvent)
    return
  end

  local newPropinfo = self:InteralFormatParam4FrontendContext()
  newPropinfo.weapon.skin_id = skinID
  newPropinfo.weapon.skin_gid = skinGUID
  local itemBase = self:InteralRefreshOrAddAssembleWeapon(newPropinfo, false, true)
  uiParam:SetItemBase(itemBase)
  if not bApplyAll then
    return fCallback()
  end
  local propInfoList = {}
  local weaponID = GunsmithUIContextLogic.GetItemID()
  GunsmithUIContextLogic.SetSOLWeaponSkinID(weaponID, skinID, skinGUID)

  local function fGetRangeAllWeaponByWeaponID()
    local allAvailableWeapons = Module.Range:GetAllAvailableWeapons()
    local bIsNotValid = isinvalid(allAvailableWeapons)
    if bIsNotValid then
      return
    end
    for _, weappnItemBase in pairs(allAvailableWeapons) do
      if weappnItemBase.id == weaponID then
        local propInfo = weappnItemBase:GetRawPropInfo()
        propInfo.weapon.skin_id = skinID
        propInfo.weapon.skin_gid = skinGUID
        propInfoList[propInfo.gid] = propInfo
      end
    end
  end

  fGetRangeAllWeaponByWeaponID()
  for _, propInfo in pairs(propInfoList) do
    self:InteralRefreshOrAddAssembleWeapon(propInfo)
  end
  fCallback()
end

-- Original source @GunsmithUIContextProcessor4Range.lua, lines 216-261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:RangeSetPendantID]
GunsmithUIContextProcessor4Ra_truncated.RangeSetPendantID = function(self, pendantID, pendantGUID, bApplyAll)
  local uiParam = GunsmithUIContextLogic.GetUIParam()

  local function fCallback()
    self:_InternalInvokeRangeDataUpdated(uiParam, bBroadcastEvent)
    return
  end

  local newPropinfo = self:InteralFormatParam4FrontendContext()
  newPropinfo.weapon.pendant_id = pendantID
  newPropinfo.weapon.pendant_gid = pendantGUID
  local itemBase = self:InteralRefreshOrAddAssembleWeapon(newPropinfo, true, false)
  uiParam:SetItemBase(itemBase)
  if not bApplyAll then
    return fCallback()
  end
  local propInfoList = {}
  local weaponID = GunsmithUIContextLogic.GetItemID()
  GunsmithUIContextLogic.SetSOLWeaponPendantID(weaponID, pendantID, pendantGUID)

  local function fGetRangeAllWeaponByWeaponID(findWeaponID)
    local allAvailableWeapons = Module.Range:GetAllAvailableWeapons()
    local bIsNotValid = isinvalid(allAvailableWeapons)
    if bIsNotValid then
      return
    end
    for _, weappnItemBase in pairs(allAvailableWeapons) do
      if weappnItemBase.id == weaponID then
        local propInfo = weappnItemBase:GetRawPropInfo()
        propInfo.weapon.pendant_id = pendantID
        propInfo.weapon.pendant_gid = pendantGUID
        propInfoList[propInfo.gid] = propInfo
      end
    end
  end

  fGetRangeAllWeaponByWeaponID(weaponID)
  for _, propInfo in pairs(propInfoList) do
    self:InteralRefreshOrAddAssembleWeapon(propInfo)
  end
  fCallback()
end

-- Original source @GunsmithUIContextProcessor4Range.lua, lines 264-277.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:InteralRefreshOrAddAssembleWeapon]
GunsmithUIContextProcessor4Ra_truncated.InteralRefreshOrAddAssembleWeapon = function(self, propInfo, bOverrideSkinInfo, bOverridePendantInfo)
  local bIsValid = isvalid(propInfo)
  if not bIsValid then
    return nil
  end
  if propInfo.gid == 0 then
    propInfo.gid = GunsmithUIContextLogic.GetRangeGUID()
    propInfo = self:SetDefaultSkinInfo(propInfo, bOverrideSkinInfo, bOverridePendantInfo)
  end
  local weaponItemBase = Module.Range:AddAssembleWeapon(propInfo.gid, propInfo)
  Module.Gunsmith.Config.Events.evtGunsmithOnRangeAddOrUpdateAssembleWeapon:Invoke(propInfo.gid)
  return weaponItemBase
end

-- Original source @GunsmithUIContextProcessor4Range.lua, lines 279-283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:SetDefaultSkinInfo]
GunsmithUIContextProcessor4Ra_truncated.SetDefaultSkinInfo = function(self, propInfo, bOverrideSkinInfo, bOverridePendantInfo)
  propInfo = self:_InternalOverriderSkinInfo(propInfo, bOverrideSkinInfo)
  propInfo = self:_InternalOverriderPendantInfo(propInfo, bOverridePendantInfo)
  return propInfo
end

-- Original source @GunsmithUIContextProcessor4Range.lua, lines 285-302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:_InternalOverriderSkinInfo]
GunsmithUIContextProcessor4Ra_truncated.InternalOverriderSkinInfo = function(self, propInfo, bOverrideSkinInfo)
  bOverrideSkinInfo = setdefault(bOverrideSkinInfo, true)
  if not bOverrideSkinInfo then
    return propInfo
  end
  local bIsValid = isvalid(propInfo)
  if not bIsValid then
    return propInfo
  end
  local weaponID = propInfo.id
  local skinID = GunsmithUIContextLogic.GetSOLGlobalSkinEquippedIDByWeaponID(weaponID)
  local skinGUID = GunsmithUIContextLogic.GetSOLGlobalSkinEquippedGUIDByWeaponID(weaponID)
  propInfo.weapon.skin_id = skinID
  propInfo.weapon.skin_gid = skinGUID
  return propInfo
end

-- Original source @GunsmithUIContextProcessor4Range.lua, lines 304-321.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:_InternalOverriderPendantInfo]
GunsmithUIContextProcessor4Ra_truncated.InternalOverriderPendantInfo = function(self, propInfo, bOverridePendantInfo)
  bOverridePendantInfo = setdefault(bOverridePendantInfo, true)
  if not bOverridePendantInfo then
    return propInfo
  end
  local bIsValid = isvalid(propInfo)
  if not bIsValid then
    return propInfo
  end
  local weaponID = propInfo.id
  local pendantID = GunsmithUIContextLogic.GetSOLGlobalPendantEquippedIDByWeaponID(weaponID)
  local pendantGUID = GunsmithUIContextLogic.GetSOLGlobalPendantEquippedGUIDByWeaponID(weaponID)
  propInfo.weapon.pendant_id = pendantID
  propInfo.weapon.pendant_gid = pendantGUID
  return propInfo
end

-- Original source @GunsmithUIContextProcessor4Range.lua, lines 323-325.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:ProcessRemoveAllPart]
GunsmithUIContextProcessor4Ra_truncated.ProcessRemoveAllPart = function(self)
  self:InternalRemoveAllPart()
end

-- Original source @GunsmithUIContextProcessor4Range.lua, lines 327-329.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:SyncPropInfo2Server]
GunsmithUIContextProcessor4Ra_truncated.SyncPropInfo2Server = function(self, propinfo4Sync, fCallBack)
  self:InternalInvokeRangeDataUpdated(propinfo4Sync)
end

-- Original source @GunsmithUIContextProcessor4Range.lua, lines 332-338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:ProcessLinkWeaponDescriptionNodeGUID]
GunsmithUIContextProcessor4Ra_truncated.ProcessLinkWeaponDescriptionNodeGUID = function(self, weaponDescription, bContainsFromInventory, bOverrideSkinInfo)
  local weaponGUID = GunsmithUIContextLogic.GetGUID()
  GPModularWeaponDescLogic.SetPartNodeGUID(weaponDescription, 0, weaponGUID)
  self:InternalRelinkWeaponDescriptionRootNodeGUID(weaponDescription)
  return nil, nil
end

return GunsmithUIContextProcessor4Ra_truncated
