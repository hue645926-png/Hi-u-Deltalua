-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Si<truncated>
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithUIContextProcessor4Si_truncated = {}

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Si<truncated>][string:SyncRemovePartNode].<upvalue:logerror>
GunsmithUIContextProcessor4Si_truncated.SyncRemovePartNode = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return GunsmithUIContextProcessor4Si_truncated
