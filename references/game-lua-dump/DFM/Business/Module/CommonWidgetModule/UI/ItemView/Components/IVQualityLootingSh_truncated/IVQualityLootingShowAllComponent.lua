-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVQualityLootingSh<truncated>
-- Debug sources: @IVQualityLootingShowAllComponent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVQualityLootingSh_truncated = {}

-- Original source @IVQualityLootingShowAllComponent.lua, lines 15-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVQualityLootingSh<truncated>][string:Ctor]
IVQualityLootingSh_truncated.Ctor = function(self)
  self._animationNodes = {
    self.DFImage_FX_2,
    self.DFImage_FX,
    self.DFImage_Kuang_FX,
    self.DFImage_FX_1
  }
  self._weakRef = setmetatable({}, weakmeta)
end

-- Original source @IVQualityLootingShowAllComponent.lua, lines 25-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVQualityLootingSh<truncated>][string:Destroy]
IVQualityLootingSh_truncated.Destroy = function(self)
end

-- Original source @IVQualityLootingShowAllComponent.lua, lines 28-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVQualityLootingSh<truncated>][string:GetIsPlayAnimationFromQuality]
IVQualityLootingSh_truncated.GetIsPlayAnimationFromQuality = function(quality)
  quality = setdefault(quality, 0)
  return 3 < quality
end

-- Original source @IVQualityLootingShowAllComponent.lua, lines 33-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVQualityLootingSh<truncated>][string:SetParent]
IVQualityLootingSh_truncated.SetParent = function(self, parent)
  self._weakRef.parent = parent
end

-- Original source @IVQualityLootingShowAllComponent.lua, lines 37-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVQualityLootingSh<truncated>][string:PlayAnimation_LootingShowAll]
IVQualityLootingSh_truncated.PlayAnimation_LootingShowAll = function(self, quality)
  self:SetActive(true)
  for _, widget in ipairs(self._animationNodes) do
    ItemConfigTool.SetQualityColorByQuality(widget, quality)
  end
  self:PlayWidgetAnim(self.Ani_looting_show_All)
  return self.Ani_looting_show_All:GetEndTime()
end

-- Original source @IVQualityLootingShowAllComponent.lua, lines 47-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVQualityLootingSh<truncated>][string:OnAnimStarted]
IVQualityLootingSh_truncated.OnAnimStarted = function(self, animation)
  if animation == self.Ani_looting_show_All then
    local itemView = Module.CommonWidget:GetAssignedItemView(self._item)
    if iscppvalid(itemView) and iscppvalid(itemView.Slot) and itemView.Slot.SetZOrder then
      itemView.Slot:SetZOrder(InvSlotView.ItemZOrder + 100)
    end
  end
end

-- Original source @IVQualityLootingShowAllComponent.lua, lines 56-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVQualityLootingSh<truncated>][string:OnAnimFinished]
IVQualityLootingSh_truncated.OnAnimFinished = function(self, animation)
  if animation == self.Ani_looting_show_All then
    local itemView = Module.CommonWidget:GetAssignedItemView(self._item)
    if iscppvalid(itemView) and iscppvalid(itemView.Slot) and itemView.Slot.SetZOrder then
      itemView.Slot:SetZOrder(InvSlotView.ItemZOrder)
    end
    local parent = self._weakRef.parent
    if iscppvalid(parent) and parent.RemoveShowAllComponent then
      parent:RemoveShowAllComponent()
    end
  end
end

return IVQualityLootingSh_truncated
