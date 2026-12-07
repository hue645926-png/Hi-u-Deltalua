-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS
-- Debug sources: @DirectLoginTracker_OS.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DirectLoginTracker_OS = {}

-- Original source @DirectLoginTracker_OS.lua, lines 96-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportFriendPlayingExposure].<upvalue:_SendOverseaBehavior>.<upvalue:_BuildExtInfoJson>.<upvalue:_BuildBaseContext>.<upvalue:_Logic>
DirectLoginTracker_OS.ReportFriendPlayingExposure = function()
  if not _LogicCache then
    _LogicCache = require("DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS")
  end
  return _LogicCache
end

-- Original source @DirectLoginTracker_OS.lua, lines 105-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportFriendPlayingExposure].<upvalue:_SendOverseaBehavior>.<upvalue:_BuildExtInfoJson>.<upvalue:_Json>
DirectLoginTracker_OS.ReportFriendPlayingExposure__L105_113 = function()
  if not _JsonCache then
    local ok, mod = pcall(require, "DFM.YxFramework.Plugin.Json.Json")
    if ok and mod and mod.createJson then
      _JsonCache = mod.createJson()
    end
  end
  return _JsonCache
end

-- Original source @DirectLoginTracker_OS.lua, lines 133-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:AutoMountListeners].<upvalue:_OnGameFlowChange>.<upvalue:_ResetSessionState>
DirectLoginTracker_OS.AutoMountListeners = function()
  _firstMatchStartReported = false
  _firstMatchFinishReported = false
  _resourceLoadCompleteReported = false
  _guideFinishLastState = nil
  _lastFlowStatus = ""
  _lastModeSource = ""
end

-- Original source @DirectLoginTracker_OS.lua, lines 146-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportFriendPlayingExposure].<upvalue:_SendOverseaBehavior>.<upvalue:_BuildExtInfoJson>.<upvalue:_BuildBaseContext>.<upvalue:_RegionTag>
DirectLoginTracker_OS.ReportFriendPlayingExposure__L146_150 = function()
  if IsBuildRegionCN() then
    return "CN"
  end
  if IsBuildRegionGA and IsBuildRegionGA() then
    return "GA"
  end
  return "Global"
end

-- Original source @DirectLoginTracker_OS.lua, lines 152-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportFirstMatchFinish].<upvalue:_Bool01>
DirectLoginTracker_OS.ReportFirstMatchFinish = function(v)
  return v and 1 or 0
end

-- Original source @DirectLoginTracker_OS.lua, lines 158-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:AutoMountListeners].<upvalue:_IsServerReady>
DirectLoginTracker_OS.AutoMountListeners__L158_160 = function(serverName)
  return Server ~= nil and rawget(Server, serverName) ~= nil
end

-- Original source @DirectLoginTracker_OS.lua, lines 163-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportFriendPlayingExposure].<upvalue:_SendOverseaBehavior>.<upvalue:_GetClientVersion>.<upvalue:_SafeCall>
DirectLoginTracker_OS.ReportFriendPlayingExposure__L163_167 = function(fn, default)
  local ok, ret = pcall(fn)
  if not ok or ret == nil then
    return default
  end
  return ret
end

-- Original source @DirectLoginTracker_OS.lua, lines 171-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportFriendPlayingExposure].<upvalue:_SendOverseaBehavior>.<upvalue:_GetClientVersion>
DirectLoginTracker_OS.ReportFriendPlayingExposure__L171_181 = function()
  if not _UGameVersionUtils then
    local ok, mod = pcall(import, "GameVersionUtils")
    if ok then
      _UGameVersionUtils = mod
    end
  end
  if _UGameVersionUtils and _UGameVersionUtils.GetVersion then
    local v = _SafeCall(function()
      return _UGameVersionUtils.GetVersion()
    end, "")
    return tostring(v or "")
  end
  return ""
end

-- Original source @DirectLoginTracker_OS.lua, lines 186-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportLobbyEntered].<upvalue:_LobbyClientModeId>
DirectLoginTracker_OS.ReportLobbyEntered = function(gameMode)
  if not gameMode or gameMode == 0 then
    return 0
  end
  return gameMode
end

-- Original source @DirectLoginTracker_OS.lua, lines 192-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:AutoMountListeners].<upvalue:_OnStartMatching>.<upvalue:_GetCurrentMapId>
DirectLoginTracker_OS.AutoMountListeners__L192_198 = function(invokeMapId)
  if invokeMapId and invokeMapId ~= 0 then
    return invokeMapId
  end
  if _IsServerReady("GameModeServer") then
    return _SafeCall(function()
      return Server.GameModeServer:GetMapID()
    end, 0) or 0
  end
  return 0
end

-- Original source @DirectLoginTracker_OS.lua, lines 201-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:AutoMountListeners].<upvalue:_OnStartMatching>.<upvalue:_GetCurrentRoomId>
DirectLoginTracker_OS.AutoMountListeners__L201_206 = function()
  if _IsServerReady("RoomServer") then
    return _SafeCall(function()
      return Server.RoomServer:GetRoomId()
    end, 0) or 0
  end
  return 0
end

-- Original source @DirectLoginTracker_OS.lua, lines 215-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportFriendPlayingExposure].<upvalue:_SendOverseaBehavior>.<upvalue:_IncCount>
DirectLoginTracker_OS.ReportFriendPlayingExposure__L215_217 = function(key)
  _eventCounts[key] = (_eventCounts[key] or 0) + 1
end

-- Original source @DirectLoginTracker_OS.lua, lines 219-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:GetEventCounts]
DirectLoginTracker_OS.GetEventCounts = function()
  return _eventCounts
end

-- Original source @DirectLoginTracker_OS.lua, lines 223-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ResetEventCounts]
DirectLoginTracker_OS.ResetEventCounts = function()
  _eventCounts = {}
end

-- Original source @DirectLoginTracker_OS.lua, lines 230-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:DebugResetSessionOnceFlags]
DirectLoginTracker_OS.DebugResetSessionOnceFlags = function()
  _firstMatchStartReported = false
  _firstMatchFinishReported = false
  _resourceLoadCompleteReported = false
  _guideFinishLastState = nil
  loginfo("[DirectLoginTracker] DebugResetSessionOnceFlags: session-once guards reset for self-test")
end

-- Original source @DirectLoginTracker_OS.lua, lines 248-292.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportFriendPlayingExposure].<upvalue:_SendOverseaBehavior>.<upvalue:_BuildExtInfoJson>.<upvalue:_BuildBaseContext>
DirectLoginTracker_OS.ReportFriendPlayingExposure__L248_292 = function()
  local logic = _Logic()
  local effTagId = logic.GetEffectiveV2ExpTagId() or 0
  local hasV2Tag = false
  local isReg = false
  if _IsServerReady("AccountServer") then
    if 0 < effTagId then
      hasV2Tag = _SafeCall(function()
        return Server.AccountServer:CheckExpTagIdValid(effTagId) and true or false
      end, false)
    end
    isReg = _SafeCall(function()
      return Server.AccountServer:GetPlayerRegisterState() ~= false
    end, false)
  end
  local killSwitch = false
  local forceV2 = false
  if Facade and Facade.ConfigManager then
    killSwitch = Facade.ConfigManager:GetBoolean(KEY_KILL_SWITCH, false)
    forceV2 = Facade.ConfigManager:GetBoolean(KEY_FORCE_V2, false)
  end
  local flowId
  if 0 < effTagId and not _IsServerReady("AccountServer") then
    flowId = "flow_login_v1"
  else
    flowId = _SafeCall(function()
      return logic.GetFlowID()
    end, "flow_login_v1")
  end
  local featureEnabled = _SafeCall(function()
    return logic.IsFeatureEnabled()
  end, false)
  return {
    flow_id = flowId,
    region = _RegionTag(),
    feature_enabled = _Bool01(featureEnabled),
    kill_switch = _Bool01(killSwitch),
    force_v2 = _Bool01(forceV2),
    exp_tag_effective = effTagId,
    has_v2_exp_tag = _Bool01(hasV2Tag),
    is_new_user = _Bool01(not isReg)
  }
end

-- Original source @DirectLoginTracker_OS.lua, lines 296-313.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportFriendPlayingExposure].<upvalue:_SendOverseaBehavior>.<upvalue:_BuildExtInfoJson>
DirectLoginTracker_OS.ReportFriendPlayingExposure__L296_313 = function(extras)
  local merged = _BuildBaseContext()
  if extras then
    for k, v in pairs(extras) do
      merged[k] = v
    end
  end
  local Json = _Json()
  if not Json or not Json.encode then
    local parts = {}
    for k, v in pairs(merged) do
      table.insert(parts, tostring(k) .. "=" .. tostring(v))
    end
    return table.concat(parts, ";")
  end
  local ok, str = pcall(function()
    return Json.encode(merged)
  end)
  if not ok or type(str) ~= "string" then
    return ""
  end
  return str
end

-- Original source @DirectLoginTracker_OS.lua, lines 317-323.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportLobbyEntered].<upvalue:_SendOverseaFlow>.<upvalue:_GetIsNewPlayer>
DirectLoginTracker_OS.ReportLobbyEntered__L317_323 = function()
  if not _IsServerReady("AccountServer") then
    return 0
  end
  local registered = _SafeCall(function()
    return Server.AccountServer:GetPlayerRegisterState() ~= false
  end, false)
  return _Bool01(not registered)
end

-- Original source @DirectLoginTracker_OS.lua, lines 335-373.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportLobbyEntered].<upvalue:_SendOverseaFlow>
DirectLoginTracker_OS.ReportLobbyEntered__L335_373 = function(nodeType, nodeName, fields, extras)
  if IsBuildRegionCN() then
    loginfo("[DirectLoginTracker] _SendOverseaFlow skip (CN region)", nodeName)
    return false
  end
  if not LogAnalysisTool or not LogAnalysisTool.AddTglog then
    logwarning("[DirectLoginTracker] _SendOverseaFlow skip (LogAnalysisTool not ready)", nodeName)
    return false
  end
  if not (pb and pb.OverseaModeFlow) or not pb.OverseaModeFlow.New then
    logwarning("[DirectLoginTracker] _SendOverseaFlow skip (pb.OverseaModeFlow not available)", nodeName)
    return false
  end
  local success = false
  local ok, err = pcall(function()
    local msg = pb.OverseaModeFlow:New()
    msg.NodeType = nodeType
    msg.NodeName = nodeName
    msg.ClientVersion = _GetClientVersion()
    msg.IsNewPlayer = _GetIsNewPlayer()
    if fields then
      for k, v in pairs(fields) do
        msg[k] = v
      end
    end
    msg.ExtInfo = _BuildExtInfoJson(extras)
    _IncCount("OverseaModeFlow:" .. nodeName)
    loginfo("[DirectLoginTracker]", "OverseaModeFlow", nodeName, "GameMode=", msg.GameMode or 0, "ClientModeId=", msg.ClientModeId or 0, "ArrivalType=", msg.ArrivalType or 0, "Result=", msg.Result or 0)
    LogAnalysisTool.AddTglog(msg)
    success = true
  end)
  if not ok then
    logerror("[DirectLoginTracker] _SendOverseaFlow error node=", nodeName, "err=", err)
    return false
  end
  return success
end

-- Original source @DirectLoginTracker_OS.lua, lines 375-412.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportFriendPlayingExposure].<upvalue:_SendOverseaBehavior>
DirectLoginTracker_OS.ReportFriendPlayingExposure__L375_412 = function(actionType, actionName, fields, extras)
  if IsBuildRegionCN() then
    loginfo("[DirectLoginTracker] _SendOverseaBehavior skip (CN region)", actionName)
    return false
  end
  if not LogAnalysisTool or not LogAnalysisTool.AddTglog then
    logwarning("[DirectLoginTracker] _SendOverseaBehavior skip (LogAnalysisTool not ready)", actionName)
    return false
  end
  if not (pb and pb.OverseaModeBehavior) or not pb.OverseaModeBehavior.New then
    logwarning("[DirectLoginTracker] _SendOverseaBehavior skip (pb.OverseaModeBehavior not available)", actionName)
    return false
  end
  local success = false
  local ok, err = pcall(function()
    local msg = pb.OverseaModeBehavior:New()
    msg.ActionType = actionType
    msg.ActionName = actionName
    msg.ClientVersion = _GetClientVersion()
    if fields then
      for k, v in pairs(fields) do
        msg[k] = v
      end
    end
    msg.ExtInfo = _BuildExtInfoJson(extras)
    _IncCount("OverseaModeBehavior:" .. actionName)
    loginfo("[DirectLoginTracker]", "OverseaModeBehavior", actionName, "From=", msg.FromGameMode or 0, "To=", msg.ToGameMode or 0, "FriendCount=", msg.FriendPlayingCount or 0)
    LogAnalysisTool.AddTglog(msg)
    success = true
  end)
  if not ok then
    logerror("[DirectLoginTracker] _SendOverseaBehavior error action=", actionName, "err=", err)
    return false
  end
  return success
end

-- Original source @DirectLoginTracker_OS.lua, lines 419-424.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportFriendPlayingExposure].<upvalue:_Guard>
DirectLoginTracker_OS.ReportFriendPlayingExposure__L419_424 = function(name, fn, ...)
  local ok, err = pcall(fn, ...)
  if not ok then
    logerror("[DirectLoginTracker]", name, "guard caught:", err)
  end
end

-- Original source @DirectLoginTracker_OS.lua, lines 443-451.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:RecordFlowDecision]
DirectLoginTracker_OS.RecordFlowDecision = function(status, modeSource)
  _Guard("RecordFlowDecision", function()
    _lastFlowStatus = status or ""
    _lastModeSource = modeSource or ""
    loginfo("[DirectLoginTracker]", "RecordFlowDecision", "status=", _lastFlowStatus, "mode_source=", _lastModeSource)
  end)
end

-- Original source @DirectLoginTracker_OS.lua, lines 462-466.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportClientStartup]
DirectLoginTracker_OS.ReportClientStartup = function()
  _Guard("ReportClientStartup", function()
    _SendOverseaFlow(NODE_CLIENT_LAUNCH, "ClientLaunch")
  end)
end

-- Original source @DirectLoginTracker_OS.lua, lines 473-480.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportResourceLoadComplete]
DirectLoginTracker_OS.ReportResourceLoadComplete = function()
  _Guard("ReportResourceLoadComplete", function()
    if _resourceLoadCompleteReported then
      return
    end
    if _SendOverseaFlow(NODE_RESOURCE_LOADED, "ResourceLoaded") then
      _resourceLoadCompleteReported = true
    end
  end)
end

-- Original source @DirectLoginTracker_OS.lua, lines 484-488.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportLoginSuccess]
DirectLoginTracker_OS.ReportLoginSuccess = function()
  _Guard("ReportLoginSuccess", function()
    _SendOverseaFlow(NODE_LOGIN_SUCC, "LoginSucc")
  end)
end

-- Original source @DirectLoginTracker_OS.lua, lines 494-501.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportModeSelectPageArrived]
DirectLoginTracker_OS.ReportModeSelectPageArrived = function(arrivalType)
  _Guard("ReportModeSelectPageArrived", function()
    local at = arrivalType == "active" and ARRIVAL_ACTIVE or ARRIVAL_PASSIVE
    _SendOverseaFlow(NODE_MODE_SELECT_ARRIVE, "ModeSelectArrive", {ArrivalType = at})
  end)
end

-- Original source @DirectLoginTracker_OS.lua, lines 507-535.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportLobbyEntered]
DirectLoginTracker_OS.ReportLobbyEntered__L507_535 = function(enteredMode, regionRecomMode)
  _Guard("ReportLobbyEntered", function()
    enteredMode = enteredMode or 0
    regionRecomMode = regionRecomMode or 0
    local extras = {
      region_recom_mode = regionRecomMode,
      tried_non_recom = enteredMode ~= 0 and regionRecomMode ~= 0 and enteredMode ~= regionRecomMode and 1 or 0
    }
    if _lastFlowStatus ~= "" then
      extras.flow_status = _lastFlowStatus
    end
    if _lastModeSource ~= "" then
      extras.mode_source = _lastModeSource
    end
    _SendOverseaFlow(NODE_HALL_ARRIVE, "HallArrive", {
      GameMode = enteredMode,
      ClientModeId = _LobbyClientModeId(enteredMode)
    }, extras)
    if regionRecomMode ~= 0 and enteredMode == regionRecomMode then
      _SendOverseaBehavior(ACT_MAIN_MODE_TRY, "MainModeTry", {
        ToGameMode = enteredMode,
        ToClientModeId = _LobbyClientModeId(enteredMode)
      })
    end
  end)
end

-- Original source @DirectLoginTracker_OS.lua, lines 539-543.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportNewerGuideFinish]
DirectLoginTracker_OS.ReportNewerGuideFinish = function()
  _Guard("ReportNewerGuideFinish", function()
    _SendOverseaFlow(NODE_NOVICE_GUIDE_FINISH, "NoviceGuideFinish")
  end)
end

-- Original source @DirectLoginTracker_OS.lua, lines 548-557.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportFirstMatchStart]
DirectLoginTracker_OS.ReportFirstMatchStart = function(mode, mapId, roomId)
  _Guard("ReportFirstMatchStart", function()
    _SendOverseaFlow(NODE_FIRST_ROUND_START, "FirstRoundStart", {
      GameMode = mode or 0,
      ClientModeId = _LobbyClientModeId(mode),
      MapId = mapId or 0,
      RoomId = roomId or 0
    })
  end)
end

-- Original source @DirectLoginTracker_OS.lua, lines 570-584.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportFirstMatchFinish]
DirectLoginTracker_OS.ReportFirstMatchFinish__L570_584 = function(mode, mapId, roomId, bWin)
  _Guard("ReportFirstMatchFinish", function()
    local extras
    if bWin ~= nil then
      extras = {
        win = _Bool01(bWin)
      }
    end
    _SendOverseaFlow(NODE_FIRST_ROUND_FINISH, "FirstRoundFinish", {
      GameMode = mode or 0,
      ClientModeId = _LobbyClientModeId(mode),
      MapId = mapId or 0,
      RoomId = roomId or 0,
      Result = 0
    }, extras)
  end)
end

-- Original source @DirectLoginTracker_OS.lua, lines 591-595.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportMoreGameplayClicked]
DirectLoginTracker_OS.ReportMoreGameplayClicked = function()
  _Guard("ReportMoreGameplayClicked", function()
    _SendOverseaBehavior(ACT_MORE_MODE_CLICK, "MoreModeClick")
  end)
end

-- Original source @DirectLoginTracker_OS.lua, lines 602-613.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportModeSwitch]
DirectLoginTracker_OS.ReportModeSwitch = function(fromMode, toMode, fromClientModeId, toClientModeId)
  _Guard("ReportModeSwitch", function()
    fromMode = fromMode or 0
    toMode = toMode or 0
    _SendOverseaBehavior(ACT_MODE_SWITCH, "ModeSwitch", {
      FromGameMode = fromMode,
      FromClientModeId = fromClientModeId or _LobbyClientModeId(fromMode),
      ToGameMode = toMode,
      ToClientModeId = toClientModeId or _LobbyClientModeId(toMode)
    })
  end)
end

-- Original source @DirectLoginTracker_OS.lua, lines 623-634.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportFriendPlayingExposure]
DirectLoginTracker_OS.ReportFriendPlayingExposure__L623_634 = function(matchModeID, displayCount, sampleFriendId, gameMode)
  _Guard("ReportFriendPlayingExposure", function()
    matchModeID = matchModeID or 0
    gameMode = gameMode or matchModeID
    _SendOverseaBehavior(ACT_FRIEND_PLAYING_SHOW, "FriendPlayingShow", {
      ToGameMode = gameMode,
      ToClientModeId = matchModeID,
      FriendPlayingCount = displayCount or 0,
      SampleFriendId = sampleFriendId or 0
    })
  end)
end

-- Original source @DirectLoginTracker_OS.lua, lines 637-648.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportFriendPlayingClicked]
DirectLoginTracker_OS.ReportFriendPlayingClicked = function(matchModeID, displayCount, sampleFriendId, gameMode)
  _Guard("ReportFriendPlayingClicked", function()
    matchModeID = matchModeID or 0
    gameMode = gameMode or matchModeID
    _SendOverseaBehavior(ACT_FRIEND_PLAYING_CLICK, "FriendPlayingClick", {
      ToGameMode = gameMode,
      ToClientModeId = matchModeID,
      FriendPlayingCount = displayCount or 0,
      SampleFriendId = sampleFriendId or 0
    })
  end)
end

-- Original source @DirectLoginTracker_OS.lua, lines 659-666.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:AutoMountListeners].<upvalue:_OnStartMatching>.<upvalue:_GetCurrentMatchGameMode>
DirectLoginTracker_OS.AutoMountListeners__L659_666 = function()
  if not _IsServerReady("ArmedForceServer") then
    return 0
  end
  local m = _SafeCall(function()
    return Server.ArmedForceServer:GetCurArmedForceMode()
  end, 0)
  if m == EArmedForceMode.MP then
    return MatchGameMode.TDMGameMode
  end
  if m == EArmedForceMode.SOL then
    return MatchGameMode.WorldGameMode
  end
  if m == EArmedForceMode.BHD then
    return MatchGameMode.BlackHawkDown
  end
  return 0
end

-- Original source @DirectLoginTracker_OS.lua, lines 670-681.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:AutoMountListeners].<upvalue:_OnStartMatching>.<upvalue:_CheckAndReportGuideFinish>
DirectLoginTracker_OS.AutoMountListeners__L670_681 = function()
  if not (Module and Module.Guide) or not Module.Guide.IsNewPlayerMatchFinish then
    return
  end
  local ok, cur = pcall(function()
    return Module.Guide:IsNewPlayerMatchFinish()
  end)
  if not ok then
    return
  end
  cur = cur and true or false
  if _guideFinishLastState == false and cur == true then
    Tracker.ReportNewerGuideFinish()
  end
  _guideFinishLastState = cur
end

-- Original source @DirectLoginTracker_OS.lua, lines 687-693.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:AutoMountListeners].<upvalue:_OnStartMatching>
DirectLoginTracker_OS.AutoMountListeners__L687_693 = function(mapId)
  _CheckAndReportGuideFinish()
  if _firstMatchStartReported then
    return
  end
  _firstMatchStartReported = true
  Tracker.ReportFirstMatchStart(_GetCurrentMatchGameMode(), _GetCurrentMapId(mapId), _GetCurrentRoomId())
end

-- Original source @DirectLoginTracker_OS.lua, lines 698-704.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:AutoMountListeners].<upvalue:_OnSettlementEnd>
DirectLoginTracker_OS.AutoMountListeners__L698_704 = function()
  _CheckAndReportGuideFinish()
  if _firstMatchFinishReported then
    return
  end
  _firstMatchFinishReported = true
  Tracker.ReportFirstMatchFinish(_GetCurrentMatchGameMode(), _GetCurrentMapId(nil), _GetCurrentRoomId(), nil)
end

-- Original source @DirectLoginTracker_OS.lua, lines 709-717.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:AutoMountListeners].<upvalue:_OnGameFlowChange>
DirectLoginTracker_OS.AutoMountListeners__L709_717 = function(gameFlowType)
  if gameFlowType == EGameFlowStageType.Lobby or gameFlowType == EGameFlowStageType.SafeHouse or gameFlowType == EGameFlowStageType.LobbyBHD then
    _CheckAndReportGuideFinish()
  elseif gameFlowType == EGameFlowStageType.Login then
    _ResetSessionState()
  end
end

-- Original source @DirectLoginTracker_OS.lua, lines 728-778.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:AutoMountListeners]
DirectLoginTracker_OS.AutoMountListeners__L728_778 = function()
  if _listenersMounted then
    return
  end
  if IsBuildRegionCN() then
    _listenersMounted = true
    return
  end
  if _IsServerReady("AccountServer") and Server.AccountServer.Events and Server.AccountServer.Events.evtOnAccountLoginSuccess then
    Server.AccountServer.Events.evtOnAccountLoginSuccess:AddListener(Tracker.ReportLoginSuccess)
    Server.AccountServer.Events.evtOnAccountLoginSuccess:AddListener(Tracker.ReportLaunchStep_LoginSucc)
    local GPGameLoadingDelegates = import("GPGameLoadingDelegates").Get(GetGameInstance())
    if GPGameLoadingDelegates then
      GPGameLoadingDelegates.OnGPGameLoadingEnd:Add(Tracker.ReportLaunchStep_ResourceLoaded, Tracker)
    end
    loginfo("[DirectLoginTracker] mounted evtOnAccountLoginSuccess -> ReportLoginSuccess")
  end
  if _IsServerReady("MatchServer") and Server.MatchServer.Events and Server.MatchServer.Events.evtStartMatching then
    Server.MatchServer.Events.evtStartMatching:AddListener(_OnStartMatching)
    loginfo("[DirectLoginTracker] mounted evtStartMatching -> _OnStartMatching")
  else
    logwarning("[DirectLoginTracker] MatchServer.evtStartMatching unavailable, FirstRoundStart will not auto-fire")
  end
  if Module and Module.Settlement and Module.Settlement.Config and Module.Settlement.Config.Events and Module.Settlement.Config.Events.evtSettlementEnd then
    Module.Settlement.Config.Events.evtSettlementEnd:AddListener(_OnSettlementEnd)
    loginfo("[DirectLoginTracker] mounted evtSettlementEnd -> _OnSettlementEnd")
  else
    logwarning("[DirectLoginTracker] Settlement evtSettlementEnd unavailable, FirstRoundFinish will not auto-fire")
  end
  if LuaGlobalEvents and LuaGlobalEvents.evtGameFlowChangeEnter then
    LuaGlobalEvents.evtGameFlowChangeEnter:AddListener(_OnGameFlowChange)
    loginfo("[DirectLoginTracker] mounted evtGameFlowChangeEnter -> _OnGameFlowChange")
  end
  _listenersMounted = true
end

-- Original source @DirectLoginTracker_OS.lua, lines 801-810.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportLaunchStep_ExitGame].<upvalue:_SendLaunchToLoginFlow>.<upvalue:_DoSendLaunchToLoginFlowMsg>.<upvalue:_GetDeviceID>
DirectLoginTracker_OS.ReportLaunchStep_ExitGame = function()
  if not ULuaExtension then
    local ok, mod = pcall(import, "LuaExtension")
    if ok then
      ULuaExtension = mod
    end
  end
  if ULuaExtension then
    return ULuaExtension.GetDeviceID() or ""
  end
  return ""
end

-- Original source @DirectLoginTracker_OS.lua, lines 814-821.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportLaunchStep_ExitGame].<upvalue:_SendLaunchToLoginFlow>.<upvalue:_DoSendLaunchToLoginFlowMsg>.<upvalue:_GetLaunchSeqID>
DirectLoginTracker_OS.ReportLaunchStep_ExitGame__L814_821 = function()
  if not _launchSeqID then
    local deviceId = _GetDeviceID()
    local timestamp = tostring(os.time())
    _launchSeqID = deviceId .. "_" .. timestamp
  end
  return _launchSeqID
end

-- Original source @DirectLoginTracker_OS.lua, lines 825-833.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportLaunchStep_ExitGame].<upvalue:_SendLaunchToLoginFlow>.<upvalue:_DoSendLaunchToLoginFlowMsg>.<upvalue:_GetLanguage>
DirectLoginTracker_OS.ReportLaunchStep_ExitGame__L825_833 = function()
  if not LocalizeTool then
    LocalizeTool = require("DFM.StandaloneLua.BusinessTool.LocalizeTool")
  end
  if not LocalizeTool then
    return ""
  end
  return LocalizeTool.GetCurrentCulture()
end

-- Original source @DirectLoginTracker_OS.lua, lines 836-856.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportLaunchStep_ExitGame].<upvalue:_SendLaunchToLoginFlow>.<upvalue:_DoSendLaunchToLoginFlowMsg>.<upvalue:_GetCountryCode>
DirectLoginTracker_OS.ReportLaunchStep_ExitGame__L836_856 = function()
  local Locale = UKismetSystemLibrary.GetDefaultLocale()
  Locale = string.gsub(Locale, "_", "-")
  loginfo("[DirectLoginTracker] Locale:" .. tostring(Locale))
  local LocaleDatas = string.split(Locale, "-")
  if #LocaleDatas == 2 and not string.isempty(LocaleDatas[2]) then
    curRegionCode = string.lower(LocaleDatas[2])
  end
  if Facade and Facade.TableManager then
    local dt = Facade.TableManager:GetTable("RegionCode")
    if dt then
      for k, v in pairs(dt) do
        if string.lower(v.RegionCode or "") == curRegionCode then
          return v.NumericCode or curRegionCode
        end
      end
    end
  end
  return curRegionCode
end

-- Original source @DirectLoginTracker_OS.lua, lines 859-868.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportLaunchStep_ExitGame].<upvalue:_SendLaunchToLoginFlow>.<upvalue:_DoSendLaunchToLoginFlowMsg>.<upvalue:_GetIsFirstLaunch>
DirectLoginTracker_OS.ReportLaunchStep_ExitGame__L859_868 = function()
  if Facade and Facade.ConfigManager then
    local launched = Facade.ConfigManager:GetBoolean("DEVICE_HAS_LAUNCHED", false)
    if not launched then
      Facade.ConfigManager:SetBoolean("DEVICE_HAS_LAUNCHED", true)
      return 1
    end
  end
  return 0
end

-- Original source @DirectLoginTracker_OS.lua, lines 872-890.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportLaunchStep_ExitGame].<upvalue:_SendLaunchToLoginFlow>.<upvalue:_DoSendLaunchToLoginFlowMsg>.<upvalue:_GetDeviceModel>
DirectLoginTracker_OS.ReportLaunchStep_ExitGame__L872_890 = function()
  if IsHD() then
    if not ULuaExtension then
      local ok, mod = pcall(import, "LuaExtension")
      if ok then
        ULuaExtension = mod
      end
    end
    return ULuaExtension.GetDeviceMakeAndModel() or ""
  else
    if not UPerfGearFuncLib then
      local ok, mod = pcall(import, "PerfGearFuncLib")
      if ok then
        UPerfGearFuncLib = mod
      end
    end
    local perfGearInst = UPerfGearFuncLib.GetPerfGearInst()
    if perfGearInst then
      return perfGearInst:GetDeviceName() or ""
    end
  end
  return ""
end

-- Original source @DirectLoginTracker_OS.lua, lines 895-908.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportLaunchStep_ExitGame].<upvalue:_SendLaunchToLoginFlow>.<upvalue:_DoSendLaunchToLoginFlowMsg>.<upvalue:_GetDeviceTotalMemMB>
DirectLoginTracker_OS.ReportLaunchStep_ExitGame__L895_908 = function()
  if not LitePackageMgr then
    if not LitePackageWrapper then
      local ok, mod = pcall(import, "LitePackageWrapper")
      if ok then
        LitePackageWrapper = mod
      end
    end
    LitePackageMgr = LitePackageWrapper.GetInstance(GetGameInstance())
  end
  if LitePackageMgr then
    local freeBytes = LitePackageMgr:GetDeviceTotalSpace()
    return math.floor((freeBytes or 0) / 1048576)
  end
  return -1
end

-- Original source @DirectLoginTracker_OS.lua, lines 911-924.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportLaunchStep_ExitGame].<upvalue:_SendLaunchToLoginFlow>.<upvalue:_GetDeviceFreeStorageMB>
DirectLoginTracker_OS.ReportLaunchStep_ExitGame__L911_924 = function()
  if not LitePackageMgr then
    if not LitePackageWrapper then
      local ok, mod = pcall(import, "LitePackageWrapper")
      if ok then
        LitePackageWrapper = mod
      end
    end
    LitePackageMgr = LitePackageWrapper.GetInstance(GetGameInstance())
  end
  if LitePackageMgr then
    local freeBytes = LitePackageMgr:GetDeviceFreeSpace()
    return math.floor((freeBytes or 0) / 1048576)
  end
  return -1
end

-- Original source @DirectLoginTracker_OS.lua, lines 936-980.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportLaunchStep_ExitGame].<upvalue:_SendLaunchToLoginFlow>.<upvalue:_DoSendLaunchToLoginFlowMsg>
DirectLoginTracker_OS.ReportLaunchStep_ExitGame__L936_980 = function(stepID, extraFields)
  if _launchStepReported[stepID] then
    loginfo("[DirectLoginTracker] _DoSendLaunchToLoginFlowMsg skip (already reported), stepID=", stepID)
    return true
  end
  local success = false
  local ok, err = pcall(function()
    local msg = pb.LaunchToLoginFlow:New()
    msg.LaunchSeqID = _GetLaunchSeqID()
    msg.StepID = stepID
    msg.Countrycode = _GetCountryCode()
    msg.Language = _GetLanguage()
    msg.IsFirstLaunch = _GetIsFirstLaunch()
    msg.DeviceID = _GetDeviceID()
    msg.DeviceModel = _GetDeviceModel()
    msg.DeviceTotalMemMB = _GetDeviceTotalMemMB()
    msg.DeviceFreeStorageMB = _GetDeviceFreeStorageMB()
    msg.ActionTime = os.date("%Y-%m-%d %H:%M:%S")
    if extraFields then
      for k, v in pairs(extraFields) do
        msg[k] = v
      end
    end
    _IncCount("LaunchToLoginFlow:Step" .. tostring(stepID))
    loginfo("[DirectLoginTracker]", "LaunchToLoginFlow", "StepID=", stepID, "LaunchSeqID=", msg.LaunchSeqID, "DeviceID=", msg.DeviceID, "CountryCode=", msg.Countrycode, "Language=", msg.Language, "DeviceModel=", msg.DeviceModel, "DeviceTotalMemMB=", msg.DeviceTotalMemMB, "DeviceFreeStorageMB=", msg.DeviceFreeStorageMB, "GameMode=", msg.GameMode, "ModeSelectType=", msg.ModeSelectType, "ResLoadResult=", msg.ResLoadResult, "InterruptReason=", msg.InterruptReason, "ActionTime=", msg.ActionTime)
    LogAnalysisTool.AddTglog(msg, true)
    success = true
  end)
  if not ok then
    logerror("[DirectLoginTracker] _DoSendLaunchToLoginFlowMsg error stepID=", stepID, "err=", err)
    return false
  end
  if success then
    _launchStepReported[stepID] = true
  end
  return success
end

-- Original source @DirectLoginTracker_OS.lua, lines 983-999.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportLaunchStep_ExitGame].<upvalue:_SendLaunchToLoginFlow>.<upvalue:_FlushPendingLaunchToLoginFlow>
DirectLoginTracker_OS.ReportLaunchStep_ExitGame__L983_999 = function()
  if #_pendingLaunchToLoginFlowQueue == 0 then
    return
  end
  loginfo("[DirectLoginTracker] _FlushPendingLaunchToLoginFlow pending count=", #_pendingLaunchToLoginFlowQueue)
  local remaining = {}
  for _, pending in ipairs(_pendingLaunchToLoginFlowQueue) do
    local sent = _DoSendLaunchToLoginFlowMsg(pending.stepID, pending.extraFields)
    if not sent then
      table.insert(remaining, pending)
    else
      loginfo("[DirectLoginTracker] _FlushPendingLaunchToLoginFlow resend success stepID=", pending.stepID)
    end
  end
  _pendingLaunchToLoginFlowQueue = remaining
end

-- Original source @DirectLoginTracker_OS.lua, lines 1001-1028.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportLaunchStep_ExitGame].<upvalue:_SendLaunchToLoginFlow>
DirectLoginTracker_OS.ReportLaunchStep_ExitGame__L1001_1028 = function(stepID, extraFields)
  if IsBuildRegionCN() then
    loginfo("[DirectLoginTracker] _SendLaunchToLoginFlow skip (CN region)", stepID)
    return false
  end
  if not LogAnalysisTool or not LogAnalysisTool.AddTglog then
    logwarning("[DirectLoginTracker] _SendLaunchToLoginFlow pending (LogAnalysisTool not ready), stepID=", stepID)
    extraFields = extraFields or {}
    extraFields.DeviceFreeStorageMB = _GetDeviceFreeStorageMB()
    extraFields.ActionTime = os.date("%Y-%m-%d %H:%M:%S")
    table.insert(_pendingLaunchToLoginFlowQueue, {stepID = stepID, extraFields = extraFields})
    return false
  end
  if not (pb and pb.LaunchToLoginFlow) or not pb.LaunchToLoginFlow.New then
    logwarning("[DirectLoginTracker] _SendLaunchToLoginFlow pending (pb.LaunchToLoginFlow not available), stepID=", stepID)
    extraFields = extraFields or {}
    extraFields.DeviceFreeStorageMB = _GetDeviceFreeStorageMB()
    extraFields.ActionTime = os.date("%Y-%m-%d %H:%M:%S")
    table.insert(_pendingLaunchToLoginFlowQueue, {stepID = stepID, extraFields = extraFields})
    return false
  end
  _FlushPendingLaunchToLoginFlow()
  return _DoSendLaunchToLoginFlowMsg(stepID, extraFields)
end

-- Original source @DirectLoginTracker_OS.lua, lines 1037-1041.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportLaunchStep_ClientLaunch]
DirectLoginTracker_OS.ReportLaunchStep_ClientLaunch = function()
  _Guard("ReportLaunchStep_ClientLaunch", function()
    _SendLaunchToLoginFlow(STEP_CLIENT_LAUNCH)
  end)
end

-- Original source @DirectLoginTracker_OS.lua, lines 1045-1049.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportLaunchStep_VersionUpdate]
DirectLoginTracker_OS.ReportLaunchStep_VersionUpdate = function()
  _Guard("ReportLaunchStep_VersionUpdate", function()
    _SendLaunchToLoginFlow(STEP_LUA_VERSION_UPDATE)
  end)
end

-- Original source @DirectLoginTracker_OS.lua, lines 1055-1062.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportLaunchStep_DownloadModeSelect]
DirectLoginTracker_OS.ReportLaunchStep_DownloadModeSelect = function(gameMode, modeSelectType)
  _Guard("ReportLaunchStep_DownloadModeSelect", function()
    _SendLaunchToLoginFlow(STEP_DOWNLOAD_MODE_SELECT, {
      GameMode = gameMode or 0,
      ModeSelectType = modeSelectType or 0
    })
  end)
end

-- Original source @DirectLoginTracker_OS.lua, lines 1074-1081.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportLaunchStep_ResourceDownloaded]
DirectLoginTracker_OS.ReportLaunchStep_ResourceDownloaded = function(resLoadResult, interruptReason)
  _Guard("ReportLaunchStep_ResourceDownloaded", function()
    _SendLaunchToLoginFlow(STEP_RESOURCE_DOWNLOADED, {
      ResLoadResult = resLoadResult or 0,
      InterruptReason = interruptReason or 0
    })
  end)
end

-- Original source @DirectLoginTracker_OS.lua, lines 1085-1089.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportLaunchStep_OpenLoginUI]
DirectLoginTracker_OS.ReportLaunchStep_OpenLoginUI = function()
  _Guard("ReportLaunchStep_OpenLoginUI", function()
    _SendLaunchToLoginFlow(STEP_OPEN_LOGIN_UI)
  end)
end

-- Original source @DirectLoginTracker_OS.lua, lines 1093-1097.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportLaunchStep_LoginSucc]
DirectLoginTracker_OS.ReportLaunchStep_LoginSucc = function()
  _Guard("ReportLaunchStep_LoginSucc", function()
    _SendLaunchToLoginFlow(STEP_LOGIN_SUCC)
  end)
end

-- Original source @DirectLoginTracker_OS.lua, lines 1101-1109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportLaunchStep_ResourceLoaded]
DirectLoginTracker_OS.ReportLaunchStep_ResourceLoaded = function()
  _Guard("ReportLaunchStep_ResourceLoaded", function()
    _SendLaunchToLoginFlow(STEP_RESOURCE_LOADED)
    local GPGameLoadingDelegates = import("GPGameLoadingDelegates").Get(GetGameInstance())
    if GPGameLoadingDelegates then
      GPGameLoadingDelegates.OnGPGameLoadingEnd:Remove(Tracker.ReportLaunchStep_ResourceLoaded, Tracker)
    end
  end)
end

-- Original source @DirectLoginTracker_OS.lua, lines 1113-1117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportLaunchStep_HallArrive]
DirectLoginTracker_OS.ReportLaunchStep_HallArrive = function()
  _Guard("ReportLaunchStep_HallArrive", function()
    _SendLaunchToLoginFlow(STEP_HALL_ARRIVE)
  end)
end

-- Original source @DirectLoginTracker_OS.lua, lines 1120-1124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportLaunchStep_ExitGame]
DirectLoginTracker_OS.ReportLaunchStep_ExitGame__L1120_1124 = function()
  _Guard("ReportLaunchStep_ExitGame", function()
    _SendLaunchToLoginFlow(STEP_EXITE_GAME)
  end)
end

return DirectLoginTracker_OS
