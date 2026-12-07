-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOL
-- Debug sources: @SettlementDataSOL.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SettlementDataSOL = {}

-- Original source @SettlementDataSOL.lua, lines 6-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOL][string:New]
SettlementDataSOL.New = function(protoData)
  local success, obj = pcall(function()
    return SettlementDataSOL:NewIns(protoData)
  end)
  if success then
    return obj
  end
  logerror("SettlementDataSOL.New failed ", obj)
end

-- Original source @SettlementDataSOL.lua, lines 14-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOL][string:Cast]
SettlementDataSOL.Cast = function(settlementDataAny)
  if not settlementDataAny then
    return
  end
  if settlementDataAny._type == ESettlementNtf.SNTF_SOL or settlementDataAny._type == ESettlementNtf.SNTF_SOLChallenge then
    return settlementDataAny
  end
end

-- Original source @SettlementDataSOL.lua, lines 23-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOL][string:Ctor]
SettlementDataSOL.Ctor = function(self, protoData)
  self._type = ESettlementNtf.SNTF_SOL
  self.protoData = protoData
  self._cache = {}
  self:BuildCache()
end

-- Original source @SettlementDataSOL.lua, lines 31-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOL][string:BuildCache]
SettlementDataSOL.BuildCache = function(self)
  self._cache = {}
  self._cache.matchInfo = self.protoData.match_info
  self._cache.playerInfo = self.protoData.player
  self._cache.teammateArray = self.protoData.teammate_array
  self._cache.teamInfo = self.protoData.team_info
  self._cache.timestamp = os.time()
  self._cache.effectiveSubStatus = nil
  local playerInfo = self._cache.playerInfo
  if playerInfo.type == EGspPlayerGameStatusType.kGspPlayerGameStatusTypePlaying then
    self._cache.effectiveSubStatus = playerInfo.playing
  elseif playerInfo.type == EGspPlayerGameStatusType.kGspPlayerGameStatusTypeEndGame then
    self._cache.effectiveSubStatus = playerInfo.end_game
  elseif playerInfo.type == EGspPlayerGameStatusType.kGspPlayerGameStatusTypeQuitGame then
    self._cache.effectiveSubStatus = playerInfo.quit_game
  else
    assert(false)
  end
  self._cache.gameModeCategory = self:_CacheSubModeCategory()
end

-- Original source @SettlementDataSOL.lua, lines 66-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOL][string:GetMatchInfo]
SettlementDataSOL.GetMatchInfo = function(self)
  return self._cache.matchInfo
end

-- Original source @SettlementDataSOL.lua, lines 71-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOL][string:GetMapID]
SettlementDataSOL.GetMapID = function(self)
  local matchInfo = self:GetMatchInfo()
  return matchInfo and matchInfo.mode_info and matchInfo.mode_info.map_id
end

-- Original source @SettlementDataSOL.lua, lines 77-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOL][string:PlayerInfo]
SettlementDataSOL.PlayerInfo = function(self)
  return self._cache.playerInfo
end

-- Original source @SettlementDataSOL.lua, lines 82-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOL][string:Timestamp]
SettlementDataSOL.Timestamp = function(self)
  return self._cache.timestamp
end

-- Original source @SettlementDataSOL.lua, lines 87-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOL][string:TeammateArray]
SettlementDataSOL.TeammateArray = function(self)
  return self._cache.teammateArray
end

-- Original source @SettlementDataSOL.lua, lines 92-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOL][string:TeamInfo]
SettlementDataSOL.TeamInfo = function(self)
  return self._cache.teamInfo
end

-- Original source @SettlementDataSOL.lua, lines 97-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOL][string:EndGameType]
SettlementDataSOL.EndGameType = function(self)
  local playerInfo = self._cache.playerInfo
  if not playerInfo then
    return
  end
  return playerInfo.type
end

-- Original source @SettlementDataSOL.lua, lines 104-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOL][string:EndGameInfo]
SettlementDataSOL.EndGameInfo = function(self)
  local playerInfo = self._cache.playerInfo
  if not playerInfo then
    return
  end
  return playerInfo.end_game
end

-- Original source @SettlementDataSOL.lua, lines 111-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOL][string:CarryOutHealthList]
SettlementDataSOL.CarryOutHealthList = function(self)
  local playerInfo = self._cache.playerInfo
  if not playerInfo or not playerInfo.end_game then
    return
  end
  if playerInfo.type ~= EGspPlayerGameStatusType.kGspPlayerGameStatusTypeEndGame then
    return
  end
  return playerInfo.end_game.carry_out_health_list
end

-- Original source @SettlementDataSOL.lua, lines 119-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOL][string:IsGuide]
SettlementDataSOL.IsGuide = function(self)
  local matchInfo = self._cache.matchInfo
  if not matchInfo then
    return
  end
  return matchInfo.match_type == EDSMatchType.kDSMatchTypeBackPlayerGuide2 or matchInfo.match_type == EDSMatchType.kDSMatchTypeGuide
end

-- Original source @SettlementDataSOL.lua, lines 128-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOL][string:IsRankShieldTriggered]
SettlementDataSOL.IsRankShieldTriggered = function(self)
  local playerInfo = self._cache.playerInfo
  if not playerInfo then
    return
  end
  return playerInfo.trigger_rank_shield == true
end

-- Original source @SettlementDataSOL.lua, lines 135-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOL][string:IsEscaped]
SettlementDataSOL.IsEscaped = function(self)
  local playerInfo = self._cache.playerInfo
  if not playerInfo then
    return nil
  end
  return playerInfo.result == EGspPlayerResultType.kGspPlayerResultEscaped
end

-- Original source @SettlementDataSOL.lua, lines 143-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOL][string:EscapeResultType]
SettlementDataSOL.EscapeResultType = function(self)
  local playerInfo = self._cache.playerInfo
  if not playerInfo then
    return nil
  end
  return playerInfo.result
end

-- Original source @SettlementDataSOL.lua, lines 150-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOL][string:IsRankedMatch]
SettlementDataSOL.IsRankedMatch = function(self)
  local playerInfo = self._cache.playerInfo
  if not playerInfo then
    return nil
  end
  return playerInfo.is_ranked_match
end

-- Original source @SettlementDataSOL.lua, lines 158-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOL][string:UnlockMpGuns]
SettlementDataSOL.UnlockMpGuns = function(self)
  local playerInfo = self._cache.playerInfo
  if not playerInfo then
    return nil
  end
  local guns = playerInfo.unlock_mp_guns
  if not guns or #guns == 0 then
    return nil
  end
  return guns
end

-- Original source @SettlementDataSOL.lua, lines 167-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOL][string:IsRebornBossTypeSaeedPath]
SettlementDataSOL.IsRebornBossTypeSaeedPath = function(self)
  return self._cache.gameModeCategory == SettlementConfig.SOLEscapeResultType.Saeed
end

-- Original source @SettlementDataSOL.lua, lines 172-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOL][string:_CacheSubModeCategory]
SettlementDataSOL.CacheSubModeCategory = function(self)
  local modeInfo = self._cache.matchInfo.mode_info
  if Server.GameModeServer:CheckMatchModeIsPrison(modeInfo.match_mode_id) then
    return SettlementConfig.SOLEscapeResultType.Prison
  elseif Server.GameModeServer:CheckMatchModeIsPeakRank(modeInfo) then
    return SettlementConfig.SOLEscapeResultType.PeakRank
  end
  local isSaeed = modeInfo.reborn_boss_type == 1
  if isSaeed then
    local list = {
      88000000042,
      88000000043,
      88000000044
    }
    local playerInfo = self._cache.playerInfo
    local heroID = playerInfo and playerInfo.basic_info and playerInfo.basic_info.hero_id
    for index, value in ipairs(list) do
      if heroID == value then
        return SettlementConfig.SOLEscapeResultType.Saeed
      end
    end
  end
  return SettlementConfig.SOLEscapeResultType.Normal
end

-- Original source @SettlementDataSOL.lua, lines 198-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOL][string:SubModeCategory]
SettlementDataSOL.SubModeCategory = function(self)
  return self._cache.gameModeCategory
end

-- Original source @SettlementDataSOL.lua, lines 203-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOL][string:IsRestartNewPlayerMatch]
SettlementDataSOL.IsRestartNewPlayerMatch = function(self)
  return self._cache.matchInfo.match_type == EDSMatchType.kDSMatchTypeBackPlayerGuide2
end

-- Original source @SettlementDataSOL.lua, lines 207-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOL][string:IsPeakRank]
SettlementDataSOL.IsPeakRank = function(self)
  return self._cache.matchInfo.mode_info.game_rule == MatchGameRule.PeakRanksGameRule
end

-- Original source @SettlementDataSOL.lua, lines 215-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOL][string:GetFriendAddExpBuf]
SettlementDataSOL.GetFriendAddExpBuf = function(self)
  return self._cache.effectiveSubStatus.friend_add_exp_buf or 0
end

-- Original source @SettlementDataSOL.lua, lines 221-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOL][string:GetSafehouseAddExpBuf]
SettlementDataSOL.GetSafehouseAddExpBuf = function(self)
  return self._cache.effectiveSubStatus.safehouse_add_exp_buf or 0
end

-- Original source @SettlementDataSOL.lua, lines 227-229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOL][string:GetAccountAddExpBuf]
SettlementDataSOL.GetAccountAddExpBuf = function(self)
  return self._cache.effectiveSubStatus.account_add_exp_buf or 0
end

-- Original source @SettlementDataSOL.lua, lines 233-235.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOL][string:GetCybercafeSettlementBuff]
SettlementDataSOL.GetCybercafeSettlementBuff = function(self)
  return self._cache.effectiveSubStatus.cybercafe_settlement_buff or 0
end

-- Original source @SettlementDataSOL.lua, lines 239-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOL][string:GetUniversitySettlementBuff]
SettlementDataSOL.GetUniversitySettlementBuff = function(self)
  return self._cache.effectiveSubStatus.university_settlement_buff or 0
end

return SettlementDataSOL
