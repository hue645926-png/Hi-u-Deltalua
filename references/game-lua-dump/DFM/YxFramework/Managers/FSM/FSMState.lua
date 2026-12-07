-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.FSM.FSMState
-- Debug sources: @FSMState.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FSMState = {}

-- Original source @FSMState.lua, lines 10-13.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.FSM.FSMState][string:Ctor]
FSMState.Ctor = function(self, token)
  self._token = token
  self._transitions = {}
end

-- Original source @FSMState.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.FSM.FSMState][string:Destroy]
FSMState.Destroy = function(self)
  self._transitions = nil
end

-- Original source @FSMState.lua, lines 97-98.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.FSM.FSMState][string:OnExit]
FSMState.OnExit = function(self)
end

return FSMState
