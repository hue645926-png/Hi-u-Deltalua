-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4Chal<truncated>
-- Debug sources: @GunsmithSolutionProcessor4Challenge.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithSolutionProcessor4Chal_truncated = {}

-- Original source @GunsmithSolutionProcessor4Challenge.lua, lines 13-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4Chal<truncated>][string:Ctor]
GunsmithSolutionProcessor4Chal_truncated.Ctor = function(self)
end

-- Original source @GunsmithSolutionProcessor4Challenge.lua, lines 20-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4Chal<truncated>][string:_GetShareSourceType]
GunsmithSolutionProcessor4Chal_truncated.GetShareSourceType = function(self, bIsRange)
  if bIsRange then
    return EGunsmtihSolutionShareSourceType.GunsmithChallengeRangeInspector
  end
  return EGunsmtihSolutionShareSourceType.GunsmithChallengeInspector
end

-- Original source @GunsmithSolutionProcessor4Challenge.lua, lines 29-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4Chal<truncated>][string:GetModelString]
GunsmithSolutionProcessor4Chal_truncated.GetModelString = function(self, groupID)
  return Module.Gunsmith.Config.Loc.GunsmithSolutionSaveConfirmUIChallengeTitle
end

return GunsmithSolutionProcessor4Chal_truncated
