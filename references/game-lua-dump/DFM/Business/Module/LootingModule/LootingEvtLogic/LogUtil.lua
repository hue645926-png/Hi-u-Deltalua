-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LootingModule.LootingEvtLogic
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LootingEvtLogic = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:_OnHUDHealthDamaged].<upvalue:loginfo>
LootingEvtLogic.OnHUDHealthDamaged = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:_OnHUDHealthDamaged].<upvalue:logwarning>
LootingEvtLogic.OnHUDHealthDamaged__L393_397 = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:UnBindLuaEvents].<upvalue:logerror>
LootingEvtLogic.UnBindLuaEvents = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return LootingEvtLogic
