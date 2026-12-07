-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HeroModule.HeroConfig
-- Debug sources: @HeroConfig.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HeroConfig = {}

-- Original source @HeroConfig.lua, lines 65-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroConfig][string:HeroModeConfig][number:1][string:postSelectedAction]
HeroConfig.HeroModeConfig_postSelectedAction = function(...)
end

-- Original source @HeroConfig.lua, lines 70-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroConfig][string:HeroModeConfig][number:2][string:postSelectedAction]
HeroConfig.HeroModeConfig_postSelectedAction__L70_77 = function(heroId)
  local _, expertId = Server.HeroServer:GetCurModeExpertDataByHeroId(heroId, EArmedForceMode.MP)
  local curTempId = Server.ArmedForceServer:GetMPCurTempExpertId()
  if curTempId ~= expertId then
    Server.ArmedForceServer:SetMPCurTempExpertId(expertId)
  end
end

-- Original source @HeroConfig.lua, lines 481-483.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroConfig][string:ShouldDisplayGeneralCard]
HeroConfig.ShouldDisplayGeneralCard = function()
  return IsBuildRegionCN()
end

return HeroConfig
