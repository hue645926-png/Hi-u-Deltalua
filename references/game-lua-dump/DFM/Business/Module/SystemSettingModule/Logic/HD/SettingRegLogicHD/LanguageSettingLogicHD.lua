-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD
-- Debug sources: @LanguageSettingLogicHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SettingRegLogicHD = {}

-- Original source @LanguageSettingLogicHD.lua, lines 92-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegPrerequisite].<upvalue:_staticPrerequisites>[string:TextLanguage][number:1][number:2]
SettingRegLogicHD.RegPrerequisite_TextLanguage = function()
  return Facade.GameFlowManager:GetCurrentGameFlow() ~= EGameFlowStageType.Game
end

return SettingRegLogicHD
