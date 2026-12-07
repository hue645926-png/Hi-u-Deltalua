-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.LuaMemory.LuaMemoryReleaser
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LuaMemoryReleaser = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaMemory.LuaMemoryReleaser][string:_ProcessReleaseResouces].<upvalue:loginfo>
LuaMemoryReleaser.ProcessReleaseResouces = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaMemory.LuaMemoryReleaser][string:_ReleaseObjectPool].<upvalue:logerror>
LuaMemoryReleaser.ReleaseObjectPool = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return LuaMemoryReleaser
