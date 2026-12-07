-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.ItemViewDurability<truncated>
-- Debug sources: @ItemViewDurabilityNewSub.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemViewDurability_truncated = {}

-- Original source @ItemViewDurabilityNewSub.lua, lines 11-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.ItemViewDurability<truncated>][string:Ctor]
ItemViewDurability_truncated.Ctor = function(self)
  self._wtItemIcon = self:Wnd("WBP_Itemview_Image", UIWidgetBase):Wnd("ItemIcon", UIImage)
  self._wtComponentQuality = self:Wnd("wtItemQuality", IVQualityComponent)
  self._wtCurText = self:Wnd("TextBlock_373", UITextBlock)
end

-- Original source @ItemViewDurabilityNewSub.lua, lines 17-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.ItemViewDurability<truncated>][string:RefreshView]
ItemViewDurability_truncated.RefreshView = function(self, item, cur, max, level, beforeLevel)
  self._item = item
  RuntimeIconTool.SetItemIcon(self._item, self._wtItemIcon)
  self._wtComponentQuality:RefreshByID(self._item.id)
  self:PlayAnimationForward(self.WBP_Itemview_Durability_in, 1.0, false)
  if level < beforeLevel then
    if self._wtCurText then
      self._wtCurText:SetText("Lv" .. level)
    end
  else
    self._wtCurText:SetText(cur .. "/" .. max)
  end
  Timer.DelayCall(5, function()
    self:PlayAnimationForward(self.WBP_Itemview_Durability_out, 1.0, false)
    Timer.DelayCall(self.WBP_Itemview_Durability_out:GetEndTime(), function()
      self:Collapsed()
    end, self)
  end, self)
end

-- Original source @ItemViewDurabilityNewSub.lua, lines 37-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.ItemViewDurability<truncated>][string:OnClose]
ItemViewDurability_truncated.OnClose = function(self)
  self:RemoveAllLuaEvent()
end

return ItemViewDurability_truncated
