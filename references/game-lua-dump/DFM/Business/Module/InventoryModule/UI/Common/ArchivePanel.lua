-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.Common.ArchivePanel
-- Debug sources: @ArchivePanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ArchivePanel = {}

-- Original source @ArchivePanel.lua, lines 16-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.ArchivePanel][string:Ctor]
ArchivePanel.Ctor = function(self)
  self._wtArchiveSubView = self:Wnd("bpArtchiveSubView", ArchiveSubView)
  self._wtBgMaskBtn = self:Wnd("wtBgMaskBtn", UIButton)
  self._wtBgMaskBtn:Event("OnClicked", self._OnBgMaskClicked, self)
end

-- Original source @ArchivePanel.lua, lines 22-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.ArchivePanel][string:OnInitExtraData]
ArchivePanel.OnInitExtraData = function(self, item)
  self:SetArchiveByItem(item)
end

-- Original source @ArchivePanel.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.ArchivePanel][string:SetArchiveByItem]
ArchivePanel.SetArchiveByItem = function(self, item)
  self._wtArchiveSubView:SetArchiveByItem(item)
end

-- Original source @ArchivePanel.lua, lines 31-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.ArchivePanel][string:_OnBgMaskClicked]
ArchivePanel.OnBgMaskClicked = function(self)
  Module.ItemDetail:CloseAllItemDetailSubDetailPanelHandle()
end

return ArchivePanel
