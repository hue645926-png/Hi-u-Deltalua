-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic
-- Debug sources: @IrisSafeHouseSubStageLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IrisSafeHouseSubStageLogic = {}

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 58-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:Enter3DSafeHouse]
IrisSafeHouseSubStageLogic.Enter3DSafeHouse = function()
  log("Enter3DSafeHouse")
  if not IrisSafeHouseSubStageLogic._CheckSafeHousePakDownload() then
    log("Enter3DSafeHouse SafeHouse pak not download, don't enter.")
    if Module.IrisSafeHouse.Field.bEnteringSafeHouse then
      Module.IrisSafeHouse.Field.bEnteringSafeHouse = false
      IrisSafeHouseConfig.evtFinishEnterSafeHouse:Invoke(true)
    end
    return
  end
  Module.IrisSafeHouse:PreloadWeaponBlueprints("SafeHouse")
  IrisSafeHouseSubStageLogic.Load3DSafeHouse(IrisSafeHouseSubStageLogic.DEFAULT_LOAD_TIMEOUT, IrisSafeHouseSubStageLogic.OnEnter3DSafeHouse)
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 79-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:OnEnter3DSafeHouse]
IrisSafeHouseSubStageLogic.OnEnter3DSafeHouse = function()
  bIsEntering = true
  Lobby3DMapTool.MarkEnterSafeHouse3D()
  Server.IrisSafeHouseServer.bInSafeHouse3D = true
  if DFHD_LUA == 1 then
    UGPInputHelper.ClearInputMode(GetGameInstance(), false)
  end
  IrisSafeHouseSubStageLogic._StartCheckFalling()
  if Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow()) then
    Facade.UIManager:SetStackBottomKeepMode(false, "3DSafeHouse")
  end
  Facade.UIManager:PopAllUI(true, false, MapPopAllUIReason2Str.EnterSafeHouseHUD)
  Facade.UIManager:CloseAllPopUI()
  Facade.GameFlowManager:EnterSubStage(ESubStage.SafeHouse3D)
  IrisSafeHouseSubStageLogic.CheckTeleport()
  IrisSafeHouseSubStageLogic._ProcessCommercializationAsset(true)
  if Module.IrisSafeHouse.Field.bEnteringSafeHouse then
    Module.IrisSafeHouse.Field.bEnteringSafeHouse = false
    IrisSafeHouseConfig.evtFinishEnterSafeHouse:Invoke(true)
  end
  bIsEntering = false
  local localCtrl = UGameplayStatics.GetPlayerController(GetWorld(), 0)
  localCtrl:SetIsIn3DScene(true)
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 119-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:Leave3DSafeHouse]
IrisSafeHouseSubStageLogic.Leave3DSafeHouse = function(bOpenMainPanel, mainTabIndex)
  if bIsEntering then
    logwarning("IrisSafeHouseSubStageLogic.Leave3DSafeHouse happens while entering, abort")
    return
  end
  Server.IrisSafeHouseServer.bInSafeHouse3D = false
  log("Leave3DSafeHouse", mainTabIndex)
  IrisSafeHouseSubStageLogic._StopCheckFalling()
  if Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow()) then
    Facade.UIManager:SetStackBottomKeepMode(true, "3DSafeHouse")
  end
  local currentStage = Facade.GameFlowManager:GetCurrentSubStage()
  if currentStage == ESubStage.SafeHouse3D then
    Facade.GameFlowManager:EnterSubStage(ESubStage.None)
  end
  if bOpenMainPanel then
    mainTabIndex = setdefault(mainTabIndex, 1)
    if IsHD() then
      Module.IrisSafeHouse:OpenMainTabView(mainTabIndex)
    else
      Facade.UIManager:AsyncShowUI(UIName2ID.IrisWorldEntryMainPanel)
    end
  end
  if IrisSafeHouseSubStageLogic._ShouldUnload3DSafeHouse() then
    logerror("IrisSafeHouseSubStageLogic._UnloadSafeHouseConfig")
    IrisSafeHouseSubStageLogic._UnloadSafeHouseConfig()
    IrisSafeHouseSubStageLogic._ProcessCommercializationAsset(false)
    FrontendWorldResourcesTool.CleanupOnWorldLogicExit()
  end
  Module.IrisSafeHouse:ReleaseWeaponBlueprints("SafeHouse")
  ItemOperaTool.RemoveUseCharacterBusiness(ItemOperaTool.SafeHouseBusiness.SafeHouse3D)
  local localCtrl = UGameplayStatics.GetPlayerController(GetWorld(), 0)
  localCtrl:SetIsIn3DScene(false)
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 170-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:Load3DSafeHouse]
IrisSafeHouseSubStageLogic.Load3DSafeHouse = function(timeout, fPreloadFinishCallback)
  if not IrisSafeHouseSubStageLogic._CheckSafeHousePakDownload() then
    return
  end
  log("Preload3DSafeHouse")
  IrisSafeHouseSubStageLogic._LoadSafeHouseConfig()
  IrisSafeHouseSubStageLogic.SetShouldKeepWorldComposition(true)
  IrisSafeHouseSubStageLogic.UpdateEnableWorldComposition(true)
  ItemOperaTool.AddUseCharacterBusiness(ItemOperaTool.SafeHouseBusiness.SafeHouse3D)
  local localCtrl = UGameplayStatics.GetPlayerController(GetWorld(), 0)
  if localCtrl:SpawnDefaultCharacter() then
    IrisSafeHouseSubStageLogic.TeleportTo3DSafeHouseDefaultLoc()
  end
  IrisSafeHouseSubStageLogic.bShouldWaitCharacterMesh = false
  if IrisSafeHouseSubStageLogic.bPreloadCharacterMesh and IrisSafeHouseEquipLogic.PreloadCharacterMesh() then
    IrisSafeHouseSubStageLogic.bShouldWaitCharacterMesh = true
  end
  local defaultLoc = IrisSafeHouseSubStageLogic.Get3DSafeHouseDefaultLoc()
  local importance = 2
  localCtrl:StartPreload3DSafeHouse(defaultLoc, importance, timeout)
  IrisSafeHouseSubStageLogic.fPreloadFinishCallback = fPreloadFinishCallback
  localCtrl.OnPreload3DSafeHouseDone:Bind(IrisSafeHouseSubStageLogic.OnLoad3DSafeHouseFinished)
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 202-247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:OnLoad3DSafeHouseFinished]
IrisSafeHouseSubStageLogic.OnLoad3DSafeHouseFinished = function(bFromTimer)
  bFromTimer = setdefault(bFromTimer, false)
  if IrisSafeHouseSubStageLogic.bPreloadCharacterMesh and IrisSafeHouseSubStageLogic.bShouldWaitCharacterMesh then
    local dfmCharacter = InGameController:Get():GetGPCharacter()
    if dfmCharacter and not dfmCharacter.bOnCharacterMeshLoadCompleteTPP then
      log("OnLoad3DSafeHouseFinished TPPMesh not load complete, delay enter.")
      Timer.DelayCall(0.1, IrisSafeHouseSubStageLogic.OnLoad3DSafeHouseFinished, true)
      return
    end
  end
  log("OnLoad3DSafeHouseFinished", bFromTimer)
  local localCtrl = UGameplayStatics.GetPlayerController(GetWorld(), 0)
  if bFromTimer and localCtrl.OnPreload3DSafeHouseDone == nil then
    logwarning("OnLoad3DSafeHouseFinished pc not valid", localCtrl)
    return
  end
  localCtrl.OnPreload3DSafeHouseDone:Clear()
  IrisSafeHouseSubStageLogic.UpdateEnableWorldComposition()
  local worldComposition = GetWorld().WorldComposition
  if worldComposition then
    local defaultLoc = IrisSafeHouseSubStageLogic.Get3DSafeHouseDefaultLoc()
    worldComposition:FocusPlayerLocation(defaultLoc, "3DSafeHouse")
    log("Always focus default location")
  end
  IrisSafeHouseSubStageLogic._SetActorTick(false)
  if IrisSafeHouseSubStageLogic.fPreloadFinishCallback then
    IrisSafeHouseSubStageLogic.fPreloadFinishCallback()
    IrisSafeHouseSubStageLogic.fPreloadFinishCallback = nil
  end
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 249-256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:CheckLeave3DSafeHouse]
IrisSafeHouseSubStageLogic.CheckLeave3DSafeHouse = function(bOpenMainPanel)
  if Server.IrisSafeHouseServer.bInSafeHouse3D then
    IrisSafeHouseSubStageLogic.Leave3DSafeHouse(bOpenMainPanel)
    return true
  end
  return false
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 258-260.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:AddUIChangeListener]
IrisSafeHouseSubStageLogic.AddUIChangeListener = function()
  Facade.UIManager.Events.evtStackUIChanged:AddListener(IrisSafeHouseSubStageLogic.OnStackViewChanged_View)
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 262-264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:RemoveUIChangeListener]
IrisSafeHouseSubStageLogic.RemoveUIChangeListener = function()
  Facade.UIManager.Events.evtStackUIChanged:RemoveListener(IrisSafeHouseSubStageLogic.OnStackViewChanged_View)
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 266-303.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:OnStackViewChanged_View]
IrisSafeHouseSubStageLogic.OnStackViewChanged_View = function()
  local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  if not Facade.GameFlowManager:CheckMainFlowSOL(curGameFlow) then
    return
  end
  local bIsInSeamlessEnter = UDFMIrisEnterSubsystem:Get(GetWorld()):IsInSeamlessEnter()
  if bIsInSeamlessEnter then
    return
  end
  local curView = Facade.UIManager:GetCurrentStackUI()
  local curStackUICount = Facade.UIManager:GetStackUICount()
  if curStackUICount == 0 then
    if (not IsHD() or not Module.CommonBar:IsChangingPrimaryTab()) and Server.IrisSafeHouseServer.bInSafeHouse3D and not Server.IrisSafeHouseServer.bIsInRange and not ItemOperaTool.bIsInCollectionRoom then
      Facade.GameFlowManager:EnterSubStage(ESubStage.SafeHouse3D)
    end
  else
    if curStackUICount == 1 and IsHD() then
      local curViewUIIndex = Module.CommonBar:GetUIIndexInPrimaryTabGroupHD(curView)
      if curViewUIIndex == nil then
      else
        if curViewUIIndex == 1 then
          IrisSafeHouseSubStageLogic.CheckLeave3DSafeHouse(false)
        else
        end
      end
    else
    end
  end
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 305-307.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:AddSafehouse3DEvents]
IrisSafeHouseSubStageLogic.AddSafehouse3DEvents = function()
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 313-356.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:OnEnterSafeHouse3DSubStage]
IrisSafeHouseSubStageLogic.OnEnterSafeHouse3DSubStage = function()
  log("OnEnterSafeHouse3DSubStage")
  IrisSafeHouseSubStageLogic.AddSafehouse3DEvents()
  IrisSafeHouseSubStageLogic.UpdateEnableWorldComposition()
  IrisSafeHouseSubStageLogic._SetActions(true)
  IrisSafeHouseSubStageLogic._SetLight(true)
  IrisSafeHouseSubStageLogic._EnableWeapon3pPool(false)
  IrisSafeHouseSubStageLogic._SetCharacter(true)
  IrisSafeHouseSubStageLogic._SetController(true)
  IrisSafeHouseSubStageLogic._SetHUD(true)
  IrisSafeHouseSubStageLogic._SetHUDState(true)
  IrisSafeHouseSubStageLogic._SetConsoleVars(true)
  IrisSafeHouseSubStageLogic._SetSound(true)
  IrisSafeHouseSubStageLogic._SetActorTick(true)
  local matchServer = Server.MatchServer
  if matchServer:GetIsIdle() or matchServer:GetIsMatching() then
    if matchServer:SafeHouseDSStateIsToDS() then
      loginfo("IrisSafeHouseSubSafeLogic:EnterSafeHouseSubStage entersafehouse ds")
      Server.TeamServer:TryEnterSafeHouseDS()
    elseif matchServer:SafeHouseDSStateIsToStandalone() then
      loginfo("IrisSafeHouseSubSafeLogic:EnterSafeHouseSubStage leavesafehouse ds")
      matchServer:LeaveSafeHouseDS(0, matchServer:GetSafeHouseDSTeamId())
    end
  end
  IrisSafeHouseSubStageLogic._NotifyEnter3DSafeHouse(true)
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 358-399.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:OnLeaveSafeHouse3DSubStage]
IrisSafeHouseSubStageLogic.OnLeaveSafeHouse3DSubStage = function(bInit)
  log("OnLeaveSafeHouse3DSubStage")
  IrisSafeHouseSubStageLogic.RemoveSafehouse3DEvents()
  IrisSafeHouseSubStageLogic.UpdateEnableWorldComposition()
  IrisSafeHouseSubStageLogic._SetActions(false)
  IrisSafeHouseSubStageLogic._SetLight(false)
  IrisSafeHouseSubStageLogic._EnableWeapon3pPool(true)
  IrisSafeHouseSubStageLogic._SetCharacter(false)
  IrisSafeHouseSubStageLogic._SetController(false)
  IrisSafeHouseSubStageLogic._SetHUD(false)
  IrisSafeHouseSubStageLogic._SetHUDState(false)
  IrisSafeHouseSubStageLogic._SetConsoleVars(false)
  IrisSafeHouseSubStageLogic._SetSound(false)
  IrisSafeHouseSubStageLogic._SetActorTick(false)
  IrisSafeHouseSubStageLogic._NotifyEnter3DSafeHouse(false)
  local localCtrl = UGameplayStatics.GetPlayerController(GetWorld(), 0)
  if localCtrl then
    local pawn = localCtrl:GetPawn()
    if pawn then
      local dialog = pawn:GetComponentByClass(UE.PlayerDialogueComponent)
      if isvalid(dialog) then
        dialog:NetMultiReset()
      end
    end
  end
  if bInit or not IrisSafeHouseSubStageLogic.CheckAppliedQualityChange() then
  end
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 413-419.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:OnMatchStateChanged]
IrisSafeHouseSubStageLogic.OnMatchStateChanged = function(state)
  IrisSafeHouseSubStageLogic.UpdateEnableWorldComposition()
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 421-433.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:UpdateEnableWorldComposition]
IrisSafeHouseSubStageLogic.UpdateEnableWorldComposition = function(bForceEnable)
  local bEnableWorldComposition
  if bForceEnable ~= nil then
    bEnableWorldComposition = bForceEnable
  else
    bEnableWorldComposition = IrisSafeHouseSubStageLogic._ShouldEnableWorldComposition()
  end
  bEnableWorldComposition = true
  local worldComposition = GetWorld().WorldComposition
  if worldComposition then
    worldComposition:SetWorldCompositionStreamingEnable(bEnableWorldComposition)
  end
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 435-438.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:SetShouldTeleport]
IrisSafeHouseSubStageLogic.SetShouldTeleport = function(value)
  log("SetShouldTeleport", value)
  IrisSafeHouseSubStageLogic.bShouldTeleport = value
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 440-445.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:CheckTeleport]
IrisSafeHouseSubStageLogic.CheckTeleport = function()
  if IrisSafeHouseSubStageLogic.bShouldTeleport then
    IrisSafeHouseSubStageLogic.bShouldTeleport = false
    IrisSafeHouseSubStageLogic.TeleportTo3DSafeHouseDefaultLoc()
  end
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 447-450.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:SetShouldKeepWorldComposition]
IrisSafeHouseSubStageLogic.SetShouldKeepWorldComposition = function(value)
  log("SetShouldKeepWorldComposition", value)
  IrisSafeHouseSubStageLogic.bShouldKeepWorldComposition = value
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 452-469.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:Get3DSafeHouseDefaultLoc]
IrisSafeHouseSubStageLogic.Get3DSafeHouseDefaultLoc = function()
  local absLoc, rot, outActors
  local dfmCharacter = InGameController:Get():GetGPCharacter()
  if not dfmCharacter then
    return FVector.ZeroVector
  end
  outActors = UGameplayStatics.GetAllActorsWithTag(dfmCharacter, "SafeHousePS0", outActors)
  if outActors:Num() == 1 then
    local startPoint = outActors:Get(0)
    local loc = startPoint:K2_GetActorLocation()
    rot = startPoint:K2_GetActorRotation()
    absLoc = UGameplayStatics.RebaseLocalOriginOntoZero(dfmCharacter, loc)
  end
  return absLoc
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 471-481.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:TeleportTo3DSafeHouseDefaultLoc]
IrisSafeHouseSubStageLogic.TeleportTo3DSafeHouseDefaultLoc = function()
  loginfo("IrisSafeHouseSubStageLogic.TeleportTo3DSafeHouseDefaultLoc")
  local absLoc = IrisSafeHouseSubStageLogic.Get3DSafeHouseDefaultLoc()
  local localCtrl = UGameplayStatics.GetPlayerController(GetWorld(), 0)
  localCtrl:ExecTeleport(absLoc)
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 483-487.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:TeleportTo3DSafeHouseOutsideLoc]
IrisSafeHouseSubStageLogic.TeleportTo3DSafeHouseOutsideLoc = function()
  local loc = FVector(-200000, -200000, 20000)
  local localCtrl = UGameplayStatics.GetPlayerController(GetWorld(), 0)
  localCtrl:ExecTeleport(loc)
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 489-503.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:CheckAppliedQualityChange]
IrisSafeHouseSubStageLogic.CheckAppliedQualityChange = function(curApplyQuality)
  curApplyQuality = curApplyQuality or PerfGearPipeline.Get():GetCurApplyQuality()
  log("CheckAppliedQualityChange", curApplyQuality, IrisSafeHouseSubStageLogic.currentAppliedQuality)
  if IrisSafeHouseSubStageLogic.currentAppliedQuality ~= curApplyQuality then
    IrisSafeHouseSubStageLogic.currentAppliedQuality = curApplyQuality
    LightUtil.SetFixedCameraPos(false)
    return true
  end
  return false
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 509-515.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:_AddRecordPosTimer]
IrisSafeHouseSubStageLogic.AddRecordPosTimer = function()
  IrisSafeHouseSubStageLogic._RemoveRecordPosTimer()
  recordPosTimerHandle = Timer:NewIns(0.1, 0)
  recordPosTimerHandle:AddListener(IrisSafeHouseSubStageLogic._UpdatePlayerLoc)
  recordPosTimerHandle:Start()
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 517-522.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:_RemoveRecordPosTimer]
IrisSafeHouseSubStageLogic.RemoveRecordPosTimer = function()
  if recordPosTimerHandle then
    recordPosTimerHandle:Release()
    recordPosTimerHandle = nil
  end
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 524-526.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:_UpdatePlayerLoc]
IrisSafeHouseSubStageLogic.UpdatePlayerLoc = function()
  Module.IrisSafeHouse:SavePlayerLocInSafeHouse()
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 528-535.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:_EnableWeapon3pPool]
IrisSafeHouseSubStageLogic.EnableWeapon3pPool = function(bEnable)
  local cmd = string.format("weapon.Enable3pPool %d", bEnable and 1 or 0)
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), cmd, nil)
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 537-553.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:_SetController]
IrisSafeHouseSubStageLogic.SetController = function(bEnterSafehouse3D)
  local localCtrl = UGameplayBlueprintHelper.GetLocalGPPlayerController(GetWorld())
  if localCtrl then
    localCtrl:ChangeTouchControlMode(bEnterSafehouse3D)
    local character = localCtrl:GetPawn()
    if bEnterSafehouse3D then
      localCtrl:GPSetViewTargetWithBlend(character, false, true, 0, EViewTargetBlendFunction.VTBlend_Linear, 0, false)
      localCtrl:SetProcessInputComp(EProcessInputCompReason.EProcessInputReason_3DSafeHouse, true)
    else
      localCtrl:PlayerStopRequest()
      localCtrl:SetProcessInputComp(EProcessInputCompReason.EProcessInputReason_3DSafeHouse, false)
    end
  end
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 555-588.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:_SetCharacter]
IrisSafeHouseSubStageLogic.SetCharacter = function(bEnterSafehouse3D)
  local dfmCharacter = InGameController:Get():GetGPCharacter()
  if not dfmCharacter then
    return
  end
  dfmCharacter.Blackboard.bIn3DSafeHouse = bEnterSafehouse3D
  if bEnterSafehouse3D then
    IrisSafeHouseEquipLogic.InitCharacterEquip()
    IrisSafeHouseEquipLogic.InitCommertialRoulette()
    USafeHouseGameplayUtils.SetCharacterStaminaChangeRate(dfmCharacter, 0.001)
  else
    USafeHouseGameplayUtils.SetCharacterStaminaChangeRate(dfmCharacter, 1)
  end
  dfmCharacter:SetActorHiddenInGame(not bEnterSafehouse3D)
  if bEnterSafehouse3D then
    dfmCharacter:PlayerWantStand()
  end
  local movementComp = dfmCharacter:GetComponentByClass(UCharacterMovementComponent)
  if movementComp then
    movementComp:SetDisablePlayerPerformMovement(not bEnterSafehouse3D, "IrisSafeHouseSubStageLogic")
  end
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 590-602.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:_SetLight]
IrisSafeHouseSubStageLogic.SetLight = function(bEnterSafehouse3D)
  if bEnterSafehouse3D then
    LightUtil.SetMiniWorld(false)
    IrisSafeHouseSubStageLogic._DelaySetFixedCameraPos()
    LightUtil.SetSafeHouseHeightFog(true)
  else
    LightUtil.SetMiniWorld(true)
    IrisSafeHouseSubStageLogic._CancelDelaySetFixedCameraPos()
    LightUtil.SetSafeHouseHeightFog(false)
  end
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 606-609.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:_InternalSetFixedCameraPos]
IrisSafeHouseSubStageLogic.InternalSetFixedCameraPos = function()
  LightUtil.SetFixedCameraPos(true)
  fDelaySetFixedCameraPosHandle = nil
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 611-618.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:_DelaySetFixedCameraPos]
IrisSafeHouseSubStageLogic.DelaySetFixedCameraPos = function()
  if fDelaySetFixedCameraPosHandle then
    return
  end
  log("_DelaySetFixedCameraPos")
  fDelaySetFixedCameraPosHandle = Timer.DelayCall(1, IrisSafeHouseSubStageLogic._InternalSetFixedCameraPos)
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 620-628.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:_CancelDelaySetFixedCameraPos]
IrisSafeHouseSubStageLogic.CancelDelaySetFixedCameraPos = function()
  if not fDelaySetFixedCameraPosHandle then
    return
  end
  log("_CancelDelaySetFixedCameraPos")
  Timer.CancelDelay(fDelaySetFixedCameraPosHandle)
  fDelaySetFixedCameraPosHandle = nil
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 631-641.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:_SetHUD]
IrisSafeHouseSubStageLogic.SetHUD = function(bEnterSafehouse3D)
  local localCtrl = UGameplayBlueprintHelper.GetLocalGPPlayerController(GetWorld())
  if localCtrl then
    if bEnterSafehouse3D then
      localCtrl:SetSafeHouseHUDMode(ESafeHouseHUDMode.SafeHouse3D, false)
      UDFMTODSubSystem.Get():SetSequenceManagerRunningStatus(false)
    else
      localCtrl:SetSafeHouseHUDMode(ESafeHouseHUDMode.None, false)
    end
  end
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 643-661.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:_SetHUDState]
IrisSafeHouseSubStageLogic.SetHUDState = function(bEnterSafehouse3D)
  local baseHud = ABaseHUD.GetHUD(GetWorld(), 0)
  if baseHud and baseHud:IsUseNewHudFramework() then
    if bEnterSafehouse3D then
      baseHud:RemoveHudOrState("GHS_GlobalHideAllHUD", false, false)
    else
      baseHud:AddHudOrState("GHS_GlobalHideAllHUD", nil, false)
    end
  else
    local hudStateManager = UE.HUDStateManager.Get(GetWorld())
    if hudStateManager then
      if bEnterSafehouse3D then
        hudStateManager:RemoveState(UE.GameHUDSate.GHS_GlobalHideAllHUD, false)
      else
        hudStateManager:AddState(UE.GameHUDSate.GHS_GlobalHideAllHUD, false)
      end
    end
  end
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 664-677.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:_SetConsoleVars]
IrisSafeHouseSubStageLogic.SetConsoleVars = function(bEnterSafehouse3D)
  local cmds = {}
  table.insert(cmds, string.format("r.ForceLOD %d", bEnterSafehouse3D and 0 or -1))
  for _, cmd in ipairs(cmds) do
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), cmd, nil)
  end
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 679-687.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:_SetSound]
IrisSafeHouseSubStageLogic.SetSound = function(bEnterSafehouse3D)
  if bEnterSafehouse3D then
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.IngameSoundOn)
  else
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.IngameSoundOff)
  end
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 689-712.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:_ShouldEnableWorldComposition]
IrisSafeHouseSubStageLogic.ShouldEnableWorldComposition = function()
  local currentGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  if currentGameFlow == EGameFlowStageType.Game then
    return true
  end
  local currentSubStage = Facade.GameFlowManager:GetCurrentSubStage()
  if currentSubStage == ESubStage.SafeHouse3D then
    return true
  end
  if IrisSafeHouseSubStageLogic.bShouldKeepWorldComposition then
    return true
  end
  if Server.MatchServer:GetIsWaitForGotoGame() or Server.MatchServer:GetIsInGame() then
    return true
  end
  return false
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 714-772.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:_SetActions]
IrisSafeHouseSubStageLogic.SetActions = function(bEnterSafehouse3D)
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  if bEnterSafehouse3D then
    local chatActionHandle = inputMonitor:AddDisplayActionBinding("SafeHouse3D_OpenChat", EInputEvent.IE_Pressed, IrisSafeHouseSubStageLogic._OnOpenChat, nil, EDisplayInputActionPriority.UI_HUD)
    table.insert(IrisSafeHouseSubStageLogic.actionHandles, chatActionHandle)
    local exitPanelActionHandle = inputMonitor:AddDisplayActionBinding("SafeHouse3D_Back", EInputEvent.IE_Pressed, IrisSafeHouseSubStageLogic._OnOpenExitPanel, nil, EDisplayInputActionPriority.UI_HUD)
    table.insert(IrisSafeHouseSubStageLogic.actionHandles, exitPanelActionHandle)
    local leave3DSafeHouseHandle = inputMonitor:AddDisplayActionBinding("Exit3DSafeHouse", EInputEvent.IE_Pressed, IrisSafeHouseSubStageLogic._OnLeave3DSafeHouse, nil, EDisplayInputActionPriority.UI_HUD)
    if IsHD() then
      Module.IrisSafeHouse.Config.evtOnLeave3DSafeHouseActionBound:Invoke(leave3DSafeHouseHandle)
      Module.IrisSafeHouse.Field:SetLeave3DSafeHouseHandler(leave3DSafeHouseHandle)
    end
    table.insert(IrisSafeHouseSubStageLogic.actionHandles, leave3DSafeHouseHandle)
  else
    for _, handle in ipairs(IrisSafeHouseSubStageLogic.actionHandles) do
      inputMonitor:RemoveDisplayActoinBingingForHandle(handle)
    end
    IrisSafeHouseSubStageLogic.actionHandles = {}
    if IsHD() then
      Module.IrisSafeHouse.Config.evtOnLeave3DSafeHouseActionBound:Invoke(nil)
      Module.IrisSafeHouse.Field:SetLeave3DSafeHouseHandler(nil)
    end
  end
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 774-829.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:_SetActorTick]
IrisSafeHouseSubStageLogic.SetActorTick = function(bEnterSafehouse3D)
  local allNPCs
  allNPCs = UGameplayStatics.GetAllActorsOfClass(GetWorld(), ADFMSafeHouseNPC, allNPCs)
  for _, npc in ipairs(allNPCs) do
    npc:SetActorHiddenInGame(not bEnterSafehouse3D)
    npc:SetActorTickEnabled(bEnterSafehouse3D)
    local widgetComp = npc:GetComponentByClass(UWidgetComponent)
    if widgetComp then
      widgetComp:SetComponentTickEnabled(bEnterSafehouse3D)
    end
    local mesh = npc.MeshComponent
    if mesh then
      mesh:SetComponentTickEnabled(bEnterSafehouse3D)
    end
    for _, mesh in ipairs(npc.EquipSkeleMeshComps) do
      mesh:SetComponentTickEnabled(bEnterSafehouse3D)
    end
  end
  local allDepartments
  allDepartments = UGameplayStatics.GetAllActorsOfClass(GetWorld(), ASafeHouseDepartment, allDepartments)
  for _, department in ipairs(allDepartments) do
    department:SetActorTickEnabled(bEnterSafehouse3D)
    local widgetComp = department.TitleWidgetCmp
    if widgetComp then
      widgetComp:SetComponentTickEnabled(bEnterSafehouse3D)
    end
  end
  local allBuildings
  allBuildings = UGameplayStatics.GetAllActorsOfClass(GetWorld(), ASafeHouseBuilding, allBuildings)
  for _, building in ipairs(allBuildings) do
    building:SetActorTickEnabled(bEnterSafehouse3D)
    local widgetComp = building.Interaction3DTipWidgetCmp
    if widgetComp then
      widgetComp:SetComponentTickEnabled(bEnterSafehouse3D)
    end
  end
  local extraSafehouseSKMActors
  extraSafehouseSKMActors = UGameplayStatics.GetAllActorsWithTag(dfmCharacter, "SafeHouseSKM", extraSafehouseSKMActors)
  for _, extraSafehouseSKMActor in ipairs(extraSafehouseSKMActors) do
    extraSafehouseSKMActor:SetActorHiddenInGame(not bEnterSafehouse3D)
  end
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 831-833.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:_NotifyEnter3DSafeHouse]
IrisSafeHouseSubStageLogic.NotifyEnter3DSafeHouse = function(bEnterSafehouse3D)
  USafeHouseGameplayUtils.NotifyEnter3DSafeHouse(GetWorld(), bEnterSafehouse3D)
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 835-838.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:_OnOpenMoss]
IrisSafeHouseSubStageLogic.OnOpenMoss = function()
  log("_OnOpenMoss")
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 840-843.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:_OnOpenChat]
IrisSafeHouseSubStageLogic.OnOpenChat = function()
  log("_OnOpenChat")
  Module.Mail:ShowMainPanel(Module.Mail.Config.ESocialType.Chat)
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 845-853.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:_OnOpenExitPanel]
IrisSafeHouseSubStageLogic.OnOpenExitPanel = function()
  log("_OnOpenExitPanel")
  if Facade.GameFlowManager:CheckIsInFrontEnd() then
    Facade.UIManager:AsyncShowUI(UIName2ID.SafeHouse3DExitPanel)
  else
    logwarning("_OnOpenExitPanel in game is invalid.")
  end
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 855-870.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:_OnLeave3DSafeHouse]
IrisSafeHouseSubStageLogic.OnLeave3DSafeHouse = function()
  log("_OnLeave3DSafeHouse")
  if Module.Range:GetRangeLoadState() == 1 then
    log("_OnLeave3DSafeHouse skip while loading range")
    return
  end
  local subStage = Facade.GameFlowManager:GetCurrentSubStage()
  if subStage == ESubStage.SafeHouse3D then
    log("OnToggle3DSafeHouse Leave3DSafeHouse")
    IrisSafeHouseSubStageLogic.Leave3DSafeHouse(true)
    LogAnalysisTool.SignButtonClicked(10020001)
  end
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 872-895.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:_LoadSafeHouseConfig]
IrisSafeHouseSubStageLogic.LoadSafeHouseConfig = function()
  log("_LoadSafeHouseConfig")
  local worldComposition = GetWorld().WorldComposition
  if not worldComposition then
    logwarning("_LoadSafeHouseConfig not world composition", GetWorld())
    return
  end
  local secondaryWorlds = worldComposition.SecondaryWorlds
  local currentExtraScanMaps = {}
  for mapName, _ in pairs(secondaryWorlds) do
    table.insert(currentExtraScanMaps, mapName)
  end
  if not table.contains(currentExtraScanMaps, "SafeHouse") then
    table.insert(currentExtraScanMaps, "SafeHouse")
    worldComposition:UseStreamingSettings("Iris_Entry", currentExtraScanMaps)
  end
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 897-923.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:_UnloadSafeHouseConfig]
IrisSafeHouseSubStageLogic.UnloadSafeHouseConfig = function()
  log("_UnloadSafeHouseConfig")
  local localCtrl = UGameplayStatics.GetPlayerController(GetWorld(), 0)
  if isvalid(localCtrl) then
    localCtrl:SetSafeHouseHUDMode(ESafeHouseHUDMode.None, true)
  end
  local worldComposition = GetWorld().WorldComposition
  if not worldComposition then
    logwarning("_UnloadSafeHouseConfig not world composition", GetWorld())
    return
  end
  local secondaryWorlds = worldComposition.SecondaryWorlds
  local currentExtraScanMaps = {}
  for _, mapName in ipairs(secondaryWorlds) do
    table.insert(currentExtraScanMaps, mapName)
  end
  worldComposition:UseStreamingSettings("Iris_Entry", currentExtraScanMaps)
  worldComposition:ReleasePlayerLocation()
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 925-928.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:_ShouldUnload3DSafeHouse]
IrisSafeHouseSubStageLogic.ShouldUnload3DSafeHouse = function()
  local isLowMemoryDevice = MemoryUtil.IsLogicLowMemoryDevice()
  return MemoryUtil.IsLogicLowMemoryDevice()
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 930-944.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:_ProcessCommercializationAsset]
IrisSafeHouseSubStageLogic.ProcessCommercializationAsset = function(bLoad)
  log("_ProcessCommercializationAsset", bLoad)
  local UCommercializationSubsystem = import("CommercializationSubsystem")
  local CommercializationSubsystem = UCommercializationSubsystem.Get(GetWorld())
  if CommercializationSubsystem then
    if bLoad then
      logwarning("CommercializationSubsystem LoadAssets")
      CommercializationSubsystem:LoadAssets()
    else
      logwarning("CommercializationSubsystem UnloadAssets")
      CommercializationSubsystem:UnloadAssets()
    end
  end
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 946-950.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:_OnExit3DSafeHouse]
IrisSafeHouseSubStageLogic.OnExit3DSafeHouse = function()
  log("_OnExit3DSafeHouse")
  IrisSafeHouseSubStageLogic.Leave3DSafeHouse(true)
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 952-958.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:_StartCheckFalling]
IrisSafeHouseSubStageLogic.StartCheckFalling = function()
  local duration = 1
  local time = 10
  log("_StartCheckFalling", duration, time)
  IrisSafeHouseSubStageLogic.checkFallingHandle = Timer.DelayCallSomeTimes(duration, time, IrisSafeHouseSubStageLogic._CheckFalling)
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 960-967.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:_StopCheckFalling]
IrisSafeHouseSubStageLogic.StopCheckFalling = function()
  log("_StopCheckFalling")
  if IrisSafeHouseSubStageLogic.checkFallingHandle then
    Timer.CancelDelay(IrisSafeHouseSubStageLogic.checkFallingHandle)
    IrisSafeHouseSubStageLogic.checkFallingHandle = nil
  end
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 969-989.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:_CheckFalling]
IrisSafeHouseSubStageLogic.CheckFalling = function()
  local dfmCharacter = InGameController:Get():GetGPCharacter()
  if not dfmCharacter then
    return
  end
  local bFalling = dfmCharacter:IsFalling()
  local posZ = dfmCharacter:GetActorLocation().Z
  local threshold = -25000
  log("_CheckFalling", bFalling, posZ)
  if posZ < threshold then
    log("_CheckFalling character is falling, fallback to teleport.")
    IrisSafeHouseSubStageLogic.TeleportTo3DSafeHouseDefaultLoc()
    IrisSafeHouseSubStageLogic._StopCheckFalling()
    IrisSafeHouseSubStageLogic._StartCheckFalling()
  end
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 1001-1012.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:OnPakDownloadResult]
IrisSafeHouseSubStageLogic.OnPakDownloadResult = function(moduleName, bSuccess)
  local safehouseModuleName = LiteDownloadManager:GetSystemDownloadModuleName(EDownloadSystem.SafeHouse)
  if moduleName == safehouseModuleName and bSuccess then
    log("OnPakDownloadResult success.")
    local worldComposition = GetWorld().WorldComposition
    if worldComposition then
      worldComposition:Reinitialize()
    end
  end
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 1014-1045.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseSubStageLogic][string:_CheckSafeHousePakDownload]
IrisSafeHouseSubStageLogic.CheckSafeHousePakDownload = function()
  if IsHD() then
    return true
  end
  local safehouseModuleName = LiteDownloadManager:GetSystemDownloadModuleName(EDownloadSystem.SafeHouse)
  local bDownload = LiteDownloadManager:GetModuleStateByModuleName(safehouseModuleName) == 1
  if bDownload then
    return true
  end
  local bDownloading = LiteDownloadManager:IsDownloadingByModuleName(safehouseModuleName)
  log("_CheckSafeHousePakDownload", bDownloading)
  if bDownloading then
    Module.LitePackage:ShowMainPanel()
  else
    local function fOnConfirm()
      log("_CheckSafeHousePakDownload Confirm download.")
      
      LiteDownloadManager:DownloadByModuleName(safehouseModuleName)
      Module.LitePackage:ShowMainPanel()
    end
    
    local remainderSize = LiteDownloadManager:GetRemainderSizeByModuleName(safehouseModuleName)
    local pakTotalSizeMBStr = string.format("%.1f", remainderSize / 1024 / 1024)
    local showStr = StringUtil.Key2StrFormat(IrisSafeHouseConfig.Loc.SafeHousePakDownloadConfirmText, {PakSize = pakTotalSizeMBStr})
    Module.CommonTips:ShowConfirmWindow(showStr, fOnConfirm)
  end
  return false
end

return IrisSafeHouseSubStageLogic
