-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @HUDModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HUDModule = {}

-- Original source @HUDModule.lua, lines 34-50.
-- First live path: PRIMARY.debug.registry[number:2866]
HUDModule.HUDModule = function(self, qualityLevel)
  local bFrontEnd = Facade.GameFlowManager:CheckIsInFrontEnd()
  if bFrontEnd then
  end
  print("HUDModule OnQualityChange " .. qualityLevel .. " bFrontEnd " .. tostring(bFrontEnd))
end

return HUDModule
