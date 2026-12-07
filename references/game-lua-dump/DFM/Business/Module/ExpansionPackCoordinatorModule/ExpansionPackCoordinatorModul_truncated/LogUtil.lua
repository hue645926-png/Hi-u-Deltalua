-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ExpansionPackCoordinatorModul_truncated = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:_MountPackByPackId].<upvalue:loginfo>
ExpansionPackCoordinatorModul_truncated.MountPackByPackId = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ExpansionPackCoordinatorModule.ExpansionPackCoordinatorModul<truncated>][string:WizardSupportGetDownloadCategary].<upvalue:logerror>
ExpansionPackCoordinatorModul_truncated.WizardSupportGetDownloadCategary = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return ExpansionPackCoordinatorModul_truncated
