-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DeathDamageInfoViewNew = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:RefreshWithWeaponCommonInfo_Melee].<upvalue:loginfo>
DeathDamageInfoViewNew.RefreshWithWeaponCommonInfo_Melee = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:_OnSpace2NextStep].<upvalue:logwarning>
DeathDamageInfoViewNew.OnSpace2NextStep = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:_OnEliminationReplayBtnClicked].<upvalue:logerror>
DeathDamageInfoViewNew.OnEliminationReplayBtnClicked = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return DeathDamageInfoViewNew
