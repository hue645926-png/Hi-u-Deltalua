-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GuideModule.Data.GuideDataEvent
-- Debug sources: @GuideDataEvent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideDataEvent = {}

-- Original source @GuideDataEvent.lua, lines 12-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataEvent][string:Ctor]
GuideDataEvent.Ctor = function(self)
  self._timerHandler = nil
end

-- Original source @GuideDataEvent.lua, lines 16-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataEvent][string:Destroy]
GuideDataEvent.Destroy = function(self)
end

-- Original source @GuideDataEvent.lua, lines 19-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataEvent][string:OnPause]
GuideDataEvent.OnPause = function(self)
  if self._guideCfg.IsSwallowTouch then
    local mainUI = Module.Guide.Field:GetMainUI()
    if mainUI then
      mainUI:SetSwallowTouchState(false)
    end
  end
end

-- Original source @GuideDataEvent.lua, lines 28-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataEvent][string:OnRestart]
GuideDataEvent.OnRestart = function(self)
  if self._guideCfg.IsSwallowTouch then
    local mainUI = Module.Guide.Field:GetMainUI()
    if mainUI then
      mainUI:SetSwallowTouchState(true)
    end
  end
end

return GuideDataEvent
