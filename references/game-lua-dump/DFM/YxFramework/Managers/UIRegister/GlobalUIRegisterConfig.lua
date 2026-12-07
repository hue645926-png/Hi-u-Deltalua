-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UIRegister.GlobalUIRegisterConfig
-- Debug sources: @GlobalUIRegisterConfig.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GlobalUIRegisterConfig = {}

-- Original source @GlobalUIRegisterConfig.lua, lines 24-26.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIRegister.GlobalUIRegisterConfig][string:GetConfig]
GlobalUIRegisterConfig.GetConfig = function(scene)
  return GlobalUIRegisterConfig[scene]
end

return GlobalUIRegisterConfig
