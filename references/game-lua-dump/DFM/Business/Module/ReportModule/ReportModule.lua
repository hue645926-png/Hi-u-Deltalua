-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReportModule.ReportModule
-- Debug sources: @ReportModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ReportModule = {}

-- Original source @ReportModule.lua, lines 19-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReportModule.ReportModule][string:OnInitModule]
ReportModule.OnInitModule = function(self)
end

-- Original source @ReportModule.lua, lines 31-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReportModule.ReportModule][string:OnDestroyModule]
ReportModule.OnDestroyModule = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @ReportModule.lua, lines 76-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReportModule.ReportModule][string:ReportPlayer]
ReportModule.ReportPlayer = function(self, playerInfo, reportScene, matchId, reportStr, matchTime, reportEntrance, gameMode, reportEndCall, sortTable)
  Module.ModuleSwitcher:ModuleOpenByCheck(SwitchSystemID.SwitchSyetemTssReport, UIName2ID.ReportMainPanel, nil, nil, nil, {playerInfo}, reportScene, matchId, reportStr, matchTime, reportEntrance, gameMode, reportEndCall, sortTable)
end

-- Original source @ReportModule.lua, lines 82-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReportModule.ReportModule][string:ReportPlayers]
ReportModule.ReportPlayers = function(self, playerTbl, reportScene, matchId, reportStr, matchTime, reportEntrance, gameMode, sortTable)
  Module.ModuleSwitcher:ModuleOpenByCheck(SwitchSystemID.SwitchSyetemTssReport, UIName2ID.ReportMainPanel, nil, nil, nil, playerTbl, reportScene, matchId, reportStr, matchTime, reportEntrance, gameMode, reportEndCall, sortTable)
end

-- Original source @ReportModule.lua, lines 87-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReportModule.ReportModule][string:ReportKillerPlayerDetail]
ReportModule.ReportKillerPlayerDetail = function(self, killerPlayerUin, killerPlayerName)
  local InGameController = require("DFM.YxFramework.Managers.GameFlow.InGameControl.InGameController")
  local EReportMode = import("EReportMode")
  local EDFMGamePlayMode = import("EDFMGamePlayMode")

  local function GetInGameController()
    return InGameController:Get()
  end

  local gameState = GetInGameController():GetGameState()
  if isinvalid(gameState) then
    return
  end
  local playerInfo = {
    player_id = killerPlayerUin,
    nick_name = killerPlayerName,
    player_type = Module.Report.Config.ReportPlayerType.Killer
  }
  local reportScene = 3
  local matchId = Server.MatchServer:GetDsRoomId()
  local reportStr = ""
  local matchTime = gameState.MatchInfo.MatchStartTimestamp
  local reportEntrance = ReportEntrance.ReportMeteriral
  local gameMode = EReportMode.None
  if gameState.DFMGamePlayerMode == EDFMGamePlayMode.GamePlayMode_Breakthrough or gameState.DFMGamePlayerMode == EDFMGamePlayMode.GamePlayMode_Conquest then
    gameMode = EReportMode.ReportMP
  elseif gameState.DFMGamePlayerMode == EDFMGamePlayMode.GamePlayMode_SOL or gameState.DFMGamePlayerMode == EDFMGamePlayMode.GamePlayMode_Raid then
    gameMode = EReportMode.ReportSOL
  end
  local reportEndCall
  Module.Report:ReportPlayer(playerInfo, reportScene, matchId, reportStr, matchTime, reportEntrance, gameMode, reportEndCall, {
    3,
    2,
    1
  })
end

-- Original source @ReportModule.lua, lines 123-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReportModule.ReportModule][string:ReportPlayerDetailIngame]
ReportModule.ReportPlayerDetailIngame = function(self, reportPlayerUin, reportPlayerName, reportType)
  local InGameController = require("DFM.YxFramework.Managers.GameFlow.InGameControl.InGameController")
  local EReportMode = import("EReportMode")
  local EDFMGamePlayMode = import("EDFMGamePlayMode")

  local function GetInGameController()
    return InGameController:Get()
  end

  local gameState = GetInGameController():GetGameState()
  if isinvalid(gameState) then
    return
  end
  local playerInfo = {
    player_id = reportPlayerUin,
    nick_name = reportPlayerName,
    player_type = Module.Report.Config.ReportPlayerType.Teammate
  }
  if reportType == 1 then
    playerInfo.player_type = Module.Report.Config.ReportPlayerType.Enemy
  end
  local reportScene = 3
  local matchId = Server.MatchServer:GetDsRoomId()
  local reportStr = ""
  local matchTime = gameState.MatchInfo.MatchStartTimestamp
  local reportEntrance = ReportEntrance.ReportMeteriral
  local gameMode = EReportMode.None
  if gameState.DFMGamePlayerMode == EDFMGamePlayMode.GamePlayMode_Breakthrough or gameState.DFMGamePlayerMode == EDFMGamePlayMode.GamePlayMode_Conquest then
    gameMode = EReportMode.ReportMP
  elseif gameState.DFMGamePlayerMode == EDFMGamePlayMode.GamePlayMode_SOL or gameState.DFMGamePlayerMode == EDFMGamePlayMode.GamePlayMode_Raid then
    gameMode = EReportMode.ReportSOL
  end
  local reportEndCall
  Module.Report:ReportPlayer(playerInfo, reportScene, matchId, reportStr, matchTime, reportEntrance, gameMode, reportEndCall, {
    3,
    2,
    1
  })
end

return ReportModule
