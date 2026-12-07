-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.GameFlow.Stage.StageSignalEmitter
-- Debug sources: @StageSignalEmitter.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local StageSignalEmitter = {}

-- Original source @StageSignalEmitter.lua, lines 82-86.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Stage.StageSignalEmitter][string:Ctor]
StageSignalEmitter.Ctor = function(self)
  self._curStageType = ESubStage.None
  self._preStageType = ESubStage.None
  self._switchState = ESwitchState.None
end

-- Original source @StageSignalEmitter.lua, lines 88-89.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Stage.StageSignalEmitter][string:Destroy]
StageSignalEmitter.Destroy = function(self)
end

-- Original source @StageSignalEmitter.lua, lines 91-96.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Stage.StageSignalEmitter][string:_ChangeState]
StageSignalEmitter.ChangeState = function(self, state)
  if state ~= self._switchState then
    self._switchState = state
  end
  self:_OnStateChange(state)
end

-- Original source @StageSignalEmitter.lua, lines 98-101.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Stage.StageSignalEmitter][string:_OnStateChange]
StageSignalEmitter.OnStateChange = function(self, curState)
  if curState == ESwitchState.Entered then
  end
end

-- Original source @StageSignalEmitter.lua, lines 106-118.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Stage.StageSignalEmitter][string:StartLeavingStage]
StageSignalEmitter.StartLeavingStage = function(self)
  if self._switchState ~= ESwitchState.Leaving then
    if self._curStageType then
      self._preStageType = self._curStageType
      self:OnStageChangeLeave(self._preStageType)
      self._curStageType = ESubStage.None
    else
      logframe("[ StageSignalEmitter] StartLeavingStage self._curStageType is nil")
    end
  else
    logframe("Block operation until last operation being successful, wait for entering finish, pre stage", self._preStageType)
  end
end

-- Original source @StageSignalEmitter.lua, lines 120-131.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Stage.StageSignalEmitter][string:FinishEnteringStage]
StageSignalEmitter.FinishEnteringStage = function(self, nextStageType)
  if self._switchState ~= ESwitchState.Entered then
    if nextStageType then
      self._curStageType = nextStageType
      self:OnStageChangeEnter(nextStageType)
    else
      logframe("[ StageSignalEmitter] FinishEnteringStage nextStageType is nil")
    end
  else
    logframe("Block operation until last operation being successful, wait for leaving pre stage, cur stage", self._curStageType)
  end
end

-- Original source @StageSignalEmitter.lua, lines 133-141.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Stage.StageSignalEmitter][string:GetCurrentStage]
StageSignalEmitter.GetCurrentStage = function(self)
  if self._switchState == ESwitchState.Entered then
    return self._curStageType
  else
    logframe("[ StageSignalEmitter ] GetCurrentStage 无法在leaving过程获得正确SubStage : ", ESubStage.None, __DebugOnly_SubStageName(ESubStage.None))
    return ESubStage.None
  end
end

-- Original source @StageSignalEmitter.lua, lines 143-146.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Stage.StageSignalEmitter][string:GetPreStage]
StageSignalEmitter.GetPreStage = function(self)
  logframe("[ StageSignalEmitter ] GetPreStage : ", self._preStageType)
  return self._preStageType
end

-- Original source @StageSignalEmitter.lua, lines 152-157.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Stage.StageSignalEmitter][string:OnStageChangeEnter]
StageSignalEmitter.OnStageChangeEnter = function(self, nextStageType)
  logframe("[ GameFlow Debug ] ******* [ StageSignalEmitter ] OnStageChangeEnter : ", nextStageType, __DebugOnly_SubStageName(nextStageType))
  self:_ChangeState(ESwitchState.Entered)
  LuaGlobalEvents.evtStageChangeEnterBefore:Invoke(nextStageType)
  LuaGlobalEvents.evtStageChangeEnter:Invoke(nextStageType)
end

-- Original source @StageSignalEmitter.lua, lines 160-165.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Stage.StageSignalEmitter][string:OnStageChangeLeave]
StageSignalEmitter.OnStageChangeLeave = function(self, preStageType)
  logframe("[ GameFlow Debug ] ******* [ StageSignalEmitter ] OnStageChangeLeave : ", preStageType, __DebugOnly_SubStageName(preStageType))
  self:_ChangeState(ESwitchState.Leaving)
  LuaGlobalEvents.evtStageChangeLeave:Invoke(preStageType)
  LuaGlobalEvents.evtStageChangeLeavePostProcess:Invoke(preStageType)
end

-- Original source @StageSignalEmitter.lua, lines 170-177.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Stage.StageSignalEmitter][string:ResetStage]
StageSignalEmitter.ResetStage = function(self)
  self._switchState = ESwitchState.None
  if self._curStageType then
    self:StartLeavingStage()
  end
  self._curStageType = ESubStage.None
  self._preStageType = ESubStage.None
end

return StageSignalEmitter
