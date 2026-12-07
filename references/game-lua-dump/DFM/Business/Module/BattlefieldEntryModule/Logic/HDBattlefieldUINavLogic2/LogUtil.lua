-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.BattlefieldEntryModule.Logic.HDBattlefieldUINavLogic2
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HDBattlefieldUINavLogic2 = {}

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.HDBattlefieldUINavLogic2][string:Init].<upvalue:logwarning>
HDBattlefieldUINavLogic2.Init = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.HDBattlefieldUINavLogic2][string:Init].<upvalue:_primaryTabGroupInfos>[number:1][string:logBtnClick].<upvalue:logerror>
HDBattlefieldUINavLogic2.Init_logBtnClick = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return HDBattlefieldUINavLogic2
