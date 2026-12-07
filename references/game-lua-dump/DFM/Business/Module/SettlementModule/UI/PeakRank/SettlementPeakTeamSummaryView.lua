-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SettlementModule.UI.PeakRank.SettlementPeakTeamSummaryView
-- Debug sources: @SettlementPeakTeamSummaryView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SettlementPeakTeamSummaryView = {}

-- Original source @SettlementPeakTeamSummaryView.lua, lines 12-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SettlementPeakTeamSummaryView][string:Ctor]
SettlementPeakTeamSummaryView.Ctor = function(self)
end

-- Original source @SettlementPeakTeamSummaryView.lua, lines 20-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SettlementPeakTeamSummaryView][string:BuildTeamsInfo]
SettlementPeakTeamSummaryView.BuildTeamsInfo = function(recordRes)
  loginfo("SettlementPeakTeamSummaryView.BuildTeamsInfo")
  local scoreboard = recordRes.peak_scoreboard or {}
  local teamRecords = scoreboard.team_record or {}
  local myPlayerId = Server.AccountServer:GetPlayerId()
  local teamSizeMap = {}
  local myTeamID = 1
  for _, record in ipairs(recordRes.player_record or {}) do
    local tid = record.team_id or 0
    teamSizeMap[tid] = (teamSizeMap[tid] or 0) + 1
    if record.player_id == myPlayerId then
      myTeamID = tid
    end
  end
  local heightMode = SettlementPeakGraphDetailTeamSelect.GetHeightModeForTeamCount(#teamRecords)
  local teamsInfo = {}
  for _, teamRec in ipairs(teamRecords) do
    local teamId = teamRec.team_id
    local teamName, teamColor = SettlementUtil.GetSOLPeakRankTeamInfo(teamId)
    teamsInfo[teamId] = {
      teamRank = teamRec.rank,
      color = teamColor,
      teamName = teamName,
      score = teamRec.score,
      teamSize = teamSizeMap[teamId] or 0,
      isMyTeam = teamId == myTeamID,
      heightMode = heightMode
    }
  end
  return teamsInfo, myTeamID
end

-- Original source @SettlementPeakTeamSummaryView.lua, lines 63-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SettlementPeakTeamSummaryView][string:OnInitExtraData]
SettlementPeakTeamSummaryView.OnInitExtraData = function(self, recordRes, settlementData, reviewCur, reviewTotal)
  loginfo("SettlementPeakTeamSummaryView.OnInitExtraData recordRes=", tostring(recordRes ~= nil), "settlementData=", tostring(settlementData ~= nil), "reviewCur=", tostring(reviewCur), "reviewTotal=", tostring(reviewTotal))
  if not recordRes then
    logwarning("SettlementPeakTeamSummaryView.OnInitExtraData recordRes is nil, using mock data")
    local SettlementDataMockingSOL = require("DFM.Business.Module.SettlementModule.SettlementData.Mocking.SettlementDataMockingSOL")
    local full = SettlementDataMockingSOL.GenerateFullPeakRankMockData()
    recordRes = full.recordRes
    reviewCur = reviewCur or 1
    reviewTotal = reviewTotal or 1
  end
  self._recordRes = recordRes
  self._reviewCur = reviewCur
  self._reviewTotal = reviewTotal
  if settlementData then
    local matchInfo = settlementData:GetMatchInfo()
    local mapName = Module.GameMode:GetShortMapNameByMatchModeId(matchInfo.mode_info.match_mode_id)
    local modeName = Module.GameMode:GetModeNameByMatchModeId(matchInfo.mode_info.match_mode_id)
    local Loc = Module.Settlement.Config.Loc
    self._mapAndMode = StringUtil.FTextFormat(Loc.SOLPeakMapAndModeFmt, {map = mapName, mode = modeName})
    self._matchStartTime = TimeUtil.TransTimestamp2MMDDHHMMStr(matchInfo.start_time)
  else
    self._mapAndMode = ""
    self._matchStartTime = ""
  end
  local scoreboard = recordRes.peak_scoreboard or {}
  local scoreTrend = scoreboard.score_trend
  local teamsInfo, myTeamID = SettlementPeakTeamSummaryView.BuildTeamsInfo(recordRes)
  self._teamsInfo = teamsInfo
  self._myTeamID = myTeamID
  local resultListUIData = {
    teams = SettlementPeakRankResultList.ParseData(self._recordRes),
    mapAndModeText = self._mapAndMode,
    matchStartTime = self._matchStartTime,
    reviewCur = self._reviewCur,
    reviewTotal = self._reviewTotal
  }
  local graphUIData = {
    scoreTrend = scoreTrend,
    teamsInfo = self._teamsInfo,
    myTeamID = self._myTeamID,
    mapAndModeText = self._mapAndMode,
    matchStartTime = self._matchStartTime,
    reviewCur = self._reviewCur,
    reviewTotal = self._reviewTotal
  }
  local tabInfos = {
    {
      tabName = "队伍统计",
      tabUIID = UIName2ID.SettlementPeakRankResultList,
      switchMethod = "showhide",
      tabUIExtraParams = {resultListUIData},
      fPostOpenTab = function(tabUI)
        tabUI:SetFocus()
      end
    },
    {
      tabName = "排名趋势",
      tabUIID = UIName2ID.SettlementPeakGraphView,
      switchMethod = "showhide",
      tabUIExtraParams = {graphUIData},
      fPostOpenTab = function(tabUI)
        tabUI:SetFocus()
      end
    }
  }
  SettlementPopCommonPaged.OnInitExtraData(self, tabInfos, 1, true)
end

return SettlementPeakTeamSummaryView
