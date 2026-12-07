-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyViewV1HotScroll_<truncated>
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ModeLobbyViewV1HotScroll_truncated = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyViewV1HotScroll_<truncated>][string:Install].<upvalue:_InstallModeHallSmallItemPoolFix>.<upvalue:loginfo>
ModeLobbyViewV1HotScroll_truncated.Install = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyViewV1HotScroll_<truncated>][string:Install].<upvalue:_LogicFn>.<upvalue:logwarning>
ModeLobbyViewV1HotScroll_truncated.Install__L393_397 = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyViewV1HotScroll_<truncated>][string:RefreshScrollCards].<upvalue:logerror>
ModeLobbyViewV1HotScroll_truncated.RefreshScrollCards = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return ModeLobbyViewV1HotScroll_truncated
