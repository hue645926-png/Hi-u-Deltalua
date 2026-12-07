-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDArmedForc<truncated>
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDArmedForc_truncated = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDArmedForc<truncated>][string:SetAbandonDefaultSelect].<upvalue:loginfo>
SystemSettingHDArmedForc_truncated.SetAbandonDefaultSelect = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDArmedForc<truncated>][string:_OnGetItemCount].<upvalue:logwarning>
SystemSettingHDArmedForc_truncated.OnGetItemCount = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

return SystemSettingHDArmedForc_truncated
