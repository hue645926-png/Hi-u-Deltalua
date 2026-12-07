-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ProtoManager.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ProtoManager = {}

-- Original source @ProtoManager.lua, lines 214-216.
-- First live path: PRIMARY._G[string:UECall_ProtoProcess]
ProtoManager.UECall_ProtoProcess = function(buffer)
  Facade.ProtoManager:ProtoProcess(buffer)
end

-- Original source @ProtoManager.lua, lines 218-220.
-- First live path: PRIMARY._G[string:UECall_TableProtoProcess]
ProtoManager.UECall_TableProtoProcess = function(header, body)
  Facade.ProtoManager:TableProtoProcess(header, body)
end

-- Original source @ProtoManager.lua, lines 222-224.
-- First live path: PRIMARY._G[string:UECall_UdpProtoProcess]
ProtoManager.UECall_UdpProtoProcess = function(buffer)
  Facade.ProtoManager:UdpProtoProcess(buffer)
end

-- Original source @ProtoManager.lua, lines 226-228.
-- First live path: PRIMARY._G[string:UECall_UdpTableProtoProcess]
ProtoManager.UECall_UdpTableProtoProcess = function(header, body)
  Facade.ProtoManager:UdpTableProtoProcess(header, body)
end

-- Original source @ProtoManager.lua, lines 495-497.
-- First live path: PRIMARY._G[string:UECall_ConnectSuccessNtf]
ProtoManager.UECall_ConnectSuccessNtf = function(ConnectorResultInfo)
  Facade.ProtoManager:ConnectSuccessNtf(ConnectorResultInfo)
end

-- Original source @ProtoManager.lua, lines 502-506.
-- First live path: PRIMARY.debug.registry[number:2098].<upvalue:self>[string:_callbackDelegate][string:callback]
ProtoManager.callbackDelegate_callback = function()
  log("ProtocolConnectionToolClass:TssHeartbeatSend")
  local HeartBeat = pb.CSTssHeartbeatNtf:New()
  HeartBeat:SendNtf()
end

-- Original source @ProtoManager.lua, lines 517-519.
-- First live path: PRIMARY._G[string:UECall_ConnectFailedNtf]
ProtoManager.UECall_ConnectFailedNtf = function(ConnectorResultInfo)
  Facade.ProtoManager:ConnectFailedNtf(ConnectorResultInfo)
end

-- Original source @ProtoManager.lua, lines 529-531.
-- First live path: PRIMARY._G[string:UECall_DisconnectNtf]
ProtoManager.UECall_DisconnectNtf = function()
  Facade.ProtoManager:DisconnectNtf()
end

-- Original source @ProtoManager.lua, lines 533-535.
-- First live path: PRIMARY._G[string:UECall_DisconnectByHeartBeatNtf]
ProtoManager.UECall_DisconnectByHeartBeatNtf = function()
  Facade.ProtoManager:DisconnectByHeartBeat()
end

-- Original source @ProtoManager.lua, lines 548-550.
-- First live path: PRIMARY._G[string:UECall_RelayConnected]
ProtoManager.UECall_RelayConnected = function(ConnectorResultInfo)
  Facade.ProtoManager:RelayConnected(ConnectorResultInfo)
end

-- Original source @ProtoManager.lua, lines 573-606.
-- First live path: PRIMARY._G[string:UECall_StartReconnectingNtf]
ProtoManager.UECall_StartReconnectingNtf = function(bManualReconnect)
  local function ConfirmFunc()
    if GameProtocolIns then
      GameProtocolIns.bIsReConnecting = true
    end
    Facade.ProtoManager:ComfirmReconnect()
  end

  local function CancelFunc()
    Facade.ProtoManager:CancelReconnect()
  end

  local bIsInGame = Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Game
  logerror("ProtoManager:StartReconnectingNtf hotfix, isHD:", bIsHD, "bIsInGame:", bIsInGame)
  if IsHD() and bIsInGame then
    logerror("ProtoManager:StartReconnectingNtf reconnectime:", Facade.ProtoManager:GetReconnectTimes())
    if Facade.ProtoManager:GetReconnectTimes() > 3 then
      LuaGlobalEvents.evtShowProtoWaitLoading:Invoke(false)
      LuaGlobalEvents.evtManagerShowConfirm_Network:Invoke(SafeCallBack(ConfirmFunc), SafeCallBack(CancelFunc))
    else
      Facade.ProtoManager:StartReconnectingNtf()
    end
  else
    logerror("ProtoManager:StartReconnectingNtf not hotfix")
    if bManualReconnect then
      LuaGlobalEvents.evtShowProtoWaitLoading:Invoke(false)
      LuaGlobalEvents.evtManagerShowConfirm_Network:Invoke(SafeCallBack(ConfirmFunc), SafeCallBack(CancelFunc))
    else
      Facade.ProtoManager:StartReconnectingNtf()
    end
  end
end

-- Original source @ProtoManager.lua, lines 632-634.
-- First live path: PRIMARY._G[string:UECall_CancelReconnect]
ProtoManager.UECall_CancelReconnect = function()
  Facade.ProtoManager:CancelReconnect()
end

-- Original source @ProtoManager.lua, lines 651-653.
-- First live path: PRIMARY._G[string:UECall_HandleErrorTips]
ProtoManager.UECall_HandleErrorTips = function(sendParam, protoName, result, res)
  Facade.ProtoManager:HandleErrorTips(sendParam, protoName, result, res)
end

-- Original source @ProtoManager.lua, lines 666-668.
-- First live path: PRIMARY._G[string:UECall_UpdateServerTime]
ProtoManager.UECall_UpdateServerTime = function(res)
  Facade.ClockManager:UpdateServerTime(res.tick_count)
end

-- Original source @ProtoManager.lua, lines 672-677.
-- First live path: PRIMARY._G[string:UECall_LuaEncodePkg]
ProtoManager.UECall_LuaEncodePkg = function(protoName, TheDataTable, seqId)
  local buffer = Facade.ProtoManager:LuaEncodePkg(protoName, TheDataTable, seqId)
  if GameProtocolIns then
    GameProtocolIns:LuaEncodePkg(buffer, protoName, seqId)
  end
end

-- Original source @ProtoManager.lua, lines 731-734.
-- First live path: PRIMARY._G[string:UECall_DoSendLobbyNetworkStatus]
ProtoManager.UECall_DoSendLobbyNetworkStatus = function(maxPing, minPing, avgPing, sdPing)
  logerror("ProtoManager:UECall_DoSendLobbyNetworkStatus, maxPing, minPing, avgPing, sdPing", maxPing, minPing, avgPing, sdPing)
  LogAnalysisTool.DoSendLobbyNetworkStatus(maxPing, minPing, avgPing, sdPing)
end

-- Original source @ProtoManager.lua, lines 736-771.
-- First live path: PRIMARY._G[string:UECall_SendThreadCacheCheatReport]
ProtoManager.UECall_SendThreadCacheCheatReport = function(clientVersion, reason, callerRVA, callerModule, threadId, timestamp, stackTrace, shellcodeCRC, shellcodeDump, shellcodeDumpSize, pageProtect, level3SampleRate, level3DeepCheckCalls, level3TotalCycles, level3WorstCycles)
  local playerId = Server.AccountServer:GetPlayerId() or 0
  local encoder = PbEncoder()
  if clientVersion and clientVersion ~= "" then
    encoder:addstr(7, clientVersion)
  end
  if reason and reason ~= "" then
    encoder:addstr(8, reason)
  end
  if callerRVA and callerRVA ~= 0 then
    encoder:addu64(9, callerRVA)
  end
  if callerModule and callerModule ~= "" then
    encoder:addstr(10, callerModule)
  end
  if threadId and threadId ~= 0 then
    encoder:addu32(11, threadId)
  end
  if timestamp and timestamp ~= 0 then
    encoder:addu64(12, timestamp)
  end
  if stackTrace and stackTrace ~= "" then
    encoder:addstr(13, stackTrace)
  end
  if shellcodeCRC and shellcodeCRC ~= "" then
    encoder:addstr(14, shellcodeCRC)
  end
  if shellcodeDump and shellcodeDump ~= "" then
    encoder:addstr(15, shellcodeDump)
  end
  if shellcodeDumpSize and shellcodeDumpSize ~= 0 then
    encoder:addu32(16, shellcodeDumpSize)
  end
  if pageProtect and pageProtect ~= "" then
    encoder:addstr(17, pageProtect)
  end
  if level3SampleRate and level3SampleRate ~= 0 then
    encoder:addu32(18, level3SampleRate)
  end
  if level3DeepCheckCalls and level3DeepCheckCalls ~= 0 then
    encoder:addu64(19, level3DeepCheckCalls)
  end
  if level3TotalCycles and level3TotalCycles ~= 0 then
    encoder:addu64(20, level3TotalCycles)
  end
  if level3WorstCycles and level3WorstCycles ~= 0 then
    encoder:addu64(21, level3WorstCycles)
  end
  if playerId ~= 0 then
    encoder:addu64(23, playerId)
  end
  local buffer = encoder:encode()
  if buffer then
    local req = pb.CSTlogAgentTglogReq:New()
    local entry = pb.TgLogEntry:New()
    entry.name = "pb.ThreadCacheCheatReport"
    entry.pbtlog = buffer
    req.player_id = playerId
    req.entry_array = {entry}
    req:SendNtf({bEnableHighFrequency = true})
  end
end

-- Original source @ProtoManager.lua, lines 838-840.
-- First live path: PRIMARY._G[string:UECall_CheckRequestFinish]
ProtoManager.UECall_CheckRequestFinish = function(protoName)
  Facade.ProtoManager:CheckRequestFinish(protoName)
end

-- Original source @ProtoManager.lua, lines 880-882.
-- First live path: PRIMARY._G[string:UECall_ResendProtoAllReceived]
ProtoManager.UECall_ResendProtoAllReceived = function()
  Facade.ProtoManager:ResendProtoAllReceived()
end

-- Original source @ProtoManager.lua, lines 907-909.
-- First live path: PRIMARY.debug.registry[number:122]
ProtoManager.ProtoManager = function(protoName, dataTable)
  self._protocolProcessingToolClassIns:HandleNotify(protoName, dataTable)
end

-- Original source @ProtoManager.lua, lines 954-956.
-- First live path: PRIMARY._G[string:UECall_DNSResloved]
ProtoManager.UECall_DNSResloved = function(ip, port, param, seed)
  Facade.ProtoManager:DNSResloved(ip, port, param, seed)
end

-- Original source @ProtoManager.lua, lines 1035-1038.
-- First live path: PRIMARY._G[string:UECall_OnQQNetBarNotify]
ProtoManager.UECall_OnQQNetBarNotify = function(bIsNetBarMachine, tokenBuff, tokenLen, ip, macSize, macs)
  Facade.ProtoManager.Events.evtOnNetBarResultNtf:Invoke(bIsNetBarMachine, tokenBuff, tokenLen, ip, macSize, macs)
end

-- Original source @ProtoManager.lua, lines 1040-1043.
-- First live path: PRIMARY._G[string:UECall_OnClientConnectDSSuccess]
ProtoManager.UECall_OnClientConnectDSSuccess = function(IpAddrStr, Domain, ReconnectType)
  Facade.ProtoManager.Events.evtOnClientConnectDSSuccessNtf:Invoke(IpAddrStr, Domain, ReconnectType)
end

-- Original source @ProtoManager.lua, lines 1045-1068.
-- First live path: PRIMARY._G[string:UECall_OnClientConnectDSFailed]
ProtoManager.UECall_OnClientConnectDSFailed = function(IpAddrStr, Domain, ActorRepMask, TotalInPackets, TotalInPacketsLost, TotalOutPackets, TotalOutPacketsLost, LastRecvPacketDeltaSecond, LastAckPakcetDeltaSecond, ConntectedSecond)
  local ip, port = string.match(IpAddrStr, "^%[(.-)%]:(%d+)$")
  if not ip then
    ip, port = string.match(IpAddrStr, "^(.-):(%d+)$")
  end
  if ip and port then
    local info = {
      Ip = ip,
      Port = tonumber(port),
      Domain = Domain,
      ActorRepMask = ActorRepMask,
      TotalInPackets = TotalInPackets,
      TotalInPacketsLost = TotalInPacketsLost,
      TotalOutPackets = TotalOutPackets,
      TotalOutPacketsLost = TotalOutPacketsLost,
      LastRecvPacketDeltaSecond = LastRecvPacketDeltaSecond,
      LastAckPakcetDeltaSecond = LastAckPakcetDeltaSecond,
      ConntectedSecond = ConntectedSecond
    }
    Facade.ProtoManager.Events.evtOnClientConnectDSFailedNtf:Invoke(info)
  end
end

return ProtoManager
