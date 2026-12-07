-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.Logic.AutoScrollLogic
-- Debug sources: @AutoScrollLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local AutoScrollLogic = {}

-- Original source @AutoScrollLogic.lua, lines 16-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.AutoScrollLogic][string:CreateScrollComponentProcess]
AutoScrollLogic.CreateScrollComponentProcess = function(params, parent)
  local newComponent = AutoScrollComponent:New()
  logerror("CommonWidgetModule:CreateScrollComponent", newComponent, parent, params.upMask, params.downMask)
  newComponent:InitComponent(params)
  return newComponent
end

return AutoScrollLogic
