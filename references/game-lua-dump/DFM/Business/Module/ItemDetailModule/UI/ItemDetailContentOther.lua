-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentOther
-- Debug sources: @ItemDetailContentOther.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentOther = {}

-- Original source @ItemDetailContentOther.lua, lines 12-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentOther][string:Ctor]
ItemDetailContentOther.Ctor = function(self)
  self._itemInfo = nil
end

-- Original source @ItemDetailContentOther.lua, lines 17-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentOther][string:SetItem]
ItemDetailContentOther.SetItem = function(self, item, exArgs)
  self._itemInfo = item
  self:_SetOtherDetail()
end

-- Original source @ItemDetailContentOther.lua, lines 22-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentOther][string:_SetOtherDetail]
ItemDetailContentOther.SetOtherDetail = function(self)
end

return ItemDetailContentOther
