-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.InventoryServer_Network
-- Debug sources: @InventoryServer_Network.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InventoryServer_Network = {}

-- Original source @InventoryServer_Network.lua, lines 25-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_Network][string:Ctor]
InventoryServer_Network.Ctor = function(self)
  self._waitingRequests = {}
  self.fetchCount = 0
  self.fetchTarget = 0
  self.bNotifyReissue = false
  self.cachedEquipProps = {}
end

return InventoryServer_Network
