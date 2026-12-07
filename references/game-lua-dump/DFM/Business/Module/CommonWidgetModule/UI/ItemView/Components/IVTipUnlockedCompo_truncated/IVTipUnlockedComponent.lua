-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTipUnlockedCompo<truncated>
-- Debug sources: @IVTipUnlockedComponent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVTipUnlockedCompo_truncated = {}

-- Original source @IVTipUnlockedComponent.lua, lines 17-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTipUnlockedCompo<truncated>][string:Ctor]
IVTipUnlockedCompo_truncated.Ctor = function(self)
  self._wtTipText = self:Wnd("wtTipText", UITextBlock)
end

-- Original source @IVTipUnlockedComponent.lua, lines 23-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTipUnlockedCompo<truncated>][string:RefreshComponent]
IVTipUnlockedCompo_truncated.RefreshComponent = function(self)
  if not IVComponentBase.RefreshComponent(self) then
    return
  end
  self:Collapsed()
end

-- Original source @IVTipUnlockedComponent.lua, lines 34-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTipUnlockedCompo<truncated>][string:SetTipText]
IVTipUnlockedCompo_truncated.SetTipText = function(self, txt)
  self._wtTipText:SetText(txt)
end

-- Original source @IVTipUnlockedComponent.lua, lines 38-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTipUnlockedCompo<truncated>][string:PlayTipOnce]
IVTipUnlockedCompo_truncated.PlayTipOnce = function(self, txt)
  if txt then
    self:SetTipText(txt)
  end
  self:PlayWidgetAnim(self.In_Anim)
end

-- Original source @IVTipUnlockedComponent.lua, lines 45-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTipUnlockedCompo<truncated>][string:SetTipColor]
IVTipUnlockedCompo_truncated.SetTipColor = function(self, color)
  self._wtTipText:SetColorAndOpacity(color)
end

return IVTipUnlockedCompo_truncated
