-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ArmedForceRecommendationsL_truncated = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:TryGetSystemOutfitPropInfo_Equip].<upvalue:loginfo>
ArmedForceRecommendationsL_truncated.TryGetSystemOutfitPropInfo_Equip = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:TryGetBagSpaceContainerFitPresetDataProcessByLastItems].<upvalue:logwarning>
ArmedForceRecommendationsL_truncated.TryGetBagSpaceContainerFitPresetDataProcessByLastItems = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:_TryIncreaseToSlotProcess].<upvalue:logerror>
ArmedForceRecommendationsL_truncated.TryIncreaseToSlotProcess = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return ArmedForceRecommendationsL_truncated
