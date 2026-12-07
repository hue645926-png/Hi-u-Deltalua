-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.FSM.FSMTransition
-- Debug sources: @FSMTransition.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FSMTransition = {}

-- Original source @FSMTransition.lua, lines 10-13.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.FSM.FSMTransition][string:Ctor]
FSMTransition.Ctor = function(self, token)
  self._token = token
  self._target = nil
end

-- Original source @FSMTransition.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.FSM.FSMTransition][string:Destroy]
FSMTransition.Destroy = function(self)
  self._token = nil
end

-- Original source @FSMTransition.lua, lines 31-33.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.FSM.FSMTransition][string:IsTrigger]
FSMTransition.IsTrigger = function(self, ...)
  return false
end

return FSMTransition
