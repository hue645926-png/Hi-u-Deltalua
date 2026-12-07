-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentBox
-- Debug sources: @ItemDetailContentBox.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentBox = {}

-- Original source @ItemDetailContentBox.lua, lines 10-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentBox][string:Ctor]
ItemDetailContentBox.Ctor = function(self)
  self._itemInfo = nil
end

-- Original source @ItemDetailContentBox.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentBox][string:SetItem]
ItemDetailContentBox.SetItem = function(self, item)
  self._itemInfo = item
end

return ItemDetailContentBox
