-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SettlementModule.Logic.RankInfoUtil
-- Debug sources: @RankInfoUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RankInfoUtil = {}

-- Original source @RankInfoUtil.lua, lines 7-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.Logic.RankInfoUtil][string:GetPeakTeamRankText]
RankInfoUtil.GetPeakTeamRankText = function(rankScore)
  local minorData = Module.Ranking:GetPeakMinorDataByScore(rankScore)
  if not minorData then
    return Module.Ranking.Config.Loc.NoneLevel
  end
  local rankName = minorData.RankName
  if minorData.StarsDivided == -1 then
    local stars = Module.Ranking:GetPeakStarNumByScore(rankScore)
    return StringUtil.PluralTextFormat(Module.Ranking.Config.Loc.NameWithStar, {levelName = rankName, starNum = stars})
  end
  return rankName
end

-- Original source @RankInfoUtil.lua, lines 24-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.Logic.RankInfoUtil][string:BuildPeakTeamMaxScoreMap]
RankInfoUtil.BuildPeakTeamMaxScoreMap = function(killArray)
  local teamMaxScoreMap = {}
  for _, entry in pairs(killArray) do
    local isPlayer = entry.enemy_type == EGspEnemyType.kGspEnemyTypePlayer or entry.enemy_type == EGspEnemyType.kGspEnemyTypePlayerAI
    local isPlayerAi = entry.enemy_type == EGspEnemyType.kGspEnemyTypePlayerAI
    if isPlayer and entry.player and entry.player.team_seqno then
      local teamSeqNo = entry.player.team_seqno
      local rankScore = isPlayerAi and entry.ai.rank_match_score or entry.player.rank_match_score
      if rankScore and 0 < rankScore then
        local prev = teamMaxScoreMap[teamSeqNo]
        if not prev or rankScore > prev then
          teamMaxScoreMap[teamSeqNo] = rankScore
        end
      end
    end
  end
  return teamMaxScoreMap
end

-- Original source @RankInfoUtil.lua, lines 50-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.Logic.RankInfoUtil][string:BuildPeakTeamDataMap]
RankInfoUtil.BuildPeakTeamDataMap = function(killArray)
  local teamMaxScoreMap = RankInfoUtil.BuildPeakTeamMaxScoreMap(killArray)
  local teamDataMap = {}
  for teamSeqNo, rankScore in pairs(teamMaxScoreMap) do
    teamDataMap[teamSeqNo] = {
      teamText = string.format("%s%s", Module.Settlement.Config.Loc.TabNameTeam, tostring(teamSeqNo)),
      rankText = RankInfoUtil.GetPeakTeamRankText(rankScore)
    }
  end
  return teamDataMap
end

-- Original source @RankInfoUtil.lua, lines 66-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.Logic.RankInfoUtil][string:BuildPeakTeamRankTextMap]
RankInfoUtil.BuildPeakTeamRankTextMap = function(killArray)
  local teamMaxScoreMap = RankInfoUtil.BuildPeakTeamMaxScoreMap(killArray)
  local teamRankTextMap = {}
  for teamSeqNo, rankScore in pairs(teamMaxScoreMap) do
    teamRankTextMap[teamSeqNo] = RankInfoUtil.GetPeakTeamRankText(rankScore)
  end
  return teamRankTextMap
end

-- Original source @RankInfoUtil.lua, lines 80-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.Logic.RankInfoUtil][string:GetPeakStarScoreProgress]
RankInfoUtil.GetPeakStarScoreProgress = function(rankScore)
  local minorData = Module.Ranking:GetPeakMinorDataByScore(rankScore)
  if not minorData then
    return 0, 1
  end
  local scoreOver = rankScore - minorData.MinScore
  if minorData.StarsDivided == -1 then
    local rankConstant = Module.Ranking:GetPeakRankConstantByKey("MagicStars")
    return scoreOver % rankConstant, rankConstant
  else
    local starNum = Module.Ranking:GetPeakStarNumByScore(rankScore) or 1
    local scoreAverage = math.ceil((minorData.MaxScore - minorData.MinScore) / minorData.StarsDivided)
    return scoreOver - (starNum - 1) * scoreAverage, scoreAverage
  end
end

return RankInfoUtil
