-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent_SkinItem
-- Debug sources: @ItemDetailContent_SkinItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContent_SkinItem = {}

-- Original source @ItemDetailContent_SkinItem.lua, lines 10-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent_SkinItem][string:Ctor]
ItemDetailContent_SkinItem.Ctor = function(self)
  self.wtWBP_DFCommonCheckInstruction_2 = self:Wnd("WBP_DFCommonCheckInstruction_2", UIWidgetBase)
  self._tipsData = nil
end

-- Original source @ItemDetailContent_SkinItem.lua, lines 15-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent_SkinItem][string:EnableTips]
ItemDetailContent_SkinItem.EnableTips = function(self, tipsData)
  self._tipsData = tipsData
  if not self._wtTipsAnchor then
    self._wtTipsAnchor = UIUtil.WndTipsAnchor(self, "DFTipsAnchor_1", self.ShowTips, self.CloseTips)
  end
  if self._tipsData then
    self.wtWBP_DFCommonCheckInstruction_2:Visible()
  else
    self.wtWBP_DFCommonCheckInstruction_2:Collapsed()
  end
end

-- Original source @ItemDetailContent_SkinItem.lua, lines 27-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent_SkinItem][string:ShowTips]
ItemDetailContent_SkinItem.ShowTips = function(self)
  if self._tipsData then
    self._tipsHandle = Module.CommonTips:ShowAssembledTips(self._tipsData, self._wtTipsAnchor)
  end
end

-- Original source @ItemDetailContent_SkinItem.lua, lines 47-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent_SkinItem][string:CloseTips]
ItemDetailContent_SkinItem.CloseTips = function(self)
  if self._tipsHandle then
    Module.CommonTips:RemoveCommonMessageWithAnchor(self._tipsHandle, self._wtTipsAnchor)
    self._tipsHandle = nil
  end
end

return ItemDetailContent_SkinItem
