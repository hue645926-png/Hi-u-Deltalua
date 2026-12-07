-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonVideoFullScreenV_truncated = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:RefreshHideSkipBtnDelayHandle].<upvalue:loginfo>
CommonVideoFullScreenV_truncated.RefreshHideSkipBtnDelayHandle = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:OnMediaPlayEnd].<upvalue:logwarning>
CommonVideoFullScreenV_truncated.OnMediaPlayEnd = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoFullScreenV<truncated>][string:OnMediaPlayStatsReported].<upvalue:logerror>
CommonVideoFullScreenV_truncated.OnMediaPlayStatsReported = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return CommonVideoFullScreenV_truncated
