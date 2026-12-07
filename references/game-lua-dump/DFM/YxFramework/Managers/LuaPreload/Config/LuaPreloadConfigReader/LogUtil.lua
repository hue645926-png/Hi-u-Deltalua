-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.LuaPreload.Config.LuaPreloadConfigReader
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LuaPreloadConfigReader = {}

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaPreload.Config.LuaPreloadConfigReader][string:_AppendList].<upvalue:logerror>
LuaPreloadConfigReader.AppendList = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return LuaPreloadConfigReader
