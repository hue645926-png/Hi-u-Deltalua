-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCloudSettingW<truncated>
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDCloudSettingW_truncated = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCloudSettingW<truncated>][string:_OnNameConfirmed].<upvalue:loginfo>
SystemSettingHDCloudSettingW_truncated.OnNameConfirmed = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCloudSettingW<truncated>][string:_UpdateSlotsDisplay].<upvalue:logwarning>
SystemSettingHDCloudSettingW_truncated.UpdateSlotsDisplay = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCloudSettingW<truncated>][string:_OnHoverSlot].<upvalue:logerror>
SystemSettingHDCloudSettingW_truncated.OnHoverSlot = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return SystemSettingHDCloudSettingW_truncated
