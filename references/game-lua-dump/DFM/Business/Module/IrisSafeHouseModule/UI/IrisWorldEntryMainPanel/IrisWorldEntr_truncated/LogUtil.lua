-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IrisWorldEntr_truncated = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:OnActivate].<upvalue:loginfo>
IrisWorldEntr_truncated.OnActivate = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_TryCreateSOLChallengeRewardEntrance].<upvalue:logwarning>
IrisWorldEntr_truncated.TryCreateSOLChallengeRewardEntrance = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_ToggleBarSwitchMode].<upvalue:logerror>
IrisWorldEntr_truncated.ToggleBarSwitchMode = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return IrisWorldEntr_truncated
