-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.LocalizeServer
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LocalizeServer = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LocalizeServer][string:OnDestroyServer].<upvalue:log>.<upvalue:loginfo>
LocalizeServer.OnDestroyServer = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LocalizeServer][string:FetchLocalizationPatch].<upvalue:logerror>
LocalizeServer.FetchLocalizationPatch = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return LocalizeServer
