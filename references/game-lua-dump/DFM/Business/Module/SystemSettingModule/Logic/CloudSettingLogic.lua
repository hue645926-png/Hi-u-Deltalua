-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.CloudSettingLogic
-- Debug sources: @CloudSettingLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CloudSettingLogic = {}

-- Original source @CloudSettingLogic.lua, lines 12-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSettingLogic][string:ReqAllUploadedSettingData]
CloudSettingLogic.ReqAllUploadedSettingData = function()
  if IsHD() then
    CloudSettingCoreLogic.ReqUploadedSetting(false, {
      CommonSettingDefineHD,
      KeySettingDefineHD,
      GamepadKeySettingDefineHD,
      CrosshairSettingDefine
    })
  else
    CloudSettingCoreLogic.ReqUploadedSetting(false, {CrosshairSettingDefine})
  end
end

return CloudSettingLogic
