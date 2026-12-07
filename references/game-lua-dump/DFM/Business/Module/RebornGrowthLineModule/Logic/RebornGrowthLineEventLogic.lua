-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RebornGrowthLineModule.Logic.RebornGrowthLineEventLogic
-- Debug sources: @RebornGrowthLineEventLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RebornGrowthLineEventLogic = {}

-- Original source @RebornGrowthLineEventLogic.lua, lines 12-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.Logic.RebornGrowthLineEventLogic][string:AddListeners]
RebornGrowthLineEventLogic.AddListeners = function(...)
  Server.RoleInfoServer.Events.evtRebornBossExpChange:AddListener(RebornGrowthLineEventLogic.OnRebornBossExpChange)
end

-- Original source @RebornGrowthLineEventLogic.lua, lines 16-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.Logic.RebornGrowthLineEventLogic][string:RemoveListeners]
RebornGrowthLineEventLogic.RemoveListeners = function(...)
  Server.RoleInfoServer.Events.evtRebornBossExpChange:RemoveListener(RebornGrowthLineEventLogic.OnRebornBossExpChange)
end

-- Original source @RebornGrowthLineEventLogic.lua, lines 20-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.Logic.RebornGrowthLineEventLogic][string:OnRebornBossExpChange]
RebornGrowthLineEventLogic.OnRebornBossExpChange = function()
  Server.ActivityServer:InitActivityInfo(nil, nil, function()
    Server.RebornGrowthLineServer:BroadcastUpdateReddot()
  end, true)
end

-- Original source @RebornGrowthLineEventLogic.lua, lines 26-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.Logic.RebornGrowthLineEventLogic][string:OnRebornGrowthLineChanged]
RebornGrowthLineEventLogic.OnRebornGrowthLineChanged = function()
end

return RebornGrowthLineEventLogic
