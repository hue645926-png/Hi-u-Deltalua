-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.HD.SettingLogicHD
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SettingLogicHD = {}

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingLogicHD][string:ApplyGamepadKeySettingJsonStr].<upvalue:logerror>
SettingLogicHD.ApplyGamepadKeySettingJsonStr = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return SettingLogicHD
