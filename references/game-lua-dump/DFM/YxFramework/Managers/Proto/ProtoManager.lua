-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.Proto.ProtoManager
-- Debug sources: @ProtoManager.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ProtoManager = {}

-- Original source @ProtoManager.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:InitHeartBeatThread].<upvalue:log>
ProtoManager.InitHeartBeatThread = function(...)
  loginfo("[ProtoManager]", ...)
end

-- Original source @ProtoManager.lua, lines 35-96.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:Ctor]
ProtoManager.Ctor = function(self)
  self.Events = {
    evtOnConnectSuccess = LuaEvent:NewIns("ProtocolConnectionToolClass.evtOnConnectSuccess"),
    evtOnConnectFail = LuaEvent:NewIns("ProtocolConnectionToolClass.evtOnConnectFail"),
    evtOnDisconnect = LuaEvent:NewIns("ProtocolConnectionToolClass.evtOnDisconnect"),
    evtOnDisconnectHeartBeat = LuaEvent:NewIns("ProtocolConnectionToolClass.evtOnDisconnectHeartBeat"),
    evtOnTmpRelayConnected = LuaEvent:NewIns("ProtocolConnectionToolClass.evtOnTmpRelayConnected"),
    evtOnRelayConnected = LuaEvent:NewIns("ProtocolConnectionToolClass.evtOnRelayConnected"),
    evtOnStartReconnected = LuaEvent:NewIns("ProtocolConnectionToolClass.evtOnStartReconnected"),
    evtOnExceedAutoReconnectTime = LuaEvent:NewIns("ProtocolConnectionToolClass.evtOnExceedAutoReconnectTime"),
    evtOnCancelReconnect = LuaEvent:NewIns("ProtocolConnectionToolClass.evtOnCancelReconnect"),
    evtOnLoginGetAllData = LuaEvent:NewIns("ProtocolConnectionToolClass.evtOnLoginGetAllData"),
    evtOnUdpPingRecv = LuaEvent:NewIns("ProtocolProcessingToolClass.evtOnUdpPingRecv"),
    evtOnConnectStayInQueue = LuaEvent:NewIns("ProtocolConnectionToolClass.evtOnConnectStayInQueue"),
    evtOnLuaNetworkFailure = LuaEvent:NewIns("ProtocolConnectionToolClass.evtOnLuaNetworkFailure"),
    evtOnDnsAsyncResloved = LuaEvent:NewIns("ProtocolConnectionToolClass.evtOnDnsAsyncResloved"),
    evtOnGroupTaskFinished = LuaEvent:NewIns("ProtocolConnectionToolClass.evtOnGroupTaskFinished"),
    evtOnNetBarResultNtf = LuaEvent:NewIns("ProtocolConnectionToolClass.evtOnNetBarResultNtf"),
    evtOnClientConnectDSSuccessNtf = LuaEvent:NewIns("ProtocolConnectionToolClass.evtOnClientConnectDSSuccessNtf"),
    evtOnClientConnectDSFailedNtf = LuaEvent:NewIns("ProtocolConnectionToolClass.evtOnClientConnectDSFailedNtf"),
    evtReconnectResetChange = LuaEvent:NewIns("ProtocolConnectionToolClass.evtReconnectResetChange"),
    evtReconnectUpdateIpInfo = LuaEvent:NewIns("ProtocolConnectionToolClass.evtReconnectUpdateIpInfo"),
    evtProcessErrorCode = LuaEvent:NewIns("ProtocolProcessingToolClass.evtProcessErrorCode")
  }
  self._protocolProcessingToolClassIns = ProtocolProcessingToolClass:NewIns()
  self._protocolConnectionToolClassIns = ProtocolConnectionToolClass:NewIns()
  self.Events.evtOnRelayConnected:AddListener(self._OnReconnected, self)
  self.Events.evtOnDisconnect:AddListener(self.SetCanSendProto, self, false)
  self.reconnectState = false
  self.quickReconnectState = false
  self.bEnableReconnect = true
  self.useNewProtoSystem = true
  self.bIsAsync = true
  self.groupData = {}
  self.reconnectTimes = 0
  self:SetHandleNotify()
  if _WITH_EDITOR == 1 then
    self:EnableLuaPack(true)
  else
    self:EnableLuaPack(false)
  end
  if GameConnectIns ~= nil then
    GameConnectIns:BindLuaFunctions()
  end
end

-- Original source @ProtoManager.lua, lines 98-100.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:SetCanSendProto]
ProtoManager.SetCanSendProto = function(self, flg)
  self._protocolProcessingToolClassIns:SetCanSendProto(flg)
end

-- Original source @ProtoManager.lua, lines 102-104.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:InitProtoMapping]
ProtoManager.InitProtoMapping = function(self)
  ProtoLazyLoader.Initialize()
end

-- Original source @ProtoManager.lua, lines 106-108.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:GetReconnectState]
ProtoManager.GetReconnectState = function(self)
  return self.reconnectState
end

-- Original source @ProtoManager.lua, lines 109-111.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:SetReconnectState]
ProtoManager.SetReconnectState = function(self, state)
  self.reconnectState = state
end

-- Original source @ProtoManager.lua, lines 113-121.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:GetConnectionState]
ProtoManager.GetConnectionState = function(self)
  if self.useNewProtoSystem and GameProtocolIns then
    local state = GameProtocolIns:GetConnectionState()
    return state
  end
end

-- Original source @ProtoManager.lua, lines 123-126.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:GetQuickReconnectState]
ProtoManager.GetQuickReconnectState = function(self)
  local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  return curGameFlow ~= EGameFlowStageType.Login
end

-- Original source @ProtoManager.lua, lines 127-129.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:SetQuickReconnectState]
ProtoManager.SetQuickReconnectState = function(self, state)
  self.quickReconnectState = state
end

-- Original source @ProtoManager.lua, lines 131-139.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:SetEnableReconnect]
ProtoManager.SetEnableReconnect = function(self, flg)
  if self.useNewProtoSystem then
    if GameProtocolIns then
      GameProtocolIns:SetEnableReconnect(flg)
    end
  else
    self.bEnableReconnect = flg
  end
end

-- Original source @ProtoManager.lua, lines 140-148.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:GetEnableReconnect]
ProtoManager.GetEnableReconnect = function(self)
  if self.useNewProtoSystem then
    if GameProtocolIns then
      return GameProtocolIns:GetEnableReconnect()
    end
  else
    return self.bEnableReconnect
  end
end

-- Original source @ProtoManager.lua, lines 149-150.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:Reset]
ProtoManager.Reset = function(self)
end

-- Original source @ProtoManager.lua, lines 152-159.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:Destroy]
ProtoManager.Destroy = function(self)
  self._protocolProcessingToolClassIns:Release()
  self._protocolConnectionToolClassIns:Release()
end

-- Original source @ProtoManager.lua, lines 162-166.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:OnGameFlowChangeLeave]
ProtoManager.OnGameFlowChangeLeave = function(self, gameFlowType)
  if not GF_CheckIsLoadingFlowType(gameFlowType) then
    self:Reset()
  end
end

-- Original source @ProtoManager.lua, lines 169-175.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:OnGameFlowChangeEnter]
ProtoManager.OnGameFlowChangeEnter = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.Game then
    logwarning("ProtoManager:OnGameFlowChangeEnter proto进入局内设置重连状态")
    self:ResetIngameReconnectState()
    self.Events.evtReconnectResetChange:Invoke()
  end
end

-- Original source @ProtoManager.lua, lines 177-179.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:OnLoadingFrontend2Game]
ProtoManager.OnLoadingFrontend2Game = function(self, gameFlowType)
  self:UnLoadProtoInGame()
end

-- Original source @ProtoManager.lua, lines 181-183.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:OnPostManagerCleanUp]
ProtoManager.OnPostManagerCleanUp = function(self)
  self:Reset()
end

-- Original source @ProtoManager.lua, lines 185-196.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:ResetIngameReconnectState]
ProtoManager.ResetIngameReconnectState = function(self)
  if self.useNewProtoSystem then
    self:SetHeartbeatConfig(30, 10, 4, 300, false, true)
  else
    self._protocolConnectionToolClassIns:SetHeartbeatGapTime(10)
    self._protocolProcessingToolClassIns:SetCheckHeartBeatTimeoutLimit(30)
    self._protocolConnectionToolClassIns:SetReconnectDelayTime(20)
  end
end

-- Original source @ProtoManager.lua, lines 198-210.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:ResetSystemReconnectState]
ProtoManager.ResetSystemReconnectState = function(self)
  logwarning("ProtoManager:ResetSystemReconnectState")
  if self.useNewProtoSystem then
    self:SetHeartbeatConfig(15, 5, 2, 300, true, false)
  else
    self._protocolConnectionToolClassIns:SetHeartbeatGapTime(5)
    self._protocolProcessingToolClassIns:SetCheckHeartBeatTimeoutLimit(15)
    self._protocolConnectionToolClassIns:SetReconnectDelayTime(2)
  end
end

-- Original source @ProtoManager.lua, lines 231-234.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:UdpProtoProcess]
ProtoManager.UdpProtoProcess = function(self, buffer)
  log("ProtoManager:UdpProtoProcess")
  self._protocolProcessingToolClassIns:UdpProtoProcess(buffer)
end

-- Original source @ProtoManager.lua, lines 236-239.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:UdpTableProtoProcess]
ProtoManager.UdpTableProtoProcess = function(self, header, body)
  log("ProtoManager:UdpTableProtoProcess")
  self._protocolProcessingToolClassIns:UdpTableProtoProcess(header, body)
end

-- Original source @ProtoManager.lua, lines 242-244.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:ProtoProcess]
ProtoManager.ProtoProcess = function(self, buffer)
  self._protocolProcessingToolClassIns:ProtoProcess(buffer)
end

-- Original source @ProtoManager.lua, lines 246-254.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:TableProtoProcess]
ProtoManager.TableProtoProcess = function(self, header, body, result)
  result = setdefault(result, 0)
  if self.useNewProtoSystem and GameProtocolIns then
    GameProtocolIns:ReceiveProto(header, body, result)
  else
    self._protocolProcessingToolClassIns:TableProtoProcess(header, body)
  end
end

-- Original source @ProtoManager.lua, lines 256-258.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:AddNtfListener]
ProtoManager.AddNtfListener = function(self, ntfName, fCallback, caller)
  return self._protocolProcessingToolClassIns:AddNtfListener(ntfName, fCallback, caller)
end

-- Original source @ProtoManager.lua, lines 261-263.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:RemoveNtfListener]
ProtoManager.RemoveNtfListener = function(self, ntfName, fCallback, caller)
  self._protocolProcessingToolClassIns:RemoveNtfListener(ntfName, fCallback, caller)
end

-- Original source @ProtoManager.lua, lines 266-268.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:RemoveNtfListenerByHandleId]
ProtoManager.RemoveNtfListenerByHandleId = function(self, ntfName, handleId)
  self._protocolProcessingToolClassIns:RemoveNtfListenerByHandleId(ntfName, handleId)
end

-- Original source @ProtoManager.lua, lines 272-274.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:RemoveAllNtfListenerByCaller]
ProtoManager.RemoveAllNtfListenerByCaller = function(self, caller)
  self._protocolProcessingToolClassIns:RemoveAllNtfListenerByCaller(caller)
end

-- Original source @ProtoManager.lua, lines 276-278.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:GetErrHandler]
ProtoManager.GetErrHandler = function(self)
  return self._protocolProcessingToolClassIns:GetErrHandler()
end

-- Original source @ProtoManager.lua, lines 280-282.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:ManuelHandleErrCode]
ProtoManager.ManuelHandleErrCode = function(self, bufferTable)
  return self._protocolProcessingToolClassIns:ManuelHandleErrCode(bufferTable)
end

-- Original source @ProtoManager.lua, lines 284-293.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:LuaSendProto]
ProtoManager.LuaSendProto = function(self, ServiceInfo, sendParam)
  if self.useNewProtoSystem then
    if GameProtocolIns then
      GameProtocolIns:SetLanguage(LocalizeTool.GetCurrentCulture())
      GameProtocolIns:SendProtoBase(ServiceInfo, sendParam, 0)
    end
  else
    return self._protocolProcessingToolClassIns:LuaSendProto(ServiceInfo, sendParam)
  end
end

-- Original source @ProtoManager.lua, lines 295-297.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:ClearBlockSeq]
ProtoManager.ClearBlockSeq = function(self)
  self._protocolProcessingToolClassIns:ClearBlockSeq()
end

-- Original source @ProtoManager.lua, lines 299-301.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:ConsumeAllWaitTimer]
ProtoManager.ConsumeAllWaitTimer = function(self)
  self._protocolProcessingToolClassIns:ConsumeAllWaitTimer()
end

-- Original source @ProtoManager.lua, lines 303-311.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:StartHeartbeatTimer]
ProtoManager.StartHeartbeatTimer = function(self)
  if self.useNewProtoSystem then
    if GameProtocolIns then
      GameProtocolIns:StartHeartbeatTimer()
    end
  else
    self._protocolProcessingToolClassIns:StartHeartbeatTimer()
  end
end

-- Original source @ProtoManager.lua, lines 313-321.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:StopHeartbeatTimer]
ProtoManager.StopHeartbeatTimer = function(self)
  if self.useNewProtoSystem then
    if GameProtocolIns then
      GameProtocolIns:StopHeartbeatTimer()
    end
  else
    self._protocolProcessingToolClassIns:StopHeartbeatTimer()
  end
end

-- Original source @ProtoManager.lua, lines 323-326.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:BindLuaTestChar]
ProtoManager.BindLuaTestChar = function(self, str)
  log("ProtoManager:BindLuaTestChar", str)
  self._protocolConnectionToolClassIns:BindLuaTestChar(str)
end

-- Original source @ProtoManager.lua, lines 329-339.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:InitHeartBeatThread]
ProtoManager.InitHeartBeatThread__L329_339 = function(self)
  log("ProtoManager:InitHeartBeatThread")
  if self.useNewProtoSystem then
    if GameProtocolIns then
      GameProtocolIns:InitHeartbeatThread()
    end
  else
    self._protocolConnectionToolClassIns:InitHeartBeatThread()
    self._protocolConnectionToolClassIns:SetRunningHeartbeat(true)
  end
end

-- Original source @ProtoManager.lua, lines 341-344.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:DeinitHeartBeatThread]
ProtoManager.DeinitHeartBeatThread = function(self)
  log("ProtoManager:DeinitHeartBeatThread")
  self._protocolConnectionToolClassIns:DeinitConnector()
end

-- Original source @ProtoManager.lua, lines 346-349.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:BindLoginConnectDelegate]
ProtoManager.BindLoginConnectDelegate = function(self)
  log("ProtoManager:BindLoginConnectDelegate")
  self._protocolConnectionToolClassIns:BindLoginConnectDelegate()
end

-- Original source @ProtoManager.lua, lines 353-356.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:InvokeRelayConnected]
ProtoManager.InvokeRelayConnected = function(self)
  log("ProtoManager:InvokeRelayConnected")
  self._protocolConnectionToolClassIns:InvokeRelayConnected()
end

-- Original source @ProtoManager.lua, lines 358-360.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:SetProtoConnectionState]
ProtoManager.SetProtoConnectionState = function(self, state)
  self.state = state
end

-- Original source @ProtoManager.lua, lines 361-363.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:GetProtoConnectionState]
ProtoManager.GetProtoConnectionState = function(self)
  return self.state
end

-- Original source @ProtoManager.lua, lines 373-375.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:SendBuffer]
ProtoManager.SendBuffer = function(self, buffer)
  return self._protocolConnectionToolClassIns:SendBuffer(buffer)
end

-- Original source @ProtoManager.lua, lines 377-379.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:SendTable]
ProtoManager.SendTable = function(self, HeadTable, TheDataTable)
  return self._protocolConnectionToolClassIns:SendTable(HeadTable, TheDataTable)
end

-- Original source @ProtoManager.lua, lines 381-383.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:SetWithRawProto]
ProtoManager.SetWithRawProto = function(self, Name)
  return self._protocolConnectionToolClassIns:SetWithRawProto(Name)
end

-- Original source @ProtoManager.lua, lines 386-397.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:IsConnected]
ProtoManager.IsConnected = function(self)
  if self.useNewProtoSystem and GameConnectIns ~= nil then
    local res = GameConnectIns:GetConnectInfo()
    if res then
      return res.IsConnected or false
    else
      return false
    end
  else
    return self._protocolConnectionToolClassIns:CheckIsConnected()
  end
end

-- Original source @ProtoManager.lua, lines 399-413.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:TryDisConnectServer]
ProtoManager.TryDisConnectServer = function(self, flg)
  logerror("ProtocolConnectionToolClass:TryDisConnectServer flg:", flg)
  if self.useNewProtoSystem then
    if GameConnectIns then
      if flg then
        self:SetEnableReconnect(false)
      else
        self:SetEnableReconnect(true)
      end
      GameConnectIns:DisConnectServer()
    end
  else
    self._protocolConnectionToolClassIns:TryDisConnectServer(flg)
  end
end

-- Original source @ProtoManager.lua, lines 415-424.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:TryConnectServer]
ProtoManager.TryConnectServer = function(self, connectInfo)
  logerror("ProtocolConnectionToolClass:TryConnectServer")
  if self.useNewProtoSystem then
    if GameConnectIns then
      GameConnectIns:ConnectServer(connectInfo)
    end
  else
    self._protocolConnectionToolClassIns:TryConnectServer(connectInfo)
  end
end

-- Original source @ProtoManager.lua, lines 426-434.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:EnableLuaPack]
ProtoManager.EnableLuaPack = function(self, useLuaPack)
  if GameConnectIns then
    GameConnectIns:EnableLuaPack(useLuaPack)
  end
  if GameProtocolIns then
    GameProtocolIns:EnableLuaPack(useLuaPack)
  end
  self._protocolProcessingToolClassIns:EnableLuaPack(useLuaPack)
end

-- Original source @ProtoManager.lua, lines 436-438.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:TryStartReconnecting]
ProtoManager.TryStartReconnecting = function(self)
  self._protocolConnectionToolClassIns:TryStartReconnecting()
end

-- Original source @ProtoManager.lua, lines 448-451.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:ConnectDirectly]
ProtoManager.ConnectDirectly = function(self)
  self._protocolConnectionToolClassIns:SetIsLoadingReconnect(true)
  self._protocolConnectionToolClassIns:DoReconnectWithLastConnectedInfo()
end

-- Original source @ProtoManager.lua, lines 453-455.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:GetIsDisconnected]
ProtoManager.GetIsDisconnected = function(self)
  return self._protocolConnectionToolClassIns:GetIsDisconnected()
end

-- Original source @ProtoManager.lua, lines 458-467.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:_OnReconnected]
ProtoManager.OnReconnected = function(self)
  LuaGlobalEvents.evtShowProtoWaitLoading:Invoke(false, true)
  if self.useNewProtoSystem then
    if GameProtocolIns then
      GameProtocolIns:OnReconnectedSuccess()
    end
  else
    self._protocolProcessingToolClassIns:OnReconnectedSuccess()
  end
end

-- Original source @ProtoManager.lua, lines 469-475.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:GetOnConfigData]
ProtoManager.GetOnConfigData = function(self, stage)
  if self.useNewProtoSystem then
    self:RequestProtoWhenLoginOrReconnect(stage)
  else
    self._protocolProcessingToolClassIns:GetOnConfigData(stage)
  end
end

-- Original source @ProtoManager.lua, lines 477-480.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:GetOnRelayConnectedData]
ProtoManager.GetOnRelayConnectedData = function(self)
  loginfo("接口废弃,改用ProtoManager:GetOnConfigData(2)")
  self._protocolProcessingToolClassIns:GetOnRelayConnectedData()
end

-- Original source @ProtoManager.lua, lines 482-485.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:GetOnLoginData]
ProtoManager.GetOnLoginData = function(self)
  loginfo("接口废弃,改用ProtoManager:GetOnConfigData(1)")
  self._protocolProcessingToolClassIns:GetOnLoginData()
end

-- Original source @ProtoManager.lua, lines 499-512.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:ConnectSuccessNtf]
ProtoManager.ConnectSuccessNtf = function(self, ConnectorResultInfo)
  self.Events.evtOnConnectSuccess:Invoke(ConnectorResultInfo)
  local timerHandler = Timer:NewIns(30, 0)

  local function TssHeartbeatSend()
    log("ProtocolConnectionToolClass:TssHeartbeatSend")
    local HeartBeat = pb.CSTssHeartbeatNtf:New()
    HeartBeat:SendNtf()
  end

  if timerHandler then
    timerHandler:AddListener(TssHeartbeatSend, nil)
    timerHandler:Start()
  end
end

-- Original source @ProtoManager.lua, lines 521-524.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:ConnectFailedNtf]
ProtoManager.ConnectFailedNtf = function(self, ConnectorResultInfo)
  self.Events.evtOnConnectFail:Invoke(ConnectorResultInfo)
  self:UpdateReconnectTimes()
end

-- Original source @ProtoManager.lua, lines 537-539.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:DisconnectNtf]
ProtoManager.DisconnectNtf = function(self)
  self.Events.evtOnDisconnect:Invoke()
end

-- Original source @ProtoManager.lua, lines 541-543.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:DisconnectByHeartBeat]
ProtoManager.DisconnectByHeartBeat = function(self)
  self.Events.evtOnDisconnectHeartBeat:Invoke()
end

-- Original source @ProtoManager.lua, lines 552-568.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:RelayConnected]
ProtoManager.RelayConnected = function(self, ConnectorResultInfo)
  self.Events.evtOnTmpRelayConnected:Invoke(ConnectorResultInfo)
  if ConnectorResultInfo and ConnectorResultInfo.ErrorCode == EErrorCode.kSuccess then
    local bIsInGame = Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Game
    if bIsInGame and IsHD() then
      logerror("ProtoManager:RelayConnected start ds reconnect")
      local reconnectSubSystem = UE.SeamlessReconnectSubSystem.Get(GetWorld())
      if isvalid(reconnectSubSystem) then
        UE.DFMIrisEnterSeamlessGameplayHelper.SetClientSeamlessTravelEnable(GetWorld(), true)
        reconnectSubSystem:ReStartReconnect()
      end
      Server.MatchServer.lastReconnectPanelConfirmTime = TimeUtil.GetCurrentTimeMillis()
    end
    self:ResetReconnectTimes()
  end
end

-- Original source @ProtoManager.lua, lines 608-611.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:StartReconnectingNtf]
ProtoManager.StartReconnectingNtf = function(self)
  LuaGlobalEvents.evtShowProtoWaitLoading:Invoke(true, true)
  self.Events.evtOnStartReconnected:Invoke()
end

-- Original source @ProtoManager.lua, lines 613-617.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:ReplaceConnectedEvents]
ProtoManager.ReplaceConnectedEvents = function(self)
  if GameProtocolIns then
    GameProtocolIns:ReplaceConnectedEvent()
  end
end

-- Original source @ProtoManager.lua, lines 619-621.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:UpdateReconnectTimes]
ProtoManager.UpdateReconnectTimes = function(self)
  self.reconnectTimes = self.reconnectTimes + 1
end

-- Original source @ProtoManager.lua, lines 623-625.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:ResetReconnectTimes]
ProtoManager.ResetReconnectTimes = function(self)
  self.reconnectTimes = 0
end

-- Original source @ProtoManager.lua, lines 627-629.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:GetReconnectTimes]
ProtoManager.GetReconnectTimes = function(self)
  return self.reconnectTimes
end

-- Original source @ProtoManager.lua, lines 636-639.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:CancelReconnect]
ProtoManager.CancelReconnect = function(self)
  self.Events.evtOnCancelReconnect:Invoke()
  self:ClearWaitingProto()
end

-- Original source @ProtoManager.lua, lines 641-646.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:ComfirmReconnect]
ProtoManager.ComfirmReconnect = function(self)
  if GameProtocolIns then
    GameProtocolIns:StartReconnectResultTimer()
  end
  self:StartReconnectingNtf()
end

-- Original source @ProtoManager.lua, lines 655-661.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:HandleErrorTips]
ProtoManager.HandleErrorTips = function(self, sendParam, protoName, result, res)
  if sendParam and sendParam.bShowErrTip then
    self._protocolProcessingToolClassIns:HandleErrorTips(sendParam, protoName, result)
  end
  self.Events.evtProcessErrorCode:Invoke(result, res)
end

-- Original source @ProtoManager.lua, lines 679-727.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:LuaEncodePkg]
ProtoManager.LuaEncodePkg = function(self, protoName, dataTable, seqId)
  log("ProtoManager:LuaEncodePkg Start")
  if dataTable == nil then
    log("ProtoManager:LuaEncodePkg dataTable is nil")
    return
  end
  local ProtoMsgName = protoName
  local EncodeFuncName = ProtoLUT.ProtoName2EncodeName(protoName)
  if EncodeFuncName == nil then
    logerror("ProtoManager:LuaEncodePkg, EncodeFuncName is nil", protoName)
    return
  end
  local EncodeFunc = pb[EncodeFuncName]
  if EncodeFunc == nil then
    logerror("ProtoManager:LuaEncodePkg, EncodeFunc is nil", protoName)
    return
  end
  local HeadEncoder = PbEncoder()
  local buffer
  if EncodeFunc == nil then
    logerror("ProtoManager:LuaEncodePkg EncodeFunc is nil", protoName)
    return
  else
    EncodeFunc(dataTable, HeadEncoder)
    buffer = HeadEncoder:encode()
  end
  buffer = buffer or ""
  local HeadTable = {
    cmd = 0,
    name = "",
    service = "",
    language = ""
  }
  HeadTable.name = ProtoMsgName
  HeadTable.service = dataTable.__service
  HeadTable.client_sequence_id = seqId
  HeadTable.language = LocalizeTool.GetCurrentCulture() or ""
  local Pack = {head = HeadTable, body = buffer}
  local BodyEncoder = PbEncoder()
  EncodeFunc = pb.pb_CSPkgEncode
  EncodeFunc(Pack, BodyEncoder)
  buffer = BodyEncoder:encode()
  return buffer
end

-- Original source @ProtoManager.lua, lines 776-836.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:RequestProtoWhenLoginOrReconnect]
ProtoManager.RequestProtoWhenLoginOrReconnect = function(self, stage)
  logerror("ProtoManager:RequestProtoWhenLoginOrReconnect stage = ", stage)
  local protos = {}
  self.bCollectServerProtoState = stage
  GameProtocolIns.bRequestProto = true
  if stage == 1 then
    protos = ProtoDefaultConfig.Login
  elseif stage == 2 then
    local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
    if curGameFlow == EGameFlowStageType.Game then
      protos = ProtoDefaultConfig.ReconnectInGame
    else
      protos = ProtoDefaultConfig.Reconnect
    end
  else
    log("ProtoManager:RequestProtoWhenLoginOrReconnect unknown stage")
    return
  end
  self._requestProtoNum = 0
  for i, protoInfo in pairs(protos) do
    if protoInfo.protoName then
      self._requestProtoNum = self._requestProtoNum + #protoInfo.protoName
    end
  end
  if self._requestProtoNum == 0 then
    log("ProtoManager:RequestProtoWhenLoginOrReconnect no proto need request")
    return
  end
  self._requestProtoList = {}
  for i, proto in pairs(protos) do
    if proto.protoName == nil or proto.protoName == "" then
      return
    end
    for j, protoName in pairs(proto.protoName) do
      self._requestProtoList[protoName] = true
    end
    local callfunc = proto.callfunc
    local t = string.split(callfunc, ".")
    callfunc = _G
    for j, v in pairs(t) do
      callfunc = callfunc[v]
    end
    local caller = proto.caller
    t = string.split(caller, ".")
    caller = _G
    for j, v in pairs(t) do
      caller = caller[v]
    end
    local params = proto.params or {}
    trycall(callfunc, caller, unpack(params))
  end
end

-- Original source @ProtoManager.lua, lines 842-878.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:CheckRequestFinish]
ProtoManager.CheckRequestFinish = function(self, protoName)
  if self._requestProtoList == nil then
    logerror("ProtoManager:CheckRequestFinish _requestProtoList is nil")
    return
  end
  if ProtoDefaultConfig.ProtoReplaceTable[protoName] then
    protoName = ProtoDefaultConfig.ProtoReplaceTable[protoName]
  end
  if self._requestProtoList[protoName] then
    self._requestProtoList[protoName] = false
    self._requestProtoNum = self._requestProtoNum - 1
  end
  if self._requestProtoNum <= 0 then
    GameProtocolIns.bRequestProto = false
    log("ProtoManager:RequestProtoWhenLoginOrReconnect request proto finish, stage = " .. self.bCollectServerProtoState)
    if self.bCollectServerProtoState == 1 then
      Facade.ProtoManager.Events.evtOnLoginGetAllData:Invoke()
    elseif self.bCollectServerProtoState == 2 then
      local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
      if curGameFlow ~= EGameFlowStageType.Game then
        logerror("ProtoManager: not in game, send relayconnected event")
        Facade.ProtoManager.Events.evtOnRelayConnected:Invoke()
      else
        Facade.ProtoManager.Events.evtReconnectUpdateIpInfo:Invoke()
        logerror("ProtoManager in game do not send relayconnected event")
      end
    else
      log("ProtoManager:RequestProtoWhenLoginOrReconnect unknown stage")
    end
    self.bCollectServerProtoState = nil
  end
end

-- Original source @ProtoManager.lua, lines 884-887.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:ResendProtoAllReceived]
ProtoManager.ResendProtoAllReceived = function(self)
  logerror("ProtoManager:ResendProtoAllReceived")
  LuaGlobalEvents.evtProtoLoadFinish:Invoke()
end

-- Original source @ProtoManager.lua, lines 893-898.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:SetHeartbeatConfig]
ProtoManager.SetHeartbeatConfig = function(self, timeoutLimit, gapTime, delayTime, pingUploadInterval, bHeartbeatStats, bInGame)
  if GameProtocolIns then
    GameProtocolIns:SetHeartbeatConfig(timeoutLimit, gapTime, delayTime, pingUploadInterval, bHeartbeatStats, bInGame)
    GameProtocolIns.bUseReconnectTimer = false
  end
end

-- Original source @ProtoManager.lua, lines 900-904.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:SetProtocolConfig]
ProtoManager.SetProtocolConfig = function(self, normalInterval, minInterval, openProtected)
  if GameProtocolIns then
    GameProtocolIns:SetProtocolConfig(normalInterval, minInterval, openProtected)
  end
end

-- Original source @ProtoManager.lua, lines 906-914.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:SetHandleNotify]
ProtoManager.SetHandleNotify = function(self)
  local function HandleNotifyCallback(protoName, dataTable)
    self._protocolProcessingToolClassIns:HandleNotify(protoName, dataTable)
  end

  if GameProtocolIns then
    GameProtocolIns:SetHandleNotifyFunction(HandleNotifyCallback)
  end
end

-- Original source @ProtoManager.lua, lines 916-933.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:InitProto]
ProtoManager.InitProto = function(self, bUseNewProto)
  logerror("ProtoManager:InitProto:", bUseNewProto)
  self.useNewProtoSystem = bUseNewProto
  self._protocolConnectionToolClassIns:EnableNewProto(bUseNewProto)
  if GameProtocolIns then
    if GameProtocolIns.SetUseNewProto then
      GameProtocolIns:SetUseNewProto(bUseNewProto)
    end
    if GameProtocolIns.SetProtocolConfig then
      GameProtocolIns:SetProtocolConfig(1000, 500, false)
    end
  end
  if GameConnectIns then
    GameConnectIns.bUseNewProtoSystem = bUseNewProto
  end
end

-- Original source @ProtoManager.lua, lines 935-943.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:IsProtoReceived]
ProtoManager.IsProtoReceived = function(self)
  if self.useNewProtoSystem then
    return GameProtocolIns:CheckProtoReceived()
  else
    return self._protocolProcessingToolClassIns:IsProtoReceived()
  end
  return true
end

-- Original source @ProtoManager.lua, lines 945-951.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:ClearWaitingProto]
ProtoManager.ClearWaitingProto = function(self)
  if self.useNewProtoSystem then
    GameProtocolIns:ClearWaitingProto()
  else
    self._protocolProcessingToolClassIns:ClearWaitingProto()
  end
end

-- Original source @ProtoManager.lua, lines 958-961.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:DNSResloved]
ProtoManager.DNSResloved = function(self, ip, port, param, seed)
  self.Events.evtOnDnsAsyncResloved:Invoke(ip, port, param, seed)
end

-- Original source @ProtoManager.lua, lines 963-965.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:GetDNSResolvedAsync]
ProtoManager.GetDNSResolvedAsync = function(self)
  return self.bIsAsync
end

-- Original source @ProtoManager.lua, lines 967-969.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:SetDNSResolvedAsync]
ProtoManager.SetDNSResolvedAsync = function(self, bAsync)
  self.bIsAsync = bAsync
end

-- Original source @ProtoManager.lua, lines 972-1006.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:GroupRequest]
ProtoManager.GroupRequest = function(self, groupId, groupTask, reqS, callbackS, extParamS)
  if self.groupData[groupId] == nil then
    self.groupData[groupId] = {}
  end
  for i = 1, #reqS do
    local req = reqS[i]
    if req then
      local callback = callbackS[i]
      local extParam = extParamS[i]
      local protoName = req.__name
      if table.indexof(self.groupData[groupId], protoName) <= 0 then
        table.insert(self.groupData[groupId], protoName)
      end
      
      local function MemberCallback(res)
        if callback then
          callback(res)
        end
        if table.indexof(self.groupData[groupId], protoName) > 0 then
          table.removebyvalue(self.groupData[groupId], protoName)
          if #self.groupData[groupId] <= 0 and groupTask then
            groupTask()
          end
        end
      end
      
      req:Request(MemberCallback, extParam)
    end
  end
end

-- Original source @ProtoManager.lua, lines 1008-1017.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:GroupRequestRegister]
ProtoManager.GroupRequestRegister = function(self, serviceInfo, sendParam)
  if sendParam and serviceInfo and sendParam.bIsGroupTask then
    local groupId = sendParam.groupId
    local groupTaskNum = sendParam.groupTaskNum
    if self.groupData[groupId] == nil then
      self.groupData[groupId] = groupTaskNum
    end
  end
end

-- Original source @ProtoManager.lua, lines 1019-1025.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:GroupRequestUnRegister]
ProtoManager.GroupRequestUnRegister = function(self, serviceInfo, sendParam)
  self.groupData[sendParam.groupId] = self.groupData[sendParam.groupId] - 1
  if self.groupData[sendParam.groupId] <= 0 then
    self.Events.evtOnGroupTaskFinished:Invoke(sendParam.groupId)
  end
end

-- Original source @ProtoManager.lua, lines 1027-1029.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:UnLoadProtoInGame]
ProtoManager.UnLoadProtoInGame = function(self)
  ProtoUnLoadInGame.UnLoadInGame()
end

-- Original source @ProtoManager.lua, lines 1031-1033.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:ReLoadProto]
ProtoManager.ReLoadProto = function(self)
  ProtoUnLoadInGame.ReLoad()
end

-- Original source @ProtoManager.lua, lines 1070-1076.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtoManager][string:BroadcastReqPartChunkedFinish]
ProtoManager.BroadcastReqPartChunkedFinish = function(self, seqId)
  if self.useNewProtoSystem and GameProtocolIns and GameProtocolIns.BroadcastReqPartChunkedFinish then
    GameProtocolIns:BroadcastReqPartChunkedFinish(seqId)
  end
end

return ProtoManager
