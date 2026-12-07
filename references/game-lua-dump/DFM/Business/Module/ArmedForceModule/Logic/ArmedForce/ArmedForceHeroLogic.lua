-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceHeroLogic
-- Debug source: @ArmedForceHeroLogic.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/Logic/ArmedForce/ArmedForceHeroLogic.lua
-- Native chunk: module_bytecode/000189_ArmedForceHeroLogic.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local ArmedForceHeroLogic = {}
local ArmedForceRecommendationsLogic = require("DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsLogic")

function ArmedForceHeroLogic.GetFixedAbilityAndAbilityListProcess(heroId, gamemode)
  local heroAbilityParam = {heroId = heroId, gamemode = gamemode}
  local armAbilityId, abilityList = ArmedForceRecommendationsLogic.GetFitAbilityByHeroAbilityParam(heroAbilityParam)
  return armAbilityId, abilityList
end

function ArmedForceHeroLogic.GetHeroModeLastAbilityProcess(heroId, gamemode)
  return Server.HeroServer:GetHeroModeLastAbility(heroId, gamemode)
end

function ArmedForceHeroLogic.GetIsShowHeroArmedTab()
  loginfo("ArmedForceHeroLogic.GetIsShowHeroArmedTab")
  local heroConstantTable = Module.ArmedForce.Config.heroConstantTable
  local constantRow = heroConstantTable and heroConstantTable.IsShowArmedTab
  return constantRow and constantRow.Value == "1"
end

return ArmedForceHeroLogic
