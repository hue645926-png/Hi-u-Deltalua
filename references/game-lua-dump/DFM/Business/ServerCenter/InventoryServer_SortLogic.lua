-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.InventoryServer_SortLogic
-- Debug sources: @InventoryServer_SortLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InventoryServer_SortLogic = {}

-- Original source @InventoryServer_SortLogic.lua, lines 12-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_SortLogic][string:Ctor]
InventoryServer_SortLogic.Ctor = function(self)
  self._sortStyle = eDepositSortStyle.space_first
  self._sortClassOrder = {}
  self._extensionFirstClass = {}
  self._extOrder = {}
  self._rollExtOrder = {}
  self._hasSort = false
  self._sortEveryEnter = false
  self._localExtOrderChanged = false
end

return InventoryServer_SortLogic
