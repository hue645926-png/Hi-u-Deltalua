-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.Logic.CommonTabLogic
-- Debug sources: @CommonTabLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonTabLogic = {}

-- Original source @CommonTabLogic.lua, lines 16-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonTabLogic][string:CreateTabComponentProcess]
CommonTabLogic.CreateTabComponentProcess = function(params)
  local newWidget = TabComponent:New()
  newWidget:SetOptions(params)
  if params.bCallOnCreate ~= false then
    newWidget:SetCallback(params.fMainTabCallback, params.fSubTabCallback, params.caller)
    newWidget:InitWidget(params.mainTabList, params.subTabList, params.tabStartIndex, params.tabSubStartIndex, params.moduleUnlockData)
  else
    newWidget:InitWidget(params.mainTabList, params.subTabList, params.tabStartIndex, params.tabSubStartIndex, params.moduleUnlockData)
    newWidget:SetCallback(params.fMainTabCallback, params.fSubTabCallback, params.caller)
  end
  return newWidget
end

-- Original source @CommonTabLogic.lua, lines 35-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonTabLogic][string:CreateCommonTabProcess]
CommonTabLogic.CreateCommonTabProcess = function(params)
  local newCommonTab = CommonTab:New()
  return newCommonTab:Init(params)
end

return CommonTabLogic
