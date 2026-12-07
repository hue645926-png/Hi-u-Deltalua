-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @FogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FogUtil = {}

-- Original source @FogUtil.lua, lines 5-15.
-- First live path: PRIMARY._G[string:FogUtil][string:SetMiniWorldFog]
FogUtil.FogUtil_SetMiniWorldFog = function(bEnabled, fogName)
  if bEnabled then
    if fogName then
      FogUtil.ActivateHeightFog("Nothing")
      FogUtil.ActivateHeightFog(fogName)
    end
  else
    FogUtil.ActivateHeightFog("Nothing")
  end
  logerror("[echewzhu]FogUtil enable")
end

-- Original source @FogUtil.lua, lines 17-19.
-- First live path: PRIMARY._G[string:FogUtil][string:ActivateHeightFog]
FogUtil.FogUtil_ActivateHeightFog = function(fogName)
  UDFHeightFogSubsystem.Get(GetWorld()):ActivateHeightFog(fogName)
end

-- Original source @FogUtil.lua, lines 21-23.
-- First live path: PRIMARY._G[string:FogUtil][string:DeactiveHeightFog]
FogUtil.FogUtil_DeactiveHeightFog = function(fogName)
  UDFHeightFogSubsystem.Get(GetWorld()):DeactivateHeightFog(fogName)
end

return FogUtil
