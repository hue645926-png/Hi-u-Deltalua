-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UIStateStack.StateStackManager
-- Debug sources: @StateStackManager.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local StateStackManager = {}

-- Original source @StateStackManager.lua, lines 18-22.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.StateStackManager][string:Ctor]
StateStackManager.Ctor = function(self, world)
  self.world = world
  self.stateList = {}
  self.curStateDurTime = 0
end

-- Original source @StateStackManager.lua, lines 54-59.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.StateStackManager][string:PopStates]
StateStackManager.PopStates = function(self, count)
  while 0 < count do
    self:PopState()
    count = count - 1
  end
end

-- Original source @StateStackManager.lua, lines 61-64.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.StateStackManager][string:PopAllStates]
StateStackManager.PopAllStates = function(self)
  local count = self:GetStatesCount()
  self:PopStates(count)
end

-- Original source @StateStackManager.lua, lines 133-134.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.StateStackManager][string:ReceiveStatePoped]
StateStackManager.ReceiveStatePoped = function(self, viewState)
end

-- Original source @StateStackManager.lua, lines 139-140.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.StateStackManager][string:ReceiveExitState]
StateStackManager.ReceiveExitState = function(self, stateAction)
end

-- Original source @StateStackManager.lua, lines 142-143.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.StateStackManager][string:ReceiveUpdateState]
StateStackManager.ReceiveUpdateState = function(self, dt)
end

-- Original source @StateStackManager.lua, lines 155-156.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.StateStackManager][string:OnStatePoped]
StateStackManager.OnStatePoped = function(self)
end

return StateStackManager
