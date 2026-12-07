-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PostLaunchModule.Logic.PostLaunchEventLogic
-- Debug sources: @PostLaunchEventLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PostLaunchEventLogic = {}

-- Original source @PostLaunchEventLogic.lua, lines 9-11.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.Logic.PostLaunchEventLogic][string:AddPostLaunchListeners]
PostLaunchEventLogic.AddPostLaunchListeners = function()
  Module.CommonBar.Config.evtOnCommonBarBasisViewReady:AddListener(PostLaunchEventLogic.OnTopBarBasisViewReady_PostLaunch)
end

-- Original source @PostLaunchEventLogic.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.Logic.PostLaunchEventLogic][string:RemovePostLaunchListeners]
PostLaunchEventLogic.RemovePostLaunchListeners = function()
  Module.CommonBar.Config.evtOnCommonBarBasisViewReady:RemoveListener(PostLaunchEventLogic.OnTopBarBasisViewReady_PostLaunch)
end

-- Original source @PostLaunchEventLogic.lua, lines 17-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.Logic.PostLaunchEventLogic][string:OnTopBarBasisViewReady_PostLaunch]
PostLaunchEventLogic.OnTopBarBasisViewReady_PostLaunch = function(uiIns)
  if PostLaunchLogic.ConfigStageOrder and #PostLaunchLogic.ConfigStageOrder > 2 then
    uiIns:Show(true, true)
  else
    uiIns:Hide(true, true)
  end
end

-- Original source @PostLaunchEventLogic.lua, lines 25-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.Logic.PostLaunchEventLogic][string:OnEnterPostLaunchProcess]
PostLaunchEventLogic.OnEnterPostLaunchProcess = function()
end

return PostLaunchEventLogic
