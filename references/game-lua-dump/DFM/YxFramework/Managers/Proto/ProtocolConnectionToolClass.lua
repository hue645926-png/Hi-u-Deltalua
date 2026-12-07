-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.Proto.ProtocolConnectionToolClass
-- Debug sources: @ProtocolConnectionToolClass.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ProtocolConnectionToolClass = {}

-- Original source @ProtocolConnectionToolClass.lua, lines 10-12.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolConnectionToolClass][string:OnDisconnect].<upvalue:log>
ProtocolConnectionToolClass.OnDisconnect = function(...)
  loginfo("[ProtocolConnectionToolClass]", ...)
end

-- Original source @ProtocolConnectionToolClass.lua, lines 15-45.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolConnectionToolClass][string:Ctor]
ProtocolConnectionToolClass.Ctor = function(self)
  self.RECONNECT_DELAY_TIME = 2
  self.MAX_RECONNECT_TIME = 3
  self.reconnectTime = 0
  self._gameConnectIns = UGameSDKManager.GetGameConnectIns(GetGameInstance())
  self._bStartManualReconnect = false
  self._bOnLoadingRestartReconnect = false
  if self._gameConnectIns then
    self._gameConnectIns.OnConnectedDelegate:Clear()
    self._gameConnectIns.OnConnectedDelegate:Add(CreateCPlusCallBack(self.OnConnected, self))
    self._gameConnectIns.OnStateChangedDelegate:Clear()
    self._gameConnectIns.OnStateChangedDelegate:Add(CreateCPlusCallBack(self.OnStateChanged, self))
    self._gameConnectIns.OnDisconnectDelegate:Clear()
    self._gameConnectIns.OnDisconnectDelegate:Add(CreateCPlusCallBack(self.OnDisconnect, self))
    self._gameConnectIns.OnRelayConnectedDelegate:Clear()
    self._gameConnectIns.OnRelayConnectedDelegate:Add(CreateCPlusCallBack(self.OnRelayConnected, self))
  else
    logerror("no UGameConncet")
  end
  self._luaSubSystem = ULuaSubsystem.Get()
  if self._luaSubSystem then
    self._luaSubSystem.OnLuaNetworkFailure:Clear()
    self._luaSubSystem.OnLuaNetworkFailure:Add(CreateCPlusCallBack(self.OnLuaSubSystemNetworkFailure, self))
  else
    logerror("no ULuaSubsystem")
  end
end

-- Original source @ProtocolConnectionToolClass.lua, lines 47-72.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolConnectionToolClass][string:EnableNewProto]
ProtocolConnectionToolClass.EnableNewProto = function(self, bUseNewProto)
  if bUseNewProto then
    self._gameConnectIns = UGameSDKManager.GetGameConnectIns(GetGameInstance())
    if self._gameConnectIns then
      self._gameConnectIns.bUseNewProtoSystem = bUseNewProto
      self._gameConnectIns.OnConnectedDelegate:Clear()
      self._gameConnectIns.OnStateChangedDelegate:Clear()
      self._gameConnectIns.OnDisconnectDelegate:Clear()
      self._gameConnectIns.OnRelayConnectedDelegate:Clear()
      self._gameConnectIns = nil
    end
  else
    self._gameConnectIns = UGameSDKManager.GetGameConnectIns(GetGameInstance())
    self._gameConnectIns.bUseNewProtoSystem = bUseNewProto
    if self._gameConnectIns then
      self._gameConnectIns.OnConnectedDelegate:Clear()
      self._gameConnectIns.OnConnectedDelegate:Add(CreateCPlusCallBack(self.OnConnected, self))
      self._gameConnectIns.OnStateChangedDelegate:Clear()
      self._gameConnectIns.OnStateChangedDelegate:Add(CreateCPlusCallBack(self.OnStateChanged, self))
      self._gameConnectIns.OnDisconnectDelegate:Clear()
      self._gameConnectIns.OnDisconnectDelegate:Add(CreateCPlusCallBack(self.OnDisconnect, self))
      self._gameConnectIns.OnRelayConnectedDelegate:Clear()
      self._gameConnectIns.OnRelayConnectedDelegate:Add(CreateCPlusCallBack(self.OnRelayConnected, self))
    end
  end
end

-- Original source @ProtocolConnectionToolClass.lua, lines 74-77.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolConnectionToolClass][string:SetReconnectDelayTime]
ProtocolConnectionToolClass.SetReconnectDelayTime = function(self, gap)
  log("ProtocolConnectionToolClass:SetReconnectDelayTime", gap)
  self.RECONNECT_DELAY_TIME = gap
end

-- Original source @ProtocolConnectionToolClass.lua, lines 79-84.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolConnectionToolClass][string:ResetReconnectTime]
ProtocolConnectionToolClass.ResetReconnectTime = function(self)
  self.reconnectTime = 0
  if self._gameConnectIns then
    self._gameConnectIns:SetRunningHeartbeat(true)
  end
end

-- Original source @ProtocolConnectionToolClass.lua, lines 86-92.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolConnectionToolClass][string:SetHeartbeatGapTime]
ProtocolConnectionToolClass.SetHeartbeatGapTime = function(self, gapTime)
  log("ProtocolConnectionToolClass:SetHeartbeatGapTime", gapTime)
  if self._gameConnectIns then
    self._gameConnectIns.GapTime = gapTime
  end
end

-- Original source @ProtocolConnectionToolClass.lua, lines 94-99.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolConnectionToolClass][string:SetRunningHeartbeat]
ProtocolConnectionToolClass.SetRunningHeartbeat = function(self, flag)
  log("ProtocolConnectionToolClass:SetRunningHeartbeat", flag)
  if self._gameConnectIns then
    self._gameConnectIns:SetRunningHeartbeat(flag)
  end
end

-- Original source @ProtocolConnectionToolClass.lua, lines 101-107.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolConnectionToolClass][string:CheckReconnectTimeExceed]
ProtocolConnectionToolClass.CheckReconnectTimeExceed = function(self)
  if self.reconnectTime >= self.MAX_RECONNECT_TIME then
    return true
  else
    return false
  end
end

-- Original source @ProtocolConnectionToolClass.lua, lines 114-121.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolConnectionToolClass][string:TryConnectServer]
ProtocolConnectionToolClass.TryConnectServer = function(self, connectInfo)
  log("ProtocolConnectionToolClass:TryConnectServer")
  if self._gameConnectIns then
    self._gameConnectIns:ConnectServer(connectInfo)
  else
    logerror("ProtocolConnectionToolClass:ConnectServer no GameConnectIns")
  end
end

-- Original source @ProtocolConnectionToolClass.lua, lines 126-136.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolConnectionToolClass][string:OnConnected]
ProtocolConnectionToolClass.OnConnected = function(self, OnConnectInfo)
  log("ProtocolConnectionToolClass:OnConnected connect result: " .. tostring(OnConnectInfo.IsSuccess), tostring(OnConnectInfo.ErrorCode))
  if OnConnectInfo.IsSuccess then
    self:OnSucessConnected(OnConnectInfo)
  else
    self:OnFailConnected(OnConnectInfo)
  end
end

-- Original source @ProtocolConnectionToolClass.lua, lines 138-144.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolConnectionToolClass][string:BindLoginConnectDelegate]
ProtocolConnectionToolClass.BindLoginConnectDelegate = function(self)
  log("ProtocolConnectionToolClass:BindLoginConnectDelegate")
  if self._gameConnectIns then
    self._gameConnectIns.OnConnectedDelegate:Clear()
    self._gameConnectIns.OnConnectedDelegate:Add(CreateCPlusCallBack(self.OnConnected, self))
  end
end

-- Original source @ProtocolConnectionToolClass.lua, lines 146-151.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolConnectionToolClass][string:BindLuaTestChar]
ProtocolConnectionToolClass.BindLuaTestChar = function(self, str)
  log("ProtocolConnectionToolClass:BindLuaTestChar", str)
  if self._gameConnectIns then
    self._gameConnectIns:BindLuaTestChar(str.anti_data)
  end
end

-- Original source @ProtocolConnectionToolClass.lua, lines 154-164.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolConnectionToolClass][string:OnSucessConnected]
ProtocolConnectionToolClass.OnSucessConnected = function(self, connectInfo)
  logwarning("ProtocolConnectionToolClass:OnSucessConnected")
  self._gameConnectIns:InitOnConnected()
  Facade.ProtoManager:SetProtoConnectionState(true)
  self._gameConnectIns:SetRunningHeartbeat(true)
  Facade.ProtoManager.Events.evtOnConnectSuccess:Invoke(connectInfo)
  local timerHandler = Timer:NewIns(30, 0)
  timerHandler:AddListener(self.TssHeartbeatSend, nil)
  timerHandler:Start()
end

-- Original source @ProtocolConnectionToolClass.lua, lines 166-170.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolConnectionToolClass][string:TssHeartbeatSend]
ProtocolConnectionToolClass.TssHeartbeatSend = function(self)
  log("ProtocolConnectionToolClass:TssHeartbeatSend")
  local HeartBeat = pb.CSTssHeartbeatNtf:New()
  HeartBeat:SendNtf()
end

-- Original source @ProtocolConnectionToolClass.lua, lines 173-175.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolConnectionToolClass][string:OnFailConnected]
ProtocolConnectionToolClass.OnFailConnected = function(self, OnConnectInfo)
  Facade.ProtoManager.Events.evtOnConnectFail:Invoke(OnConnectInfo)
end

-- Original source @ProtocolConnectionToolClass.lua, lines 178-181.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolConnectionToolClass][string:CancelReconnect]
ProtocolConnectionToolClass.CancelReconnect = function(self)
  log("ProtocolConnectionToolClass:CancelReconnect")
  Facade.ProtoManager.Events.evtOnCancelReconnect:Invoke()
end

-- Original source @ProtocolConnectionToolClass.lua, lines 184-195.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolConnectionToolClass][string:TryDisConnectServer]
ProtocolConnectionToolClass.TryDisConnectServer = function(self, bForbidenReconnect)
  if self._gameConnectIns then
    if bForbidenReconnect then
      Facade.ProtoManager:SetEnableReconnect(false)
    else
      Facade.ProtoManager:SetEnableReconnect(true)
    end
    self._gameConnectIns:DisConnectServer()
  end
  Facade.ProtoManager:ClearBlockSeq()
end

-- Original source @ProtocolConnectionToolClass.lua, lines 198-204.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolConnectionToolClass][string:OnDisconnect]
ProtocolConnectionToolClass.OnDisconnect__L198_204 = function(self)
  log("ProtocolConnectionToolClass:OnDisconnect")
  Facade.ProtoManager.Events.evtOnDisconnect:Invoke()
  Facade.ProtoManager:SetProtoConnectionState(false)
  self:DoReconnectWithLastConnectedInfo()
end

-- Original source @ProtocolConnectionToolClass.lua, lines 206-208.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolConnectionToolClass][string:SetIsLoadingReconnect]
ProtocolConnectionToolClass.SetIsLoadingReconnect = function(self, isLoadingReconnect)
  self._bOnLoadingRestartReconnect = isLoadingReconnect
end

-- Original source @ProtocolConnectionToolClass.lua, lines 211-218.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolConnectionToolClass][string:DoReconnectWithLastConnectedInfo]
ProtocolConnectionToolClass.DoReconnectWithLastConnectedInfo = function(self)
  if self._bOnLoadingRestartReconnect == true then
    self._bOnLoadingRestartReconnect = false
    if self._gameConnectIns then
      self._gameConnectIns:ConnectServerWithLastConnectedInfo()
    end
  end
end

-- Original source @ProtocolConnectionToolClass.lua, lines 221-248.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolConnectionToolClass][string:TryStartReconnecting]
ProtocolConnectionToolClass.TryStartReconnecting = function(self)
  log("TryStartReconnecting")
  if self._gameConnectIns == nil then
    return
  end
  self._gameConnectIns.OnConnectedDelegate:Clear()
  local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  if curGameFlow == EGameFlowStageType.LoginToModeHall or curGameFlow == EGameFlowStageType.LoginToBattleField or curGameFlow == EGameFlowStageType.LoginToSafeHouse or curGameFlow == EGameFlowStageType.LoginToLobby then
    self._gameConnectIns.OnConnectedDelegate:Add(CreateCPlusCallBack(self.OnOnceReconnected, self))
  else
    self._gameConnectIns.OnConnectedDelegate:Add(CreateCPlusCallBack(self.OnReconnected, self))
  end
  if self._bStartManualReconnect then
    return
  end
  if self:CheckReconnectTimeExceed() and Facade.GameFlowManager:CheckIsInFrontEnd() then
    Facade.ProtoManager:SetReconnectState(true)
    Facade.ProtoManager:SetQuickReconnectState(false)
    self:ManualReconnectWindow()
  else
    Facade.ProtoManager:SetReconnectState(true)
    Facade.ProtoManager:SetQuickReconnectState(true)
    self:StartReconnecting()
  end
end

-- Original source @ProtocolConnectionToolClass.lua, lines 251-270.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolConnectionToolClass][string:TryStartReconnectUseLastConnectedInfo]
ProtocolConnectionToolClass.TryStartReconnectUseLastConnectedInfo = function(self)
  log("TryStartReconnectUseLastConnectedInfo")
  if self._gameConnectIns then
    self._gameConnectIns.OnConnectedDelegate:Clear()
    self._gameConnectIns.OnConnectedDelegate:Add(CreateCPlusCallBack(self.OnReconnected, self))
  end
  Facade.ProtoManager:SetReconnectState(true)
  Facade.ProtoManager:SetQuickReconnectState(true)
  self._bOnLoadingRestartReconnect = true
  if self._gameConnectIns and self._gameConnectIns:GetIsDisconnected() then
    log("Already Disconnected, Connect Directly!")
    self:DoReconnectWithLastConnectedInfo()
  else
    self:TryDisConnectServer()
  end
end

-- Original source @ProtocolConnectionToolClass.lua, lines 272-277.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolConnectionToolClass][string:GetIsDisconnected]
ProtocolConnectionToolClass.GetIsDisconnected = function(self)
  if self._gameConnectIns then
    return self._gameConnectIns:GetIsDisconnected()
  end
  return self._gameConnectIns:GetIsDisconnected()
end

-- Original source @ProtocolConnectionToolClass.lua, lines 279-283.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolConnectionToolClass][string:ImplManualWindowCallStartReconnect]
ProtocolConnectionToolClass.ImplManualWindowCallStartReconnect = function(self)
  log("ProtocolConnectionToolClass:ImplManualWindowCallStartReconnect")
  self._bStartManualReconnect = false
  self:StartReconnecting()
end

-- Original source @ProtocolConnectionToolClass.lua, lines 285-296.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolConnectionToolClass][string:StartReconnecting]
ProtocolConnectionToolClass.StartReconnecting = function(self)
  if Facade.ProtoManager:GetEnableReconnect() then
    log("ProtocolConnectionToolClass:StartReconnecting")
    if self._bStartManualReconnect then
      self._bStartManualReconnect = false
    end
    LuaGlobalEvents.evtShowProtoWaitLoading:Invoke(true, true)
    Facade.ProtoManager.Events.evtOnStartReconnected:Invoke()
  else
    log("ProtocolConnectionToolClass:StartReconnecting Error, bEnableReconnect = false")
  end
end

-- Original source @ProtocolConnectionToolClass.lua, lines 298-318.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolConnectionToolClass][string:ManualReconnectWindow]
ProtocolConnectionToolClass.ManualReconnectWindow = function(self)
  if self._bStartManualReconnect or not Facade.GameFlowManager:CheckIsInFrontEnd() then
    return
  end
  self.reconnectTime = self.MAX_RECONNECT_TIME
  Facade.ProtoManager:StopHeartbeatTimer()
  if not Facade.GameFlowManager:CheckIsInFrontEnd() then
    return
  end
  LuaGlobalEvents.evtShowProtoWaitLoading:Invoke(false)
  LuaGlobalEvents.evtManagerShowConfirm:Invoke(NSLOCTEXT("GlobalText", "Lua_Proto_ConnectNotLink", "网络断开, 是否尝试再次连接"), SafeCallBack(self.ImplManualWindowCallStartReconnect, self, true), SafeCallBack(self.CancelReconnect, self, false), NSLOCTEXT("GlobalText", "Lua_Proto_BackToLogin", "返回登录"), NSLOCTEXT("GlobalText", "Lua_Proto_ConfirmReconnect", "确认重连"), nil, nil, true)
  self._bStartManualReconnect = true
end

-- Original source @ProtocolConnectionToolClass.lua, lines 320-325.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolConnectionToolClass][string:InvokeRelayConnected]
ProtocolConnectionToolClass.InvokeRelayConnected = function(self)
  log("ProtocolConnectionToolClass:InvokeRelayConnected")
  if self._gameConnectIns then
    self._gameConnectIns:SetRunningHeartbeat(true)
  end
end

-- Original source @ProtocolConnectionToolClass.lua, lines 328-344.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolConnectionToolClass][string:OnRelayConnected]
ProtocolConnectionToolClass.OnRelayConnected = function(self, connectResultInfo)
  if connectResultInfo.ErrorCode == EErrorCode.kSuccess then
    self:ResetReconnectTime()
    Facade.ProtoManager.Events.evtOnTmpRelayConnected:Invoke(connectResultInfo)
  else
    self:OnFailConnected(connectResultInfo)
    if connectResultInfo.ErrorCode == EErrorCode.kErrorAuthFailed then
      self:CancelReconnect()
    else
      logerror(string.format("重连失败 errCode%d", connectResultInfo.ErrorCode))
      self.reconnectTime = self.reconnectTime + 1
      Timer.DelayCall(self.RECONNECT_DELAY_TIME, self.TryStartReconnecting, self)
    end
  end
end

-- Original source @ProtocolConnectionToolClass.lua, lines 346-365.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolConnectionToolClass][string:OnReconnected]
ProtocolConnectionToolClass.OnReconnected = function(self, connectResultInfo)
  log("ProtocolConnectionToolClass:OnReconnected", connectResultInfo.ErrorCode)
  if connectResultInfo.ErrorCode == EErrorCode.kSuccess then
    self:ResetReconnectTime()
    Facade.ProtoManager.Events.evtOnTmpRelayConnected:Invoke(connectResultInfo)
  else
    self:OnFailConnected(connectResultInfo)
    if connectResultInfo.ErrorCode == EErrorCode.kErrorAuthFailed then
      self:CancelReconnect()
    elseif connectResultInfo.ErrorCode == nil then
      log("ProtocolConnectionToolClass:OnReconnected nil")
    else
      logerror(string.format("重连失败 errCode%d", connectResultInfo.ErrorCode))
      self.reconnectTime = self.reconnectTime + 1
      Timer.DelayCall(self.RECONNECT_DELAY_TIME, self.TryStartReconnecting, self)
    end
  end
end

-- Original source @ProtocolConnectionToolClass.lua, lines 367-385.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolConnectionToolClass][string:OnOnceReconnected]
ProtocolConnectionToolClass.OnOnceReconnected = function(self, connectResultInfo)
  log("ProtocolConnectionToolClass:OnOnceReconnected", connectResultInfo.ErrorCode)
  if connectResultInfo.ErrorCode == EErrorCode.kSuccess then
    self:ResetReconnectTime()
    Facade.ProtoManager.Events.evtOnTmpRelayConnected:Invoke(connectResultInfo)
  else
    self:OnFailConnected(connectResultInfo)
    if connectResultInfo.ErrorCode == EErrorCode.kErrorAuthFailed then
      self:CancelReconnect()
    elseif connectResultInfo.ErrorCode == nil then
      log("ProtocolConnectionToolClass:OnOnceReconnected nil")
    else
      logerror(string.format("重连失败 errCode%d", connectResultInfo.ErrorCode))
      self:ManualReconnectWindow()
    end
  end
end

-- Original source @ProtocolConnectionToolClass.lua, lines 388-423.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolConnectionToolClass][string:OnStateChanged]
ProtocolConnectionToolClass.OnStateChanged = function(self, connectResultInfo)
  logwarning(string.format("Online state changed. connect state:%d,connect errCode:%d", connectResultInfo.State, connectResultInfo.ErrorCode))
  if connectResultInfo.State == ConnectorState.kConnectorStateRunning then
    loginfo("无需处理.")
  elseif connectResultInfo.State == ConnectorState.kConnectorStateReconnecting then
    loginfo("尝试重连.")
  elseif connectResultInfo.State == ConnectorState.kConnectorStateReconnected then
    loginfo("重连成功.")
  elseif connectResultInfo.State == ConnectorState.kConnectorStateError then
    loginfo("连接异常")
    if self._gameConnectIns then
      self._gameConnectIns.OnConnectedDelegate:Clear()
      self._gameConnectIns.OnConnectedDelegate:Add(CreateCPlusCallBack(self.OnOnceReconnected, self))
    end
    if Facade.ProtoManager:GetEnableReconnect() then
      Facade.ProtoManager:SetReconnectState(true)
      Facade.ProtoManager:SetQuickReconnectState(true)
      Timer.DelayCall(self.RECONNECT_DELAY_TIME, self.StartReconnecting, self)
    end
    Facade.ProtoManager:SetEnableReconnect(true)
  elseif connectResultInfo.State == ConnectorState.kConnectorStateStayInQueue then
    local StayInQueueEstimateTime = connectResultInfo and connectResultInfo.WaitingEstimateTime or 0
    local StayInQueueLen = connectResultInfo and connectResultInfo.WaitingQueueLen or 0
    local StayInQueuePos = connectResultInfo and connectResultInfo.WaitingQueuePosition or 0
    loginfo(string.format("排队中:%d / %d, 预估时间%d秒", StayInQueuePos, StayInQueueLen, StayInQueueEstimateTime))
    Facade.ProtoManager.Events.evtOnConnectStayInQueue:Invoke(connectResultInfo)
  end
end

-- Original source @ProtocolConnectionToolClass.lua, lines 426-431.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolConnectionToolClass][string:_GetConnectInfo]
ProtocolConnectionToolClass.GetConnectInfo = function(self)
  if self._gameConnectIns then
    return self._gameConnectIns:GetConnectInfo()
  end
  return {IsConnected = false}
end

-- Original source @ProtocolConnectionToolClass.lua, lines 434-437.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolConnectionToolClass][string:CheckIsConnected]
ProtocolConnectionToolClass.CheckIsConnected = function(self)
  local connectInfo = self:_GetConnectInfo()
  return connectInfo.IsConnected or false
end

-- Original source @ProtocolConnectionToolClass.lua, lines 439-442.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolConnectionToolClass][string:OnLuaSubSystemNetworkFailure]
ProtocolConnectionToolClass.OnLuaSubSystemNetworkFailure = function(self, world, netDriver, failureType, errorString)
  log("ProtocolConnectionToolClass:OnLuaSubSystemNetworkFailure", world, netDriver, failureType, errorString)
  Facade.ProtoManager.Events.evtOnLuaNetworkFailure:Invoke(world, netDriver, failureType, errorString)
end

-- Original source @ProtocolConnectionToolClass.lua, lines 445-449.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolConnectionToolClass][string:SendBuffer]
ProtocolConnectionToolClass.SendBuffer = function(self, buffer)
  if self._gameConnectIns then
    return self._gameConnectIns:SendBuffer(buffer)
  end
end

-- Original source @ProtocolConnectionToolClass.lua, lines 452-456.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolConnectionToolClass][string:SendTable]
ProtocolConnectionToolClass.SendTable = function(self, header, body)
  if self._gameConnectIns then
    return self._gameConnectIns:SendTable(header, body)
  end
end

-- Original source @ProtocolConnectionToolClass.lua, lines 458-462.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolConnectionToolClass][string:SetWithRawProto]
ProtocolConnectionToolClass.SetWithRawProto = function(self, name)
  if self._gameConnectIns then
    self._gameConnectIns:SetWithRawProto(name)
  end
end

-- Original source @ProtocolConnectionToolClass.lua, lines 464-468.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolConnectionToolClass][string:InitHeartBeatThread]
ProtocolConnectionToolClass.InitHeartBeatThread = function(self)
  if self._gameConnectIns then
    self._gameConnectIns:InitHeartBeatThread()
  end
end

return ProtocolConnectionToolClass
