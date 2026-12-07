-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HeroModule.UI.HeroMain.HeroSelectTips
-- Debug sources: @HeroSelectTips.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HeroSelectTips = {}

-- Original source @HeroSelectTips.lua, lines 9-11.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroSelectTips][string:Ctor]
HeroSelectTips.Ctor = function(self)
  self._wtTipStr = self:Wnd("DFTextBlock_69", UITextBlock)
end

-- Original source @HeroSelectTips.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroSelectTips][string:SetTipStr]
HeroSelectTips.SetTipStr = function(self, tipStr)
  self._wtTipStr:SetText(tipStr)
end

return HeroSelectTips
