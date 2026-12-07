-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent_Item
-- Debug sources: @ItemDetailContent_Item.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContent_Item = {}

-- Original source @ItemDetailContent_Item.lua, lines 10-11.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent_Item][string:Ctor]
ItemDetailContent_Item.Ctor = function(self)
end

-- Original source @ItemDetailContent_Item.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent_Item][string:PlayRefreshAnimation]
ItemDetailContent_Item.PlayRefreshAnimation = function(self)
  self:PlayAnimation(self.WBP_ItemDetailContent_Item_suaxin, 0, 1, EUMGSequencePlayMode.Forward, 1, true)
end

return ItemDetailContent_Item
