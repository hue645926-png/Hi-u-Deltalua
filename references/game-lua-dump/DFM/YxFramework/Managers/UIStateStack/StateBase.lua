-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UIStateStack.StateBase
-- Debug sources: @StateBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local StateBase = {}

-- Original source @StateBase.lua, lines 9-13.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.StateBase][string:Ctor]
StateBase.Ctor = function(self, ref)
  self.stateRef = ref
  self.bAlive = true
  self._stackIndex = false
end

-- Original source @StateBase.lua, lines 19-26.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.StateBase][string:EnterState]
StateBase.EnterState = function(self, stateAction)
  if stateAction == EStackAction.Push then
    self._stackIndex = Facade.StateStackManager:GetStatesCount()
    self.bAlive = true
  elseif stateAction == EStackAction.Pop then
  end
  self:ReceiveEnterState(stateAction)
end

-- Original source @StateBase.lua, lines 32-38.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.StateBase][string:ExitState]
StateBase.ExitState = function(self, stateAction)
  if stateAction == EStackAction.Push then
  elseif stateAction == EStackAction.Pop then
    self.bAlive = false
  end
  self:ReceiveExitState(stateAction)
end

-- Original source @StateBase.lua, lines 40-42.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.StateBase][string:UpdateState]
StateBase.UpdateState = function(self, dt)
  self:ReceiveUpdateState(dt)
end

-- Original source @StateBase.lua, lines 44-46.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.StateBase][string:IsAlive]
StateBase.IsAlive = function(self)
  return self.bAlive
end

-- Original source @StateBase.lua, lines 48-50.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.StateBase][string:GetStackIndex]
StateBase.GetStackIndex = function(self)
  return self._stackIndex
end

-- Original source @StateBase.lua, lines 52-54.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.StateBase][string:GetCurrentStateRef]
StateBase.GetCurrentStateRef = function(self)
  return self.stateRef
end

-- Original source @StateBase.lua, lines 62-63.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.StateBase][string:ReceiveExitState]
StateBase.ReceiveExitState = function(self, stateAction)
end

-- Original source @StateBase.lua, lines 65-66.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.StateBase][string:ReceiveUpdateState]
StateBase.ReceiveUpdateState = function(self, dt)
end

-- Original source @StateBase.lua, lines 68-69.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.StateBase][string:Destroy]
StateBase.Destroy = function(self)
end

return StateBase
