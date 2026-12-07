-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @BHDGameController.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BHDGameController = {}

-- Original source @BHDGameController.lua, lines 24-56.
-- First live path: PRIMARY._G[string:BHDGameController][string:Ctor]
BHDGameController.BHDGameController_Ctor = function(self)
  self.lastConnectBHDState = EDFConnectBHDState.None
  self.connectBHDState = EDFConnectBHDState.None
  self.bConnectBHD = false
  self.bPreloadBHD = false
  self.bSingleProcBHD = false
  self.cachePlayerName = ""
  self.caller2Handles = setmetatable({}, weakmeta_key)
  self.anonymousHandleMap = setmetatable({}, weakmeta_key)
  self.jsonType2Event = {}
  local bhdHelperCppIns = UDFBHDHelper.GetInstance(GetGameInstance())
  self._jsonHandler = bhdHelperCppIns.DFReceiveBHDJsonDelegate:Add(self._OnRecvBHDJsonMessage, self)
  self._createHandler = bhdHelperCppIns.ProcCreatedDelegate:Add(self._OnCreateBHDProc, self)
  self._lostHandler = bhdHelperCppIns.ProcLostDelegate:Add(self._OnLostBHDProc, self)
  self._clientHandler = bhdHelperCppIns.OnClientConnectedDelegate:Add(self._OnClientConnectStateChanged, self)
  self._connectBHDHandler = bhdHelperCppIns.DFConnectBHDExistDelegate:Add(self._OnConnectBHDExistDelegate, self)
  logwarning("[ BHDGameController 状态机 ] Ctor bhdHelperCppIns", bhdHelperCppIns)
  self._waitSplashTimer = nil
  self._aliveCheckTimer = nil
  self.lastDFKillBHDReason = EDFKillBHDReason.BHDSelfState
  self._networkCheckTimer = nil
  self:StartNetworkCheckTimer()
end

-- Original source @BHDGameController.lua, lines 58-66.
-- First live path: PRIMARY._G[string:BHDGameController][string:InitAliveCheckTimer]
BHDGameController.BHDGameController_InitAliveCheckTimer = function(self)
  if self._aliveCheckTimer then
    Timer.CancelDelay(self._aliveCheckTimer)
    self._aliveCheckTimer = nil
  end
  if self:GetDFExhibition() then
    self._aliveCheckTimer = Timer.DelayCall(180, self._OnCheckBHDAlive, self)
  end
end

-- Original source @BHDGameController.lua, lines 68-74.
-- First live path: PRIMARY._G[string:BHDGameController][string:_OnCheckBHDAlive]
BHDGameController.BHDGameController_OnCheckBHDAlive = function(self)
  if self:GetDFExhibition() then
    logwarning("[ BHDGameController 状态机  - BHD断线重连] bConnectBHD == true 但是长达三分钟未收到BHD心跳，强杀BHD进程")
    self:KillUE5(EDFKillBHDReason.BHDSelfState)
  end
end

-- Original source @BHDGameController.lua, lines 76-119.
-- First live path: PRIMARY._G[string:BHDGameController][string:Reset]
BHDGameController.BHDGameController_Reset = function(self)
  if self._waitSplashTimer then
    Timer.CancelDelay(self._waitSplashTimer)
    self._waitSplashTimer = nil
  end
  if self._aliveCheckTimer then
    Timer.CancelDelay(self._aliveCheckTimer)
    self._aliveCheckTimer = nil
  end
  self.lastConnectBHDState = EDFConnectBHDState.None
  self.connectBHDState = EDFConnectBHDState.None
  self.bConnectBHD = false
  self.bPreloadBHD = false
  self.bSingleProcBHD = false
  local bhdHelperCppIns = UDFBHDHelper.GetInstance(GetGameInstance())
  if bhdHelperCppIns then
    if self._jsonHandler and isvalid(bhdHelperCppIns.DFReceiveBHDJsonDelegate) then
      bhdHelperCppIns.DFReceiveBHDJsonDelegate:Remove(self._jsonHandler)
      self._jsonHandler = nil
    end
    if self._createHandler and isvalid(bhdHelperCppIns.ProcCreatedDelegate) then
      bhdHelperCppIns.ProcCreatedDelegate:Remove(self._createHandler)
      self._createHandler = nil
    end
    if self._lostHandler and isvalid(bhdHelperCppIns.ProcLostDelegate) then
      bhdHelperCppIns.ProcLostDelegate:Remove(self._lostHandler)
      self._lostHandler = nil
    end
    if self._clientHandler and isvalid(bhdHelperCppIns.OnClientConnectedDelegate) then
      bhdHelperCppIns.OnClientConnectedDelegate:Remove(self._clientHandler)
      self._clientHandler = nil
    end
    if self._connectBHDHandler and isvalid(bhdHelperCppIns.DFConnectBHDExistDelegate) then
      bhdHelperCppIns.DFConnectBHDExistDelegate:Remove(self._connectBHDHandler)
      self._connectBHDHandler = nil
    end
  end
  self:ClearJsonProto()
  self:HeartBeatEnd()
  self:StopNetworkCheckTimer()
end

-- Original source @BHDGameController.lua, lines 121-138.
-- First live path: PRIMARY._G[string:BHDGameController][string:ClearJsonProto]
BHDGameController.BHDGameController_ClearJsonProto = function(self)
  loginfo("[ BHDGameController 状态机 ]ClearJsonProto")
  for caller, handleList in pairs(self.caller2Handles) do
    self:RemoveAllJsonProtoListenerByCaller(caller)
  end
  for jsonTypeName, handleMap in pairs(self.anonymousHandleMap) do
    for fCallback, handle in pairs(handleMap) do
      self:RemoveJsonProtoListener(jsonTypeName, fCallback, nil)
    end
  end
  self.caller2Handles = setmetatable({}, weakmeta_key)
  self.anonymousHandleMap = setmetatable({}, weakmeta_key)
  logframe("统一清理jsonType evt")
  for k, v in pairs(self.jsonType2Event) do
    v:Release()
  end
end

-- Original source @BHDGameController.lua, lines 140-145.
-- First live path: PRIMARY._G[string:BHDGameController][string:Destroy]
BHDGameController.BHDGameController_Destroy = function(self)
  loginfo("[ BHDGameController 状态机 ]Destroy")
  self:Reset()
  self:StopNetworkCheckTimer()
end

-- Original source @BHDGameController.lua, lines 147-154.
-- First live path: PRIMARY._G[string:__DebugOnly_ConnectBHDStateName]
BHDGameController.DebugOnly_ConnectBHDStateName = function(eConnectBHDState)
  for k, v in pairs(EDFConnectBHDState) do
    if v == eConnectBHDState then
      return k
    end
  end
  return tostring(eConnectBHDState)
end

-- Original source @BHDGameController.lua, lines 157-181.
-- First live path: PRIMARY._G[string:BHDGameController][string:SetConnectBHDState]
BHDGameController.BHDGameController_SetConnectBHDState = function(self, nextState, ...)
  logwarning("[ BHDGameController 状态机 ] SetConnectBHDState nextState", __DebugOnly_ConnectBHDStateName(nextState))
  self.lastConnectBHDState = self.connectBHDState
  self.connectBHDState = nextState
  local bConnectBHD = true
  if nextState == EDFConnectBHDState.None or nextState == EDFConnectBHDState.WaitBHDStart or nextState == EDFConnectBHDState.BHDProcLost or nextState == EDFConnectBHDState.BHDProcCreateFailed or nextState == EDFConnectBHDState.BHDKillProc then
    bConnectBHD = false
  end
  if nextState == EDFConnectBHDState.BHDProcCreateFailed or nextState == EDFConnectBHDState.BHDProcLost or nextState == EDFConnectBHDState.BHDKillProc then
    if nextState == EDFConnectBHDState.BHDKillProc then
      self:_InternalKillUE5(...)
    else
      self:HeartBeatEnd()
    end
  end
  self:DoSetDFExhibitionChange(bConnectBHD)
  LuaGlobalEvents.evtDFConnectBHDStageChanged:Invoke(nextState, ...)
end

-- Original source @BHDGameController.lua, lines 183-202.
-- First live path: PRIMARY._G[string:BHDGameController][string:DoSetDFExhibitionChange]
BHDGameController.BHDGameController_DoSetDFExhibitionChange = function(self, bConnectBHD)
  if self.bConnectBHD ~= bConnectBHD then
    if self._waitSplashTimer then
      Timer.CancelDelay(self._waitSplashTimer)
      self._waitSplashTimer = nil
    end
    logwarning("[ BHDGameController 状态机 ] DoSetDFExhibitionChange bConnectBHD", bConnectBHD)
    self.bConnectBHD = bConnectBHD
    local bhdHelperCppIns = UDFBHDHelper.GetInstance(GetGameInstance())
    bhdHelperCppIns:SetDFExhibitionChange(bConnectBHD)
    if not bConnectBHD and self._aliveCheckTimer then
      Timer.CancelDelay(self._aliveCheckTimer)
      self._aliveCheckTimer = nil
    end
    LuaGlobalEvents.evtDFIsConnectBHDChanged:Invoke(bConnectBHD)
  end
end

-- Original source @BHDGameController.lua, lines 204-206.
-- First live path: PRIMARY._G[string:BHDGameController][string:GetDFExhibition]
BHDGameController.BHDGameController_GetDFExhibition = function(self)
  return self.bConnectBHD
end

-- Original source @BHDGameController.lua, lines 209-219.
-- First live path: PRIMARY._G[string:BHDGameController][string:HeartBeatStart]
BHDGameController.BHDGameController_HeartBeatStart = function(self)
  if self.heartDFToBHDTimer then
    self.heartDFToBHDTimer:Release()
    self.heartDFToBHDTimer = nil
  end
  self.heartDFToBHDTimer = Timer:NewIns(10, 0)
  self.heartDFToBHDTimer:AddListener(self.HeartBeating, self)
  self.heartDFToBHDTimer:Start()
  loginfo("[ BHDGameController 状态机 HeartBeat ] HeartStart", self.heartAliveTime)
  LuaGlobalEvents.evtDFHeartBeatStateChanged:Invoke(true)
end

-- Original source @BHDGameController.lua, lines 221-235.
-- First live path: PRIMARY._G[string:BHDGameController][string:HeartBeating]
BHDGameController.BHDGameController_HeartBeating = function(self)
  self.heartAliveTime = os.time()
  local playerUid = setdefault(Server.AccountServer:GetPlayerIdStr(), "")
  local heartSendToBHDMessage = {Type = "DF_ALIVE", PlayerUid = playerUid}
  if VersionUtil.IsShipping() then
    loginfo("[ BHDGameController 状态机 HeartBeat ] HeartBeating heartSendToBHDMessage=", "DF_ALIVE", playerUid)
  end
  self:SendJsonToClient(heartSendToBHDMessage)
end

-- Original source @BHDGameController.lua, lines 237-245.
-- First live path: PRIMARY._G[string:BHDGameController][string:HeartBeatEnd]
BHDGameController.BHDGameController_HeartBeatEnd = function(self)
  if self.heartDFToBHDTimer then
    self.heartDFToBHDTimer:Release()
    self.heartDFToBHDTimer = nil
  end
  self.heartAliveTime = 0
  loginfo("[ BHDGameController 状态机 HeartBeat] HeartBeatEnd")
  LuaGlobalEvents.evtDFHeartBeatStateChanged:Invoke(false)
end

-- Original source @BHDGameController.lua, lines 247-254.
-- First live path: PRIMARY._G[string:BHDGameController][string:GetIsPreloadBHD]
BHDGameController.BHDGameController_GetIsPreloadBHD = function(self)
  if self.bPreloadBHD then
    loginfo("[ BHDGameController 状态机 ]GetIsPreloadBHD 开启预拉起流程")
  else
    loginfo("[ BHDGameController 状态机 ]GetIsPreloadBHD 关闭预拉起流程")
  end
  return self.bPreloadBHD
end

-- Original source @BHDGameController.lua, lines 256-258.
-- First live path: PRIMARY._G[string:BHDGameController][string:SetIsPreloadBHD]
BHDGameController.BHDGameController_SetIsPreloadBHD = function(self, bPreloadBHD)
  self.bPreloadBHD = bPreloadBHD
end

-- Original source @BHDGameController.lua, lines 262-283.
-- First live path: PRIMARY._G[string:BHDGameController][string:LaunchUE5].<upvalue:_MakeExePath>
BHDGameController.BHDGameController_LaunchUE5 = function(root)
  local rootLen = string.len(root)
  if 0 < rootLen then
    local lastChar = string.sub(root, rootLen, rootLen)
    if lastChar ~= "/" and lastChar ~= "\\" then
      root = root .. "/"
    end
  end
  local binPath = root .. UDFBHDHelper.GetBHDBinRelativePath()
  local exePath = binPath .. UDFBHDHelper.FindGameExeUnderDir(binPath, BHDExeRegexPattern)
  if IsXboxSeries() then
    exePath = UDFBHDHelper.GetDlcBinaryPath()
  end
  return exePath
end

-- Original source @BHDGameController.lua, lines 285-306.
-- First live path: PRIMARY._G[string:IsPortInUseCommand]
BHDGameController.IsPortInUseCommand = function(port)
  local command = "powershell -Command \"Get-NetTCPConnection -LocalPort " .. port .. " | Select-Object -Property LocalPort\""
  local handle = io.popen(command)
  if handle then
    local result = handle:read("*a")
    handle:close()
    if result:find(port) then
      logerror("[ BHDGameController GetFreePort function Invalid ] IsPortInUse, Port " .. port .. " is available.")
      return true
    else
      logerror("[ BHDGameController GetFreePort function Invalid ] IsPortInUse, Port " .. port .. " is in use.")
      return false
    end
  else
    logerror("[ BHDGameController GetFreePort function Invalid ] IsPortInUse handle is nil")
    return true
  end
end

-- Original source @BHDGameController.lua, lines 308-335.
-- First live path: PRIMARY._G[string:IsPortInUseLuaSocket]
BHDGameController.IsPortInUseLuaSocket = function(port)
  local socket = require("socket.core")
  if socket then
    logerror("[ BHDGameController GetFreePort function Invalid ] IsPortInUse dump socket", socket)
    if socket.tcp and socket.settimeout then
      local server = socket.tcp()
      server:settimeout(0)
      local result, err = server:bind("*", port)
      if result then
        server:close()
        logerror("[ BHDGameController GetFreePort function Invalid ] IsPortInUse, Port " .. port .. " is available.")
        return false
      else
        logerror("[ BHDGameController GetFreePort function Invalid ] IsPortInUse, Port " .. port .. " is in use.")
        return true
      end
    else
      logerror("[ BHDGameController GetFreePort function Invalid ] IsPortInUse, socket.tcp is nil")
      return true
    end
  else
    logerror("[ BHDGameController GetFreePort function Invalid ] IsPortInUse, socket is nil")
    return true
  end
end

-- Original source @BHDGameController.lua, lines 337-348.
-- First live path: PRIMARY._G[string:TryGetPort]
BHDGameController.TryGetPort = function()
  local Port = 8033
  while IsPortInUseCommand(Port) do
    logerror("[ BHDGameController GetFreePort function Invalid ] LaunchUE5 Port is in use, try to get another port.")
    Port = Port + 1
    if 9000 < Port then
      logerror("GetFreePort function Invalid ] LaunchUE5 Port is in use, Failed Found.")
      break
    end
  end
  logerror("[ BHDGameController GetFreePort function Invalid ]GetFreePort function Invalid ] Final." .. Port)
end

-- Original source @BHDGameController.lua, lines 354-452.
-- First live path: PRIMARY._G[string:BHDGameController][string:LaunchUE5]
BHDGameController.BHDGameController_LaunchUE5__L354_452 = function(self, args, bhhdPath)
  args = setdefault(args, {})
  local bhdHelperCppIns = UDFBHDHelper.GetInstance(GetGameInstance())
  local launchPath = _MakeExePath(bhhdPath)
  self.cachePlayerName = args.PlayerName
  local PlayerUID = args.PlayerUID or ""
  local CampaignId
  if args.CampaignId and tonumber(args.CampaignId) then
    local campaignIdNum = tonumber(args.CampaignId) or 10001
    campaignIdNum = math.clamp(campaignIdNum, 10001, 10007)
    CampaignId = tostring(campaignIdNum)
  end
  local Port = bhdHelperCppIns:GetFreePort()
  local bFreePortPrint = true
  while IsPortInUseLuaSocket(Port) do
    if bFreePortPrint then
      logerror("[ BHDGameController 状态机 - GetFreePort function Invalid ] LaunchUE5 IsPortInUseLuaSocket Port is in use, try to get another port")
      bFreePortPrint = false
    end
    Port = Port + 1
    if 9000 <= Port then
      logerror("[ BHDGameController 状态机 - GetFreePort function Invalid ] LaunchUE5 IsPortInUseLuaSocket Port is in use, but no available port found")
      break
    end
  end
  logerror("[ BHDGameController 状态机 - GetFreePort function Invalid ] LaunchUE5 IsPortInUseLuaSocket Final Port = ", Port)
  local extraParams = args.ExtraParams or ""
  local setUpParams = " -WithDF " .. extraParams
  setUpParams = setUpParams .. " -DFListenPort=" .. Port
  setUpParams = setUpParams .. " -DFPlayerUid=" .. PlayerUID
  if CampaignId ~= nil then
    setUpParams = setUpParams .. " -CampaignId=" .. CampaignId
  end
  if IsPS5Family() and ConsoleDlc then
    setUpParams = setUpParams .. " -dlcid=" .. ConsoleDlc:GetDLCContentId(ConsoleDlc.BHDDlcName)
  end
  local Region = "CN"
  if IsBuildRegionCN() then
    Region = "CN"
  elseif IsBuildRegionGlobal() then
    Region = "GLOBAL"
  elseif IsBuildRegionGA() then
    Region = "GA"
  end
  setUpParams = setUpParams .. " -Region=" .. Region
  local bIsRegionVietnam = args.bIsRegionVietnam or false
  if bIsRegionVietnam then
    setUpParams = setUpParams .. " -bIsRegionVietnam"
  end
  local bIsOpenVNWarning = args.bIsOpenVNWarning or false
  if bIsRegionVietnam and bIsOpenVNWarning then
    setUpParams = setUpParams .. " -bIsOpenVNWarning"
  end
  local psoCommand = string.lower(UKismetSystemLibrary.GetCommandLine())
  if string.find(psoCommand, "-logpso") ~= nil or string.find(psoCommand, "-psocache") ~= nil then
    setUpParams = setUpParams .. " -logpso -psocache"
  end
  if not Module.LobbyBHD:IsPSODone() then
    setUpParams = setUpParams .. " -PSOPrecompileAll"
  end
  setUpParams = setUpParams .. " -fullcrashdump"
  self.bSingleProcBHD = args.bIsSingleProcType
  if args.bIsSingleProcType then
    setUpParams = setUpParams .. " -LaunchProcType=2"
    local LobbyBHDLogic = require("DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDLogic")
    LobbyBHDLogic.SendPostInitData()
    Module.SystemSetting:SendBHDSettingData()
    self:ProcessProcWaitingDS(true)
  end
  logwarning("BHDGameController:LaunchUE5(args) launchPath, setUpParams, Port, Region", launchPath, setUpParams, Port, Region)
  bhdHelperCppIns:CreateBHD(launchPath, setUpParams, Port)
end

-- Original source @BHDGameController.lua, lines 457-487.
-- First live path: PRIMARY._G[string:BHDGameController][string:LaunchUE5SP]
BHDGameController.BHDGameController_LaunchUE5SP = function(self, args, bhhdPath)
  args = setdefault(args, {})
  local bhdHelperCppIns = UDFBHDHelper.GetInstance(GetGameInstance())
  local launchPath = _MakeExePath(bhhdPath)
  local Port = 8033
  local extraParams = args.ExtraParams or ""
  local setUpParams = " -WithDF " .. extraParams
  setUpParams = setUpParams .. " -DFListenPort=" .. Port
  local Region = "CN"
  if IsBuildRegionCN() then
    Region = "CN"
  elseif IsBuildRegionGlobal() then
    Region = "GLOBAL"
  elseif IsBuildRegionGA() then
    Region = "GA"
  end
  setUpParams = setUpParams .. " -Region=" .. Region
  setUpParams = setUpParams .. " -fullcrashdump"
  logwarning("BHDGameController:LaunchUE5(args) launchPath, setUpParams, Port, Region", launchPath, setUpParams, Port, Region)
  bhdHelperCppIns:CreateBHD(launchPath, setUpParams, Port)
end

-- Original source @BHDGameController.lua, lines 491-500.
-- First live path: PRIMARY._G[string:BHDGameController][string:SendJsonToClient]
BHDGameController.BHDGameController_SendJsonToClient = function(self, jsonTable)
  local JsonFactory = require("DFM.YxFramework.Plugin.Json.Json")
  local Json = JsonFactory.createJson()
  local bhdHelperCppIns = UDFBHDHelper.GetInstance(GetGameInstance())
  if self.bSingleProcBHD then
    bhdHelperCppIns:StoreJsonString(jsonTable.Type, Json.encode(jsonTable, {numberAsKey = true}))
  else
    bhdHelperCppIns:SendJsonString(Json.encode(jsonTable, {numberAsKey = true}))
  end
end

-- Original source @BHDGameController.lua, lines 503-510.
-- First live path: PRIMARY._G[string:__DebugOnly_DFKillBHDReasonName]
BHDGameController.DebugOnly_DFKillBHDReasonName = function(eDFKillBHDReason)
  for k, v in pairs(EDFKillBHDReason) do
    if v == eDFKillBHDReason then
      return k
    end
  end
  return tostring(eDFKillBHDReason)
end

-- Original source @BHDGameController.lua, lines 512-516.
-- First live path: PRIMARY._G[string:BHDGameController][string:KillUE5]
BHDGameController.BHDGameController_KillUE5 = function(self, eDFKillBHDReason)
  if self.connectBHDState ~= EDFConnectBHDState.BHDKillProc then
    self:SetConnectBHDState(EDFConnectBHDState.BHDKillProc, eDFKillBHDReason)
  end
end

-- Original source @BHDGameController.lua, lines 518-527.
-- First live path: PRIMARY._G[string:BHDGameController][string:_InternalKillUE5]
BHDGameController.BHDGameController_InternalKillUE5 = function(self, eDFKillBHDReason)
  eDFKillBHDReason = setdefault(eDFKillBHDReason, EDFKillBHDReason.BHDSelfState)
  local bhdHelperCppIns = UDFBHDHelper.GetInstance(GetGameInstance())
  self:DoSetDFExhibitionChange(false)
  self:HeartBeatEnd()
  self.lastDFKillBHDReason = eDFKillBHDReason
  logwarning("[ BHDGameController 状态机 DS核心流程 ] Start KillUE5(eDFKillBHDReason)", __DebugOnly_DFKillBHDReasonName(eDFKillBHDReason))
  bhdHelperCppIns:KillBHD()
end

-- Original source @BHDGameController.lua, lines 531-547.
-- First live path: PRIMARY._G[string:BHDGameController][string:CacheDSMessage]
BHDGameController.BHDGameController_CacheDSMessage = function(self, bhdArgs)
  local dsIp = setdefault(bhdArgs.DSIp, "")
  local dsPort = setdefault(bhdArgs.DSPort, "")
  local tokenId = setdefault(bhdArgs.TokenId, "")
  self.needSendDSMessage = {
    Type = "DF_CONNECT_DS",
    DsIp = dsIp,
    DsPort = dsPort,
    TokenId = tokenId,
    PlayerName = self.cachePlayerName
  }
  logwarning("[ BHDGameController 状态机 DS核心流程 ]CacheDSMessage cache needSendDSMessage=", "DF_CONNECT_DS", dsIp, dsPort, tokenId)
  self:TrySendConnectDSMessage()
end

-- Original source @BHDGameController.lua, lines 549-555.
-- First live path: PRIMARY._G[string:BHDGameController][string:ProcessProcWaitingDS]
BHDGameController.BHDGameController_ProcessProcWaitingDS = function(self, bProcWaitingDs)
  self.bProcWaitingDs = bProcWaitingDs
  logwarning("[ BHDGameController 状态机 DS核心流程 ]ProcessProcWaitingDS BHD进程准备好了, self.bProcWaitingDs = ", bProcWaitingDs)
  if bProcWaitingDs then
    self:TrySendConnectDSMessage()
  end
end

-- Original source @BHDGameController.lua, lines 557-571.
-- First live path: PRIMARY._G[string:BHDGameController][string:TrySendConnectDSMessage]
BHDGameController.BHDGameController_TrySendConnectDSMessage = function(self)
  if self.bProcWaitingDs and self.needSendDSMessage then
    editordump(self.needSendDSMessage)
    self:SendJsonToClient(self.needSendDSMessage)
    self.needSendDSMessage = nil
    logwarning("[ DS核心流程 ] BHDGameController:SendDSMessage() send needSendDSMessage, 真正发送并置空", "DF_CONNECT_DS")
  else
    if self.bProcWaitingDs == false then
      logwarning("[ DS核心流程 ] BHDGameController:SendDSMessage() 未能开始发送，BHD进程状态未准备 self.bProcWaitingDs", self.bProcWaitingDs)
    end
    if self.needSendDSMessage == nil then
      logwarning("[ DS核心流程 ] BHDGameController:SendDSMessage() 未能开始发送，DS信息还未收到 self.bProcWaitingDs", self.bProcWaitingDs)
    end
  end
end

-- Original source @BHDGameController.lua, lines 573-577.
-- First live path: PRIMARY._G[string:BHDGameController][string:ClearCacheDSMessage]
BHDGameController.BHDGameController_ClearCacheDSMessage = function(self)
  loginfo("[ BHDGameController 状态机 DS核心流程 ] 清空DS信息 ClearCacheDSMessage clear needSendDSMessage self.bProcWaitingDs = false")
  self.bProcWaitingDs = false
  self.needSendDSMessage = nil
end

-- Original source @BHDGameController.lua, lines 580-605.
-- First live path: PRIMARY.debug.registry[number:56]
BHDGameController.BHDGameController = function(self, jsonStringMessage)
  local JsonFactory = require("DFM.YxFramework.Plugin.Json.Json")
  local Json = JsonFactory.createJson()
  local jsonTable = Json.decode(jsonStringMessage, 1, {numberAsKey = true})
  if jsonTable == nil then
    logerror("[BHDGameController] Unable to decode json string ", jsonStringMessage)
    return
  end
  local messageType = jsonTable.Type
  if messageType == nil then
    logerror("[BHDGameController] Key \"Type\" not found in json string ", jsonStringMessage)
    return
  end
  logwarning("[BHDGameController] Start Handle BHD Json Message ", messageType)
  local fMessageHandler = BHDGameController._InternalBHDJsonMessageHandlers[messageType]
  if fMessageHandler == nil then
    self:HandleJsonProto(messageType, jsonTable)
    logwarning("[BHDGameController] Proto BHD Json Message Handler for Message ", messageType)
    return
  end
  fMessageHandler(self, jsonTable)
  self:HandleJsonProto(messageType, jsonTable)
end

-- Original source @BHDGameController.lua, lines 610-618.
-- First live path: PRIMARY._G[string:BHDGameController][string:_InternalBHDJsonMessageHandlers][string:BHD_START]
BHDGameController.BHDGameController_InternalBHDJsonMessageHandlers_BHD_START = function(self, messageTable)
  if self.connectBHDState == EDFConnectBHDState.WaitBHDStart then
    self:SetConnectBHDState(EDFConnectBHDState.BHDStartSuccess)
  elseif self.connectBHDState == EDFConnectBHDState.BHDFinishCampaign then
    self:SetConnectBHDState(EDFConnectBHDState.BHDWaitNewDS)
  else
    logerror("[BHDGameController] Receive \"BHD_START\" Message but not in WaitBHDStart State, will ignore this message", __DebugOnly_ConnectBHDStateName(self.connectBHDState))
  end
end

-- Original source @BHDGameController.lua, lines 620-626.
-- First live path: PRIMARY._G[string:BHDGameController][string:_InternalBHDJsonMessageHandlers][string:BHD_CONNECT_DS_SUCCEED]
BHDGameController.BHDGameController_InternalBHDJsonMessageHandlers_BHD_CONNECT_DS_SUCCEED = function(self, messageTable)
  if self.connectBHDState == EDFConnectBHDState.BHDStartSuccess or self.connectBHDState == EDFConnectBHDState.BHDWaitNewDS then
    self:SetConnectBHDState(EDFConnectBHDState.BHDConnectDSSuccess)
  else
    logerror("[BHDGameController] Receive \"BHD_CONNECT_DS_SUCCEED\" Message but not in BHDStartSuccess State, will ignore this message", __DebugOnly_ConnectBHDStateName(self.connectBHDState))
  end
end

-- Original source @BHDGameController.lua, lines 628-634.
-- First live path: PRIMARY._G[string:BHDGameController][string:_InternalBHDJsonMessageHandlers][string:BHD_RETURN_TO_LOBBY]
BHDGameController.BHDGameController_InternalBHDJsonMessageHandlers_BHD_RETURN_TO_LOBBY = function(self, messageTable)
  if self.connectBHDState == EDFConnectBHDState.BHDConnectDSSuccess then
    self:SetConnectBHDState(EDFConnectBHDState.BHDKillProc)
  else
    logerror("[BHDGameController] Receive \"BHD_RETURN_TO_LOBBY\" Message but not in BHDConnectDSSuccess State, will ignore this message", __DebugOnly_ConnectBHDStateName(self.connectBHDState))
  end
end

-- Original source @BHDGameController.lua, lines 636-642.
-- First live path: PRIMARY._G[string:BHDGameController][string:_InternalBHDJsonMessageHandlers][string:BHD_LEAVE_TEAM]
BHDGameController.BHDGameController_InternalBHDJsonMessageHandlers_BHD_LEAVE_TEAM = function(self, messageTable)
  if self.connectBHDState == EDFConnectBHDState.BHDConnectDSSuccess then
    self:SetConnectBHDState(EDFConnectBHDState.BHDKillProc)
  else
    logerror("[BHDGameController] Receive \"BHD_LEAVE_TEAM\" Message but not in BHDConnectDSSuccess State, will ignore this message", __DebugOnly_ConnectBHDStateName(self.connectBHDState))
  end
end

-- Original source @BHDGameController.lua, lines 644-650.
-- First live path: PRIMARY._G[string:BHDGameController][string:_InternalBHDJsonMessageHandlers][string:BHD_CONNECT_DS_FAILED]
BHDGameController.BHDGameController_InternalBHDJsonMessageHandlers_BHD_CONNECT_DS_FAILED = function(self, messageTable)
  if self.connectBHDState == EDFConnectBHDState.BHDStartSuccess or self.connectBHDState == EDFConnectBHDState.BHDConnectDSSuccess or self.connectBHDState == EDFConnectBHDState.BHDWaitNewDS then
    self:SetConnectBHDState(EDFConnectBHDState.BHDConnectDSFailed)
  else
    logerror("[BHDGameController] Receive \"BHD_CONNECT_DS_FAILED\" Message but not in BHDStartSuccess State, will ignore this message", __DebugOnly_ConnectBHDStateName(self.connectBHDState))
  end
end

-- Original source @BHDGameController.lua, lines 652-659.
-- First live path: PRIMARY._G[string:BHDGameController][string:_InternalBHDJsonMessageHandlers][string:BHD_NEXT_CAMPAIGN]
BHDGameController.BHDGameController_InternalBHDJsonMessageHandlers_BHD_NEXT_CAMPAIGN = function(self, messageTable)
  if self.connectBHDState == EDFConnectBHDState.BHDConnectDSSuccess then
    self:SetConnectBHDState(EDFConnectBHDState.BHDFinishCampaign)
  else
    logerror("[BHDGameController] Receive \"BHD_NEXT_CAMPAIGN\" Message but not in BHDConnectDSSuccess State, will ignore this message", __DebugOnly_ConnectBHDStateName(self.connectBHDState))
  end
end

-- Original source @BHDGameController.lua, lines 661-668.
-- First live path: PRIMARY._G[string:BHDGameController][string:_InternalBHDJsonMessageHandlers][string:BHD_RESTART_CAMPAIGN]
BHDGameController.BHDGameController_InternalBHDJsonMessageHandlers_BHD_RESTART_CAMPAIGN = function(self, messageTable)
  if self.connectBHDState == EDFConnectBHDState.BHDConnectDSSuccess then
    self:SetConnectBHDState(EDFConnectBHDState.BHDFinishCampaign)
  else
    logerror("[BHDGameController] Receive \"BHD_RESTART_CAMPAIGN\" Message but not in BHDConnectDSSuccess State, will ignore this message", __DebugOnly_ConnectBHDStateName(self.connectBHDState))
  end
end

-- Original source @BHDGameController.lua, lines 670-677.
-- First live path: PRIMARY._G[string:BHDGameController][string:_InternalBHDJsonMessageHandlers][string:BHD_WAIT_NEW_DS]
BHDGameController.BHDGameController_InternalBHDJsonMessageHandlers_BHD_WAIT_NEW_DS = function(self, messageTable)
  if self.connectBHDState == EDFConnectBHDState.BHDFinishCampaign then
    self:SetConnectBHDState(EDFConnectBHDState.BHDWaitNewDS)
  else
    logerror("[BHDGameController] Receive \"BHD_WAIT_NEW_DS\" Message but not in BHDFinishCampaign State, will ignore this message", __DebugOnly_ConnectBHDStateName(self.connectBHDState))
  end
end

-- Original source @BHDGameController.lua, lines 679-693.
-- First live path: PRIMARY._G[string:BHDGameController][string:_InternalBHDJsonMessageHandlers][string:BHD_ALIVE]
BHDGameController.BHDGameController_InternalBHDJsonMessageHandlers_BHD_ALIVE = function(self, messageTable)
  local playerUid = messageTable.PlayerUid
  if VersionUtil.IsShipping() then
    logwarning("[ BHDGameController 状态机 BHD HeartBeat ] ReceiveBHDMessage=", "BHD_ALIVE", playerUid)
  end
  self:InitAliveCheckTimer()
end

-- Original source @BHDGameController.lua, lines 697-707.
-- First live path: PRIMARY.debug.registry[number:58]
BHDGameController.BHDGameController__L697_707 = function(self, bProcCreated)
  if bProcCreated then
    self:SetConnectBHDState(EDFConnectBHDState.WaitBHDStart)
    self._waitSplashTimer = Timer.DelayCall(3, function()
      self:DoSetDFExhibitionChange(true)
    end, self)
  else
    self:SetConnectBHDState(EDFConnectBHDState.BHDProcCreateFailed)
  end
  CrashSightLogic.SetLoadingFlowData("BHDProcCreate", tostring(bProcCreated))
end

-- Original source @BHDGameController.lua, lines 709-714.
-- First live path: PRIMARY.debug.registry[number:60]
BHDGameController.BHDGameController__L709_714 = function(self, bProcLost)
  if bProcLost then
    self:SetConnectBHDState(EDFConnectBHDState.BHDProcLost)
  end
  CrashSightLogic.SetLoadingFlowData("BHDProcLost", tostring(bProcLost))
end

-- Original source @BHDGameController.lua, lines 717-721.
-- First live path: PRIMARY.debug.registry[number:62]
BHDGameController.BHDGameController__L717_721 = function(self, remoteIp, remotePort)
  loginfo("[BHDGameController 状态机] 连接建立成功，开始反向心跳 Client Connected , Port =", remotePort, "SetConnectBHDState DoSetDFExhibitionChange(true)")
  self:DoSetDFExhibitionChange(true)
  self:HeartBeatStart()
end

-- Original source @BHDGameController.lua, lines 723-725.
-- First live path: PRIMARY.debug.registry[number:64]
BHDGameController.BHDGameController__L723_725 = function(self, bConnectBHD)
  CrashSightLogic.SetLoadingFlowData("BHDConnect", tostring(bConnectBHD))
end

-- Original source @BHDGameController.lua, lines 730-734.
-- First live path: PRIMARY._G[string:BHDGameController][string:HandleJsonProto]
BHDGameController.BHDGameController_HandleJsonProto = function(self, jsonTypeName, messageTable)
  declare_if_nil(self.jsonType2Event, jsonTypeName, LuaEvent:NewIns("evtOn" .. jsonTypeName))
  local ntfEvt = self.jsonType2Event[jsonTypeName]
  ntfEvt:Invoke(messageTable)
end

-- Original source @BHDGameController.lua, lines 739-756.
-- First live path: PRIMARY._G[string:BHDGameController][string:RegJsonProtoHandler]
BHDGameController.BHDGameController_RegJsonProtoHandler = function(self, jsonTypeName, fCallback, caller)
  declare_if_nil(self.jsonType2Event, jsonTypeName, LuaEvent:NewIns("evtOn" .. jsonTypeName))
  local handleId = self.jsonType2Event[jsonTypeName]:AddListener(fCallback, caller)
  if caller then
    if self.caller2Handles[caller] == nil then
      self.caller2Handles[caller] = setmetatable({}, weakmeta)
    end
    local handle = self.jsonType2Event[jsonTypeName]:GetHandleInfoByHandle(handleId)
    table.insert(self.caller2Handles[caller], handle)
  else
    if self.anonymousHandleMap[jsonTypeName] == nil then
      self.anonymousHandleMap[jsonTypeName] = setmetatable({}, weakmeta_value)
    end
    local handle = self.jsonType2Event[jsonTypeName]:GetHandleInfoByHandle(handleId)
    self.anonymousHandleMap[jsonTypeName][fCallback] = handle
  end
  return handleId, self.jsonType2Event[jsonTypeName]
end

-- Original source @BHDGameController.lua, lines 762-783.
-- First live path: PRIMARY._G[string:BHDGameController][string:RemoveJsonProtoListener]
BHDGameController.BHDGameController_RemoveJsonProtoListener = function(self, jsonTypeName, fCallback, caller)
  if self.jsonType2Event[jsonTypeName] then
    self.jsonType2Event[jsonTypeName]:RemoveListener(fCallback, caller)
    if caller then
      if self.caller2Handles[caller] then
        for _, handle in ipairs(self.caller2Handles[caller]) do
          if handle.evtName == jsonTypeName then
            table.removebyvalue(self.caller2Handles[caller], handle)
            break
          end
        end
      end
    elseif self.anonymousHandleMap[jsonTypeName] then
      local handle = self.anonymousHandleMap[jsonTypeName][fCallback]
      if handle and handle.evtName == jsonTypeName then
        self.anonymousHandleMap[jsonTypeName][fCallback] = nil
      end
    end
  end
end

-- Original source @BHDGameController.lua, lines 785-807.
-- First live path: PRIMARY._G[string:BHDGameController][string:RemoveJsonProtoListenerByHandleId]
BHDGameController.BHDGameController_RemoveJsonProtoListenerByHandleId = function(self, jsonTypeName, handleId)
  local ntfEvent = self.jsonType2Event[jsonTypeName]
  if ntfEvent then
    ntfEvent:RemoveListenerByHandle(handleId)
    local handle = ntfEvent:GetHandleInfoByHandle(handleId)
    if self.anonymousHandleMap[jsonTypeName] then
      if handle and handle.id == handleId then
        self.anonymousHandleMap[jsonTypeName][handle.func] = nil
      end
    else
      local caller = handle.caller[1]
      if caller and self.caller2Handles[caller] then
        for _, handle in ipairs(self.caller2Handles[caller]) do
          if handle.evtName == jsonTypeName then
            table.removebyvalue(self.caller2Handles[caller], handle)
            break
          end
        end
      end
    end
  end
end

-- Original source @BHDGameController.lua, lines 810-823.
-- First live path: PRIMARY._G[string:BHDGameController][string:RemoveAllJsonProtoListenerByCaller]
BHDGameController.BHDGameController_RemoveAllJsonProtoListenerByCaller = function(self, caller)
  if caller then
    if self.caller2Handles[caller] then
      for _, handle in ipairs(self.caller2Handles[caller]) do
        if self.jsonType2Event[handle.evtName] then
          self.jsonType2Event[handle.evtName]:RemoveListenerByHandle(handle.id)
        end
      end
    end
    self.caller2Handles[caller] = setmetatable({}, weakmeta)
  else
    logwarning("caller 为空，请调用BHDGameController:RemoveNtfListenerByHandleId(jsonTypeName, handleId)进行Remove")
  end
end

-- Original source @BHDGameController.lua, lines 826-835.
-- First live path: PRIMARY._G[string:BHDGameController][string:StartNetworkCheckTimer]
BHDGameController.BHDGameController_StartNetworkCheckTimer = function(self)
  if self._networkCheckTimer then
    Timer.CancelDelay(self._networkCheckTimer)
    self._networkCheckTimer = nil
  end
  self._networkCheckTimer = Timer.DelayCall(20, function()
    self:CheckNetwork()
    self:StartNetworkCheckTimer()
  end, self)
end

-- Original source @BHDGameController.lua, lines 831-834.
-- First live path: PRIMARY.debug.registry[number:23074]
BHDGameController.BHDGameController__L831_834 = function()
  self:CheckNetwork()
  self:StartNetworkCheckTimer()
end

-- Original source @BHDGameController.lua, lines 837-842.
-- First live path: PRIMARY._G[string:BHDGameController][string:StopNetworkCheckTimer]
BHDGameController.BHDGameController_StopNetworkCheckTimer = function(self)
  if self._networkCheckTimer then
    Timer.CancelDelay(self._networkCheckTimer)
    self._networkCheckTimer = nil
  end
end

-- Original source @BHDGameController.lua, lines 844-848.
-- First live path: PRIMARY._G[string:BHDGameController][string:CheckNetwork]
BHDGameController.BHDGameController_CheckNetwork = function(self)
  if Facade and Facade.ProtoManager and not Facade.ProtoManager:IsConnected() then
    logerror("[BHDGameController 网络检测] 检测到断网！")
  end
end

return BHDGameController
