-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DirectLoginTracker_OS = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:AutoMountListeners].<upvalue:loginfo>
DirectLoginTracker_OS.AutoMountListeners = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:AutoMountListeners].<upvalue:logwarning>
DirectLoginTracker_OS.AutoMountListeners__L393_397 = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS][string:ReportFriendPlayingExposure].<upvalue:_Guard>.<upvalue:logerror>
DirectLoginTracker_OS.ReportFriendPlayingExposure = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return DirectLoginTracker_OS
