-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnEntrance
-- Debug sources: @PlayerReturnModule_OS.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PlayerReturnEntrance = {}

-- Original source @PlayerReturnModule_OS.lua, lines 265-268.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnEntrance][string:OnClicked]
PlayerReturnEntrance.OnClicked = function(self)
  ReflowTraceStack("Entrance.Click")
  return _origEntranceOnClicked(self)
end

return PlayerReturnEntrance
