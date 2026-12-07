-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.Logic.NumComponentLogic
-- Debug sources: @NumComponentLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local NumComponentLogic = {}

-- Original source @NumComponentLogic.lua, lines 15-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.NumComponentLogic][string:CreateNumSliderProcess]
NumComponentLogic.CreateNumSliderProcess = function(params)
  local NewComponent = NumSliderComponent:New()
  NewComponent:InitComponent(params)
  return NewComponent
end

return NumComponentLogic
