-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD
-- Debug sources: @PrivacySettingLogicHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SettingRegLogicHD = {}

-- Original source @PrivacySettingLogicHD.lua, lines 532-534.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:IsJumpMapping].<upvalue:_staticJumpMappings>[string:UserFeedBack]
SettingRegLogicHD.IsJumpMapping_UserFeedBack = function()
  Module.FeedBack:ShowMainPanel()
end

return SettingRegLogicHD
