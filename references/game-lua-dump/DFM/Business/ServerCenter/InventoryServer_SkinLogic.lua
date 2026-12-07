-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.InventoryServer_SkinLogic
-- Debug sources: @InventoryServer_SkinLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InventoryServer_SkinLogic = {}

-- Original source @InventoryServer_SkinLogic.lua, lines 28-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_SkinLogic][string:Ctor]
InventoryServer_SkinLogic.Ctor = function(self)
  self._CSQueue = InventoryServerSkinCSQueue:NewIns(CreateCallBack(self.OnProcessServerDependsDataReady, self))
end

return InventoryServer_SkinLogic
