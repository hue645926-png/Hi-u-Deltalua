-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVWaitingSearchCom<truncated>
-- Debug sources: @IVWaitingSearchComponent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVWaitingSearchCom_truncated = {}

-- Original source @IVWaitingSearchComponent.lua, lines 16-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVWaitingSearchCom<truncated>][string:Ctor]
IVWaitingSearchCom_truncated.Ctor = function(self)
  self._bChecked = false
  self._wtBottomLine = self:Wnd("wtBottomLine", UIImage)
end

-- Original source @IVWaitingSearchComponent.lua, lines 22-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVWaitingSearchCom<truncated>][string:OnShow]
IVWaitingSearchCom_truncated.OnShow = function(self)
  Timer.DelayCall(0.5, function()
    self:PlayAnimationForward(self.WBP_SlotCompWaitLoot_in, 1.0, true)
  end, self)
end

return IVWaitingSearchCom_truncated
