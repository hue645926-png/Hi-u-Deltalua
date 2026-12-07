-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4SOL
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithPartProcessor4SOL = {}

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4SOL][string:ProcessesGetPartMainListUIDatas4Purchase].<upvalue:logerror>
GunsmithPartProcessor4SOL.ProcessesGetPartMainListUIDatas4Purchase = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return GunsmithPartProcessor4SOL
