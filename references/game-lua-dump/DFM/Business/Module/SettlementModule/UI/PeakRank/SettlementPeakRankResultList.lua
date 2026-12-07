-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SettlementModule.UI.PeakRank.SettlementPeakRankResultList
-- Debug sources: @SettlementPeakRankResultList.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SettlementPeakRankResultList = {}

-- Original source @SettlementPeakRankResultList.lua, lines 13-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SettlementPeakRankResultList][string:Ctor]
SettlementPeakRankResultList.Ctor = function(self)
  loginfo("SettlementPeakRankResultList:Ctor")
  self._wtScrollBox = self:Wnd("DFScrollBox_1", UIWidgetBase)
  self._wtMapAndModeName = self:Wnd("DFTextBlock_5", UITextBlock)
  self._wtMatchStartTime = self:Wnd("DFTextBlock_6", UITextBlock)
  self._wtReviewSequence = self:Wnd("DFTextBlock_7", UITextBlock)
  self._weakTeamWidgets = {}
  if IsHD() then
    self._navMgr = NavigationAgent.Create(self)
  end
end

-- Original source @SettlementPeakRankResultList.lua, lines 28-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SettlementPeakRankResultList][string:OnClose]
SettlementPeakRankResultList.OnClose = function(self)
  loginfo("SettlementPeakRankResultList.OnClose")
  Facade.UIManager:ClearAllSubUI(self)
end

-- Original source @SettlementPeakRankResultList.lua, lines 38-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SettlementPeakRankResultList][string:SetMatchInfo]
SettlementPeakRankResultList.SetMatchInfo = function(self, mapAndMode, matchStartTime, reviewCur, reviewTotal)
  local Loc = Module.Settlement.Config.Loc
  self._wtMapAndModeName:SetText(mapAndMode or "")
  self._wtMatchStartTime:SetText(matchStartTime or "")
  if reviewCur and reviewTotal then
    self._wtReviewSequence:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._wtReviewSequence:SetText(StringUtil.FTextFormat(Loc.SOLPeakReviewCount, {cur = reviewCur, total = reviewTotal}))
  else
    self._wtReviewSequence:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @SettlementPeakRankResultList.lua, lines 51-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SettlementPeakRankResultList][string:OnInitExtraData]
SettlementPeakRankResultList.OnInitExtraData = function(self, uiData)
  loginfo("SettlementPeakRankResultList.OnInitExtraData teamsCount=", tostring(uiData and uiData.teams and #uiData.teams or 0))
  self._uiData = uiData
end

-- Original source @SettlementPeakRankResultList.lua, lines 60-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SettlementPeakRankResultList][string:ParseData]
SettlementPeakRankResultList.ParseData = function(recordSrc)
  local scoreboard = recordSrc.peak_scoreboard
  if not scoreboard then
    logwarning("SettlementPeakRankResultList.ParseData peak_scoreboard is nil")
    return {}
  end
  local teamRecords = scoreboard.team_record or {}
  local teamPlayerMap = {}
  for _, record in ipairs(recordSrc.player_record or {}) do
    local tid = record.team_id or 0
    if not teamPlayerMap[tid] then
      teamPlayerMap[tid] = {}
    end
    teamPlayerMap[tid][#teamPlayerMap[tid] + 1] = record
  end
  local totalTeams = #teamRecords
  local myPlayerId = Server.AccountServer:GetPlayerId()
  local result = {}
  for _, teamRec in ipairs(teamRecords) do
    local teamId = teamRec.team_id
    local isSelf = false
    local teamKills = 0
    local teamPlayTime = 0
    local memberInfo = {}
    for _, record in ipairs(teamPlayerMap[teamId] or {}) do
      if record.player_id == myPlayerId then
        isSelf = true
      end
      local solData = record.sol_data or {}
      local kill = solData.killPlayer or 0
      local revive = solData.rescue or 0
      local beenRevived = solData.revive or 0
      local playTime = record.game_time or 0
      teamKills = teamKills + kill
      teamPlayTime = math.max(teamPlayTime, playTime)
      memberInfo[#memberInfo + 1] = {
        playerId = record.player_id or 0,
        result = record.game_result or EGspPlayerResultType.kGspPlayerResultEscaped,
        nickName = record.nick or "",
        propertyValue = record.collection_price or 0,
        heroId = solData.hero_id or 0,
        kill = kill,
        reviveTeammate = revive,
        beenRevived = beenRevived,
        playTime = playTime,
        achievements = record.achievements or {}
      }
    end
    local teamName, teamColor = SettlementUtil.GetSOLPeakRankTeamInfo(teamId)
    result[#result + 1] = {
      rank = teamRec.rank,
      teamColor = teamColor,
      name = teamName,
      score = teamRec.score,
      kills = teamKills,
      playTime = teamPlayTime,
      hasBrick = false,
      totalTeams = totalTeams,
      memberInfo = memberInfo,
      isSelf = isSelf
    }
  end
  table.sort(result, function(a, b)
    return (a.rank or 0) < (b.rank or 0)
  end)
  return result
end

-- Original source @SettlementPeakRankResultList.lua, lines 144-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SettlementPeakRankResultList][string:_MockData]
SettlementPeakRankResultList.MockData = function()
  local full = SettlementDataMockingSOL.GenerateFullPeakRankMockData()
  return {
    teams = SettlementPeakRankResultList.ParseData(full.recordRes),
    mapAndModeText = "MapName",
    reviewCur = nil,
    reviewTotal = nil
  }
end

-- Original source @SettlementPeakRankResultList.lua, lines 155-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SettlementPeakRankResultList][string:SetData]
SettlementPeakRankResultList.SetData = function(self, data)
  loginfo("SettlementPeakRankResultList.SetData teamCount=", tostring(#data))
  Facade.UIManager:RemoveSubUIByParent(self, self._wtScrollBox)
  self._weakTeamWidgets = {}
  for i, teamData in ipairs(data) do
    local weakWidget = Facade.UIManager:AddSubUI(self, UIName2ID.SettlementPeakTeamResult, self._wtScrollBox)
    local teamWidget = getfromweak(weakWidget)
    if not teamWidget then
      logerror("SettlementPeakRankResultList:SetData teamWidget is nil")
      return
    end
    teamWidget:SetPostExpanded(CreateCallBack(self._OnTeamExpanded, self))
    teamWidget:SetData(teamData)
    self._weakTeamWidgets[i] = weakWidget
  end
end

-- Original source @SettlementPeakRankResultList.lua, lines 176-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SettlementPeakRankResultList][string:_OnTeamExpanded]
SettlementPeakRankResultList.OnTeamExpanded = function(self, signalWidget)
  for i, weakWidget in ipairs(self._weakTeamWidgets) do
    local teamWidget = getfromweak(weakWidget)
    if signalWidget == teamWidget then
    elseif teamWidget then
      teamWidget:SetExpanded(false)
    end
  end
end

-- Original source @SettlementPeakRankResultList.lua, lines 187-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SettlementPeakRankResultList][string:OnShowBegin]
SettlementPeakRankResultList.OnShowBegin = function(self)
  loginfo("SettlementPeakRankResultList.OnShowBegin")
  local uiData = self._uiData or SettlementPeakRankResultList._MockData()
  self:SetMatchInfo(uiData.mapAndModeText, uiData.matchStartTime, uiData.reviewCur, uiData.reviewTotal)
  self:SetData(uiData.teams)
  if IsHD() then
    self._navMgr:CreateGroup({
      id = "MainList",
      rootWidget = self._wtScrollBox,
      scrollRecipient = self._wtScrollBox,
      members = {
        self._wtScrollBox
      },
      bStack = true,
      bShowSelector = true
    })
  end
end

-- Original source @SettlementPeakRankResultList.lua, lines 205-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SettlementPeakRankResultList][string:OnHideBegin]
SettlementPeakRankResultList.OnHideBegin = function(self)
  loginfo("SettlementPeakRankResultList.OnHideBegin")
  if IsHD() then
    self._navMgr:RemoveAllGroups()
  end
end

-- Original source @SettlementPeakRankResultList.lua, lines 212-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SettlementPeakRankResultList][string:SetFocus]
SettlementPeakRankResultList.SetFocus = function(self)
  if IsHD() then
    self._navMgr:FocusGroup("MainList")
  end
end

return SettlementPeakRankResultList
