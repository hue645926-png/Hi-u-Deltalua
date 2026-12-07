-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.MatchModule.MatchModule
-- Debug sources: @MatchModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MatchModule = {}

-- Original source @MatchModule.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MatchModule.MatchModule][string:Ctor]
MatchModule.Ctor = function(self)
  logwarning("MatchModule:Ctor")
end

-- Original source @MatchModule.lua, lines 17-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MatchModule.MatchModule][string:OnInitModule]
MatchModule.OnInitModule = function(self)
  loginfo("MatchModule:OnInitModule")
  MatchGameFlowLogic.AddListeners()
  MatchLogic.AddListeners()
end

-- Original source @MatchModule.lua, lines 24-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MatchModule.MatchModule][string:OnDestroyModule]
MatchModule.OnDestroyModule = function(self)
  loginfo("MatchModule:OnDestroyModule")
  MatchGameFlowLogic.RemoveListeners()
  MatchLogic.RemoveListeners()
end

-- Original source @MatchModule.lua, lines 32-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MatchModule.MatchModule][string:OnGameFlowChangeEnter]
MatchModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.Game then
    MatchGameFlowLogic.EnterGameFlow()
  elseif gameFlowType == EGameFlowStageType.ModeHall or Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) then
    MatchGameFlowLogic.UpdatePlayerStateInfo()
  end
end

-- Original source @MatchModule.lua, lines 41-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MatchModule.MatchModule][string:GetIsHighEndPlayer]
MatchModule.GetIsHighEndPlayer = function(self)
  return MatchLogic.GetIsHighEndPlayer()
end

-- Original source @MatchModule.lua, lines 46-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MatchModule.MatchModule][string:GetMatchPredictTime]
MatchModule.GetMatchPredictTime = function(self, bOriginalValue)
  return MatchLogic.GetMatchPredictTime(bOriginalValue)
end

-- Original source @MatchModule.lua, lines 51-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MatchModule.MatchModule][string:GetMatchPredictTimes]
MatchModule.GetMatchPredictTimes = function(self)
  return MatchLogic.GetMatchPredictTimes()
end

-- Original source @MatchModule.lua, lines 56-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MatchModule.MatchModule][string:GetNextPredictTimeByCurTime]
MatchModule.GetNextPredictTimeByCurTime = function(self, curTime)
  return MatchLogic.GetNextPredictTimeByCurTime(curTime)
end

-- Original source @MatchModule.lua, lines 61-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MatchModule.MatchModule][string:GetMaxPredictTime]
MatchModule.GetMaxPredictTime = function(self)
  return MatchLogic.GetMaxPredictTime()
end

-- Original source @MatchModule.lua, lines 66-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MatchModule.MatchModule][string:GetNeedPeopleNum]
MatchModule.GetNeedPeopleNum = function(self)
  return MatchLogic.GetNeedPeopleNum()
end

-- Original source @MatchModule.lua, lines 71-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MatchModule.MatchModule][string:GetCurrentPeopleNum]
MatchModule.GetCurrentPeopleNum = function(self, matchTime)
  return MatchLogic.GetCurrentPeopleNum(matchTime)
end

-- Original source @MatchModule.lua, lines 76-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MatchModule.MatchModule][string:GetMapName]
MatchModule.GetMapName = function(self, armedForceMode)
  return MatchLogic.GetMapName(armedForceMode)
end

-- Original source @MatchModule.lua, lines 81-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MatchModule.MatchModule][string:OnObserverPawnBeginPlay]
MatchModule.OnObserverPawnBeginPlay = function(self)
  loginfo("MatchModule:OnObserverPawnBeginPlay")
end

return MatchModule
