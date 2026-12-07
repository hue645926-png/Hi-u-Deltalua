-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVSelectedComponen<truncated>
-- Debug sources: @IVSelectedComponent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVSelectedComponen_truncated = {}

-- Original source @IVSelectedComponent.lua, lines 16-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVSelectedComponen<truncated>][string:Ctor]
IVSelectedComponen_truncated.Ctor = function(self)
  self._selectedBox = self:Wnd("wtSelectedBox", UIImage)
end

-- Original source @IVSelectedComponent.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVSelectedComponen<truncated>][string:PlayAnim]
IVSelectedComponen_truncated.PlayAnim = function(self)
  self:PlayWidgetAnim(self.selected)
end

-- Original source @IVSelectedComponent.lua, lines 24-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVSelectedComponen<truncated>][string:StopCompAnim]
IVSelectedComponen_truncated.StopCompAnim = function(self)
  self:StopWidgetAnim(self.selected)
end

-- Original source @IVSelectedComponent.lua, lines 28-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVSelectedComponen<truncated>][string:IsAdjustOffset]
IVSelectedComponen_truncated.IsAdjustOffset = function(self, bAdjust)
  if bAdjust then
    local selectPadding = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._selectedBox)
    selectPadding:SetOffsets(FMargin(-1, -1, -1, -1))
  end
end

return IVSelectedComponen_truncated
