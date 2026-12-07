-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @IrisSafeHouseModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IrisSafeHouseModule = {}

-- Original source @IrisSafeHouseModule.lua, lines 48-54.
-- First live path: PRIMARY.debug.registry[number:2770]
IrisSafeHouseModule.IrisSafeHouseModule = function()
  if Server.IrisSafeHouseServer.bInIrisWorld then
    Server.IrisSafeHouseServer.bInIrisWorld = false
    self:EnterSafeHouse()
    Module.Map:ShowMapHUD()
  end
end

return IrisSafeHouseModule
