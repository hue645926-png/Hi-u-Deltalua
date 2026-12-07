-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCardVideoComponent
-- Debug sources: @HeroCardVideoComponent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HeroCardVideoComponent = {}

-- Original source @HeroCardVideoComponent.lua, lines 13-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCardVideoComponent][string:Ctor]
HeroCardVideoComponent.Ctor = function(self)
  self._wtVideoComp = self:Wnd("WBP_CommonVideoComponent", CommonVideoComponent)
end

-- Original source @HeroCardVideoComponent.lua, lines 18-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCardVideoComponent][string:OnInitExtraData]
HeroCardVideoComponent.OnInitExtraData = function(self)
  self._wtVideoComp:InitComponent(false)
end

-- Original source @HeroCardVideoComponent.lua, lines 31-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCardVideoComponent][string:Play]
HeroCardVideoComponent.Play = function(self, videoName)
  if videoName ~= nil and videoName ~= "" then
    self._wtVideoComp:Play(videoName)
  end
end

-- Original source @HeroCardVideoComponent.lua, lines 38-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCardVideoComponent][string:Stop]
HeroCardVideoComponent.Stop = function(self)
  self._wtVideoComp:Stop()
end

return HeroCardVideoComponent
