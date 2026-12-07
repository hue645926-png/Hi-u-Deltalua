-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.GunsmithServer
-- Debug sources: @GunsmithServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithServer = {}

-- Original source @GunsmithServer.lua, lines 19-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GunsmithServer][string:Ctor]
GunsmithServer.Ctor = function(self)
  self.Events = {
    evtCSWAssemblyDepositPropUpdateRes = LuaEvent:NewIns("GunsmithServer.evtCSWAssemblyDepositPropUpdateRes"),
    evtCSWAssemblyApplySkinRes = LuaEvent:NewIns("GunsmithServer.evtCSWAssemblyApplySkinRes"),
    evtCSWAssemblyModifySkinRes = LuaEvent:NewIns("GunsmithServer.evtCSWAssemblyModifySkinRes"),
    evtCSWAssemblyUpdateDesignRes = LuaEvent:NewIns("GunsmithServer.evtCSWAssemblyUpdateDesignRes"),
    evtCSCheapBuyRes = LuaEvent:NewIns("GunsmithServer.evtCSCheapBuyRes"),
    evtSplitSaleWeaponPostProcess = LuaEvent:NewIns("GunsmithServer.evtSplitSaleWeaponPostProcess"),
    evtCSDepositOperateBulletRes = LuaEvent:NewIns("GunsmithServer.evtCSDepositOperateBulletRes"),
    evtCSWAssemblyDepositPropUpdateIllegalPartRes = LuaEvent:NewIns("GunsmithServer.evtCSWAssemblyDepositPropUpdateIllegalPartRes"),
    evtCSWeaponAssemblyGetSharingCodeRes = LuaEvent:NewIns("GunsmithServer.evtCSWeaponAssemblyGetSharingCodeRes"),
    evtCSWeaponAssemblyParseSharingCodeRes = LuaEvent:NewIns("GunsmithServer.evtCSWeaponAssemblyParseSharingCodeRes"),
    evtCSWeaponGetRecommendSharingCodeRes = LuaEvent:NewIns("GunsmithServer.evtCSWeaponGetRecommendSharingCodeRes")
  }
  self._dataStore = GunsmithServerDataStore:NewIns()
end

-- Original source @GunsmithServer.lua, lines 37-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GunsmithServer][string:Destroy]
GunsmithServer.Destroy = function(self)
  releaseobject(self._dataStore)
  self._dataStore = nil
  self:_InternalCheckCSWAssemblyGetDesignReq()
end

-- Original source @GunsmithServer.lua, lines 45-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GunsmithServer][string:OnInitServer]
GunsmithServer.OnInitServer = function(self)
  self._dataStore:LoadLocalDatas()
end

-- Original source @GunsmithServer.lua, lines 49-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GunsmithServer][string:FetchServerData]
GunsmithServer.FetchServerData = function(self)
  self:_OnPreFetchServerData()
  self:CSWAssemblyGetDesignReq()
  self:C2SCSWAssemblySkinInfoGetReq()
end

-- Original source @GunsmithServer.lua, lines 67-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GunsmithServer][string:OnGameFlowChangeEnter]
GunsmithServer.OnGameFlowChangeEnter = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.ModeHall or gameFlowType == EGameFlowStageType.SafeHouse or gameFlowType == EGameFlowStageType.LobbySOLChallenge then
    Server.GunsmithServer:FetchServerData()
  end
end

-- Original source @GunsmithServer.lua, lines 73-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GunsmithServer][string:GetDataStore]
GunsmithServer.GetDataStore = function(self)
  return self._dataStore
end

-- Original source @GunsmithServer.lua, lines 94-182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GunsmithServer][string:CSWAssemblyDepositPropUpdateReq]
GunsmithServer.CSWAssemblyDepositPropUpdateReq = function(self, newGun, fCallback, oldPropId, unequipPos, bagId, swapGunPropInfo, local_prop, pass_through, isApplySkin, dataType, source)
  local req = pb.CSWAssemblyDepositPropUpdateReq:New()
  req.prop = newGun
  req.local_prop = local_prop
  req.pass_through = pass_through
  req.oldPropId = oldPropId
  if unequipPos and swapGunPropInfo == nil then
    req.unequip_pos = {unequipPos}
  end
  if bagId then
    req.bag_id = bagId
  end
  if swapGunPropInfo then
    req.swapped_peer_gun = swapGunPropInfo
  end
  local bShowErrMgs = true
  isApplySkin = setdefault(isApplySkin, false)
  req.isApplySkin = isApplySkin
  req.data_type = dataType or WAssemblyType.WAssemblyTypeSOL
  req.source = source or UpdateWeaponSource.Unkonwn
  if bagId and bagId ~= 0 and dataType == nil then
    dataType = WAssemblyType.WAssemblyTypeMP
    req.data_type = WAssemblyType.WAssemblyTypeMP
  end

  local function fCSWAssemblyDepositPropUpdateRes(res)
    if res.result ~= 0 then
      local bError = true
      if res.result == Err.WassNoChange then
        bError = false
      elseif res.result == Err.WassDepositNoEnoughSpace then
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.GunsmithUnEnchangeTip)
      elseif res.result == Err.WassGunNotComplete or res.result == Err.WassCantEquip or res.result == Err.DepositWeaponCantEquip then
        local guid = newGun.gid
        local weaponID = newGun.id
        dataType = dataType or WAssemblyType.WAssemblyTypeSOL
        self.Events.evtCSWAssemblyDepositPropUpdateIllegalPartRes:Invoke(weaponID, guid, dataType)
      else
        Facade.ProtoManager:ManuelHandleErrCode(res)
      end
      if bShowErrMgs and bError then
        local text = "GunsmithServer CSWAssemblyDepositPropUpdateReq Faild:"
        if res.errmsg then
          text = text .. res.errmsg
          logerror(text)
        end
      end
      if fCallback then
        fCallback(res.result)
      end
      return
    end
    local bUpdateData
    if dataType and dataType == 1 then
      bUpdateData = false
    end
    Server.InventoryServer:ProcessPbMPDataChange(res.mp_change, EMPChangeReason.Assembly)
    Server.ArmedForceServer:ApplyCurrentPresetToInvOnDataUpdated()
    Server.InventoryServer:ProcessPbDataChangeByRes(res, bUpdateData)
    self.Events.evtCSWAssemblyDepositPropUpdateRes:Invoke(res)
    self.Events.evtSplitSaleWeaponPostProcess:Invoke(res, newGun)
    if fCallback then
      fCallback(res.result, newGun, res)
    end
  end

  local res = req:Request(fCSWAssemblyDepositPropUpdateRes, {bShowErrTip = false, bEnableHighFrequency = true})
end

-- Original source @GunsmithServer.lua, lines 202-289.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GunsmithServer][string:CSWeaponAssemblyMPUpdateWeaponAndEquipReq]
GunsmithServer.CSWeaponAssemblyMPUpdateWeaponAndEquipReq = function(self, newGun, fCallback, oldPropId, unequipPos, targetSlotType, bagId, swapGunPropInfo, local_prop, pass_through, isApplySkin, dataType, source)
  local req = pb.CSWeaponAssemblyMPUpdateWeaponAndEquipReq:New()
  req.prop = newGun
  req.local_prop = local_prop
  req.pass_through = pass_through
  req.oldPropId = oldPropId
  if unequipPos and swapGunPropInfo == nil then
    req.unequip_pos = {unequipPos}
  end
  if targetSlotType then
    req.target_pos = targetSlotType
  end
  if bagId then
    req.bag_id = bagId
  end
  if swapGunPropInfo then
    req.swapped_peer_gun = swapGunPropInfo
  end
  local bShowErrMgs = true
  isApplySkin = setdefault(isApplySkin, false)
  req.isApplySkin = isApplySkin
  req.data_type = dataType or WAssemblyType.WAssemblyTypeSOL
  req.source = source or UpdateWeaponSource.Unkonwn
  if bagId and bagId ~= 0 and dataType == nil then
    dataType = WAssemblyType.WAssemblyTypeMP
    req.data_type = WAssemblyType.WAssemblyTypeMP
  end

  local function fCSWAssemblyDepositPropUpdateRes(res)
    if res.result ~= 0 then
      local bError = true
      if res.result == Err.WassNoChange then
        bError = false
      elseif res.result == Err.WassDepositNoEnoughSpace then
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.GunsmithUnEnchangeTip)
      elseif res.result == Err.WassGunNotComplete or res.result == Err.WassCantEquip or res.result == Err.DepositWeaponCantEquip then
        local guid = newGun.gid
        local weaponID = newGun.id
        dataType = dataType or WAssemblyType.WAssemblyTypeSOL
        self.Events.evtCSWAssemblyDepositPropUpdateIllegalPartRes:Invoke(weaponID, guid, dataType)
      else
        Facade.ProtoManager:ManuelHandleErrCode(res)
      end
      if bShowErrMgs and bError then
        local text = "GunsmithServer CSWAssemblyDepositPropUpdateReq Faild:"
        if res.errmsg then
          text = text .. res.errmsg
          logerror(text)
        end
      end
      if fCallback then
        fCallback(res.result)
      end
      return
    end
    Server.InventoryServer:ProcessPbMPDataChange(res.mp_change, EMPChangeReason.Assembly)
    Server.ArmedForceServer:ApplyCurrentPresetToInvOnDataUpdated()
    Server.InventoryServer:ProcessPbDataChangeByRes(res)
    self.Events.evtCSWAssemblyDepositPropUpdateRes:Invoke(res)
    self.Events.evtSplitSaleWeaponPostProcess:Invoke(res, newGun)
    if fCallback then
      fCallback(res.result, newGun)
    end
  end

  local res = req:Request(fCSWAssemblyDepositPropUpdateRes, {bShowErrTip = false, bEnableHighFrequency = true})
end

-- Original source @GunsmithServer.lua, lines 293-296.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GunsmithServer][string:GetCSWAssemblyGetDesignReqID]
GunsmithServer.GetCSWAssemblyGetDesignReqID = function(self)
  CSWAssemblyGetDesignReq_ID = (CSWAssemblyGetDesignReq_ID + 1) % CSWAssemblyGetDesignReq_MAXID
  return CSWAssemblyGetDesignReq_ID
end

-- Original source @GunsmithServer.lua, lines 299-334.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GunsmithServer][string:CSWAssemblyGetDesignReq]
GunsmithServer.CSWAssemblyGetDesignReq = function(self)
  self:_InternalCheckCSWAssemblyGetDesignReq()
  local req = pb.CSWAssemblyGetDesignReq:New()
  req.data_type = -1

  local function fCSWAssemblyGetDesignRes(res)
    if res.result and res.result ~= 0 then
      self:_InternalCheckCSWAssemblyGetDesignReq()
      return
    end
    self:GetDataStore():SetSolutionData(res.designs)
    if res.finish then
      self:_InternalCheckCSWAssemblyGetDesignReq()
    end
  end

  local function fOnSuccessCallback(time)
    loginfo("[CSWAssemblyGetDesignReq] [分段拉取 - 方案] 已完成, 总共拉取次数:", time)
  end

  local function fOnFailureCallback(time)
    logerror("[CSWAssemblyGetDesignReq] 方案协议拉取失败, 已经拉取次数:", time)
  end

  local partParam = {
    reqID = self:GetCSWAssemblyGetDesignReqID(),
    reqIns = req,
    fOnPartResCallback = fCSWAssemblyGetDesignRes,
    fOnSuccessCallback = fOnSuccessCallback,
    fOnFailureCallback = fOnFailureCallback
  }
  local reqPartChunkedWrapper = ReqPartChunkedWrapper:NewIns(req, partParam)
  self.csWAssemblyGetDesignReqInsRecycleRunning = req:PartRequest(fCSWAssemblyGetDesignRes, {
    maxWaitTime = 6,
    bIsPartChunkedRequest = true,
    maxRemovePartChunkedRequestTime = 14
  }, reqPartChunkedWrapper, partParam)
end

-- Original source @GunsmithServer.lua, lines 336-341.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GunsmithServer][string:_InternalCheckCSWAssemblyGetDesignReq]
GunsmithServer.InternalCheckCSWAssemblyGetDesignReq = function(self)
  if self.csWAssemblyGetDesignReqInsRecycleRunning then
    self.csWAssemblyGetDesignReqInsRecycleRunning:Reset()
    self.csWAssemblyGetDesignReqInsRecycleRunning = nil
  end
end

-- Original source @GunsmithServer.lua, lines 344-375.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GunsmithServer][string:CSWAssemblyUpdateDesignReq]
GunsmithServer.CSWAssemblyUpdateDesignReq = function(self, name, propinfo, index, type, bIsDelete)
  local req = pb.CSWAssemblyUpdateDesignReq:New()
  req.design_name = tostring(name)
  req.design = propinfo
  req.data_type = type
  req.slot_index = index
  req.del_design = setdefault(bIsDelete, false)

  local function fOnCSWAssemblyUpdateDesignRes(res)
    if res.result ~= 0 then
      return
    end
    local updated
    local bIsValid = isvalid(res) and isvalid(res.changes) and not table.isempty(res.changes.prop_changes) and isvalid(res.changes.prop_changes[1]) and isvalid(res.changes.prop_changes[1].prop)
    if bIsValid then
      updated = res.changes.prop_changes[1].prop
    elseif bIsDelete then
      updated = propinfo
    end
    local newName = isvalid(res.design_name) and tostring(res.design_name)
    local bIsValidName = newName and newName ~= ""
    if not bIsValidName then
      newName = name
    end
    self:GetDataStore():UpdateSolutionData(newName, updated, index, type, bIsDelete)
    self.Events.evtCSWAssemblyUpdateDesignRes:Invoke(bIsDelete)
  end

  req:Request(fOnCSWAssemblyUpdateDesignRes)
end

-- Original source @GunsmithServer.lua, lines 380-389.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GunsmithServer][string:C2SCSWAssemblyApplySkinReq]
GunsmithServer.C2SCSWAssemblyApplySkinReq = function(self, dataType, commond, fCallback)
  local bIsValid = true
  bIsValid, commond = self:_InternalCheckWeaponApplySkinCmd(commond)
  if not bIsValid then
    return
  end
  local commonds = {commond}
  self:C2SCSWAssemblyApplySkinReqFromCommonds(dataType, commonds, fCallback)
end

-- Original source @GunsmithServer.lua, lines 394-404.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GunsmithServer][string:C2SCSWAssemblyApplySkinReqByCommonds]
GunsmithServer.C2SCSWAssemblyApplySkinReqByCommonds = function(self, dataType, commonds)
  local bIsValid = true
  local validCommonds = {}
  for k, commond in pairs(commonds) do
    bIsValid, commond = self:_InternalCheckWeaponApplySkinCmd(commond)
    if bIsValid then
      table.insert(validCommonds, commond)
    end
  end
  self:C2SCSWAssemblyApplySkinReqFromCommonds(dataType, validCommonds)
end

-- Original source @GunsmithServer.lua, lines 408-433.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GunsmithServer][string:_InternalCheckWeaponApplySkinCmd]
GunsmithServer.InternalCheckWeaponApplySkinCmd = function(self, commond)
  local isvalid = isvalid(commond) and type(commond) == "table"
  if not isvalid then
    logerror("GunsmithServer:_InternalCheckWeaponApplySkinCmd commond is not invalid -- commond: ", commond)
    return false, commond
  end
  local bMysticalSkin = ItemHelperTool.IsMysticalSkin(commond.skin_id)
  local bWarning = not bMysticalSkin and commond.skin_gid and commond.skin_gid ~= 0
  if bWarning then
    logwarning("GunsmithServer:_InternalCheckWeaponApplySkinCmd commond.skin_id: ", commond.skin_id, " is not MysticalSkin -- commond: ", commond)
    commond.skin_gid = 0
  end
  local bMysticalPendant = ItemHelperTool.IsMysticalPendant(commond.pendant_id)
  bWarning = not bMysticalPendant and commond.pendant_gid and commond.pendant_gid ~= 0
  if bWarning then
    logwarning("GunsmithServer:_InternalCheckWeaponApplySkinCmd commond.pendant_id: ", commond.pendant_id, " is not MysticalPendant -- commond: ", commond)
    commond.pendant_gid = 0
  end
  return true, commond
end

-- Original source @GunsmithServer.lua, lines 438-450.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GunsmithServer][string:C2SCSWAssemblyApplySkinReqFromCommonds]
GunsmithServer.C2SCSWAssemblyApplySkinReqFromCommonds = function(self, dataType, commonds, fCallback)
  local req = pb.CSWAssemblyApplySkinReq:New()
  req.data_type = dataType
  req.cmds = commonds

  local function fOnCSWAssemblyApplySkinRes(res)
    self:_ProcessCSWAssemblyModifySkinRes(res)
    if fCallback then
      fCallback(res)
    end
  end

  req:Request(fOnCSWAssemblyApplySkinRes, {bEnableHighFrequency = true})
end

-- Original source @GunsmithServer.lua, lines 453-472.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GunsmithServer][string:C2SCSWAssemblySkinInfoGetReq]
GunsmithServer.C2SCSWAssemblySkinInfoGetReq = function(self)
  local req = pb.CSWAssemblySkinInfoGetReq:New()

  local function fOnCSWAssemblySkinInfoGetRes(res)
    local bSuccess = res.result and res.result == 0
    if not bSuccess then
      Server.InventoryServer:ProcessSkinDependsCSRes(InventoryServerSkinCSQueue.IDs.CSWAssemblySkinInfoGet)
      return
    end
    local datastore = self:GetDataStore()
    datastore:SetSkinInfos(res.infos)
    Server.InventoryServer:ProcessSkinDependsCSRes(InventoryServerSkinCSQueue.IDs.CSWAssemblySkinInfoGet)
  end

  Server.InventoryServer:ProcessSkinDependsCSReq(InventoryServerSkinCSQueue.IDs.CSWAssemblySkinInfoGet)
  req:Request(fOnCSWAssemblySkinInfoGetRes, {bEnableHighFrequency = true})
end

-- Original source @GunsmithServer.lua, lines 476-501.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GunsmithServer][string:C2SCSWAssemblyModifySkinReq]
GunsmithServer.C2SCSWAssemblyModifySkinReq = function(self, skininfo, op)
  if skininfo == nil then
    return
  end
  local req = pb.CSWAssemblyModifySkinReq:New()
  req.skin_id = skininfo.skin_id
  req.color_id = skininfo.color
  req.func_id = skininfo.funcs
  req.transmog = skininfo.transmog
  req.op = op

  local function fOnCSWAssemblyModifySkinRes(res)
    if res == nil or res.result ~= 0 then
      return
    end
    local info = res.info
    local datastore = self:GetDataStore()
    datastore:UpdateSkinInfo(info)
    Server.ArmedForceServer:ApplyCurrentPresetToInvOnDataUpdated()
    self.Events.evtCSWAssemblyModifySkinRes:Invoke(info)
  end

  req:Request(fOnCSWAssemblyModifySkinRes)
end

-- Original source @GunsmithServer.lua, lines 505-532.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GunsmithServer][string:CSCheapBuyReq]
GunsmithServer.CSCheapBuyReq = function(self, req, bShowErrTip)
  bShowErrTip = setdefault(bShowErrTip, true)

  local function fOnCSCheapBuyRes(res)
    local bSuccess = true
    local code = -1
    local bIsAllPurchaseFailed = false
    if isvalid(res) then
      Server.ComparePriceServer:UpDateForceBuyChannel(res.force_buy_channel)
      code = res.result
      if res.result == 0 then
        local text = ServerTipCode.GunsmithUnlockPurchasSuccessTip
        LuaGlobalEvents.evtServerShowTip:Invoke(text)
      elseif res.result ~= Err.AuctionBuyTransactionFailed then
        Facade.ProtoManager:ManuelHandleErrCode(res)
      end
      if res.orders and not table.isempty(res.orders) then
        Server.AuctionServer:addBougthRecordExternal(res.orders)
      end
      bIsAllPurchaseFailed = self:_InternalIsAllPurchaseFailed(res)
    end
    self.Events.evtCSCheapBuyRes:Invoke(code, bIsAllPurchaseFailed)
  end

  req:Request(fOnCSCheapBuyRes, {bShowErrTip = bShowErrTip})
end

-- Original source @GunsmithServer.lua, lines 537-571.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GunsmithServer][string:CSSerialCheapBuyReq]
GunsmithServer.CSSerialCheapBuyReq = function(self, req, bShowErrTip, fCallback)
  bShowErrTip = setdefault(bShowErrTip, true)

  local function fOnCSSerialCheapBuyRes(res)
    local bSuccess = true
    local code = -1
    local bIsAllPurchaseFailed = false
    if isvalid(res) then
      Server.ComparePriceServer:UpDateForceBuyChannel(res.force_buy_channel)
      code = res.result
      if res.result == 0 then
        local text = ServerTipCode.GunsmithUnlockPurchasSuccessTip
        LuaGlobalEvents.evtServerShowTip:Invoke(text)
      elseif res.result ~= Err.AuctionBuyTransactionFailed then
        Facade.ProtoManager:ManuelHandleErrCode(res)
      end
      if res.orders and not table.isempty(res.orders) then
        for _, order in ipairs(res.orders) do
          Server.AuctionServer:addBougthRecord(order)
        end
      end
      bIsAllPurchaseFailed = self:_InternalIsAllPurchaseFailed(res)
    end
    self.Events.evtCSCheapBuyRes:Invoke(code, bIsAllPurchaseFailed)
    if fCallback then
      fCallback(code, bIsAllPurchaseFailed)
    end
  end

  req:Request(fOnCSSerialCheapBuyRes, {bShowErrTip = bShowErrTip})
end

-- Original source @GunsmithServer.lua, lines 573-587.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GunsmithServer][string:_InternalIsAllPurchaseFailed]
GunsmithServer.InternalIsAllPurchaseFailed = function(self, res)
  if isinvalid(res) then
    return false
  end

  local function checkIsEmptyPropChanges(changes)
    local bIsEmpty = isinvalid(changes) or type(changes) == "table" and table.isempty(changes)
    if bIsEmpty then
      return true
    end
    bIsEmpty = isinvalid(changes.prop_changes) or type(changes) == "table" and table.isempty(changes.prop_changes)
    return bIsEmpty
  end

  return checkIsEmptyPropChanges(res.mall_changes) and checkIsEmptyPropChanges(res.auction_changes)
end

-- Original source @GunsmithServer.lua, lines 590-621.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GunsmithServer][string:CSDepositOperateBulletReq]
GunsmithServer.CSDepositOperateBulletReq = function(self, commonds, fCallback, bShowErrTip)
  local req
  local bIsChallenge = ItemOperaTool.CheckRunSolChallengeMode()
  if bIsChallenge then
    req = pb.CSRollDepositOperateBulletReq:New()
  else
    req = pb.CSDepositOperateBulletReq:New()
  end
  req.cmds = commonds

  local function fOnCSDepositOperateBulletRes(res)
    if fCallback then
      fCallback(res)
    end
    if res == nil or res.result == nil then
      logerror("GunsmithServer:CSDepositOperateBulletReq--- res is error!!!")
      return
    end
    if res.result ~= 0 then
      bShowErrTip = setdefault(bShowErrTip, true)
      if bShowErrTip then
        Facade.ProtoManager:ManuelHandleErrCode(res)
      end
      return
    end
    self.Events.evtCSDepositOperateBulletRes:Invoke(res)
  end

  req:Request(fOnCSDepositOperateBulletRes, {bShowErrTip = false, bEnableHighFrequency = true})
end

-- Original source @GunsmithServer.lua, lines 624-651.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GunsmithServer][string:CSWeaponAssemblyGetSharingCodeReq]
GunsmithServer.CSWeaponAssemblyGetSharingCodeReq = function(self, propinfo, weaponNameStr, modeStr, modeType, weaponSelfPlayerID, fCallback)
  local req = pb.CSWeaponAssemblyGetSharingCodeReq:New()
  req.prop = propinfo
  req.name = tostring(weaponNameStr)
  req.mode = tostring(modeStr)
  req.mode_type = modeType or 0
  req.weapon_shelf_player = weaponSelfPlayerID or 0

  local function fOnCSWeaponAssemblyGetSharingCodeRes(res)
    if res == nil or res.result == nil then
      logerror("GunsmithServer:CSWeaponAssemblyGetSharingCodeReq--- res is error!!!")
      return
    end
    if res.result ~= 0 then
      return
    end
    if fCallback then
      fCallback(res)
    end
    self.Events.evtCSWeaponAssemblyGetSharingCodeRes:Invoke(res)
  end

  req:Request(fOnCSWeaponAssemblyGetSharingCodeRes)
end

-- Original source @GunsmithServer.lua, lines 654-679.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GunsmithServer][string:CSWeaponAssemblyParseSharingCodeReq]
GunsmithServer.CSWeaponAssemblyParseSharingCodeReq = function(self, shareCode, fCallback, bShowErrTip)
  bShowErrTip = setdefault(bShowErrTip, true)
  local req = pb.CSWeaponAssemblyParseSharingCodeReq:New()
  req.sharing_code = tostring(shareCode)

  local function fOnCSWeaponAssemblyParseSharingCodeRes(res)
    if res == nil or res.result == nil then
      logerror("GunsmithServer:CSWeaponAssemblyParseSharingCodeReq--- res is error!!!")
      return
    end
    if res.result ~= 0 then
      logerror("GunsmithServer:CSWeaponAssemblyParseSharingCodeReq -- res.result:", res.result)
      return
    end
    if fCallback then
      fCallback(res)
    end
    self.Events.evtCSWeaponAssemblyParseSharingCodeRes:Invoke(res)
  end

  req:Request(fOnCSWeaponAssemblyParseSharingCodeRes, {bShowErrTip = bShowErrTip})
end

-- Original source @GunsmithServer.lua, lines 681-684.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GunsmithServer][string:InvokeWeaponinfoCounterEvent_CSWAssemblySkinInfoGetRes]
GunsmithServer.InvokeWeaponinfoCounterEvent_CSWAssemblySkinInfoGetRes = function(self)
  local id = GunsmithSkinInfoData.EC2SCSWAssemblySkinInfoGetReqHandleID.CSWAssemblySkinInfoGetRes
  self:_ProcessWeaponinfoCounterEvent(id)
end

-- Original source @GunsmithServer.lua, lines 686-689.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GunsmithServer][string:InvokeWeaponinfoCounterEvent_CSDepositGetPropsRes]
GunsmithServer.InvokeWeaponinfoCounterEvent_CSDepositGetPropsRes = function(self)
  local id = GunsmithSkinInfoData.EC2SCSWAssemblySkinInfoGetReqHandleID.CSDepositGetPropsRes
  self:_ProcessWeaponinfoCounterEvent(id)
end

-- Original source @GunsmithServer.lua, lines 691-694.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GunsmithServer][string:InvokeWeaponinfoCounterEvent_CSMPDepositGetPropsRes]
GunsmithServer.InvokeWeaponinfoCounterEvent_CSMPDepositGetPropsRes = function(self)
  local id = GunsmithSkinInfoData.EC2SCSWAssemblySkinInfoGetReqHandleID.CSMPDepositGetPropsRes
  self:_ProcessWeaponinfoCounterEvent(id)
end

-- Original source @GunsmithServer.lua, lines 699-719.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GunsmithServer][string:CSWeaponGetRecommendSharingCodeReq]
GunsmithServer.CSWeaponGetRecommendSharingCodeReq = function(self, dataType, weaponItemID)
  local req = pb.CSWeaponGetRecommendSharingCodeReq:New()
  req.data_type = dataType
  req.gun_id = weaponItemID

  local function fOnCSWeaponGetRecommendSharingCodeRes(res)
    if res == nil or res.result == nil then
      logerror("GunsmithServer:CSWeaponGetRecommendSharingCodeReq--- res is error!!!")
      return
    end
    if res.result ~= 0 then
      return
    end
    self.Events.evtCSWeaponGetRecommendSharingCodeRes:Invoke(res)
  end

  req:Request(fOnCSWeaponGetRecommendSharingCodeRes)
end

-- Original source @GunsmithServer.lua, lines 724-727.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GunsmithServer][string:_OnPreFetchServerData]
GunsmithServer.OnPreFetchServerData = function(self)
  local datastore = self:GetDataStore()
  datastore:Reset()
end

-- Original source @GunsmithServer.lua, lines 730-747.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GunsmithServer][string:_ProcessCSWAssemblyModifySkinRes]
GunsmithServer.ProcessCSWAssemblyModifySkinRes = function(self, res)
  if res == nil or res.result ~= 0 then
    return
  end
  local data_type = res.data_type
  local bIsMP = data_type == WAssemblyType.WAssemblyTypeMP or data_type == WAssemblyType.WAssemblyTypeALL
  if bIsMP then
    self:_ProcessCSWAssemblyModifySkinRes4MP(res.mp_change)
  end
  local bIsSOL = data_type == WAssemblyType.WAssemblyTypeSOL or WAssemblyType.WAssemblyTypeRoll or data_type == WAssemblyType.WAssemblyTypeALL
  if bIsSOL then
    self:_ProcessCSWAssemblyModifySkinRes4SOL(res.changes)
  end
  Server.GunsmithServer.Events.evtCSWAssemblyApplySkinRes:Invoke(res)
end

-- Original source @GunsmithServer.lua, lines 750-757.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GunsmithServer][string:_ProcessCSWAssemblyModifySkinRes4MP]
GunsmithServer.ProcessCSWAssemblyModifySkinRes4MP = function(self, mp_change)
  if mp_change == nil then
    return
  end
  Server.InventoryServer:ProcessPbMPDataChange(mp_change, EMPChangeReason.Assembly)
  Server.ArmedForceServer:ApplyCurrentPresetToInvOnDataUpdated()
end

-- Original source @GunsmithServer.lua, lines 760-765.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GunsmithServer][string:_ProcessCSWAssemblyModifySkinRes4SOL]
GunsmithServer.ProcessCSWAssemblyModifySkinRes4SOL = function(self, changes)
  if changes == nil then
    return
  end
  Server.InventoryServer:ProcessPbDataChange(changes, true)
end

-- Original source @GunsmithServer.lua, lines 767-770.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GunsmithServer][string:_ProcessWeaponinfoCounterEvent]
GunsmithServer.ProcessWeaponinfoCounterEvent = function(self, id)
end

-- Original source @GunsmithServer.lua, lines 775-795.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GunsmithServer][string:C2SCSCollectionUpdateMysticalMiniGameScoreReq]
GunsmithServer.C2SCSCollectionUpdateMysticalMiniGameScoreReq = function(self, skin_id, score, gamemode)
  local req = pb.CSCollectionUpdateMysticalMiniGameScoreReq:New()
  req.prop_id = skin_id
  req.new_score = score
  req.mini_game_mode = gamemode
  local UWeaponSkinMiniGame_Aimlab = import("WeaponSkinMiniGame_Aimlab")

  local function fC2SCSCollectionUpdateMysticalMiniGameScoreReqRes(res)
    loginfo("GunsmithServer CallMysticalSkinUpdateMiniGameScore Res")
    if res == nil then
      return
    end
    local result = setdefault(res.result, 1)
    local prop_id = setdefault(res.prop_id, 0)
    local best_score = setdefault(res.best_score, 0)
    local defeat_ratio = setdefault(res.defeat_ratio, 0)
    UWeaponSkinMiniGame_Aimlab.CallReceiveMysticalSkinScroeUpdateProto(result, prop_id, best_score, defeat_ratio)
  end

  loginfo("GunsmithServer CallMysticalSkinUpdateMiniGameScore ", skin_id, score, gamemode)
  req:Request(fC2SCSCollectionUpdateMysticalMiniGameScoreReqRes)
end

return GunsmithServer
