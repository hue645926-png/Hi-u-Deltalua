-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ShopMysteryServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopMysteryServer = {}

-- Original source @ShopMysteryServer.lua, lines 78-86.
-- First live path: PRIMARY.debug.registry[number:23160]
ShopMysteryServer.ShopMysteryServer = function(self, dt)
  if self.refreshTimeStamp and self.refreshTimeStamp ~= 0 then
    local serverTimeStamp = Facade.ClockManager:GetLocalTimestamp()
    if serverTimeStamp >= self.refreshTimeStamp then
      self.Events.evtMysteryCDUp:Invoke()
      self.refreshTimeStamp = 0
    end
  end
end

return ShopMysteryServer
