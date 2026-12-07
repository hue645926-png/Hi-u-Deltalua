-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Data.GunsmithServerPrecessor
-- Debug sources: @GunsmithServerPrecessor.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithServerPrecessor = {}

-- Original source @GunsmithServerPrecessor.lua, lines 19-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithServerPrecessor][string:Ctor]
GunsmithServerPrecessor.Ctor = function(self)
end

-- Original source @GunsmithServerPrecessor.lua, lines 22-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithServerPrecessor][string:Destroy]
GunsmithServerPrecessor.Destroy = function(self)
  self:RemoveListener()
end

-- Original source @GunsmithServerPrecessor.lua, lines 26-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithServerPrecessor][string:AddListener]
GunsmithServerPrecessor.AddListener = function(self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtPostUpdateDeposData, self._OnPostUpdateDeposData, self)
  self:AddLuaEvent(Server.GunsmithServer.Events.evtCSWAssemblyDepositPropUpdateRes, self._OnProcessServerDataUpdated, self)
  self:AddLuaEvent(Server.GunsmithServer.Events.evtCSWAssemblyApplySkinRes, self._OnProcessCSWAssemblyApplySkinRes, self)
  self:AddLuaEvent(Server.GunsmithServer.Events.evtCSWAssemblyModifySkinRes, self._OnProcessCSAssemblyModifySkinRes, self)
  self:AddLuaEvent(Server.GunsmithServer.Events.evtCSWAssemblyDepositPropUpdateIllegalPartRes, self._OnProcessCSWAssemblyDepositPropUpdateIllegalPartRes, self)
  self:AddLuaEvent(Server.CollectionServer.Events.evtCollectionUsePropSucess, self._OnProcessCollectionUsePropSucess, self)
  self:AddLuaEvent(Server.GunsmithServer.Events.evtCSWeaponGetRecommendSharingCodeRes, self._OnCSWeaponGetRecommendSharingCodeRes, self)
  self:AddLuaEvent(Server.SettlementServer.Events.evtInventoryCollectionFetchFinished, self._OnInventoryCollectionFetchFinished, self)
end

-- Original source @GunsmithServerPrecessor.lua, lines 38-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithServerPrecessor][string:RemoveListener]
GunsmithServerPrecessor.RemoveListener = function(self)
  self:RemoveLuaEvent(Server.InventoryServer.Events.evtPostUpdateDeposData)
  self:RemoveLuaEvent(Server.GunsmithServer.Events.evtCSWAssemblyDepositPropUpdateRes)
  self:RemoveLuaEvent(Server.GunsmithServer.Events.evtCSWAssemblyApplySkinRes)
  self:RemoveLuaEvent(Server.GunsmithServer.Events.evtCSWAssemblyModifySkinRes)
  self:RemoveLuaEvent(Server.GunsmithServer.Events.evtCSWAssemblyDepositPropUpdateIllegalPartRes)
  self:RemoveLuaEvent(Server.CollectionServer.Events.evtCollectionUsePropSucess)
  self:RemoveLuaEvent(Server.GunsmithServer.Events.evtCSWeaponGetRecommendSharingCodeRes)
  self:RemoveLuaEvent(Server.SettlementServer.Events.evtInventoryCollectionFetchFinished)
end

-- Original source @GunsmithServerPrecessor.lua, lines 50-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithServerPrecessor][string:_OnPostUpdateDeposData]
GunsmithServerPrecessor.OnPostUpdateDeposData = function(self, dataChange)
  if dataChange == nil then
    return
  end
  local reason_white_list = {}
  reason_white_list[ePropChangeReason.AuctionBuy] = true
  reason_white_list[ePropChangeReason.MallSvrBuy] = true
  local reason = dataChange.reason
  local bMatched = reason_white_list[reason] ~= nil
  if not bMatched then
    return
  end
  self:SetWeaponItemGUIDFormUserByCSCheapBuyRes(dataChange)
  Module.Gunsmith.Config.Events.evtGunsmithCSPostUpdateDeposData:Invoke(dataChange)
end

-- Original source @GunsmithServerPrecessor.lua, lines 73-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithServerPrecessor][string:_OnProcessServerDataUpdated]
GunsmithServerPrecessor.OnProcessServerDataUpdated = function(self, res)
  self:RefreshUIParamFromUser()
  self:ProcessContextFromServerResponse(res)
  GunsmithUIContextLogic.ProcessContext()
  self:ProcessPartItemRemoveFromDeposData(res)
  GunsmithUIContextLogic.ProcessSolutionSync(res)
  Module.Gunsmith.Config.Events.evtGunsmithCSPostAssemblyDepositPropUpdate:Invoke()
end

-- Original source @GunsmithServerPrecessor.lua, lines 86-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithServerPrecessor][string:_OnProcessCSWAssemblyApplySkinRes]
GunsmithServerPrecessor.OnProcessCSWAssemblyApplySkinRes = function(self)
  GunsmithUIContextLogic.OverrideContextFromServerSkinUpdated()
  Module.Gunsmith.Config.Events.evtGunsmithCSPostAssemblyApplySkin:Invoke()
end

-- Original source @GunsmithServerPrecessor.lua, lines 92-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithServerPrecessor][string:_OnProcessCSAssemblyModifySkinRes]
GunsmithServerPrecessor.OnProcessCSAssemblyModifySkinRes = function(self)
  GunsmithUIContextLogic.OverrideContextFromServerSkinUpdated()
  Module.Gunsmith.Config.Events.evtGunsmithCSPostAssemblyModifySkin:Invoke()
end

-- Original source @GunsmithServerPrecessor.lua, lines 98-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithServerPrecessor][string:_OnProcessCSWAssemblyDepositPropUpdateIllegalPartRes]
GunsmithServerPrecessor.OnProcessCSWAssemblyDepositPropUpdateIllegalPartRes = function(self, weaponID, weaponGID, dataType)
  self:ProcessIllegalPart(weaponID, weaponGID, dataType)
end

-- Original source @GunsmithServerPrecessor.lua, lines 102-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithServerPrecessor][string:_OnProcessCollectionUsePropSucess]
GunsmithServerPrecessor.OnProcessCollectionUsePropSucess = function(self)
  GunsmithUIContextLogic.TryProcessSimulateSyncContext4Part()
end

-- Original source @GunsmithServerPrecessor.lua, lines 107-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithServerPrecessor][string:_OnCSWeaponGetRecommendSharingCodeRes]
GunsmithServerPrecessor.OnCSWeaponGetRecommendSharingCodeRes = function(self, res)
  GunsmithUIContextLogic.SetCSWeaponGetRecommendSharingCodeRes(res)
  Module.Gunsmith.Config.Events.evtGunsmithCSPostWeaponGetRecommendSharingCodeRes:Invoke()
end

-- Original source @GunsmithServerPrecessor.lua, lines 112-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithServerPrecessor][string:_OnInventoryCollectionFetchFinished]
GunsmithServerPrecessor.OnInventoryCollectionFetchFinished = function(self)
  logerror("GunsmithServerPrecessor::_OnInventoryCollectionFetchFinished")
  GunsmithUIContextLogic.ProcessContext()
  Module.Gunsmith.Config.Events.evtGunsmithCSPostRelayConnected:Invoke()
end

-- Original source @GunsmithServerPrecessor.lua, lines 120-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithServerPrecessor][string:_OnRelayConnected]
GunsmithServerPrecessor.OnRelayConnected = function(self)
  logerror("GunsmithServerPrecessor::_OnRelayConnected")
end

-- Original source @GunsmithServerPrecessor.lua, lines 131-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithServerPrecessor][string:ProcessContextFromServerResponse]
GunsmithServerPrecessor.ProcessContextFromServerResponse = function(self, res)
  if res == nil then
    return
  end
  local pass_through = res.pass_through
  local simulateString = tostring(EGunsmithUIState.Simulate)
  if pass_through ~= simulateString then
    return
  end
  local propinfo4Local = res.local_prop
  local processor = GunsmithUIContextLogic._GetContextProcessor(EGunsmithUIState.Simulate)
  processor:OverrideContextFromServerPartUpdated(propinfo4Local)
end

-- Original source @GunsmithServerPrecessor.lua, lines 147-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithServerPrecessor][string:ProcessPartItemRemoveFromDeposData]
GunsmithServerPrecessor.ProcessPartItemRemoveFromDeposData = function(self, res)
  if res == nil or res.prompt_changes == nil or table.isempty(res.prompt_changes) then
    return
  end
  local nameList = {}

  local function fcollect(propChange)
    if table.isempty(propChange) or propChange.change_type ~= PropChangeType.AutoTakenOut or table.isempty(propChange.prop) or propChange.prop.id == nil or propChange.prop.id == 0 then
      return
    end
    local itemID = propChange.prop.id
    local bIsVirtualPart = UAssembleWeaponDataLibrary.IsVirutalPartItem(itemID)
    if bIsVirtualPart then
      return
    end
    local name = ItemConfigTool.GetItemName(itemID)
    table.insert(nameList, tostring(name))
  end

  for _, propChange in pairs(res.prompt_changes) do
    fcollect(propChange)
  end
  if 0 < #nameList then
    local names = table.concat(nameList, tostring(Module.FastEquip.Config.Loc.PartItemRemoveSplit))
    Module.CommonTips:ShowSimpleTip(string.format(tostring(Module.FastEquip.Config.Loc.PartItemRemove), names))
  end
end

-- Original source @GunsmithServerPrecessor.lua, lines 182-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithServerPrecessor][string:RefreshUIParamFromUser]
GunsmithServerPrecessor.RefreshUIParamFromUser = function(self)
  local bIsFromUserPropInfo = GunsmithUIContextLogic.GetIsFromUserPropInfo()
  if not bIsFromUserPropInfo then
    return
  end
  local weaponGUID = GunsmithUIContextLogic.GetWeaponItemGUIDFormUser()
  local itemBase = GunsmithUIContextLogic.GetItemByGid(weaponGUID)
  if isinvalid(itemBase) then
    return
  end
  local uiParam = GunsmithUIContextLogic.GetUIParam()
  uiParam:SetItemBase(itemBase)
  GunsmithUIContextLogic.SetWeaponItemGUIDFormUser(nil)
end

-- Original source @GunsmithServerPrecessor.lua, lines 200-222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithServerPrecessor][string:ProcessIllegalPart]
GunsmithServerPrecessor.ProcessIllegalPart = function(self, weaponID, weaponGID, dataType)
  local groupID = GunsmithUIContextLogic.GetSlotGroupByWAssemblyType(dataType)
  local bIsValid = groupID ~= nil and groupID ~= ESlotGroup.None
  if not bIsValid then
    Module.CommonTips:ShowSimpleTip(Module.Gunsmith.Config.Loc.GunsmithInspectorErrorParamTips)
    return
  end

  local function fSyncPropInfo2ServerCallBack()
  end

  local function fOnConfim()
    local propinfo = GunsmithUIContextLogic.GetWeaponPropInfo(weaponID, weaponGID, groupID)
    local propinfo4Sync = GunsmithUIContextLogic.GetPresetPropinfo(weaponID, weaponGID)
    self:CSWAssemblyDepositPropUpdateReq(propinfo4Sync, fSyncPropInfo2ServerCallBack, propinfo, nil)
    GunsmithUIContextLogic.CloseAllUI()
  end

  Module.CommonTips:ShowConfirmWindowWithSingleBtn(Module.Gunsmith.Config.Loc.GunsmithIllegalPartText, fOnConfim)
end

-- Original source @GunsmithServerPrecessor.lua, lines 224-247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithServerPrecessor][string:SetWeaponItemGUIDFormUserByCSCheapBuyRes]
GunsmithServerPrecessor.SetWeaponItemGUIDFormUserByCSCheapBuyRes = function(self, dataChange)
  local bIsFromUserPropInfo = GunsmithUIContextLogic.GetIsFromUserPropInfo()
  if not bIsFromUserPropInfo then
    return
  end
  local weaponItemID = GunsmithUIContextLogic.GetItemID()
  local weaponItemGUID
  if not table.isempty(dataChange) and not table.isempty(dataChange.prop_changes) then
    for _, prop_change in pairs(dataChange.prop_changes) do
      if not table.isempty(prop_change) and not table.isempty(prop_change.prop) and prop_change.prop.id == weaponItemID then
        weaponItemGUID = prop_change.prop.gid
        break
      end
    end
  end
  if weaponItemGUID == nil or weaponItemGUID == 0 then
    logerror("GunsmithUIContextLogic.SetWeaponItemGUIDFormUserByCSCheapBuyRes --- can't find WeaponGUID !!! weaponItemID: ", weaponItemID, ", weaponItemGUID: ", weaponItemGUID)
    return
  end
  GunsmithUIContextLogic.SetWeaponItemGUIDFormUser(weaponItemGUID)
end

-- Original source @GunsmithServerPrecessor.lua, lines 250-256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithServerPrecessor][string:CSWAssemblyDepositPropUpdateReq]
GunsmithServerPrecessor.CSWAssemblyDepositPropUpdateReq = function(self, newPropInfo, fCallBack, local_prop, pass_through)
  local groupID = GunsmithUIContextLogic.GetGroupID()
  local dataType = GunsmithUIContextLogic.GetDepositWAssemblyType(groupID)
  local bIsApplySkin = self:IsApplySkinByPropInfo(newPropInfo)
  Server.GunsmithServer:CSWAssemblyDepositPropUpdateReq(newPropInfo, fCallBack, nil, nil, nil, nil, local_prop, pass_through, bIsApplySkin, dataType, UpdateWeaponSource.GunSmith)
end

-- Original source @GunsmithServerPrecessor.lua, lines 258-285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithServerPrecessor][string:IsApplySkinByPropInfo]
GunsmithServerPrecessor.IsApplySkinByPropInfo = function(self, newPropInfo)
  if isinvalid(newPropInfo) then
    logerror("GunsmithServerPrecessor:IsApplySkinByPropInfo --- newPropInfo is invalid !!!")
    return false
  end
  local weaponGUID = newPropInfo.gid
  local weaponItembase = GunsmithUIContextLogic.GetItemByGid(weaponGUID)
  if isinvalid(weaponItembase) then
    logerror("GunsmithServerPrecessor:IsApplySkinByPropInfo --- weaponItembase is invalid !!!, weaponGUID: ", weaponGUID)
    return false
  end
  local propinfo4Server = weaponItembase:GetRawPropInfo()

  local function fGetSkinInfoIDs(propinfo)
    local skinID = WeaponAssemblyTool.GetSkinIDFromPropinfo(propinfo) or 0
    local skinGUID = WeaponAssemblyTool.GetSkinGUIDFromPropinfo(propinfo) or 0
    local pendantID = WeaponAssemblyTool.GetPendantIDFormPropInfo(propinfo) or 0
    local pendantGUID = WeaponAssemblyTool.GetPendantGUIDFormPropInfo(propinfo) or 0
    return skinID, skinGUID, pendantID, pendantGUID
  end

  local skinID, skinGUID, pendantID, pendantGUID = fGetSkinInfoIDs(propinfo4Server)
  local newSkinID, newskinGUID, newPendetID, newpendantGUID = fGetSkinInfoIDs(newPropInfo)
  if skinID == newSkinID and skinGUID == newskinGUID and pendantID == newPendetID and pendantGUID == newpendantGUID then
    return false
  end
  return true
end

return GunsmithServerPrecessor
