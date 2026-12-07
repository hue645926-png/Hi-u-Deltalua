-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SandBoxMapModule.Logic.SandBoxMapGMLogic
-- Debug sources: @SandBoxMapGMLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SandBoxMapGMLogic = {}

-- Original source @SandBoxMapGMLogic.lua, lines 13-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.Logic.SandBoxMapGMLogic][string:GMHide3DUI]
SandBoxMapGMLogic.GMHide3DUI = function(bHide)
  local POIActors
  POIActors = UGameplayStatics.GetAllActorsOfClass(GetWorld(), APOIActor, POIActors)
  if POIActors:Num() > 0 then
    for key, value in pairs(POIActors) do
      local name = UKismetSystemLibrary.GetDisplayName(value)
      if string.starts_with(name, "TextActor") then
        value:SetActorHiddenInGame(bHide)
        loginfo(string.format("[SandBoxMap] POIActors Set actor:%s hide:%s", name, bHide))
      end
    end
  else
    loginfo("[SandBoxMap] POIActors class not exist")
  end
end

-- Original source @SandBoxMapGMLogic.lua, lines 29-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.Logic.SandBoxMapGMLogic][string:GMSetPlayMapInSeq]
SandBoxMapGMLogic.GMSetPlayMapInSeq = function(bPlay)
  Module.SandBoxMap.Field:GMSetPlayMapInSeq(bPlay)
end

-- Original source @SandBoxMapGMLogic.lua, lines 33-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.Logic.SandBoxMapGMLogic][string:GMHideGrow]
SandBoxMapGMLogic.GMHideGrow = function(bHide)
  local buildActor = UGPQuestUtils.GetActorByName(GetWorld(), "BP_SpaceCenter_Glow2")
  if buildActor then
    buildActor:SetActorHiddenInGame(bHide)
  end
  buildActor = UGPQuestUtils.GetActorByName(GetWorld(), "BP_SpaceCenter_Glow_4")
  if buildActor then
    buildActor:SetActorHiddenInGame(bHide)
  end
  buildActor = UGPQuestUtils.GetActorByName(GetWorld(), "BP_SpaceCenter_Glow_2")
  if buildActor then
    buildActor:SetActorHiddenInGame(bHide)
  end
end

-- Original source @SandBoxMapGMLogic.lua, lines 48-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.Logic.SandBoxMapGMLogic][string:GMHideBuildings]
SandBoxMapGMLogic.GMHideBuildings = function(bHide)
  local buildActor = UGPQuestUtils.GetActorByName(GetWorld(), "SM_EFX_Sandbox_01C_2")
  if buildActor then
    buildActor:SetActorHiddenInGame(bHide)
  end
  buildActor = UGPQuestUtils.GetActorByName(GetWorld(), "SM_EFX_Sandbox_01D_5")
  if buildActor then
    buildActor:SetActorHiddenInGame(bHide)
  end
  buildActor = UGPQuestUtils.GetActorByName(GetWorld(), "SM_EFX_Sandbox_01E_9")
  if buildActor then
    buildActor:SetActorHiddenInGame(bHide)
  end
  buildActor = UGPQuestUtils.GetActorByName(GetWorld(), "SM_EFX_Sandbox_01F_12")
  if buildActor then
    buildActor:SetActorHiddenInGame(bHide)
  end
  buildActor = UGPQuestUtils.GetActorByName(GetWorld(), "SM_EFX_Sandbox_01I_15")
  if buildActor then
    buildActor:SetActorHiddenInGame(bHide)
  end
  buildActor = UGPQuestUtils.GetActorByName(GetWorld(), "SM_EFX_Sandbox_01J_18")
  if buildActor then
    buildActor:SetActorHiddenInGame(bHide)
  end
  buildActor = UGPQuestUtils.GetActorByName(GetWorld(), "SM_EFX_Sandbox_01K_2")
  if buildActor then
    buildActor:SetActorHiddenInGame(bHide)
  end
end

-- Original source @SandBoxMapGMLogic.lua, lines 79-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.Logic.SandBoxMapGMLogic][string:GMHideLine]
SandBoxMapGMLogic.GMHideLine = function(bHide)
  local buildActor = UGPQuestUtils.GetActorByName(GetWorld(), "SM_EFX_Sandbox_Line_01_2")
  if buildActor then
    buildActor:SetActorHiddenInGame(bHide)
  end
end

-- Original source @SandBoxMapGMLogic.lua, lines 86-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.Logic.SandBoxMapGMLogic][string:GMHideMap]
SandBoxMapGMLogic.GMHideMap = function(bHide)
  local buildActor = UGPQuestUtils.GetActorByName(GetWorld(), "SM_EFX_Sandbox_01B2")
  if buildActor then
    buildActor:SetActorHiddenInGame(bHide)
  end
end

-- Original source @SandBoxMapGMLogic.lua, lines 93-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.Logic.SandBoxMapGMLogic][string:GMHideParticles]
SandBoxMapGMLogic.GMHideParticles = function(bHide)
  local POIActors
  POIActors = UGameplayStatics.GetAllActorsOfClass(GetWorld(), AEmitter, POIActors)
  if POIActors:Num() > 0 then
    for key, value in pairs(POIActors) do
      local name = UKismetSystemLibrary.GetDisplayName(value)
      if string.starts_with(name, "P_EFX_circle") then
        value:SetActorHiddenInGame(bHide)
        loginfo(string.format("[SandBoxMap] POIActors Set actor:%s hide:%s", name, bHide))
      end
    end
  else
    loginfo("[SandBoxMap] POIActors class not exist")
  end
end

-- Original source @SandBoxMapGMLogic.lua, lines 110-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.Logic.SandBoxMapGMLogic][string:GMHideSelect]
SandBoxMapGMLogic.GMHideSelect = function(bHide)
  local POIActors
  POIActors = UGameplayStatics.GetAllActorsOfClass(GetWorld(), APOIActor, POIActors)
  if POIActors:Num() > 0 then
    for key, value in pairs(POIActors) do
      local name = UKismetSystemLibrary.GetDisplayName(value)
      if string.starts_with(name, "Select") then
        value:SetActorHiddenInGame(bHide)
        loginfo(string.format("[SandBoxMap] POIActors Set actor:%s hide:%s", name, bHide))
      end
    end
  else
    loginfo("[SandBoxMap] POIActors class not exist")
  end
end

-- Original source @SandBoxMapGMLogic.lua, lines 126-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.Logic.SandBoxMapGMLogic][string:GMHideGrowth]
SandBoxMapGMLogic.GMHideGrowth = function(bHide)
  local POIActors
  POIActors = UGameplayStatics.GetAllActorsOfClass(GetWorld(), APOIActor, POIActors)
  if POIActors:Num() > 0 then
    for key, value in pairs(POIActors) do
      local name = UKismetSystemLibrary.GetDisplayName(value)
      if string.starts_with(name, "GrowthPOI") then
        value:SetActorHiddenInGame(bHide)
        loginfo(string.format("[SandBoxMap] POIActors Set actor:%s hide:%s", name, bHide))
      end
    end
  else
    loginfo("[SandBoxMap] POIActors class not exist")
  end
end

-- Original source @SandBoxMapGMLogic.lua, lines 142-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.Logic.SandBoxMapGMLogic][string:GMHideBGPlane]
SandBoxMapGMLogic.GMHideBGPlane = function(bHide)
  local buildActor = UGPQuestUtils.GetActorByName(GetWorld(), "SM_EFX_Sandbox_01A_7")
  if buildActor then
    buildActor:SetActorHiddenInGame(bHide)
  end
end

-- Original source @SandBoxMapGMLogic.lua, lines 149-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.Logic.SandBoxMapGMLogic][string:GMHideFog]
SandBoxMapGMLogic.GMHideFog = function(bHide)
  local buildActor = UGameplayStatics.GetAllActorsWithTag(GetWorld(), "SandBoxMapFog", buildActor)
  if buildActor:Num() > 0 then
    for _, v in pairs(buildActor) do
      v:SetActorHiddenInGame(bHide)
    end
  end
end

return SandBoxMapGMLogic
