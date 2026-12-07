-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDDownloadCenterPan<truncated>
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDDownloadCenterPan_truncated = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDDownloadCenterPan<truncated>][string:_OnProcessDownloadTypeWidget].<upvalue:loginfo>
SystemSettingHDDownloadCenterPan_truncated.OnProcessDownloadTypeWidget = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

return SystemSettingHDDownloadCenterPan_truncated
