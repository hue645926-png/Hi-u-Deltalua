-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseEventLogic
-- Debug sources: @IrisSafeHouseEventLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IrisSafeHouseEventLogic = {}

-- Original source @IrisSafeHouseEventLogic.lua, lines 14-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseEventLogic][string:AddIrisSafeHouseListeners]
IrisSafeHouseEventLogic.AddIrisSafeHouseListeners = function()
  Module.CommonBar.Config.evtOnCommonBarBasisViewReady:AddListener(IrisSafeHouseEventLogic.OnTopBarBasisViewReady_SafeHouse)
  LuaGlobalEvents.evtLuaHandleUEPreGC:AddListener(IrisSafeHouseEventLogic.OnLuaHandleUEPreGC)
  if not isvalid(IrisSafeHouseEventLogic.Pawn) then
    local localCtrl = UGameplayStatics.GetPlayerController(GetWorld(), 0)
    if isvalid(localCtrl) then
      local pawn = localCtrl:GetPawn()
      if isvalid(pawn) and LAI.GetObjectClass(pawn) == APawn then
        IrisSafeHouseEventLogic.Pawn = pawn
      end
    end
  end
end

-- Original source @IrisSafeHouseEventLogic.lua, lines 28-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseEventLogic][string:RemoveIrisSafeHouseListeners]
IrisSafeHouseEventLogic.RemoveIrisSafeHouseListeners = function()
  Module.CommonBar.Config.evtOnCommonBarBasisViewReady:RemoveListener(IrisSafeHouseEventLogic.OnTopBarBasisViewReady_SafeHouse)
  LuaGlobalEvents.evtLuaHandleUEPreGC:RemoveListener(IrisSafeHouseEventLogic.OnLuaHandleUEPreGC)
end

-- Original source @IrisSafeHouseEventLogic.lua, lines 33-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseEventLogic][string:OnTopBarBasisViewReady_SafeHouse]
IrisSafeHouseEventLogic.OnTopBarBasisViewReady_SafeHouse = function(uiIns)
  if IsHD() then
    Module.IrisSafeHouse:InitMainTab()
    Module.IrisSafeHouse:OpenMainTabView(9)
  else
    Facade.UIManager:AsyncShowUI(UIName2ID.IrisWorldEntryMainPanel)
  end
end

-- Original source @IrisSafeHouseEventLogic.lua, lines 42-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseEventLogic][string:OnEnterIrisSafeHouseProcess]
IrisSafeHouseEventLogic.OnEnterIrisSafeHouseProcess = function()
end

-- Original source @IrisSafeHouseEventLogic.lua, lines 49-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseEventLogic][string:AddModeHallListeners]
IrisSafeHouseEventLogic.AddModeHallListeners = function()
  Module.CommonBar.Config.evtOnCommonBarBasisViewReady:AddListener(IrisSafeHouseEventLogic.OnTopBarBasisViewReady_ModeHall)
end

-- Original source @IrisSafeHouseEventLogic.lua, lines 53-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseEventLogic][string:RemoveModeHallListeners]
IrisSafeHouseEventLogic.RemoveModeHallListeners = function()
  Module.CommonBar.Config.evtOnCommonBarBasisViewReady:RemoveListener(IrisSafeHouseEventLogic.OnTopBarBasisViewReady_ModeHall)
end

-- Original source @IrisSafeHouseEventLogic.lua, lines 57-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseEventLogic][string:OnTopBarBasisViewReady_ModeHall]
IrisSafeHouseEventLogic.OnTopBarBasisViewReady_ModeHall = function(uiIns)
end

-- Original source @IrisSafeHouseEventLogic.lua, lines 60-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseEventLogic][string:OnLuaHandleUEPreGC]
IrisSafeHouseEventLogic.OnLuaHandleUEPreGC = function()
  if not MemoryUtil.IsLogicLowMemoryDevice() then
    return
  end
  local currentGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  if not Facade.GameFlowManager:CheckMainFlowSOL(currentGameFlow) and currentGameFlow ~= EGameFlowStageType.Lobby then
    loginfo("IrisSafeHouseEventLogic.OnLuaHandleUEPreGC blocked because not in SafeHouse gf")
    return
  end
  if #ItemOperaTool.SafeHouseCharacterIsUsedBy > 0 then
    loginfo("IrisSafeHouseEventLogic.OnLuaHandleUEPreGC blocked because character is used by", table.concat(ItemOperaTool.SafeHouseCharacterIsUsedBy, ","))
    return
  end
  if Server.MatchServer:GetIsWaitForGotoGame() then
    loginfo("IrisSafeHouseEventLogic.OnLuaHandleUEPreGC blocked because IsWaitForGotoGame")
    return
  end
  local world = GetWorld()
  if world and isvalid(world) then
  else
    return
  end
  local localCtrl = UGameplayStatics.GetPlayerController(world, 0)
  if not localCtrl or not isvalid(localCtrl) then
    loginfo("IrisSafeHouseEventLogic.OnLuaHandleUEPreGC unable to find local controller")
    return
  end
  if not localCtrl.bHasSpawnCharacter then
    loginfo("IrisSafeHouseEventLogic.OnLuaHandleUEPreGC hasn't spawn character yet")
    return
  end
  local character = localCtrl:GetPawn()
  if not isvalid(character) then
    logerror("IrisSafeHouseEventLogic.OnLuaHandleUEPreGC unable to find local character")
    return
  end
  local pawn = IrisSafeHouseEventLogic.Pawn
  if not isvalid(pawn) then
    pawn = GetWorld():SpawnActor(APawn, character:K2_GetActorLocation(), character:K2_GetActorRotation())
    IrisSafeHouseEventLogic.Pawn = pawn
  end
  if not isvalid(pawn) then
    loginfo("IrisSafeHouseEventLogic.OnLuaHandleUEPreGC unable to spawn a pawn")
    return
  end
  logerror("IrisSafeHouseEventLogic.OnLuaHandleUEPreGC destroy character")
  local weaponCmp = UE.GameplayBlueprintHelper.FindComponentByClass(character, UE.WeaponManagerComponent)
  if isvalid(weaponCmp) then
    weaponCmp:RemoveAllWeapon(true)
  end
  pawn:K2_SetActorLocation(character:K2_GetActorLocation(), false, HitResult, false)
  pawn:K2_SetActorRotation(character:K2_GetActorRotation(), false)
  localCtrl:Possess(pawn)
  character:K2_DestroyActor()
  localCtrl.bHasSpawnCharacter = false
end

return IrisSafeHouseEventLogic
