-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GCloudSDKModule.Logic.GameReportLogic
-- Debug sources: @GameReportLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GameReportLogic = {}

-- Original source @GameReportLogic.lua, lines 11-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.GameReportLogic][string:ReportEvent]
GameReportLogic.ReportEvent = function(event, params, channel, bbIsRealTime, extraJson)
  event = setdefault(event, "ReportNull")
  params = setdefault(params, {})
  channel = channel or ""
  bbIsRealTime = bbIsRealTime or false
  extraJson = extraJson or "{}"
  loginfo("GameReportLogic.ReportEvent", event, params, channel, bbIsRealTime, extraJson)
  if UGameReport.ReportEvent then
    UGameReport.ReportEvent(event, params, "", false, "{}")
  else
    logerror("ReportEvent error")
  end
end

-- Original source @GameReportLogic.lua, lines 27-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.GameReportLogic][string:GlobalReportEvent]
GameReportLogic.GlobalReportEvent = function(event, params, channel, bbIsRealTime, extraJson)
  if REGION_OVERSEAS and (PLATFORM_ANDROID or PLATFORM_IOS) then
    event = setdefault(event, "ReportNull")
    params = setdefault(params, {})
    channel = channel or ""
    bbIsRealTime = bbIsRealTime or false
    extraJson = extraJson or "{}"
    loginfo("GameReportLogic.GlobalReportEvent", event, params, channel, bbIsRealTime, extraJson)
    if UGameReport.ReportEvent then
      UGameReport.ReportEvent(event, params, channel, false, "{}")
    else
      logerror("GlobalReportEvent error")
    end
  end
end

-- Original source @GameReportLogic.lua, lines 47-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.GameReportLogic][string:ReportRevenue]
GameReportLogic.ReportRevenue = function(event, currency, revenueValue, params, channel, extraJson)
  if REGION_OVERSEAS and (PLATFORM_ANDROID or PLATFORM_IOS) then
    event = setdefault(event, "ReportNull")
    params = setdefault(params, {})
    channel = channel or ""
    extraJson = extraJson or "{}"
    loginfo("GameReportLogic.ReportRevenue", event, currency, revenueValue, params, channel, extraJson)
    if UGameReport.ReportRevenue then
      UGameReport.Get(GetGameInstance()):ReportRevenue(event, currency, revenueValue, params, channel, extraJson)
    else
      logerror("ReportRevenue error")
    end
  end
end

-- Original source @GameReportLogic.lua, lines 65-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.GameReportLogic][string:LuaReportLoginEvent]
GameReportLogic.LuaReportLoginEvent = function(params)
  params = setdefault(params, {})
  if UGameReport.ReportEvent then
    UGameReport.ReportEvent("MSDKReport_Event", params, "", false, "{}")
  else
    logerror("LuaReportLoginEvent lack of GameReportIns")
  end
end

-- Original source @GameReportLogic.lua, lines 74-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.GameReportLogic][string:ReportEventStep]
GameReportLogic.ReportEventStep = function(self, eventCatetory, flowId, status, code, msg, bForceNewID)
  local traceId = Module.GCloudSDK:GetTraceID(flowId, bForceNewID)
  logerror("GameReportLogic.ReportEventStep eventCatetory, flowId, status, code, msg, bForceNewID, traceId", eventCatetory, flowId, status, code, msg, bForceNewID, traceId)
  if eventCatetory == EReportCategoryName.Match or eventCatetory == EReportCategoryName.Reconnect then
    local dsIp, dsPort = Server.MatchServer:GetDsIpAndPort()
    if eventCatetory == EReportCategoryName.Match and flowId < EMatchFlow.PlayerJoinMatch or eventCatetory == EReportCategoryName.Reconnect and flowId < EReconnectFlow.DsLink then
      dsIp = ""
      dsPort = ""
    end
    local isTeam = 0
    local isCaptial = 0
    if Server.TeamServer:IsInTeamAndMultiPerson() then
      isTeam = 1
    end
    if Server.TeamServer:IsCaptial() then
      isCaptial = 1
    end
    local param = {
      TraceID = traceId,
      Code = code,
      Event = eventCatetory,
      FlowId = flowId,
      Msg = msg,
      Status = status,
      DsIp = dsIp,
      DsPort = dsPort,
      ChannelId = Server.SDKInfoServer:GetChannel(),
      ClientIp = Server.SDKInfoServer:GetClientIp(),
      IsCaptial = isCaptial,
      IsTeam = isTeam,
      ModeId = Server.ArmedForceServer:GetCurArmedForceMode(),
      PersonNum = Server.TeamServer:GetTeamNum(),
      DsRoomId = Server.MatchServer:GetDsRoomId()
    }
    LogAnalysisTool.DoSendPlayerMatchFlows(param)
  elseif eventCatetory == EReportCategoryName.Error then
    local param = {
      TraceID = traceId,
      ErrorCode = code,
      Type = flowId,
      ChannelId = Server.SDKInfoServer:GetChannel()
    }
    LogAnalysisTool.DoSendPlayerMatchError(param)
  end
end

return GameReportLogic
