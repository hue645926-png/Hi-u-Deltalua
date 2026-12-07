-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PostLaunchModule.UI.PostLaunchWaitWidget
-- Debug sources: @PostLaunchWaitWidget.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PostLaunchWaitWidget = {}

-- Original source @PostLaunchWaitWidget.lua, lines 10-11.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.UI.PostLaunchWaitWidget][string:Ctor]
PostLaunchWaitWidget.Ctor = function(self)
end

-- Original source @PostLaunchWaitWidget.lua, lines 16-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.UI.PostLaunchWaitWidget][string:OnShow]
PostLaunchWaitWidget.OnShow = function(self)
  self:PlayAnimation(self.WBP_CommonReconnectLoading_Loop, 0, 0, EUMGSequencePlayMode.Forward, 1.0, true)
end

return PostLaunchWaitWidget
