-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDModule.Hud.SafeHouse.SafeHouse3DHUD
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SafeHouse3DHUD = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.SafeHouse3DHUD][string:OnShowBegin].<upvalue:log>.<upvalue:loginfo>
SafeHouse3DHUD.OnShowBegin = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.SafeHouse3DHUD][string:_HandleInputTypeChanged].<upvalue:logwarning>
SafeHouse3DHUD.HandleInputTypeChanged = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

return SafeHouse3DHUD
