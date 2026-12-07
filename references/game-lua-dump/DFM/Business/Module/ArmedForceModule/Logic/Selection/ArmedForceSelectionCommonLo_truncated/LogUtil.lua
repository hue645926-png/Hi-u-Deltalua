-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ArmedForceModule.Logic.Selection.ArmedForceSelectionCommonLo<truncated>
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ArmedForceSelectionCommonLo_truncated = {}

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.Selection.ArmedForceSelectionCommonLo<truncated>][string:CommonGenMeleeMergeDataListV2].<upvalue:logwarning>
ArmedForceSelectionCommonLo_truncated.CommonGenMeleeMergeDataListV2 = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.Selection.ArmedForceSelectionCommonLo<truncated>][string:CommonGenMeleeMergeDataListV2].<upvalue:logerror>
ArmedForceSelectionCommonLo_truncated.CommonGenMeleeMergeDataListV2__L398_402 = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return ArmedForceSelectionCommonLo_truncated
