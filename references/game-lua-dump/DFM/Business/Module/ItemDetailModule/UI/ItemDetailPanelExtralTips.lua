-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanelExtralTips
-- Debug sources: @ItemDetailPanelExtralTips.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailPanelExtralTips = {}

-- Original source @ItemDetailPanelExtralTips.lua, lines 10-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanelExtralTips][string:Ctor]
ItemDetailPanelExtralTips.Ctor = function(self)
  self._wtTipText = self:Wnd("wTipText", UITextBlock)
end

-- Original source @ItemDetailPanelExtralTips.lua, lines 14-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanelExtralTips][string:OnInitExtraData]
ItemDetailPanelExtralTips.OnInitExtraData = function(self)
end

-- Original source @ItemDetailPanelExtralTips.lua, lines 17-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanelExtralTips][string:SetText]
ItemDetailPanelExtralTips.SetText = function(self, desc)
  self._wtTipText:SetText(desc)
end

return ItemDetailPanelExtralTips
