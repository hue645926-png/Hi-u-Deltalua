-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RangeModule.Gameplay.ASafehouseRangeTrigger
-- Debug sources: @ASafehouseRangeTrigger.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ASafehouseRangeTrigger = {}

-- Original source @ASafehouseRangeTrigger.lua, lines 17-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Gameplay.ASafehouseRangeTrigger][string:Ctor]
ASafehouseRangeTrigger.Ctor = function(self)
  log("Ctor")
  self.bTriggered = false
  rawset(self, "_bIgnoreWorldForceGc", true)
end

return ASafehouseRangeTrigger
