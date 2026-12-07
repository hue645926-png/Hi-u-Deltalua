-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.NetworkBusinessModule.Logic.NetworkBusinessLogic
-- Debug sources: @NetworkBusinessLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local NetworkBusinessLogic = {}

-- Original source @NetworkBusinessLogic.lua, lines 12-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.Logic.NetworkBusinessLogic][string:OnInitModule]
NetworkBusinessLogic.OnInitModule = function()
end

-- Original source @NetworkBusinessLogic.lua, lines 20-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.Logic.NetworkBusinessLogic][string:GetCurrentNetworkStatus]
NetworkBusinessLogic.GetCurrentNetworkStatus = function()
  local GameConnectManagerIns = DFMGameConnect.Get(GetGameInstance())
  local latency = setdefault(GameConnectManagerIns:GetRTT(), 1) / 1000
  local realPing = math.ceil(math.sqrt(latency * 40))
  local networkLevel = 1
  if 120 < realPing then
    networkLevel = 3
  elseif 60 < realPing and realPing <= 120 then
    networkLevel = 2
  elseif 0 < realPing and realPing <= 60 then
    networkLevel = 1
  end
  return networkLevel, realPing
end

-- Original source @NetworkBusinessLogic.lua, lines 36-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.Logic.NetworkBusinessLogic][string:GetCurrentNetworkStatusXunYou]
NetworkBusinessLogic.GetCurrentNetworkStatusXunYou = function()
  local realPing = Module.NetworkBusiness.Field:GetLowestIdcRtt()
  local networkLevel = 1
  if 150 < realPing then
    networkLevel = 3
  elseif 90 < realPing and realPing <= 150 then
    networkLevel = 2
  elseif 0 < realPing and realPing <= 90 then
    networkLevel = 1
  end
  return networkLevel, realPing
end

-- Original source @NetworkBusinessLogic.lua, lines 49-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.Logic.NetworkBusinessLogic][string:ReportXunYouTLog]
NetworkBusinessLogic.ReportXunYouTLog = function()
  local eventID = 1
  local downloadState = 0
  local result = 0
  local curNetDelay = 0
  local speedNetDelay = 0
  if Module.NetworkBusiness.Field:GetTipsDone() == true then
    eventID = 2
  end
  if IXunYou then
    local xunyou = IXunYou.GetXunYou()
    if xunyou and xunyou:IsXunyouInstalled(Module.NetworkBusiness.Config.XunYouID) then
      downloadState = 1
      result = 1
    end
  end
  local networkLevel, realPing = Module.NetworkBusiness:GetCurrentNetworkStatus()
  if realPing then
    speedNetDelay = realPing
  end
  curNetDelay = Module.NetworkBusiness.Field:GetNetDelay()
  logerror("[NetworkBusinessLogic][ReportXunYouTLog] eventID: %d, downloadState: %d, result: %d, curNetDelay: %d, speedNetDelay: %d", eventID, downloadState, result, curNetDelay, speedNetDelay)
  LogAnalysisTool.DoSendXunYouState(eventID, curNetDelay, downloadState, result, speedNetDelay)
end

return NetworkBusinessLogic
