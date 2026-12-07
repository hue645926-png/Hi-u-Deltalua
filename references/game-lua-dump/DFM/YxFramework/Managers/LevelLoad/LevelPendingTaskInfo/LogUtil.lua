-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.LevelLoad.LevelPendingTaskInfo
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LevelPendingTaskInfo = {}

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelPendingTaskInfo][string:OnTaskTimeout].<upvalue:logwarning>
LevelPendingTaskInfo.OnTaskTimeout = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelPendingTaskInfo][string:DoneTask].<upvalue:logerror>
LevelPendingTaskInfo.DoneTask = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return LevelPendingTaskInfo
