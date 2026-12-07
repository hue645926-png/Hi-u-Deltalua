-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.LuaFraming.LuaFramingManager
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LuaFramingManager = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaFraming.LuaFramingManager][string:LateUpdate].<upvalue:log>.<upvalue:loginfo>
LuaFramingManager.LateUpdate = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaFraming.LuaFramingManager][string:FlushByTaskId].<upvalue:logw>.<upvalue:logwarning>
LuaFramingManager.FlushByTaskId = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

return LuaFramingManager
