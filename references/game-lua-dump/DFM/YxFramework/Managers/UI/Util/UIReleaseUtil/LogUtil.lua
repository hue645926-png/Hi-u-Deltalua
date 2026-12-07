-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.Util.UIReleaseUtil
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIReleaseUtil = {}

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UIReleaseUtil][string:_ProcessReleaseUnbindLuaRefs_NonRecursively].<upvalue:logwarning>
UIReleaseUtil.ProcessReleaseUnbindLuaRefs_NonRecursively = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UIReleaseUtil][string:_ProcessMarkLuaPendingKill].<upvalue:logerror>
UIReleaseUtil.ProcessMarkLuaPendingKill = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return UIReleaseUtil
