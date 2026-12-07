-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SettlementModule.SettlementData.SettlementDataTDM
-- Debug sources: @SettlementDataTDM.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SettlementDataTDM = {}

-- Original source @SettlementDataTDM.lua, lines 8-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataTDM][string:New]
SettlementDataTDM.New = function(protoData)
  local success, obj = pcall(function()
    return SettlementDataTDM:NewIns(protoData)
  end)
  if success then
    return obj
  end
  logerror("SettlementDataTDM.New failed ", obj)
end

-- Original source @SettlementDataTDM.lua, lines 16-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataTDM][string:Cast]
SettlementDataTDM.Cast = function(settlementDataAny)
  if not settlementDataAny then
    return
  end
  if settlementDataAny._type == ESettlementNtf.SNTF_TDM then
    return settlementDataAny
  end
end

-- Original source @SettlementDataTDM.lua, lines 23-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataTDM][string:Ctor]
SettlementDataTDM.Ctor = function(self, protoData)
  self._type = ESettlementNtf.SNTF_TDM
  self.protoData = protoData
  self._cache = {}
  self:BuildCache()
end

-- Original source @SettlementDataTDM.lua, lines 31-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataTDM][string:BuildCache]
SettlementDataTDM.BuildCache = function(self)
  self._cache = {}
  local myId = Server.RoleInfoServer.playerId
  assert(myId)
  local tdm_data = self.protoData.tdm_data
  self._cache.campMap_color = Table.IndexMap(tdm_data.camp_list, "color")
  local allTeams = Table.FlattenByPath(tdm_data, FLATTEN("camp_list"), FLATTEN("team_list"))
  self._cache.teamMap_id = Table.IndexMap(allTeams, "team_id")
  local teamRankMap = {}
  for _, team in ipairs(allTeams) do
    teamRankMap[team.team_id] = team.team_rank
  end
  self._cache.teamRankMap_id = teamRankMap
  local allPlayers = Table.FlattenArrayByPath(allTeams, FLATTEN("player_list"))
  self._cache.playerMap_id = Table.IndexMap(allPlayers, "player_id")
  local teamToCamp = {}
  for color, camp in pairs(self._cache.campMap_color) do
    for _, team in ipairs(camp.team_list) do
      teamToCamp[team.team_id] = color
    end
  end
  self._cache.teamIdToCampColor = teamToCamp
  local playerToTeam = {}
  for _, team in ipairs(allTeams) do
    for _, player in ipairs(team.player_list) do
      playerToTeam[player.player_id] = team.team_id
    end
  end
  self._cache.playerIdToTeamId = playerToTeam
  self._cache.myCamp = self._cache.campMap_color[tdm_data.my_color]
  self._cache.myTeam = self._cache.teamMap_id[self._cache.playerIdToTeamId[myId]]
  self._cache.myPlayer = self._cache.playerMap_id[myId]
  self._cache.myResult = self._cache.myCamp and self._cache.myCamp.is_winner or nil
  local _, winnerCamp = Filter.FirstMatch(tdm_data.camp_list, Filter.FieldEq("is_winner", 1))
  self._cache.winnerCamp = winnerCamp
end

-- Original source @SettlementDataTDM.lua, lines 85-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataTDM][string:_InternalPlayerIsAI]
SettlementDataTDM.InternalPlayerIsAI = function(self, playerId)
  local player = self._cache.playerMap_id[playerId]
  if not player then
    return
  end
  if player.basic_info.game_nick ~= "" then
    return false, player.basic_info.game_nick
  end
  return true, player.ai_info.game_nick
end

-- Original source @SettlementDataTDM.lua, lines 96-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataTDM][string:PlayerIsAI]
SettlementDataTDM.PlayerIsAI = function(self, playerId)
  local isAI = self:_InternalPlayerIsAI(playerId)
  return isAI
end

-- Original source @SettlementDataTDM.lua, lines 101-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataTDM][string:PlayerNickName]
SettlementDataTDM.PlayerNickName = function(self, playerId)
  local isAI, nickName = self:_InternalPlayerIsAI(playerId)
  return nickName
end

-- Original source @SettlementDataTDM.lua, lines 107-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataTDM][string:TDMData]
SettlementDataTDM.TDMData = function(self)
  return self.protoData.tdm_data
end

-- Original source @SettlementDataTDM.lua, lines 112-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataTDM][string:TeamPlayerList]
SettlementDataTDM.TeamPlayerList = function(self, teamId)
  local team = self._cache.teamMap_id[teamId]
  if not team then
    return
  end
  return team.player_list
end

-- Original source @SettlementDataTDM.lua, lines 119-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataTDM][string:TeamRank]
SettlementDataTDM.TeamRank = function(self, teamId)
  return self._cache.teamRankMap_id[teamId]
end

-- Original source @SettlementDataTDM.lua, lines 124-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataTDM][string:PlayerInfo]
SettlementDataTDM.PlayerInfo = function(self, playerId)
  return self._cache.playerMap_id[playerId]
end

-- Original source @SettlementDataTDM.lua, lines 129-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataTDM][string:MyResult]
SettlementDataTDM.MyResult = function(self)
  return self._cache.myResult
end

-- Original source @SettlementDataTDM.lua, lines 135-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataTDM][string:IsLeave]
SettlementDataTDM.IsLeave = function(self)
  local myPlayer = self._cache.myPlayer
  if not myPlayer then
    return nil
  end
  return myPlayer.leave == true
end

-- Original source @SettlementDataTDM.lua, lines 142-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataTDM][string:HasWinnerCamp]
SettlementDataTDM.HasWinnerCamp = function(self)
  return self._cache.winnerCamp
end

-- Original source @SettlementDataTDM.lua, lines 148-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataTDM][string:IsHumanMachineRoom]
SettlementDataTDM.IsHumanMachineRoom = function(self)
  local matchInfo = self.protoData.match_info
  if not matchInfo or not matchInfo.mode_info then
    return nil
  end
  return matchInfo.mode_info.game_rule == MatchGameRule.TDMHumanMachineGameRule
end

-- Original source @SettlementDataTDM.lua, lines 156-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataTDM][string:IsCommanderGame]
SettlementDataTDM.IsCommanderGame = function(self)
  local matchInfo = self.protoData.match_info
  if not matchInfo or not matchInfo.mode_info then
    return nil
  end
  return matchInfo.mode_info.game_rule == MatchGameRule.TDMCommanderGameRule
end

-- Original source @SettlementDataTDM.lua, lines 163-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataTDM][string:GetMatchInfo]
SettlementDataTDM.GetMatchInfo = function(self)
  return self.protoData.match_info
end

-- Original source @SettlementDataTDM.lua, lines 168-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataTDM][string:GetMapID]
SettlementDataTDM.GetMapID = function(self)
  local matchInfo = self:GetMatchInfo()
  return matchInfo and matchInfo.mode_info and matchInfo.mode_info.map_id
end

-- Original source @SettlementDataTDM.lua, lines 175-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataTDM][string:IsTacticalConquestEvolution]
SettlementDataTDM.IsTacticalConquestEvolution = function(self)
  local matchInfo = self.protoData.match_info
  if not matchInfo or not matchInfo.mode_info then
    return nil
  end
  local subMode = matchInfo.mode_info.sub_mode
  return subMode == MatchSubMode.TDMReserve13 or subMode == MatchSubMode.TDMReserve16 or subMode == MatchSubMode.TDMReserve19 or subMode == MatchSubMode.TDMReserve20
end

-- Original source @SettlementDataTDM.lua, lines 186-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataTDM][string:ActivityData]
SettlementDataTDM.ActivityData = function(self)
  local matchInfo = self.protoData.match_info
  if not matchInfo then
    return nil
  end
  return matchInfo.activity_data
end

-- Original source @SettlementDataTDM.lua, lines 193-199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataTDM][string:TeamPlayerMap]
SettlementDataTDM.TeamPlayerMap = function(self)
  local result = {}
  for _, team in pairs(self._cache.teamMap_id) do
    result[team.team_id] = team.player_list
  end
  return result
end

-- Original source @SettlementDataTDM.lua, lines 202-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataTDM][string:PlayerMap]
SettlementDataTDM.PlayerMap = function(self)
  return self._cache.playerMap_id
end

-- Original source @SettlementDataTDM.lua, lines 208-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataTDM][string:IsRankedMatch]
SettlementDataTDM.IsRankedMatch = function(self)
  local tdmData = self.protoData.tdm_data
  if not tdmData then
    return nil
  end
  return tdmData.is_ranked_match
end

-- Original source @SettlementDataTDM.lua, lines 216-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataTDM][string:CommanderScore]
SettlementDataTDM.CommanderScore = function(self)
  local tdmData = self.protoData.tdm_data
  if not tdmData then
    return nil
  end
  return tdmData.commander_score
end

-- Original source @SettlementDataTDM.lua, lines 225-239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataTDM][string:MandelBrickItemId]
SettlementDataTDM.MandelBrickItemId = function(self)
  local tdmData = self.protoData.tdm_data
  if not tdmData then
    return nil
  end
  if tdmData.tdm_point_weight_list and #tdmData.tdm_point_weight_list ~= 0 then
    for _, value in pairs(tdmData.tdm_point_weight_list) do
      if value.rule_id == 1 and value.is_award_succ and value.drop_item_id and value.drop_item_id ~= 0 then
        return value.drop_item_id
      end
    end
  end
  if tdmData.drop_mantel_brick_id and tdmData.drop_mantel_brick_id ~= 0 then
    return tdmData.drop_mantel_brick_id
  end
  return nil
end

-- Original source @SettlementDataTDM.lua, lines 242-259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataTDM][string:IsInMVPTeam]
SettlementDataTDM.IsInMVPTeam = function(self)
  local myId = Server.RoleInfoServer.playerId
  local winnerCamp = self._cache.winnerCamp
  if not winnerCamp or not myId then
    return false
  end
  local tdm_data = self.protoData.tdm_data
  if not tdm_data or tdm_data.my_color ~= winnerCamp.color then
    return false
  end
  for _, team in pairs(winnerCamp.team_list) do
    if team.team_rank == 1 then
      for _, player in pairs(team.player_list) do
        if player.player_id == myId then
          return true
        end
      end
    end
  end
  return false
end

return SettlementDataTDM
