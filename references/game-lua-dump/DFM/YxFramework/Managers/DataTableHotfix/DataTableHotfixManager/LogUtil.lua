-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.DataTableHotfix.DataTableHotfixManager
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DataTableHotfixManager = {}

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.DataTableHotfix.DataTableHotfixManager][string:_UnitTest_8].<upvalue:logerror>
DataTableHotfixManager.UnitTest_8 = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return DataTableHotfixManager
