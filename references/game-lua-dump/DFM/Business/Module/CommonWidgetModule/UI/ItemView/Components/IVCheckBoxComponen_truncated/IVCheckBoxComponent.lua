-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVCheckBoxComponen<truncated>
-- Debug sources: @IVCheckBoxComponent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVCheckBoxComponen_truncated = {}

-- Original source @IVCheckBoxComponent.lua, lines 16-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVCheckBoxComponen<truncated>][string:Ctor]
IVCheckBoxComponen_truncated.Ctor = function(self)
  self._bForceChecked = nil
  self._wtMainCheckBox = self:Wnd("wtMainCheckBox", UICheckBox)
end

-- Original source @IVCheckBoxComponent.lua, lines 25-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVCheckBoxComponen<truncated>][string:RefreshComponent]
IVCheckBoxComponen_truncated.RefreshComponent = function(self)
  if not IVComponentBase.RefreshComponent(self) then
    return
  end
  if Module.CommonWidget:IsInMultiSelectedMode() and not self._item:CheckIsTeammateBind() then
    if self._bForceChecked == nil then
      local bMultiSelected = Module.CommonWidget:CheckItemMultiSelected(self._item)
      self._wtMainCheckBox:SetIsChecked(bMultiSelected)
    else
      self._wtMainCheckBox:SetIsChecked(self._bForceChecked)
    end
  else
    self:Collapsed()
  end
end

-- Original source @IVCheckBoxComponent.lua, lines 50-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVCheckBoxComponen<truncated>][string:SetChecked]
IVCheckBoxComponen_truncated.SetChecked = function(self, bChecked)
  self._bForceChecked = bChecked
  self:RefreshComponent()
end

return IVCheckBoxComponen_truncated
