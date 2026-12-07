-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LootingModule.UI.Search.LootSearchSliceItem
-- Debug sources: @LootSearchSliceItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LootSearchSliceItem = {}

-- Original source @LootSearchSliceItem.lua, lines 27-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Search.LootSearchSliceItem][string:Ctor]
LootSearchSliceItem.Ctor = function(self)
  self.quality = 0
  self._wtRootPanel = self:Wnd("wtRootPanel", UIWidgetBase)
  self._wtSliceImg = self:Wnd("wtSliceImg", UIImage)
  self._wtSliceEffect = self:Wnd("wtSliceEffect", UIImage)
end

-- Original source @LootSearchSliceItem.lua, lines 48-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Search.LootSearchSliceItem][string:OnHide]
LootSearchSliceItem.OnHide = function(self)
end

-- Original source @LootSearchSliceItem.lua, lines 61-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Search.LootSearchSliceItem][string:SetColor]
LootSearchSliceItem.SetColor = function(self, color)
  self._wtSliceImg:SetColorAndOpacity(color)
end

-- Original source @LootSearchSliceItem.lua, lines 67-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Search.LootSearchSliceItem][string:BPSetStyle]
LootSearchSliceItem.BPSetStyle = function(self, quality)
  self.quality = quality
  self:SetCppValue("BP_Type", quality - 1)
  self:BP_Set_Type()
end

-- Original source @LootSearchSliceItem.lua, lines 74-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Search.LootSearchSliceItem][string:PlayInAnim]
LootSearchSliceItem.PlayInAnim = function(self)
  self:PlayWidgetAnim(self.Anima_AutoDown)
end

-- Original source @LootSearchSliceItem.lua, lines 78-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Search.LootSearchSliceItem][string:PlayShiftAnim]
LootSearchSliceItem.PlayShiftAnim = function(self)
  self:StopAllAnimations()
  local anim = mapQuality2AnimName[self.quality]
  self:PlayWidgetAnim(self[anim], 1, EUMGSequencePlayMode.Forward, 1, false)
  self:BPSetStyle(self.quality)
end

-- Original source @LootSearchSliceItem.lua, lines 87-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Search.LootSearchSliceItem][string:ResetShiftAnim]
LootSearchSliceItem.ResetShiftAnim = function(self)
  self._wtRootPanel:SetRenderTranslation(FVector2D.ZeroVector)
end

return LootSearchSliceItem
