-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @StageSignalEmitter.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local StageSignalEmitter = {}

-- Original source @StageSignalEmitter.lua, lines 36-80.
-- First live path: PRIMARY._G[string:__DebugOnly_SubStageName]
StageSignalEmitter.DebugOnly_SubStageName = function(subStage)
  if subStage == ESubStage.None then
    return "ESubStage.None"
  end
  if subStage == ESubStage.HallMain then
    return "ESubStage.HallMain"
  end
  if subStage == ESubStage.PVESettlement then
    return "ESubStage.PVESettlement"
  end
  if subStage == ESubStage.WeaponAssemble then
    return "ESubStage.WeaponAssemble"
  end
  if subStage == ESubStage.SafeHouse3D then
    return "ESubStage.SafeHouse3D"
  end
  if subStage == ESubStage.SandBoxMap then
    return "ESubStage.SandBoxMap"
  end
  if subStage == ESubStage.InGame then
    return "ESubStage.InGame"
  end
  if subStage == ESubStage.HallMall then
    return "ESubStage.HallMall"
  end
  if subStage == ESubStage.HallBattlePass then
    return "ESubStage.HallBattlePass"
  end
  if subStage == ESubStage.HallActivity then
    return "ESubStage.HallActivity"
  end
  if subStage == ESubStage.HallIndividual then
    return "ESubStage.HallIndividual"
  end
  if subStage == ESubStage.HallCollections then
    return "ESubStage.HallCollections"
  end
  if subStage == ESubStage.HallLevelUnlock then
    return "ESubStage.HallLevelUnlock"
  end
  if subStage == ESubStage.HallBlueprint then
    return "ESubStage.HallBlueprint"
  end
  if subStage == ESubStage.HallSceneCapture2D then
    return "ESubStage.HallSceneCapture2D"
  end
  if subStage == ESubStage.HallMPEquip then
    return "ESubStage.HallMPEquip"
  end
  if subStage == ESubStage.HallSOLEquip then
    return "ESubStage.HallSOLEquip"
  end
  if subStage == ESubStage.HallHero then
    return "ESubStage.HallHero"
  end
  if subStage == ESubStage.HallMatch then
    return "ESubStage.HallMatch"
  end
  if subStage == ESubStage.HallSecretService then
    return "ESubStage.HallSecretService"
  end
  if subStage == ESubStage.HallMpLobby then
    return "ESubStage.HallMpLobby"
  end
  if subStage == ESubStage.HallWeaponShow then
    return "ESubStage.HallWeaponShow"
  end
  if subStage == ESubStage.HallStarLink then
    return "ESubStage.HallStarLink"
  end
  if subStage == ESubStage.Lottery then
    return "ESubStage.Lottery"
  end
  if subStage == ESubStage.HallCollectionNew then
    return "ESubStage.HallCollectionNew"
  end
  if subStage == ESubStage.HallLevelUp then
    return "ESubStage.HallLevelUp"
  end
  if subStage == ESubStage.HallVehicle then
    return "ESubStage.HallVehicle"
  end
  if subStage == ESubStage.Range then
    return "ESubStage.Range"
  end
  if subStage == ESubStage.MainFlowLobby then
    return "ESubStage.MainFlowLobby"
  end
  if subStage == ESubStage.WeaponDisplay then
    return "ESubStage.WeaponDisplay"
  end
  if subStage == ESubStage.HallCollectionV2 then
    return "ESubStage.HallCollectionV2"
  end
  if subStage == ESubStage.LotteryCollection then
    return "ESubStage.LotteryCollection"
  end
  if subStage == ESubStage.OperatorItem then
    return "ESubStage.OperatorItem"
  end
  if subStage == ESubStage.LotteryV2 then
    return "ESubStage.LotteryV2"
  end
  if subStage == ESubStage.CollectionKnife then
    return "ESubStage.CollectionKnife"
  end
  if subStage == ESubStage.OperatorWatch then
    return "ESubStage.OperatorWatch"
  end
  if subStage == ESubStage.HallPendantShow then
    return "ESubStage.HallPendantShow"
  end
  if subStage == ESubStage.WeaponSequence then
    return "ESubStage.WeaponSequence"
  end
  if subStage == ESubStage.CollectionHanging then
    return "ESubStage.CollectionHanging"
  end
  if subStage == ESubStage.Armory then
    return "ESubStage.Armory"
  end
  if subStage == ESubStage.CollectionRoom then
    return "ESubStage.CollectionRoom"
  end
  if subStage == ESubStage.CollectionLibrary then
    return "ESubStage.CollectionLibrary"
  end
  return tostring(subStage)
end

return StageSignalEmitter
