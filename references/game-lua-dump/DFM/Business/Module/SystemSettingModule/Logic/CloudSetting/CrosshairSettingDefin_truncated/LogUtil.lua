-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.CloudSetting.CrosshairSettingDefin<truncated>
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CrosshairSettingDefin_truncated = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSetting.CrosshairSettingDefin<truncated>][string:ApplyIndexForSetting].<upvalue:loginfo>
CrosshairSettingDefin_truncated.ApplyIndexForSetting = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSetting.CrosshairSettingDefin<truncated>][string:ProccessConsistency].<upvalue:logwarning>
CrosshairSettingDefin_truncated.ProccessConsistency = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSetting.CrosshairSettingDefin<truncated>][string:ParserRes].<upvalue:logerror>
CrosshairSettingDefin_truncated.ParserRes = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return CrosshairSettingDefin_truncated
