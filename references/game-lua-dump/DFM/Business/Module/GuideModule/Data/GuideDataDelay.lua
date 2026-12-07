-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GuideModule.Data.GuideDataDelay
-- Debug sources: @GuideDataDelay.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideDataDelay = {}

-- Original source @GuideDataDelay.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataDelay][string:Ctor]
GuideDataDelay.Ctor = function(self)
  self._timerHandler = nil
end

-- Original source @GuideDataDelay.lua, lines 18-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataDelay][string:OnStartGuide]
GuideDataDelay.OnStartGuide = function(self)
end

-- Original source @GuideDataDelay.lua, lines 21-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataDelay][string:OnPause]
GuideDataDelay.OnPause = function(self)
  if self._guideCfg.IsSwallowTouch then
    local mainUI = Module.Guide.Field:GetMainUI()
    if mainUI then
      mainUI:SetSwallowTouchState(false)
    end
  end
end

-- Original source @GuideDataDelay.lua, lines 34-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataDelay][string:OnRestart]
GuideDataDelay.OnRestart = function(self)
  if self._guideCfg.IsSwallowTouch then
    local mainUI = Module.Guide.Field:GetMainUI()
    if mainUI then
      mainUI:SetSwallowTouchState(true)
    end
  end
end

return GuideDataDelay
