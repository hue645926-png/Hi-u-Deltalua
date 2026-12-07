-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShareModule.Screenshot.HeroScreenshotHandler
-- Debug sources: @CDNScreenshotHandler.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HeroScreenshotHandler = {}

-- Original source @CDNScreenshotHandler.lua, lines 32-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.HeroScreenshotHandler][string:OnFirstScreenshot]
HeroScreenshotHandler.OnFirstScreenshot = function(self)
  BasicScreenshotHandler.OnFirstScreenshot(self)
end

-- Original source @CDNScreenshotHandler.lua, lines 50-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Screenshot.HeroScreenshotHandler][string:ForceEndThisTask]
HeroScreenshotHandler.ForceEndThisTask = function(self)
  self:StopThisScreenshot(true)
end

return HeroScreenshotHandler
