-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.ModeBase.GunsmithModeBaseProcessor4MP
-- Debug sources: @GunsmithModeBaseProcessor4MP.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithModeBaseProcessor4MP = {}

-- Original source @GunsmithModeBaseProcessor4MP.lua, lines 37-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.ModeBase.GunsmithModeBaseProcessor4MP][string:Ctor]
GunsmithModeBaseProcessor4MP.Ctor = function(self)
end

-- Original source @GunsmithModeBaseProcessor4MP.lua, lines 41-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.ModeBase.GunsmithModeBaseProcessor4MP][string:GetItemFromID]
GunsmithModeBaseProcessor4MP.GetItemFromID = function(self, itemID, inGroupID, index, ...)
  inGroupID = self:_ResolveGroupID(inGroupID)
  if itemID == nil or itemID == 0 then
    return nil
  end
  return Server.InventoryServer:GetItemFromID(itemID, inGroupID, 1)
end

return GunsmithModeBaseProcessor4MP
