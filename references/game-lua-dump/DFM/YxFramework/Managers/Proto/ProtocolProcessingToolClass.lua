-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass
-- Debug sources: @ProtocolProcessingToolClass.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ProtocolProcessingToolClass = {}

-- Original source @ProtocolProcessingToolClass.lua, lines 9-11.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:ProtoProcess].<upvalue:log>
ProtocolProcessingToolClass.ProtoProcess = function(...)
  loginfo("[ProtocolProcessingToolClass]", ...)
end

-- Original source @ProtocolProcessingToolClass.lua, lines 18-58.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:Ctor]
ProtocolProcessingToolClass.Ctor = function(self)
  self._netErrHandler = ErrHandler:NewIns()
  self._SequenceId = 0
  self._CallBacks = {}
  self._mapSeqId2TimerHandle = {}
  self._CacheSendParams = {}
  self._CurBlockingSeq = {}
  self._CacheSendProtoTime = {}
  self._CacheContinueSendTime = {}
  self._ServiceTable = {}
  self._CacheNeedResendAfterReconnected = {}
  self.caller2Handles = setmetatable({}, weakmeta_key)
  self.anonymousHandleMap = setmetatable({}, weakmeta_key)
  self.ntf2Event = {}
  self.useLuaPack = false
  self.TIMEOUT_TIME_TO_RECONNECT = 3
  self.timeOutTime = 0
  self.heartbeatTimeOutTime = 0
  self.HEARTBEAT_TIME_OUT_MAX_TIME = 10
  self:RegisterHeartbeatTimer()
  self._reconnectProtoNum = 0
  self._canSendProto = false
  self._showLoadCacheList = {}
  self._bShowLoadIcon = false
  self._loadingWaitList = {}
  self._lastSendTime = {}
end

-- Original source @ProtocolProcessingToolClass.lua, lines 60-63.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:SetCanSendProto]
ProtocolProcessingToolClass.SetCanSendProto = function(self, flg)
  log("ProtocolProcessingToolClass:SetCanSendProto")
  self._canSendProto = flg
end

-- Original source @ProtocolProcessingToolClass.lua, lines 65-68.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:GetCanSendProto]
ProtocolProcessingToolClass.GetCanSendProto = function(self)
  log("ProtocolProcessingToolClass:GetCanSendProto")
  return self._canSendProto
end

-- Original source @ProtocolProcessingToolClass.lua, lines 70-72.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:SetProtoMapping]
ProtocolProcessingToolClass.SetProtoMapping = function(self)
end

-- Original source @ProtocolProcessingToolClass.lua, lines 74-76.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:ClearWaitingProto]
ProtocolProcessingToolClass.ClearWaitingProto = function(self)
  self._loadingWaitList = {}
end

-- Original source @ProtocolProcessingToolClass.lua, lines 78-88.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:OnReconnectedSuccess]
ProtocolProcessingToolClass.OnReconnectedSuccess = function(self)
  log("ProtocolProcessingToolClass:OnReconnectedSuccess")
  self._showLoadCacheList = {}
  self._bShowLoadIcon = false
  LuaGlobalEvents.evtShowProtoWaitLoading:Invoke(false)
  Facade.ProtoManager:SetProtoConnectionState(true)
  self:ResetTimeOutTime()
  self:StartHeartbeatTimer()
  self:ActiveNeedResendAfterReconnected()
  self:CheckLoading()
end

-- Original source @ProtocolProcessingToolClass.lua, lines 90-94.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:RegisterNeedResendAfterReconnected]
ProtocolProcessingToolClass.RegisterNeedResendAfterReconnected = function(self, seqId)
  log("RegisterReconnect", seqId, seqId or self._SequenceId)
  table.insert(self._CacheNeedResendAfterReconnected, seqId or self._SequenceId)
  log("RegisterReconnect2", seqId, seqId or self._SequenceId, #self._CacheNeedResendAfterReconnected)
end

-- Original source @ProtocolProcessingToolClass.lua, lines 96-121.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:ActiveNeedResendAfterReconnected]
ProtocolProcessingToolClass.ActiveNeedResendAfterReconnected = function(self)
  log("ProtocolProcessingToolClass:ActiveNeedResendAfterReconnected", #self._CacheNeedResendAfterReconnected)
  self.bActiveState = true
  local tmpCacheNeedResendAfterReconnected = {}
  local filterSeqId = {}
  for i, s in pairs(self._CacheNeedResendAfterReconnected) do
    if not filterSeqId[s] then
      filterSeqId[s] = true
      table.insert(tmpCacheNeedResendAfterReconnected, s)
    else
      logwarning("ProtocolProcessingToolClass:ActiveNeedResendAfterReconnected  fliter the seqid ", s)
    end
  end
  for _index, _seqId in pairs(tmpCacheNeedResendAfterReconnected) do
    logwarning("ActiveReconnect", _index, _seqId)
    local table = self._ServiceTable[_seqId] or {}
    local sendParam = self._CacheSendParams[_seqId] or {}
    self:LuaSendProto(table, sendParam, _seqId)
  end
  self._CacheNeedResendAfterReconnected = {}
  self.bActiveState = false
end

-- Original source @ProtocolProcessingToolClass.lua, lines 123-131.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:ConsumeNeedResendAfterReconnected]
ProtocolProcessingToolClass.ConsumeNeedResendAfterReconnected = function(self, seqId)
  log("ProtocolProcessingToolClass:ConsumeNeedResendAfterReconnected", seqId, #self._CacheNeedResendAfterReconnected, table.indexof(self._CacheNeedResendAfterReconnected, seqId))
  if table.indexof(self._CacheNeedResendAfterReconnected, seqId) > 0 then
    table.removebyvalue(self._CacheNeedResendAfterReconnected, seqId, false)
  end
end

-- Original source @ProtocolProcessingToolClass.lua, lines 133-135.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:RegisterSendTime]
ProtocolProcessingToolClass.RegisterSendTime = function(self, time, seqId)
  self._CacheSendProtoTime[seqId or self._SequenceId] = time
end

-- Original source @ProtocolProcessingToolClass.lua, lines 137-139.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:GetSendTime]
ProtocolProcessingToolClass.GetSendTime = function(self, seqId)
  return self._CacheSendProtoTime[seqId]
end

-- Original source @ProtocolProcessingToolClass.lua, lines 141-143.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:ConsumeSendTime]
ProtocolProcessingToolClass.ConsumeSendTime = function(self, seqId)
  self._CacheSendProtoTime[seqId] = nil
end

-- Original source @ProtocolProcessingToolClass.lua, lines 146-152.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:RegisterWaitTimer]
ProtocolProcessingToolClass.RegisterWaitTimer = function(self, protoName, sendParam, seqId)
  local handle = Timer.DelayCall(sendParam.maxWaitTime, self.ProtoTimeOut, self, seqId or self._SequenceId, protoName, sendParam)
  self._mapSeqId2TimerHandle[seqId or self._SequenceId] = handle
end

-- Original source @ProtocolProcessingToolClass.lua, lines 155-159.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:ConsumeWaitTimer]
ProtocolProcessingToolClass.ConsumeWaitTimer = function(self, seqId)
  local waitHandle = self._mapSeqId2TimerHandle[seqId]
  Timer.CancelDelay(waitHandle)
  self._mapSeqId2TimerHandle[seqId] = nil
end

-- Original source @ProtocolProcessingToolClass.lua, lines 162-170.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:ConsumeAllWaitTimer]
ProtocolProcessingToolClass.ConsumeAllWaitTimer = function(self)
  for Id, handle in pairs(self._mapSeqId2TimerHandle) do
    if handle then
      handle:Release()
    end
  end
  self._CurBlockingSeq = {}
  self._mapSeqId2TimerHandle = {}
end

-- Original source @ProtocolProcessingToolClass.lua, lines 172-174.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:RegisterProtoTable]
ProtocolProcessingToolClass.RegisterProtoTable = function(self, protoTable, seqId)
  self._ServiceTable[seqId or self._SequenceId] = protoTable
end

-- Original source @ProtocolProcessingToolClass.lua, lines 176-178.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:GetProtoTable]
ProtocolProcessingToolClass.GetProtoTable = function(self, seqId)
  return self._ServiceTable[seqId] or {}
end

-- Original source @ProtocolProcessingToolClass.lua, lines 180-182.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:ConsumeProtoTable]
ProtocolProcessingToolClass.ConsumeProtoTable = function(self, seqId)
  self._ServiceTable[seqId] = nil
end

-- Original source @ProtocolProcessingToolClass.lua, lines 184-187.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:RegisterProtoResendNums]
ProtocolProcessingToolClass.RegisterProtoResendNums = function(self, seqId)
  local num = self:GetProtoResendNums(seqId)
  self._CacheContinueSendTime[seqId] = num + 1
end

-- Original source @ProtocolProcessingToolClass.lua, lines 189-192.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:GetProtoResendNums]
ProtocolProcessingToolClass.GetProtoResendNums = function(self, seqId)
  self._CacheContinueSendTime[seqId] = self._CacheContinueSendTime[seqId] or 0
  return self._CacheContinueSendTime[seqId]
end

-- Original source @ProtocolProcessingToolClass.lua, lines 194-196.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:ConsumeProtoResendNums]
ProtocolProcessingToolClass.ConsumeProtoResendNums = function(self, seqId)
  self._CacheContinueSendTime[seqId] = nil
end

-- Original source @ProtocolProcessingToolClass.lua, lines 198-200.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:RegisterSendParam]
ProtocolProcessingToolClass.RegisterSendParam = function(self, sendParam, seqId)
  self._CacheSendParams[seqId] = sendParam
end

-- Original source @ProtocolProcessingToolClass.lua, lines 202-204.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:GetSendParam]
ProtocolProcessingToolClass.GetSendParam = function(self, seqId)
  return self._CacheSendParams[seqId] or {}
end

-- Original source @ProtocolProcessingToolClass.lua, lines 206-208.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:ConsumeSendParam]
ProtocolProcessingToolClass.ConsumeSendParam = function(self, seqId)
  self._CacheSendParams[seqId] = nil
end

-- Original source @ProtocolProcessingToolClass.lua, lines 211-213.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:RegisterCallback]
ProtocolProcessingToolClass.RegisterCallback = function(self, Callback, seqId)
  self._CallBacks[seqId or self._SequenceId] = Callback
end

-- Original source @ProtocolProcessingToolClass.lua, lines 216-227.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:FireCallBack]
ProtocolProcessingToolClass.FireCallBack = function(self, SeqId, BuffTable)
  if self._CallBacks and self._CallBacks[SeqId] then
    local function f(SeqId)
      if self._CallBacks and self._CallBacks[SeqId] then
        self._CallBacks[SeqId](BuffTable)
      end
    end
    
    trycall(f, SeqId)
  end
  self._CallBacks[SeqId] = nil
end

-- Original source @ProtocolProcessingToolClass.lua, lines 229-232.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:RegisterHeartbeatTimer]
ProtocolProcessingToolClass.RegisterHeartbeatTimer = function(self)
  self.heartbeatTimerHandle = Timer:NewIns(1, 0)
  self.heartbeatTimerHandle:AddListener(self.CheckTimeOut, self)
end

-- Original source @ProtocolProcessingToolClass.lua, lines 234-238.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:StopHeartbeatTimer]
ProtocolProcessingToolClass.StopHeartbeatTimer = function(self)
  if self.heartbeatTimerHandle then
    self.heartbeatTimerHandle:Stop()
  end
end

-- Original source @ProtocolProcessingToolClass.lua, lines 240-248.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:StartHeartbeatTimer]
ProtocolProcessingToolClass.StartHeartbeatTimer = function(self)
  log("Proto StartHeartbeatTimer", self.heartbeatTimerHandle)
  if self.heartbeatTimerHandle then
    self.heartbeatTimerHandle:Start()
  else
    self:RegisterHeartbeatTimer()
    self:StartHeartbeatTimer()
  end
end

-- Original source @ProtocolProcessingToolClass.lua, lines 250-255.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:UnregisterHeartbeatTimer]
ProtocolProcessingToolClass.UnregisterHeartbeatTimer = function(self)
  if self.heartbeatTimerHandle then
    self.heartbeatTimerHandle:Release()
    self.heartbeatTimerHandle = nil
  end
end

-- Original source @ProtocolProcessingToolClass.lua, lines 259-266.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:CheckTimeOut]
ProtocolProcessingToolClass.CheckTimeOut = function(self)
  self.heartbeatTimeOutTime = self.heartbeatTimeOutTime + 1
  logframe("ProtocolProcessingToolClass:CheckTimeOut", self.heartbeatTimeOutTime, self.HEARTBEAT_TIME_OUT_MAX_TIME)
  if self.heartbeatTimeOutTime > self.HEARTBEAT_TIME_OUT_MAX_TIME then
    self:StopHeartbeatTimer()
    self:TimeOutReconnect()
  end
end

-- Original source @ProtocolProcessingToolClass.lua, lines 268-271.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:SetCheckHeartBeatTimeoutLimit]
ProtocolProcessingToolClass.SetCheckHeartBeatTimeoutLimit = function(self, value)
  log("ProtocolProcessingToolClass:SetCheckHeartBeatTimeoutLimit", value)
  self.HEARTBEAT_TIME_OUT_MAX_TIME = value
end

-- Original source @ProtocolProcessingToolClass.lua, lines 274-333.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:ProtoTimeOut]
ProtocolProcessingToolClass.ProtoTimeOut = function(self, seqId, protoName, sendParam)
  if sendParam == nil then
    logframe("ProtocolProcessingToolClass:ProtoTimeOut sendParam == nil", seqId, protoName)
    return
  end
  logframe("ProtocolProcessingToolClass:ProtoTimeOut", seqId, protoName)
  local SendTime = self:GetSendTime(seqId)
  local ProtoDuration = -1
  if SendTime then
    ProtoDuration = os.clock() - SendTime
  end
  self:ConsumeWaitTimer(seqId)
  self:ConsumeSendTime(seqId)
  self:CheckLoading(seqId)
  local protoResendNum = self:GetProtoResendNums(seqId)
  if sendParam and protoResendNum < sendParam.iDefaultSendNum then
    self:RegisterProtoResendNums(seqId)
    self:ConsumeSendParam(seqId)
    self._CallBacks[seqId] = nil
    local protoTable = self:GetProtoTable(seqId)
    self:ConsumeProtoTable(seqId)
    self:LuaSendProto(protoTable, sendParam, seqId)
    return
  end
  if sendParam then
    logwarning("协议超时，请检查连接。", seqId, protoName, sendParam.maxWaitTime, "TTL: ", ProtoDuration)
  else
    logwarning("协议超时，请检查连接。", seqId, protoName, "TTL: ", ProtoDuration)
  end
  if not sendParam.bNeedResendAfterReconnected then
    self:ConsumeNeedResendAfterReconnected(seqId)
    self:ConsumeProtoTable(seqId)
    self:ConsumeSendParam(seqId)
  end
  self:ConsumeProtoResendNums(seqId)
  if sendParam.bBuildEmptyRecv then
    local FakeRes = {}
    local header = {
      dst_zone_id = 0,
      server = "",
      name = protoName,
      mod_route_id = 0,
      result = -1,
      client_sequence_id = seqId,
      plat_id = 0
    }
    FakeRes.body = {result = -1, _header = header}
    self:FireCallBack(seqId, FakeRes.body)
  end
end

-- Original source @ProtocolProcessingToolClass.lua, lines 348-351.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:ResetTimeOutTime]
ProtocolProcessingToolClass.ResetTimeOutTime = function(self)
  self.timeOutTime = 0
  self.heartbeatTimeOutTime = 0
end

-- Original source @ProtocolProcessingToolClass.lua, lines 353-357.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:TimeOutReconnect]
ProtocolProcessingToolClass.TimeOutReconnect = function(self)
  log("TimeOutReconnect")
  Facade.ProtoManager:TryStartReconnecting()
end

-- Original source @ProtocolProcessingToolClass.lua, lines 359-361.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:ClearBlockSeq]
ProtocolProcessingToolClass.ClearBlockSeq = function(self)
  self._CurBlockingSeq = {}
end

-- Original source @ProtocolProcessingToolClass.lua, lines 364-378.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:CheckLoading]
ProtocolProcessingToolClass.CheckLoading = function(self, seqId)
  if seqId == nil then
    self._CurBlockingSeq = {}
    LuaGlobalEvents.evtShowLoading:Invoke(false)
  elseif table.indexof(self._CurBlockingSeq, seqId) > 0 then
    table.removebyvalue(self._CurBlockingSeq, seqId, false)
    if #self._CurBlockingSeq > 0 then
      log("Checkloading", #self._CurBlockingSeq)
    else
      LuaGlobalEvents.evtShowLoading:Invoke(false)
    end
  end
end

-- Original source @ProtocolProcessingToolClass.lua, lines 381-441.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:TableProtoProcess]
ProtocolProcessingToolClass.TableProtoProcess = function(self, header, BufferTable)
  local seqId = header.client_sequence_id
  local ProtoMsgName = header.name
  local bIsNtf = string.ends_with(ProtoMsgName, "Ntf")
  log("ProtocolProcessingToolClass:TableProtoProcess ", ProtoMsgName)
  self:ProcessTimeoutLoading(ProtoMsgName, seqId)
  local msgID = header.name
  if self._reconnectProtoNum > 0 then
    self:_ProcessReconnectRecvProto(msgID)
  end
  if GlobalConfig.AUTO_LOG_PROTO_INFO then
    LogUtil.LogTable(BufferTable)
  end
  if not BufferTable.result then
    BufferTable.result = header.result
  end
  BufferTable._header = header
  if BufferTable.result and BufferTable.result ~= 0 then
    local sendParam = self:GetSendParam(seqId)
    if sendParam and sendParam.bShowErrTip and (sendParam.whiteListErrorShow == nil or table.indexof(sendParam.whiteListErrorShow, BufferTable.result) == 0) then
      self._netErrHandler:HandleProtoError(BufferTable.result, ProtoMsgName)
    end
  end
  if 0 < table.indexof(self._loadingWaitList, seqId) then
    table.removebyvalue(self._loadingWaitList, seqId)
    if #self._loadingWaitList == 0 then
      LuaGlobalEvents.evtProtoLoadFinish:Invoke()
    end
  end
  if ProtoMsgName == "CSOnlineHeartbeatRes" then
    self:HeartbeatProcess(BufferTable)
  elseif bIsNtf then
    self:HandleNotify(ProtoMsgName, BufferTable)
  else
    self:CheckLoading(seqId)
    self:ConsumeProtoTable(seqId)
    self:ConsumeNeedResendAfterReconnected(seqId)
    self:ConsumeSendTime(seqId)
    self:ConsumeWaitTimer(seqId)
    self:ConsumeSendParam(seqId)
    self:FireCallBack(seqId, BufferTable)
  end
  self:ResetTimeOutTime()
end

-- Original source @ProtocolProcessingToolClass.lua, lines 444-499.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:ProtoProcess]
ProtocolProcessingToolClass.ProtoProcess__L444_499 = function(self, buffer)
  local startTime = 0
  if AnalysisUtil.ShouldTrace() then
    startTime = AnalysisUtil.GetUICostMonitor():GetCurTime()
  end
  local t = os.clock()
  local mem = collectgarbage("count")
  local PackDecodeFunc = pb.pb_CSPkgDecode
  ensure(PackDecodeFunc ~= nil)
  local PackRecv = PackDecodeFunc(PbDecoder(buffer))
  local msgID = PackRecv.head.name
  log("ProtocolProcessingToolClass:ProtoProcess", msgID)
  local DecodeFuncName = ProtoLUT.ProtoName2DecodeName(msgID)
  if DecodeFuncName == nil then
    logerror("ProtocolProcessingToolClass:ProtoProcess, DecodeFuncName is nil", msgID)
    return
  end
  local DecodeFunc = pb[DecodeFuncName]
  if DecodeFunc == nil then
    logerror("ProtocolProcessingToolClass:ProtoProcess, DecodeFunc is nil", msgID)
    return
  end
  local BufferTable = DecodeFunc(PbDecoder(PackRecv.body))
  local DecodeTime = os.clock() - t
  local MemCost = collectgarbage("count") - mem
  local SeqId = PackRecv.head.client_sequence_id
  local SendTime = self:GetSendTime(SeqId)
  local ProtoDuration = -1
  if SendTime then
    ProtoDuration = os.clock() - SendTime
  end
  if msgID ~= "CSAccountHeartbeatRes" then
    log("Decode Proto " .. msgID .. " Time:" .. string.format("end time   : %.4f", DecodeTime) .. "s, Mem:" .. tostring(MemCost) .. "KB", "Seq: " .. SeqId, "TTL: " .. ProtoDuration, "msg id: ", msgID)
  end
  Facade.ProtoManager:TableProtoProcess(PackRecv.head, BufferTable)
  if AnalysisUtil.ShouldTrace() then
    local originProtoMsgName = string.sub(msgID, 1, -4)
    AnalysisUtil.GetUICostMonitor():DataTimerEndWithStartTime(startTime, "Proto", originProtoMsgName, EUICostType.ProtoReceive, 0)
  end
end

-- Original source @ProtocolProcessingToolClass.lua, lines 501-505.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:HandleErrorTips]
ProtocolProcessingToolClass.HandleErrorTips = function(self, sendParam, protoName, result)
  if sendParam.whiteListErrorShow == nil or table.indexof(sendParam.whiteListErrorShow, result) == 0 then
    self._netErrHandler:HandleProtoError(result, protoName)
  end
end

-- Original source @ProtocolProcessingToolClass.lua, lines 507-544.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:UdpProtoProcess]
ProtocolProcessingToolClass.UdpProtoProcess = function(self, buffer)
  log("ProtocolProcessingToolClass:ProtoProcess")
  local t = os.clock()
  local mem = collectgarbage("count")
  local PackDecodeFunc = pb.pb_CSPkgDecode
  ensure(PackDecodeFunc ~= nil)
  local PackRecv = PackDecodeFunc(PbDecoder(buffer))
  local msgID = PackRecv.head.name
  local ProtoMsgName = "CSRoundtripReq"
  local DecodeFuncName = ProtoLUT.ProtoName2DecodeName(ProtoMsgName)
  local DecodeFunc = pb[DecodeFuncName]
  local BufferTable = DecodeFunc(PbDecoder(PackRecv.body))
  local DecodeTime = os.clock() - t
  local MemCost = collectgarbage("count") - mem
  local SeqId = PackRecv.head.client_sequence_id
  local SendTime = self:GetSendTime(SeqId)
  local ProtoDuration = -1
  if SendTime then
    ProtoDuration = os.clock() - SendTime
  end
  if msgID ~= "CSAccountHeartbeatRes" then
    log("Decode Proto " .. ProtoMsgName .. " Time:" .. string.format("end time   : %.4f", DecodeTime) .. "s, Mem:" .. tostring(MemCost) .. "KB", "Seq: " .. SeqId, "TTL: " .. ProtoDuration, "msg id: ", msgID)
  end
  self:TableProtoProcess(PackRecv.head, BufferTable)
end

-- Original source @ProtocolProcessingToolClass.lua, lines 546-559.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:UdpTableProtoProcess]
ProtocolProcessingToolClass.UdpTableProtoProcess = function(self, header, BufferTable)
  local seqId = header.client_sequence_id
  local ProtoMsgName = header.name
  log("UdpTableProtoProcess", seqId, ProtoMsgName)
  local msgID = header.name
  if not BufferTable.result then
    BufferTable.result = header.result
  end
  BufferTable._header = header
  Facade.ProtoManager.Events.evtOnUdpPingRecv:Invoke(BufferTable, seqId)
end

-- Original source @ProtocolProcessingToolClass.lua, lines 562-609.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:LuaEncodePkg]
ProtocolProcessingToolClass.LuaEncodePkg = function(self, protoName, TheDataTable, seqId)
  assert(type(TheDataTable) == "table")
  local ProtoMsgName = protoName
  local EncodeFuncName = ProtoLUT.ProtoName2EncodeName(protoName)
  if EncodeFuncName == nil then
    logerror("ProtocolProcessingToolClass:LuaEncodePkg EncodeFuncName is nil", ProtoMsgName)
    return
  end
  local EncodeFunc = pb[EncodeFuncName]
  if EncodeFunc == nil then
    logerror("ProtocolProcessingToolClass:LuaEncodePkg EncodeFunc is nil", ProtoMsgName)
    return
  end
  local HeadEncoder = PbEncoder()
  local buffer
  if EncodeFunc then
    EncodeFunc(TheDataTable, HeadEncoder)
    buffer = HeadEncoder:encode()
  else
    print("!!!!!!!!!!!!!!!!!!!!!! ProtoProcess EncodeFunc is nil")
  end
  buffer = buffer or ""
  local HeadTable = {
    cmd = 0,
    name = "",
    service = "",
    language = ""
  }
  HeadTable.name = ProtoMsgName
  HeadTable.service = TheDataTable.__service
  if seqId == nil then
    self._SequenceId = self._SequenceId + 1
    seqId = self._SequenceId
  end
  HeadTable.client_sequence_id = seqId
  HeadTable.language = LocalizeTool.GetCurrentCulture() or ""
  local Pack = {head = HeadTable, body = buffer}
  local BodyEncoder = PbEncoder()
  EncodeFunc = pb.pb_CSPkgEncode
  EncodeFunc(Pack, BodyEncoder)
  local buffer = BodyEncoder:encode()
  return buffer
end

-- Original source @ProtocolProcessingToolClass.lua, lines 611-655.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:PrepareShowTimeoutLoading]
ProtocolProcessingToolClass.PrepareShowTimeoutLoading = function(self, protoName, seqId)
  local function FinishLoadIcon()
    if #self._showLoadCacheList > 0 then
      return
    end
    self._bShowLoadIcon = false
    self._showLoadCacheList = {}
  end

  local function ShowLoadIcon()
    if #self._showLoadCacheList > 0 then
      if not self._bShowLoadIcon then
        LuaGlobalEvents.evtShowProtoWaitLoading:Invoke(true)
        Timer.DelayCall(5, FinishLoadIcon)
      end
      self._bShowLoadIcon = true
      return
    end
    LuaGlobalEvents.evtShowProtoWaitLoading:Invoke(false)
    self._bShowLoadIcon = false
  end

  local showLoadingList = ProtoDefaultConfig.ShowLoadingList
  if table.indexof(showLoadingList, protoName) > 0 then
    log("ProtocolProcessingToolClassxxx:PrepareShowTimeoutLoading", protoName, seqId, os.clock())
    Timer.DelayCall(0.2, ShowLoadIcon, nil, seqId)
    self._showLoadCacheList = self._showLoadCacheList or {}
    table.insert(self._showLoadCacheList, seqId)
  end
end

-- Original source @ProtocolProcessingToolClass.lua, lines 657-666.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:ProcessTimeoutLoading]
ProtocolProcessingToolClass.ProcessTimeoutLoading = function(self, protoName, seqId)
  log("ProtocolProcessingToolClassxxx:ProcessTimeoutLoading", protoName, seqId, os.clock())
  table.removebyvalue(self._showLoadCacheList, seqId)
  if #self._showLoadCacheList > 0 then
    self._bShowLoadIcon = true
    return
  end
  LuaGlobalEvents.evtShowProtoWaitLoading:Invoke(false)
  self._bShowLoadIcon = false
end

-- Original source @ProtocolProcessingToolClass.lua, lines 669-797.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:LuaSendProto]
ProtocolProcessingToolClass.LuaSendProto = function(self, TheDataTable, sendParam, seqId)
  logtable(TheDataTable, true)
  local protoName = TheDataTable.__name
  loginfo("ProtocolProcessingToolClass:LuaSendProto", seqId, protoName)
  if protoName == nil then
    logtable(TheDataTable, true)
    return seqId or self._SequenceId
  end
  if not string.ends_with(protoName, "Req") and not string.ends_with(protoName, "Ntf") then
    logerror("can not send proto without Req or Ntf suffix ", protoName)
    ensure(false, "can not send " .. protoName .. " without Req suffix")
    return seqId or self._SequenceId
  end
  if Facade.ProtoManager:GetProtoConnectionState() == false then
    if table.indexof(ProtoDefaultConfig.LoginWhiteList, protoName) > 0 then
      logwarning("ProtocolProcessingToolClass: 网络异常 尝试重新登录")
    elseif sendParam.bNeedResendAfterReconnected then
      logwarning("ProtocolProcessingToolClass: 网络异常 若重连成功会重发该协议")
    else
      if sendParam.bBuildEmptyRecv and sendParam.fCallback then
        local FakeRes = {}
        local header = {
          dst_zone_id = 0,
          server = "",
          name = protoName,
          mod_route_id = 0,
          result = -1,
          client_sequence_id = seqId,
          plat_id = 0
        }
        FakeRes.body = {result = -1, _header = header}
        self:RegisterCallback()
        logwarning("ProtocolProcessingToolClass: 网络异常 构建空包")
      else
        logwarning("ProtocolProcessingToolClass: 网络异常 拒绝发送")
      end
      return seqId or self._SequenceId
    end
  end
  if Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Login and table.indexof(ProtoDefaultConfig.GF_Login_Filter, protoName) == 0 then
    logwarning("[ProtoModule]ProtocolProcessingToolClass:LuaSendProto 在gameflow", Facade.GameFlowManager:GetCurrentGameFlow(), "拒绝发送", protoName)
    return seqId or self._SequenceId
  end
  local unixTamp = self._lastSendTime[protoName]
  if sendParam.bEnableHighFrequency == false and unixTamp and os.clock() - unixTamp < 1 then
    logwarning("ProtocolProcessing HighFrequency:", protoName)
    return
  end
  if 0 < self._reconnectProtoNum then
    log("断线重连时发送协议", self._reconnectProtoNum, protoName)
  end
  local bIsNtf = string.ends_with(protoName, "Ntf")
  local Buf, _seqId
  if seqId == nil then
    self._SequenceId = self._SequenceId + 1
    _seqId = self._SequenceId
  else
    _seqId = seqId
  end
  self:PrepareShowTimeoutLoading(protoName, _seqId)
  if sendParam.bNeedResendAfterReconnected and 0 >= table.indexof(self._loadingWaitList, _seqId) then
    table.insert(self._loadingWaitList, _seqId)
  end
  if self.useLuaPack then
    Buf = self:LuaEncodePkg(protoName, TheDataTable, _seqId)
    Facade.ProtoManager:SendBuffer(Buf)
  else
    local HeadTable = {
      cmd = 0,
      name = "",
      service = "",
      language = ""
    }
    HeadTable.name = protoName
    HeadTable.service = TheDataTable.__service
    HeadTable.client_sequence_id = _seqId
    HeadTable.language = LocalizeTool.GetCurrentCulture() or ""
    Facade.ProtoManager:SendTable(HeadTable, TheDataTable)
  end
  if bIsNtf then
    return seqId or self._SequenceId
  end
  self:RegisterProtoTable(TheDataTable, _seqId)
  self:RegisterSendParam(sendParam, _seqId)
  if sendParam.bNeedResendAfterReconnected then
    self:RegisterNeedResendAfterReconnected(_seqId)
  end
  if sendParam.fCallback then
    self:RegisterCallback(sendParam.fCallback, _seqId)
  end
  if sendParam.maxWaitTime and sendParam.maxWaitTime ~= 0 then
    self:RegisterWaitTimer(protoName, sendParam, _seqId)
  else
    logerror("error ProtoMsgName", protoName, "no maxWaitTime")
  end
  if sendParam.bShowLoading then
    table.insert(self._CurBlockingSeq, _seqId)
    LuaGlobalEvents.evtShowLoading:Invoke(true, sendParam.loadingDelay)
  end
  self:RegisterSendTime(os.clock(), _seqId)
  self._lastSendTime[protoName] = os.clock()
  return _seqId
end

-- Original source @ProtocolProcessingToolClass.lua, lines 799-805.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:HeartbeatProcess]
ProtocolProcessingToolClass.HeartbeatProcess = function(self, res)
  log("ProtocolProcessingToolClass:HeartbeatProcess", res.result, res.tick_count)
  self:ResetTimeOutTime()
  if res.result == 0 then
    Facade.ClockManager:UpdateServerTime(res.tick_count)
  end
end

-- Original source @ProtocolProcessingToolClass.lua, lines 808-813.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:HandleNotify]
ProtocolProcessingToolClass.HandleNotify = function(self, ProtoMsgName, BufferTable)
  local ntfData = BufferTable
  declare_if_nil(self.ntf2Event, ProtoMsgName, LuaEvent:NewIns("evtOn" .. ProtoMsgName))
  local ntfEvt = self.ntf2Event[ProtoMsgName]
  ntfEvt:Invoke(ntfData)
end

-- Original source @ProtocolProcessingToolClass.lua, lines 816-822.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:ManuelHandleErrCode]
ProtocolProcessingToolClass.ManuelHandleErrCode = function(self, bufferTable)
  if bufferTable.result and bufferTable.result ~= 0 then
    self._netErrHandler:HandleProtoError(bufferTable.result, bufferTable.__name)
  else
    logwarning("ProtocolProcessingToolClass:ManuelHandleErrCode(ntf) result is 0")
  end
end

-- Original source @ProtocolProcessingToolClass.lua, lines 828-845.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:AddNtfListener]
ProtocolProcessingToolClass.AddNtfListener = function(self, ntfName, fCallback, caller)
  declare_if_nil(self.ntf2Event, ntfName, LuaEvent:NewIns("evtOn" .. ntfName))
  local handleId = self.ntf2Event[ntfName]:AddListener(fCallback, caller)
  if caller then
    if self.caller2Handles[caller] == nil then
      self.caller2Handles[caller] = setmetatable({}, weakmeta)
    end
    local handle = self.ntf2Event[ntfName]:GetHandleInfoByHandle(handleId)
    table.insert(self.caller2Handles[caller], handle)
  else
    if self.anonymousHandleMap[ntfName] == nil then
      self.anonymousHandleMap[ntfName] = setmetatable({}, weakmeta_value)
    end
    local handle = self.ntf2Event[ntfName]:GetHandleInfoByHandle(handleId)
    self.anonymousHandleMap[ntfName][fCallback] = handle
  end
  return handleId, self.ntf2Event[ntfName]
end

-- Original source @ProtocolProcessingToolClass.lua, lines 851-872.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:RemoveNtfListener]
ProtocolProcessingToolClass.RemoveNtfListener = function(self, ntfName, fCallback, caller)
  if self.ntf2Event[ntfName] then
    self.ntf2Event[ntfName]:RemoveListener(fCallback, caller)
    if caller then
      if self.caller2Handles[caller] then
        for _, handle in ipairs(self.caller2Handles[caller]) do
          if handle.evtName == ntfName then
            table.removebyvalue(self.caller2Handles[caller], handle)
            break
          end
        end
      end
    elseif self.anonymousHandleMap[ntfName] then
      local handle = self.anonymousHandleMap[ntfName][fCallback]
      if handle and handle.evtName == ntfName then
        self.anonymousHandleMap[ntfName][fCallback] = nil
      end
    end
  end
end

-- Original source @ProtocolProcessingToolClass.lua, lines 874-896.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:RemoveNtfListenerByHandleId]
ProtocolProcessingToolClass.RemoveNtfListenerByHandleId = function(self, ntfName, handleId)
  local ntfEvent = self.ntf2Event[ntfName]
  if ntfEvent then
    ntfEvent:RemoveListenerByHandle(handleId)
    local handle = ntfEvent:GetHandleInfoByHandle(handleId)
    if self.anonymousHandleMap[ntfName] then
      if handle and handle.id == handleId then
        self.anonymousHandleMap[ntfName][handle.func] = nil
      end
    else
      local caller = handle.caller[1]
      if caller and self.caller2Handles[caller] then
        for _, handle in ipairs(self.caller2Handles[caller]) do
          if handle.evtName == ntfName then
            table.removebyvalue(self.caller2Handles[caller], handle)
            break
          end
        end
      end
    end
  end
end

-- Original source @ProtocolProcessingToolClass.lua, lines 899-912.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:RemoveAllNtfListenerByCaller]
ProtocolProcessingToolClass.RemoveAllNtfListenerByCaller = function(self, caller)
  if caller then
    if self.caller2Handles[caller] then
      for _, handle in ipairs(self.caller2Handles[caller]) do
        if self.ntf2Event[handle.evtName] then
          self.ntf2Event[handle.evtName]:RemoveListenerByHandle(handle.id)
        end
      end
    end
    self.caller2Handles[caller] = setmetatable({}, weakmeta)
  else
    logwarning("caller 为空，请调用ProtocolProcessingToolClass:RemoveNtfListenerByHandleId(ntfName, handleId)进行Remove")
  end
end

-- Original source @ProtocolProcessingToolClass.lua, lines 915-934.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:Destroy]
ProtocolProcessingToolClass.Destroy = function(self)
  self:UnregisterHeartbeatTimer()
  logframe("统一清理ntf listener")
  self._loadingWaitList = {}
  for caller, handleList in pairs(self.caller2Handles) do
    self:RemoveAllNtfListenerByCaller(caller)
  end
  for ntfName, handleMap in pairs(self.anonymousHandleMap) do
    for fCallback, handle in pairs(handleMap) do
      self:RemoveNtfListener(ntfName, fCallback, nil)
    end
  end
  self.caller2Handles = setmetatable({}, weakmeta_key)
  self.anonymousHandleMap = setmetatable({}, weakmeta_key)
  logframe("统一清理ntf evt")
  for k, v in pairs(self.ntf2Event) do
    v:Release()
  end
end

-- Original source @ProtocolProcessingToolClass.lua, lines 936-938.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:GetErrHandler]
ProtocolProcessingToolClass.GetErrHandler = function(self)
  return self._netErrHandler
end

-- Original source @ProtocolProcessingToolClass.lua, lines 940-962.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:GetOnConfigData]
ProtocolProcessingToolClass.GetOnConfigData = function(self, stage)
  log("ProtocolProcessingToolClass:GetOnConfigData", stage)
  local proto = {}
  self.bCollectServerProtoState = stage
  if stage == 1 then
    proto = ProtoDefaultConfig.Login
  elseif stage == 2 then
    proto = ProtoDefaultConfig.Reconnect
  end
  self._reconnectProtoNum = 0
  for i, protoInfo in pairs(proto) do
    if protoInfo.protoName then
      self._reconnectProtoNum = self._reconnectProtoNum + #protoInfo.protoName
    end
  end
  log(stage, "该状态拉取对应业务数据...", self._reconnectProtoNum)
  self._reconnectProtoList = {}
  for i, proto in pairs(proto) do
    self:_ProcessProto(proto)
  end
end

-- Original source @ProtocolProcessingToolClass.lua, lines 964-979.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:GetOnLoginData]
ProtocolProcessingToolClass.GetOnLoginData = function(self)
  log("ProtocolProcessingToolClass:GetOnLoginData")
  local proto = ProtoDefaultConfig.Login
  self._reconnectProtoNum = 0
  for i, protoInfo in pairs(proto) do
    if protoInfo.protoName then
      self._reconnectProtoNum = self._reconnectProtoNum + #protoInfo.protoName
    end
  end
  log("登录成功后开始拉取业务数据...", self._reconnectProtoNum)
  self._reconnectProtoList = {}
  for i, proto in pairs(proto) do
    self:_ProcessProto(proto)
  end
end

-- Original source @ProtocolProcessingToolClass.lua, lines 981-995.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:GetOnRelayConnectedData]
ProtocolProcessingToolClass.GetOnRelayConnectedData = function(self)
  local proto = ProtoDefaultConfig.Reconnect
  self._reconnectProtoNum = 0
  for i, protoInfo in pairs(proto) do
    if protoInfo.protoName then
      self._reconnectProtoNum = self._reconnectProtoNum + #protoInfo.protoName
    end
  end
  log("断线重连登录成功后开始拉取业务数据...", self._reconnectProtoNum)
  self._reconnectProtoList = {}
  for i, proto in pairs(proto) do
    self:_ProcessProto(proto)
  end
end

-- Original source @ProtocolProcessingToolClass.lua, lines 997-1025.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:_ProcessProto]
ProtocolProcessingToolClass.ProcessProto = function(self, proto)
  local protoNames = proto.protoName
  if not protoNames then
    return
  end
  for i, protoName in pairs(protoNames) do
    log("断线重连处理模块数据拉取...", protoName)
    self._reconnectProtoList[protoName] = true
  end
  local callfunc = proto.callfunc
  local t = string.split(callfunc, ".")
  callfunc = _G
  for i, v in pairs(t) do
    callfunc = callfunc[v]
  end
  local caller = proto.caller
  t = string.split(caller, ".")
  caller = _G
  for i, v in pairs(t) do
    caller = caller[v]
  end
  local params = proto.params or {}
  trycall(callfunc, caller, unpack(params))
end

-- Original source @ProtocolProcessingToolClass.lua, lines 1027-1050.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:_ProcessReconnectRecvProto]
ProtocolProcessingToolClass.ProcessReconnectRecvProto = function(self, protoName)
  log("断线重连，处理回包", protoName)
  if self._reconnectProtoList[protoName] then
    self._reconnectProtoList[protoName] = false
    self._reconnectProtoNum = self._reconnectProtoNum - 1
  end
  if self._reconnectProtoNum <= 0 then
    log("连接完成，登录完成，数据拉取完成 重连事件发出！")
    if self.bCollectServerProtoState == 1 then
      Facade.ProtoManager.Events.evtOnLoginGetAllData:Invoke()
    elseif self.bCollectServerProtoState == 2 then
      Facade.ProtoManager.Events.evtOnRelayConnected:Invoke()
    else
      logwarning("当前收集proto状态异常", self.bCollectServerProtoState)
    end
    self.bCollectServerProtoState = nil
    return true
  end
  return false
end

-- Original source @ProtocolProcessingToolClass.lua, lines 1052-1054.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:EnableLuaPack]
ProtocolProcessingToolClass.EnableLuaPack = function(self, useLuaPack)
  self.useLuaPack = useLuaPack
end

-- Original source @ProtocolProcessingToolClass.lua, lines 1056-1069.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:IsProtoReceived]
ProtocolProcessingToolClass.IsProtoReceived = function(self)
  if #self._loadingWaitList > 0 then
    for _, proto in pairs(self._loadingWaitList) do
      if proto then
        logwarning("not receive proto:", proto)
      end
    end
    return false
  else
    return true
  end
end

return ProtocolProcessingToolClass
