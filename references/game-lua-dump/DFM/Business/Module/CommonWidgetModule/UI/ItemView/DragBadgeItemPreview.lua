-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.DragBadgeItemPreview
-- Debug sources: @DragBadgeItemPreview.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DragBadgeItemPreview = {}

-- Original source @DragBadgeItemPreview.lua, lines 23-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.DragBadgeItemPreview][string:Ctor]
DragBadgeItemPreview.Ctor = function(self)
  loginfo("DragBadgeItemPreview:Ctor")
  self._wtItemRoot = self:Wnd("ItemRoot", UIWidgetBase)
  self._wtItemIcon = self:Wnd("ItemIcon", UIImage)
end

-- Original source @DragBadgeItemPreview.lua, lines 29-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.DragBadgeItemPreview][string:Destroy]
DragBadgeItemPreview.Destroy = function(self)
  loginfo("DragBadgeItemPreview:Destroy")
end

-- Original source @DragBadgeItemPreview.lua, lines 34-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.DragBadgeItemPreview][string:SetItem]
DragBadgeItemPreview.SetItem = function(self, item, imagePath)
  if not item then
    return
  end
  self.item = item
  loginfo("DragItemPreview:SetItem", item.id)
  self:RefreshView(imagePath)
end

-- Original source @DragBadgeItemPreview.lua, lines 43-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.DragBadgeItemPreview][string:RefreshView]
DragBadgeItemPreview.RefreshView = function(self, imagePath)
  self._wtItemIcon:AsyncSetImagePath(imagePath)
  local dynamicScale = self:GetDynamicScale()
  self._wtItemRoot:SetWidthOverride(ItemConfig.DefaultItemViewSize * dynamicScale)
  self._wtItemRoot:SetHeightOverride(ItemConfig.DefaultItemViewSize * dynamicScale)
  self._wtItemIcon:SetRenderOpacity(CommonWidgetConfig.DRAG_ITEM_RENDER_OPACITY)
end

-- Original source @DragBadgeItemPreview.lua, lines 51-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.DragBadgeItemPreview][string:SetRenderOpacity]
DragBadgeItemPreview.SetRenderOpacity = function(self, opacity)
  self._wtItemIcon:SetRenderOpacity(opacity)
end

-- Original source @DragBadgeItemPreview.lua, lines 55-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.DragBadgeItemPreview][string:GetItemRoot]
DragBadgeItemPreview.GetItemRoot = function(self)
  return self._wtItemRoot
end

-- Original source @DragBadgeItemPreview.lua, lines 62-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.DragBadgeItemPreview][string:GetDynamicScale]
DragBadgeItemPreview.GetDynamicScale = function(self)
  return DragBadgeItemPreview.SMALL_ITEM_SCALE
end

return DragBadgeItemPreview
