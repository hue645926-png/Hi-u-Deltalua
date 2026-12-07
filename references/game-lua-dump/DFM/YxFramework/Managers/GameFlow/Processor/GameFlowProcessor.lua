-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.GameFlow.Processor.GameFlowProcessor
-- Debug sources: @GameFlowProcessor.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GameFlowProcessor = {}

-- Original source @GameFlowProcessor.lua, lines 15-19.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.GameFlowProcessor][string:Ctor]
GameFlowProcessor.Ctor = function(self)
  self._context = GameFlowProcessorContext:NewIns()
  self._stateMachine = FSMStateMachine:NewIns()
  GameFlowStateRegister.Initialize(self._stateMachine)
end

-- Original source @GameFlowProcessor.lua, lines 21-24.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.GameFlowProcessor][string:Destroy]
GameFlowProcessor.Destroy = function(self)
  releaseobject(self._context)
  releaseobject(self._stateMachine)
end

-- Original source @GameFlowProcessor.lua, lines 27-30.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.GameFlowProcessor][string:ProcessEnter]
GameFlowProcessor.ProcessEnter = function(self, gameFlowType)
  LuaGlobalEvents.evtGameFlowProcessorProcessEnterCallback:Invoke(gameFlowType)
  self:InternalProcess(EGameFlowDefine.EGameFlowUpdateReason.Enter, gameFlowType)
end

-- Original source @GameFlowProcessor.lua, lines 33-35.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.GameFlowProcessor][string:ProcessLeave]
GameFlowProcessor.ProcessLeave = function(self, gameFlowType)
  self:InternalProcess(EGameFlowDefine.EGameFlowUpdateReason.Leave, gameFlowType)
end

-- Original source @GameFlowProcessor.lua, lines 37-46.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.GameFlowProcessor][string:InternalProcess]
GameFlowProcessor.InternalProcess = function(self, reason, gameFlowType)
  self._context:SetReason(reason)
  self._context:SetGameFlowType(gameFlowType)
  self._stateMachine:Invoke(self._context)
  local state = self._stateMachine:GetActiveState()
  if state ~= nil then
    logerror("GameFlowProcessor, process, active:", state._cname)
  end
end

-- Original source @GameFlowProcessor.lua, lines 48-61.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.GameFlowProcessor][string:IsInFrontEnd]
GameFlowProcessor.IsInFrontEnd = function(self)
  if isinvalid(self._stateMachine) then
    return false
  end
  local state = self._stateMachine:GetActiveState()
  if isinvalid(state) then
    return false
  end
  local token = state:GetToken()
  local bResult = token == EGameFlowDefine.EGameFlowState.Frontend
  return bResult
end

return GameFlowProcessor
