-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.FSM.FSMStateMachine
-- Debug sources: @FSMStateMachine.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FSMStateMachine = {}

-- Original source @FSMStateMachine.lua, lines 10-13.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.FSM.FSMStateMachine][string:Ctor]
FSMStateMachine.Ctor = function(self)
  self._activeState = nil
  self._nextState = nil
end

-- Original source @FSMStateMachine.lua, lines 15-16.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.FSM.FSMStateMachine][string:Destroy]
FSMStateMachine.Destroy = function(self)
end

-- Original source @FSMStateMachine.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.FSM.FSMStateMachine][string:Initialize]
FSMStateMachine.Initialize = function(self, activeState)
  self._activeState = activeState
end

-- Original source @FSMStateMachine.lua, lines 22-34.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.FSM.FSMStateMachine][string:Invoke]
FSMStateMachine.Invoke = function(self, ...)
  if self._activeState == nil then
    return
  end
  local transition = self._activeState:GetTriggered(...)
  if transition == nil then
    return
  end
  self._nextState = transition:GetTarget()
  self:_InternalInvoke(...)
end

-- Original source @FSMStateMachine.lua, lines 36-38.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.FSM.FSMStateMachine][string:GetActiveState]
FSMStateMachine.GetActiveState = function(self)
  return self._activeState
end

-- Original source @FSMStateMachine.lua, lines 40-52.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.FSM.FSMStateMachine][string:_InternalInvoke]
FSMStateMachine.InternalInvoke = function(self, ...)
  if self._nextState == nil then
    return
  end
  if self._activeState ~= nil then
    self._activeState:Exit(...)
  end
  self._activeState = self._nextState
  self._nextState = nil
  self._activeState:Enter(...)
end

return FSMStateMachine
