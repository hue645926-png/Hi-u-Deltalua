-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOLChallenge
-- Debug sources: @SettlementDataSOLChallenge.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SettlementDataSOLChallenge = {}

-- Original source @SettlementDataSOLChallenge.lua, lines 6-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOLChallenge][string:New]
SettlementDataSOLChallenge.New = function(protoData)
  local success, obj = pcall(function()
    return SettlementDataSOLChallenge:NewIns(protoData)
  end)
  if success then
    return obj
  end
  logerror("SettlementDataSOLChallenge.New failed ", obj)
end

-- Original source @SettlementDataSOLChallenge.lua, lines 14-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOLChallenge][string:Cast]
SettlementDataSOLChallenge.Cast = function(settlementDataAny)
  if not settlementDataAny then
    return
  end
  if settlementDataAny._type == ESettlementNtf.SNTF_SOLChallenge then
    return settlementDataAny
  end
end

-- Original source @SettlementDataSOLChallenge.lua, lines 21-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOLChallenge][string:Ctor]
SettlementDataSOLChallenge.Ctor = function(self, protoData)
  self._type = ESettlementNtf.SNTF_SOLChallenge
  self.protoData = protoData
  self._cache = {}
  self:BuildCache()
end

-- Original source @SettlementDataSOLChallenge.lua, lines 29-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOLChallenge][string:BuildCache]
SettlementDataSOLChallenge.BuildCache = function(self)
  SettlementDataSOL.BuildCache(self)
  self._cache.rollRoundInfo = self.protoData.roll_round_info
  self._cache.rollLocalConfig = self.protoData.actv_local_config
  self._cache.sequenceInfoByRound = {}
  local roundInfo = self._cache.rollRoundInfo
  if roundInfo and roundInfo.player_round_infos then
    for _, item in pairs(roundInfo.player_round_infos) do
      self._cache.sequenceInfoByRound[item.MatchSequence] = item
    end
  end
  self._cache.modeInfoByRound = {}
  local config = self._cache.rollLocalConfig
  if config and config.match_modeid_list then
    for _, item in pairs(config.match_modeid_list) do
      self._cache.modeInfoByRound[item.game_num] = item
    end
  end
  self._cache.isLastRound = self.protoData.roll_round_info.lifelamp_quantity == 0 or self.protoData.roll_round_info.settle_sequenceid == #self.protoData.actv_local_config.match_modeid_list
end

-- Original source @SettlementDataSOLChallenge.lua, lines 65-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOLChallenge][string:IsLastRound]
SettlementDataSOLChallenge.IsLastRound = function(self)
  return self._cache.isLastRound
end

-- Original source @SettlementDataSOLChallenge.lua, lines 70-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOLChallenge][string:RoundInfo]
SettlementDataSOLChallenge.RoundInfo = function(self)
  return self._cache.rollRoundInfo
end

-- Original source @SettlementDataSOLChallenge.lua, lines 75-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOLChallenge][string:LocalConfig]
SettlementDataSOLChallenge.LocalConfig = function(self)
  return self._cache.rollLocalConfig
end

-- Original source @SettlementDataSOLChallenge.lua, lines 83-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOLChallenge][string:SequenceInfoByRound]
SettlementDataSOLChallenge.SequenceInfoByRound = function(self, roundIdx)
  if roundIdx == nil then
    return self._cache.sequenceInfoByRound
  end
  return self._cache.sequenceInfoByRound[roundIdx]
end

-- Original source @SettlementDataSOLChallenge.lua, lines 94-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOLChallenge][string:ModeInfoByRound]
SettlementDataSOLChallenge.ModeInfoByRound = function(self, roundIdx)
  if roundIdx == nil then
    return self._cache.modeInfoByRound
  end
  return self._cache.modeInfoByRound[roundIdx]
end

-- Original source @SettlementDataSOLChallenge.lua, lines 103-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOLChallenge][string:IsBrickRound]
SettlementDataSOLChallenge.IsBrickRound = function(self, roundIdx)
  local modeInfo = self._cache.modeInfoByRound[roundIdx]
  if not modeInfo then
    return nil
  end
  return modeInfo.is_exist_brick > 0
end

-- Original source @SettlementDataSOLChallenge.lua, lines 110-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOLChallenge][string:LifelampCount]
SettlementDataSOLChallenge.LifelampCount = function(self)
  local roundInfo = self._cache.rollRoundInfo
  if not roundInfo then
    return nil
  end
  return roundInfo.lifelamp_quantity
end

-- Original source @SettlementDataSOLChallenge.lua, lines 117-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOLChallenge][string:IsRoundFinished]
SettlementDataSOLChallenge.IsRoundFinished = function(self)
  local roundInfo = self._cache.rollRoundInfo
  if not roundInfo then
    return nil
  end
  return roundInfo.is_round_finish == true
end

-- Original source @SettlementDataSOLChallenge.lua, lines 124-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOLChallenge][string:SettleSequenceId]
SettlementDataSOLChallenge.SettleSequenceId = function(self)
  local roundInfo = self._cache.rollRoundInfo
  if not roundInfo then
    return nil
  end
  return roundInfo.settle_sequenceid
end

-- Original source @SettlementDataSOLChallenge.lua, lines 131-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOLChallenge][string:IsLifeLost]
SettlementDataSOLChallenge.IsLifeLost = function(self)
  local roundInfo = self._cache.rollRoundInfo
  if not roundInfo then
    return nil
  end
  return roundInfo.settle_is_lose_lifelamp == true
end

-- Original source @SettlementDataSOLChallenge.lua, lines 140-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOLChallenge][string:IsResultPending]
SettlementDataSOLChallenge.IsResultPending = function(self)
  local roundInfo = self._cache.rollRoundInfo
  if not roundInfo then
    return nil
  end
  return roundInfo.settle_is_self_settle == true and roundInfo.settle_is_allplayer_settle == false
end

-- Original source @SettlementDataSOLChallenge.lua, lines 147-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOLChallenge][string:PrevAccumulatedPoints]
SettlementDataSOLChallenge.PrevAccumulatedPoints = function(self)
  local roundInfo = self._cache.rollRoundInfo
  if not roundInfo then
    return nil
  end
  return roundInfo.last_accumulate_actv_points
end

-- Original source @SettlementDataSOLChallenge.lua, lines 154-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOLChallenge][string:CurrAccumulatedPoints]
SettlementDataSOLChallenge.CurrAccumulatedPoints = function(self)
  local roundInfo = self._cache.rollRoundInfo
  if not roundInfo then
    return nil
  end
  return roundInfo.accumulate_actv_points
end

return SettlementDataSOLChallenge
