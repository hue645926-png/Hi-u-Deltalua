-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteHudBase
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ControllerRouletteHudBase = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteHudBase][string:OnClientSelfReborn].<upvalue:loginfo>
ControllerRouletteHudBase.OnClientSelfReborn = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteHudBase][string:_PrepareGeometryData].<upvalue:logerror>
ControllerRouletteHudBase.PrepareGeometryData = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return ControllerRouletteHudBase
