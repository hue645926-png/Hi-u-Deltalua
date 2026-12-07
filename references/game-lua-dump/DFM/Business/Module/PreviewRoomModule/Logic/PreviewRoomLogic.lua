-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic
-- Debug sources: @PreviewRoomLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PreviewRoomLogic = {}

-- Original source @PreviewRoomLogic.lua, lines 65-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:CheckPreviewRoomPakDownload]
PreviewRoomLogic.CheckPreviewRoomPakDownload = function()
  if IsHD() then
    return true
  end
  local safehouseModuleName = LiteDownloadManager:GetSystemDownloadModuleName(EDownloadSystem.SafeHouse or 0)
  local bDownload = LiteDownloadManager:GetModuleStateByModuleName(safehouseModuleName) == 1
  if bDownload then
    return true
  end
  local bDownloading = LiteDownloadManager:IsDownloadingByModuleName(safehouseModuleName)
  loginfo("[PreviewRoom]", "CheckPreviewRoomPakDownload", bDownloading)
  if bDownloading then
    Module.LitePackage:ShowMainPanel()
  else
    local function fOnConfirm()
      loginfo("[PreviewRoom]", "CheckPreviewRoomPakDownload Confirm download.")
      
      LiteDownloadManager:DownloadByModuleName(safehouseModuleName)
      Module.LitePackage:ShowMainPanel()
    end
    
    local remainderSize = LiteDownloadManager:GetRemainderSizeByModuleName(safehouseModuleName)
    local pakTotalSizeMBStr = string.format("%.1f", remainderSize / 1024 / 1024)
    local showStr = StringUtil.Key2StrFormat(PreviewRoomConfig.Loc.PreviewRoomPakDownloadConfirmText, {PakSize = pakTotalSizeMBStr})
    Module.CommonTips:ShowConfirmWindow(showStr, fOnConfirm)
  end
  return false
end

-- Original source @PreviewRoomLogic.lua, lines 98-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:CheckPreviewRoomLevelLoaded]
PreviewRoomLogic.CheckPreviewRoomLevelLoaded = function()
  local needLoadLevels, noExistSceneSubLevelNames = GetMapSceneName2SceneSubLevelNames(PreviewRoomLogic.MAP_SCENE_NAME)
  if #needLoadLevels == 0 and #noExistSceneSubLevelNames == 0 then
    logerror("CheckPreviewRoomLevelLoaded: scene name '", PreviewRoomLogic.MAP_SCENE_NAME, "' not found in UE config")
    return false
  end
  for _, needLoadLevel in ipairs(needLoadLevels) do
    if not Facade.LevelLoadManager:CheckIsStreamLevelLoadedByName(needLoadLevel) then
      return false
    end
  end
  return true
end

-- Original source @PreviewRoomLogic.lua, lines 114-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:CheckPreviewRoomLevelConfig]
PreviewRoomLogic.CheckPreviewRoomLevelConfig = function()
  local needLoadLevels, noExistSceneSubLevelNames = GetMapSceneName2SceneSubLevelNames(PreviewRoomLogic.MAP_SCENE_NAME)
  if #needLoadLevels == 0 and #noExistSceneSubLevelNames == 0 then
    logerror("CheckPreviewRoomLevelConfig: scene name '", PreviewRoomLogic.MAP_SCENE_NAME, "' not found in UE config")
    return false
  end
  for _, needLoadLevel in ipairs(needLoadLevels) do
    if UGameplayStatics.GetStreamingLevel(GetWorld(), needLoadLevel) == nil then
      return false
    end
  end
  return true
end

-- Original source @PreviewRoomLogic.lua, lines 130-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:LoadPreviewRoomLvls]
PreviewRoomLogic.LoadPreviewRoomLvls = function(weaponProp, selectHeroId)
  if PreviewRoomLogic.loadState == 1 or PreviewRoomLogic.loadState == 2 then
    return
  end
  PreviewRoomLogic.loadState = 1
  local needLoadLevels, noExistSceneSubLevelNames = GetMapSceneName2SceneSubLevelNames(PreviewRoomLogic.MAP_SCENE_NAME)
  if #needLoadLevels == 0 and #noExistSceneSubLevelNames == 0 then
    logerror("LoadPreviewRoomLvls: scene name '", PreviewRoomLogic.MAP_SCENE_NAME, "' not found in UE config, cannot load scene")
    PreviewRoomLogic.loadState = 0
    return
  end

  local function fAllFinishCallback(list, reason)
    loginfo("[PreviewRoom]", "LoadPreviewRoomLvls fAllFinishCallback", #list, reason)
    if reason == EOperateStreamLevelReason.Success then
      if PreviewRoomLogic.loadState ~= 2 then
        PreviewRoomLogic.loadState = 2
        Facade.UIManager:CommitTransition(true)
        Timer.DelayCall(0.1, function()
          Facade.UIManager:CommitTransition(false)
        end)
        PreviewRoomLogic.EnterPreviewRoom(weaponProp, selectHeroId)
      end
    else
      PreviewRoomLogic.loadState = 0
    end
  end

  Facade.LevelLoadManager:AsyncOperateStreamLevelsByMapSceneName(PreviewRoomLogic.MAP_SCENE_NAME, true, nil, fAllFinishCallback, false, PreviewRoomLogic.SCENE_LOAD_TIMEOUT)
end

-- Original source @PreviewRoomLogic.lua, lines 169-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:EnterPreviewRoom]
PreviewRoomLogic.EnterPreviewRoom = function(weaponProp, selectHeroId)
  if Module.Range and Server.IrisSafeHouseServer and Server.IrisSafeHouseServer.bIsInRange and not Server.IrisSafeHouseServer.bIsInPreviewRoom then
    Module.Range:LeaveRange(true)
  end
  loginfo("[PreviewRoom]", "EnterPreviewRoom")
  if Server.IrisSafeHouseServer.bIsInPreviewRoom then
    logwarning("PreviewRoomLogic.EnterPreviewRoom already in preview room.")
    return
  end
  if not PreviewRoomLogic.CheckPreviewRoomPakDownload() then
    loginfo("[PreviewRoom]", "EnterPreviewRoom preview room pak not download, don't enter.")
    return
  end
  if not PreviewRoomLogic.CheckPreviewRoomLevelLoaded() and PreviewRoomLogic.loadState == 2 then
    loginfo("[PreviewRoom]", "EnterPreviewRoom reset loadState = 0 while levels not loaded")
    PreviewRoomLogic.loadState = 0
  end
  if not PreviewRoomLogic.CheckPreviewRoomLevelConfig() then
    loginfo("[PreviewRoom]", "EnterPreviewRoom preview room level config not correct(not streaming level), should rescan.")
    local worldComposition = GetWorld().WorldComposition
    if worldComposition then
      worldComposition:Reinitialize()
    end
  end
  Module.IrisSafeHouse:PreloadWeaponBlueprints("Range")
  PreviewRoomLogic.enterContext = {weaponProp = weaponProp, selectHeroId = selectHeroId}
  local loadState = PreviewRoomLogic.loadState
  if PreviewRoomLogic.loadState == 0 then
    PreviewRoomLogic.LoadPreviewRoomLvls(weaponProp, selectHeroId)
  end
  ItemOperaTool.AddUseCharacterBusiness(ItemOperaTool.SafeHouseBusiness.Range)
  local localCtrl = UGameplayStatics.GetPlayerController(GetWorld(), 0)
  if localCtrl and not localCtrl.bHasSpawnCharacter then
    localCtrl:SpawnDefaultCharacter()
  end
  if loadState == 0 or loadState == 1 then
    return
  end
  local stackUICount = Facade.UIManager:GetStackUICount()
  PreviewRoomLogic.bFromStackUI = 0 < stackUICount
  if PreviewRoomLogic.bFromStackUI then
    loginfo("[PreviewRoom]", "SaveBlackBoxWithTransition")
    Facade.UIManager:SaveBlackBoxWithTransition()
  end
  PreviewRoomLogic.AddEvents()
  localCtrl:SetIsIn3DScene(true)
  Facade.GameFlowManager:EnterSubStage(ESubStage.PreviewRoom)
end

-- Original source @PreviewRoomLogic.lua, lines 240-242.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:OnGameFlowChangeEnter]
PreviewRoomLogic.OnGameFlowChangeEnter = function(gameFlowType)
end

-- Original source @PreviewRoomLogic.lua, lines 244-248.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:OnSubStageChangeEnter]
PreviewRoomLogic.OnSubStageChangeEnter = function(curSubStageType)
  if curSubStageType == ESubStage.PreviewRoom then
    PreviewRoomLogic.OnEnterPreviewRoomStage()
  end
end

-- Original source @PreviewRoomLogic.lua, lines 250-254.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:OnSubStageChangeLeave]
PreviewRoomLogic.OnSubStageChangeLeave = function(preSubStageType)
  if preSubStageType == ESubStage.PreviewRoom then
    PreviewRoomLogic.OnLeavePreviewRoomStage()
  end
end

-- Original source @PreviewRoomLogic.lua, lines 256-317.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:OnEnterPreviewRoomStage]
PreviewRoomLogic.OnEnterPreviewRoomStage = function()
  loginfo("[PreviewRoom]", "OnEnterPreviewRoomStage")
  if not Server.IrisSafeHouseServer.bIsInPreviewRoom then
    Server.IrisSafeHouseServer.bIsInRange = true
    Server.IrisSafeHouseServer.bRangeSOLMode = false
    Server.IrisSafeHouseServer.bIsInPreviewRoom = true
    Server.IrisSafeHouseServer.bUnlimitedAmmo = true
    local gameState = InGameController:Get():GetGameState()
    if gameState then
      gameState.DFMGamePlayerMode = EDFMGamePlayMode.GamePlayMode_Conquest
      gameState:UpdateClientGameModeConfig(EDFMGamePlayMode.GamePlayMode_Conquest, "EnterPreviewRoom")
    end
    local gameMode = UGameplayStatics.GetGameMode(GetWorld())
    if gameMode then
      gameMode.WeaponAmmoLogic = EWeaponAmmoLogicType.CommonAmmo
    end
    USafeHouseRangeUtil.SetRangeDamageMode(GetWorld(), false)
  end
  Facade.UIManager:SetStackBottomKeepMode(false, "PreviewRoom")
  FogUtil.SetMiniWorldFog(true, "RangeDisplay_Main")
  LightUtil.SetMiniWorld(true, "RangeDisplay_Main")
  PreviewRoomLogic._InitPreviewRoomHUD()
  PreviewRoomLogic._SetCharacter(true)
  PreviewRoomLogic._SetHUDState(true)
  PreviewRoomLogic._SetController(true)
  PreviewRoomLogic._SetConsoleVars(true)
  PreviewRoomLogic._SetSound(true)
  PreviewRoomLogic.Teleport(true, EPreviewRoomSceneType.Range)
  local weaponProp = PreviewRoomLogic.enterContext.weaponProp
  local selectHeroId = PreviewRoomLogic.enterContext.selectHeroId
  PreviewRoomLogic.InitPlayer(weaponProp, selectHeroId)
  local character = InGameController:Get():GetGPCharacter()
  local localCtrl = UGameplayStatics.GetPlayerController(GetWorld(), 0)
  if isvalid(character) then
    character:SafeHouseEnterRange(true)
    if localCtrl then
      local fromSafeHouseLoc = character:K2_GetActorLocation()
      fromSafeHouseLoc = UGameplayStatics.RebaseLocalOriginOntoZero(localCtrl, fromSafeHouseLoc)
      PreviewRoomLogic.FromSafeHouseLoc = fromSafeHouseLoc
    end
  end
end

-- Original source @PreviewRoomLogic.lua, lines 319-331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:OnLeavePreviewRoomStage]
PreviewRoomLogic.OnLeavePreviewRoomStage = function()
  loginfo("[PreviewRoom]", "OnLeavePreviewRoomStage")
  PreviewRoomLogic._SetHUDState(false)
  PreviewRoomLogic._SetCharacter(false)
  PreviewRoomLogic._SetController(false)
  PreviewRoomLogic._SetConsoleVars(false)
  PreviewRoomLogic._SetSound(false)
  FogUtil.SetMiniWorldFog(false)
  LightUtil.SetMiniWorld(false)
end

-- Original source @PreviewRoomLogic.lua, lines 333-340.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:OnGameFlowChangeLeave]
PreviewRoomLogic.OnGameFlowChangeLeave = function(gameFlowType)
  if Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) or gameFlowType == EGameFlowStageType.Lobby then
    loginfo("[PreviewRoom]", "OnGameFlowChangeLeave CheckLeavePreviewRoom on game flow leave.")
    PreviewRoomLogic.CheckLeavePreviewRoom(false)
    PreviewRoomLogic.CheckPreviewRoomHUDShouldReset()
  end
end

-- Original source @PreviewRoomLogic.lua, lines 342-348.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:CheckPreviewRoomHUDShouldReset]
PreviewRoomLogic.CheckPreviewRoomHUDShouldReset = function()
  local localCtrl = UGameplayStatics.GetPlayerController(GetWorld(), 0)
  if isvalid(localCtrl) and localCtrl.CurrentHUDMode == ESafeHouseHUDMode.PreviewRoom then
    loginfo("[PreviewRoom]", "CheckPreviewRoomHUDShouldReset force set hud to none.")
    localCtrl:SetSafeHouseHUDMode(ESafeHouseHUDMode.None, true)
  end
end

-- Original source @PreviewRoomLogic.lua, lines 350-357.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:CheckLeavePreviewRoom]
PreviewRoomLogic.CheckLeavePreviewRoom = function(bNormalExit)
  if Server.IrisSafeHouseServer.bIsInPreviewRoom then
    PreviewRoomLogic.LeavePreviewRoom(bNormalExit)
    return true
  end
  return false
end

-- Original source @PreviewRoomLogic.lua, lines 360-456.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:LeavePreviewRoom]
PreviewRoomLogic.LeavePreviewRoom = function(bNormalExit)
  bNormalExit = setdefault(bNormalExit, true)
  loginfo("[PreviewRoom]", "LeavePreviewRoom", bNormalExit)
  if not Server.IrisSafeHouseServer.bIsInPreviewRoom then
    logwarning("PreviewRoomLogic.LeavePreviewRoom not in preview room.")
    return
  end
  local character = InGameController:Get():GetGPCharacter()
  if isvalid(character) then
    character:SafeHouseEnterRange(false)
  end
  local gameState = InGameController:Get():GetGameState()
  if gameState then
    gameState.DFMGamePlayerMode = EDFMGamePlayMode.GamePlayMode_SafeHouse
    gameState:UpdateClientGameModeConfig(EDFMGamePlayMode.GamePlayMode_SafeHouse, "LeavePreviewRoom")
  end
  local bFromStackUI = PreviewRoomLogic.bFromStackUI
  if Facade.GameFlowManager:GetCurrentSubStage() == ESubStage.PreviewRoom then
    Facade.GameFlowManager:EnterSubStage(ESubStage.None)
  else
    PreviewRoomLogic.OnLeavePreviewRoomStage()
  end
  Server.IrisSafeHouseServer.bIsInRange = false
  Server.IrisSafeHouseServer.bIsInPreviewRoom = false
  PreviewRoomLogic.RemoveEvents()
  if not bFromStackUI then
    Facade.GameFlowManager:EnterSubStage(ESubStage.SafeHouse3D)
  end
  if bFromStackUI then
    Facade.UIManager:SetStackBottomKeepMode(true, "PreviewRoom")
    PreviewRoomLogic.bFromStackUI = false
  end
  PreviewRoomLogic.Teleport(false)
  local RangeEquipLogic = require("DFM.Business.Module.RangeModule.Logic.RangeEquipLogic")
  if bFromStackUI and bNormalExit then
    Timer.DelayCall(0, RangeEquipLogic.Reset3DSafehousePlayer)
  else
    RangeEquipLogic.Reset3DSafehousePlayer()
  end
  ItemOperaTool.RemoveUseCharacterBusiness(ItemOperaTool.SafeHouseBusiness.Range)
  if bFromStackUI then
    loginfo("[PreviewRoom]", "RecoverBlackBoxWithTransition")
    Module.Market:SetbInPreviewRoom(true)
    
    local function fLoadFinCallback()
      PreviewRoomLogic.RecoverBlackBoxWithTransitionLoadFinish()
      Module.Market:SetbInPreviewRoom(false)
    end
    
    Facade.UIManager:RecoverBlackBoxWithTransition(nil, fLoadFinCallback)
  end
  local ctrl = Facade.HallSceneManager:GetSceneCtrlBySubStage(ESubStage.PreviewRoom)
  if ctrl and isvalid(ctrl) then
    ctrl:UnloadAllLevels()
    if ctrl.OnLevelsLoadingCompleted then
      PreviewRoomLogic._OnLevelsLoadingCompleted_LeavePreviewRoomHandle = ctrl.OnLevelsLoadingCompleted:Add(PreviewRoomLogic.OnLevelsLoadingCompleted_LeavePreviewRoom)
      loginfo("[PreviewRoom]", "LeavePreviewRoom: Subscribed to OnLevelsLoadingCompleted for unloading sub-levels")
    else
      logwarning("LeavePreviewRoom: DisplayCtrl.OnLevelsLoadingCompleted is nil")
    end
  else
    logwarning("LeavePreviewRoom: DisplayCtrl is nil or invalid")
  end
  local localCtrl = UGameplayStatics.GetPlayerController(GetWorld(), 0)
  if localCtrl then
    localCtrl:SetIsIn3DScene(false)
  end
end

-- Original source @PreviewRoomLogic.lua, lines 459-475.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:UnloadPreviewRoomLvls]
PreviewRoomLogic.UnloadPreviewRoomLvls = function()
  loginfo("[PreviewRoom]", "UnloadPreviewRoomLvls")
  PreviewRoomLogic.loadState = 0
  local needUnloadLevels, _ = GetMapSceneName2SceneSubLevelNames(PreviewRoomLogic.MAP_SCENE_NAME)
  if #needUnloadLevels == 0 then
    logwarning("[PreviewRoom]", "UnloadPreviewRoomLvls: No levels to unload for scene", PreviewRoomLogic.MAP_SCENE_NAME)
    return
  end
  for _, levelName in ipairs(needUnloadLevels) do
    local function fUnloadCallback()
      loginfo("[PreviewRoom]", "UnloadPreviewRoomLvls level unloaded:", levelName)
    end
    
    Facade.LevelLoadManager:_AsyncUnloadStreamLevel(levelName, fUnloadCallback, nil, true, false, PreviewRoomLogic.SCENE_LOAD_TIMEOUT)
  end
end

-- Original source @PreviewRoomLogic.lua, lines 478-483.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:_CancelShadowGlobalRefreshTimer]
PreviewRoomLogic.CancelShadowGlobalRefreshTimer = function()
  if PreviewRoomLogic._shadowRefreshTimerHandle then
    Timer.CancelDelay(PreviewRoomLogic._shadowRefreshTimerHandle)
    PreviewRoomLogic._shadowRefreshTimerHandle = nil
  end
end

-- Original source @PreviewRoomLogic.lua, lines 486-518.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:_ScheduleShadowGlobalRefresh]
PreviewRoomLogic.ScheduleShadowGlobalRefresh = function()
  PreviewRoomLogic._CancelShadowGlobalRefreshTimer()
  PreviewRoomLogic._shadowRefreshTimerToken = (PreviewRoomLogic._shadowRefreshTimerToken or 0) + 1
  local token = PreviewRoomLogic._shadowRefreshTimerToken
  PreviewRoomLogic._shadowRefreshTimerHandle = Timer.DelayCall(0.1, function()
    if token ~= PreviewRoomLogic._shadowRefreshTimerToken then
      return
    end
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.Shadow.ScrollingCSMC.ForceGlobalRefresh")
    PreviewRoomLogic._shadowRefreshTimerHandle = Timer.DelayCall(1.9, function()
      if token ~= PreviewRoomLogic._shadowRefreshTimerToken then
        return
      end
      UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.Shadow.ScrollingCSMC.ForceGlobalRefresh")
      PreviewRoomLogic._shadowRefreshTimerHandle = Timer.DelayCall(3.0, function()
        if token ~= PreviewRoomLogic._shadowRefreshTimerToken then
          return
        end
        UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.Shadow.ScrollingCSMC.ForceGlobalRefresh")
        PreviewRoomLogic._shadowRefreshTimerHandle = nil
      end)
    end)
  end)
end

-- Original source @PreviewRoomLogic.lua, lines 521-559.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:Teleport]
PreviewRoomLogic.Teleport = function(bEnter, TargetSceneType)
  local character = InGameController:Get():GetGPCharacter()
  local localCtrl = UGameplayStatics.GetPlayerController(GetWorld(), 0)
  if not isvalid(character) or not isvalid(localCtrl) then
    return
  end
  local PSTag = "SafeHousePS0"
  if bEnter then
    if TargetSceneType == EPreviewRoomSceneType.Range then
      PSTag = "PreviewRoomRangePS"
    elseif TargetSceneType == EPreviewRoomSceneType.OutDoor then
      PSTag = "PreviewRoomOutPS"
    end
  else
    PSTag = "SafeHousePS0"
  end
  local outActors
  outActors = UGameplayStatics.GetAllActorsWithTag(localCtrl, PSTag, outActors)
  if outActors and outActors:Num() == 1 then
    local startPoint = outActors:Get(0)
    local loc = startPoint:K2_GetActorLocation()
    local rot = startPoint:K2_GetActorRotation()
    loc = UGameplayStatics.RebaseLocalOriginOntoZero(localCtrl, loc)
    if not bEnter then
      loc = Module.IrisSafeHouse:Get3DSafeHouseDefaultLoc()
    end
    localCtrl:ExecTeleport(loc)
    character:K2_SetActorRotation(rot, false)
  end
  PreviewRoomLogic._ScheduleShadowGlobalRefresh()
end

-- Original source @PreviewRoomLogic.lua, lines 562-576.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:InitPlayer]
PreviewRoomLogic.InitPlayer = function(weaponProp, selectHeroId)
  loginfo("[PreviewRoom]", "InitPlayer", weaponProp, selectHeroId)
  local character = InGameController:Get():GetGPCharacter()
  if not isvalid(character) then
    logerror("PreviewRoomLogic.InitPlayer character is not valid")
    return
  end
  PreviewRoomLogic.InitCharacter(selectHeroId)
  PreviewRoomLogic.InitWeapon(weaponProp)
end

-- Original source @PreviewRoomLogic.lua, lines 579-609.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:InitCharacter]
PreviewRoomLogic.InitCharacter = function(selectHeroId)
  local character = InGameController:Get():GetGPCharacter()
  local heroId = tonumber(Server.HeroServer:GetCurUsedHeroId())
  if selectHeroId then
    heroId = selectHeroId
  end
  local fashionAvatarId = Server.HeroServer:GetFashionSuitIdByHeroId(heroId)
  local bDisplayFashion = Server.HeroServer:GetFashionPriorByCategory(FashionPriorCategory.FashionSOLHouse)
  character.CharacterFashionComponent:UpdateUsingHeroFashionData(heroId, fashionAvatarId, bDisplayFashion, bDisplayFashion, bDisplayFashion)
  character.CharacterFashionComponent:UpdateUsingHeroFashionWatchData(heroId, Server.HeroServer:GetUsedWatchAccessory(fashionAvatarId))
  character.CharacterFashionComponent.currentCharacterHeroID = heroId
  character.CharacterFashionComponent:OnRep_CharacterAvatarID()
  local playerState = InGameController:Get():GetPlayerState()
  local playerName = Server.RoleInfoServer.nickName or "Default"
  playerState:SetPlayerName(playerName)
  playerState.HeroID = heroId
  local heroInfo = ItemConfigTool.GetHeroInfoById(heroId)
  if heroInfo then
    local armId = heroInfo.ArmedForceId
    character.Blackboard.CurrentArmdedForce = armId
    logerror("InitCharacter", heroId, armId)
  else
    logwarning(string.format("[RangeEquipLogic]InitCharacter failed, heroId(%d) not found", heroId))
  end
end

-- Original source @PreviewRoomLogic.lua, lines 612-668.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:InitWeapon]
PreviewRoomLogic.InitWeapon = function(weaponProp)
  loginfo("[PreviewRoom]", "InitWeapon", weaponProp)
  PreviewRoomLogic._currentWeaponProp = weaponProp
  local character = InGameController:Get():GetGPCharacter()
  if not isvalid(character) then
    logerror("PreviewRoomLogic.InitWeapon character is not valid")
    return
  end
  local weaponCmp = UGameplayBlueprintHelper.FindComponentByClass(character, UWeaponManagerComponent)
  if not isvalid(weaponCmp) then
    logerror("PreviewRoomLogic.InitWeapon weaponCmp is not valid")
    return
  end
  weaponCmp:RemoveAllWeapon(true)
  if weaponProp and weaponProp.id then
    local weaponDesc = WeaponAssemblyTool.PropInfo_To_Desc(weaponProp)
    if weaponDesc then
      local slotType = ESlotType.MP_MainWeapon
      local id = weaponProp.id
      if id then
        local subType = ItemHelperTool.GetSubTypeById(id)
        if subType == ItemConfig.EWeaponItemType.Pistol then
          slotType = ESlotType.MP_SecondaryWeapon
        end
      end
      if weaponCmp:BP_AddWeaponDesc(weaponDesc, 0, slotType) then
        do
          local newWeapon = weaponCmp:GetWeaponByPosition(slotType)
          if newWeapon then
            newWeapon:SetAmmoConumeType(EWeaponConsumeAmmoType.RloadFreeAmmo)
            USafeHouseRangeUtil.SetupRangeWeapon(newWeapon)
          end
          Timer.DelayCall(0.2, function()
            if isvalid(character) then
              USafeHouseRangeUtil.SwitchToWeapon(character, slotType)
              PreviewRoomLogic.InitAmmos()
            end
          end)
        end
      end
    end
  end
end

-- Original source @PreviewRoomLogic.lua, lines 671-690.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:InitAmmos]
PreviewRoomLogic.InitAmmos = function()
  local character = InGameController:Get():GetGPCharacter()
  if not isvalid(character) then
    return
  end
  local weaponCmp = UGameplayBlueprintHelper.FindComponentByClass(character, UWeaponManagerComponent)
  if not isvalid(weaponCmp) then
    return
  end
  local currentWeapon = weaponCmp:BP_GetCurrentWeapon()
  if not isvalid(currentWeapon) then
    return
  end
  USafeHouseRangeUtil.InitPlayerAmmo_MP(weaponCmp, Server.IrisSafeHouseServer.bUnlimitedAmmo)
end

-- Original source @PreviewRoomLogic.lua, lines 693-705.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:_InitPreviewRoomHUD]
PreviewRoomLogic.InitPreviewRoomHUD = function()
  local localCtrl = UGameplayStatics.GetPlayerController(GetWorld(), 0)
  if isvalid(localCtrl) then
    localCtrl:SetSafeHouseHUDMode(ESafeHouseHUDMode.PreviewRoom, false)
  end
  if Module.IrisSafeHouse and Module.IrisSafeHouse.Field then
    Module.IrisSafeHouse.Field:ClearAllOperators()
  end
end

-- Original source @PreviewRoomLogic.lua, lines 708-744.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:_SetHUDState]
PreviewRoomLogic.SetHUDState = function(bEnterPreviewRoom)
  local hud = ABaseHUD.GetHUD(GetWorld(), 0)
  if hud then
    local bUseHudFramework = hud:IsUseNewHudFramework()
    if bUseHudFramework then
      if bEnterPreviewRoom then
        hud:RemoveHudOrState("GHS_GlobalHideAllHUD", false, false)
        hud:AddHudOrState("GHS_PreviewRoom", nil, false)
      else
        hud:AddHudOrState("GHS_GlobalHideAllHUD", nil, false)
        hud:RemoveHudOrState("GHS_PreviewRoom", false, false)
      end
    else
      local hudStateManager = UE.HUDStateManager.Get(GetWorld())
      if hudStateManager then
        if bEnterPreviewRoom then
          hudStateManager:RemoveState(UE.GameHUDSate.GHS_GlobalHideAllHUD, false)
          hudStateManager:AddState(UE.GameHUDSate.GHS_PreviewRoom, false)
        else
          hudStateManager:AddState(UE.GameHUDSate.GHS_GlobalHideAllHUD, false)
          hudStateManager:RemoveState(UE.GameHUDSate.GHS_PreviewRoom, false)
        end
      end
    end
  end
  local localCtrl = UGameplayStatics.GetPlayerController(GetWorld(), 0)
  if isvalid(localCtrl) then
    if bEnterPreviewRoom then
      localCtrl:SetSafeHouseHUDMode(ESafeHouseHUDMode.PreviewRoom, false)
    else
      localCtrl:SetSafeHouseHUDMode(ESafeHouseHUDMode.None, false)
    end
  end
end

-- Original source @PreviewRoomLogic.lua, lines 747-780.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:PostOnGameHudStateChanged]
PreviewRoomLogic.PostOnGameHudStateChanged = function()
  loginfo("[PreviewRoom]", "PostOnGameHudStateChanged")
  local hud = ABaseHUD.GetHUD(GetWorld(), 0)
  if not isvalid(hud) then
    return
  end
  local localPlayerInfoHuds = hud:GetPanel("LocalPlayerInfo")
  local localPlayerInfoHud = 0 < #localPlayerInfoHuds and localPlayerInfoHuds[1]
  if localPlayerInfoHud then
    loginfo("[PreviewRoom]", "_SetHUDState set localPlayerInfoHud.bShowTalkingCanvas = false")
    localPlayerInfoHud:Reset()
    localPlayerInfoHud.bShowTalkingCanvas = false
    localPlayerInfoHud:RefreshGVoiceIcon()
    if localPlayerInfoHud.wtHelmetStatusItem then
      localPlayerInfoHud.wtHelmetStatusItem:SetVisibility(ESlateVisibility.Collapsed)
    end
    if localPlayerInfoHud.wtBodyArmorStatusItem then
      localPlayerInfoHud.wtBodyArmorStatusItem:SetVisibility(ESlateVisibility.Collapsed)
    end
  end
  local hudLayerController = Facade.UIManager:GetLayerControllerByType(EUILayer.HUD)
  if hudLayerController then
    local buffAndStaminaViewPC = hudLayerController:GetHudByName("BuffAndStaminaViewPC")
    if buffAndStaminaViewPC then
      buffAndStaminaViewPC.bAlwayseShowHealthTipBox = false
    end
  end
end

-- Original source @PreviewRoomLogic.lua, lines 783-804.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:_SetController]
PreviewRoomLogic.SetController = function(bEnterPreviewRoom)
  local localCtrl = UGameplayStatics.GetPlayerController(GetWorld(), 0)
  if isvalid(localCtrl) then
    localCtrl:ChangeTouchControlMode(bEnterPreviewRoom)
    if bEnterPreviewRoom then
      localCtrl:GPSetViewTargetWithBlend(localCtrl:GetPawn(), false, true, 0, EViewTargetBlendFunction.VTBlend_Linear, 0, false)
      localCtrl:SetProcessInputComp(EProcessInputCompReason.EProcessInputReason_Range, true)
    else
      localCtrl:PlayerStopRequest()
      localCtrl:SetProcessInputComp(EProcessInputCompReason.EProcessInputReason_Range, false)
    end
    local inputMgr = localCtrl.GPInputManager
    if inputMgr then
      inputMgr:OnHudInputAction(EInputActionType.EInputAction_RightFireBtnUp, true)
      inputMgr:OnHudInputAction(EInputActionType.EInputAction_LeftFireBtnUp, true)
      inputMgr:OnInputActionMoveForwardReleased()
    end
  end
end

-- Original source @PreviewRoomLogic.lua, lines 807-838.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:_SetCharacter]
PreviewRoomLogic.SetCharacter = function(bEnterPreviewRoom)
  local dfmCharacter = Facade.GameFlowManager:GetCharacter()
  if not isvalid(dfmCharacter) then
    return
  end
  local bb = dfmCharacter.Blackboard
  if bb then
    bb:SetIsInRange(bEnterPreviewRoom)
    bb:SetIsInPreviewRoom(bEnterPreviewRoom, true, true)
  end
  USafeHouseRangeUtil.SetWeaponAction(dfmCharacter, bEnterPreviewRoom)
  local movementComp = dfmCharacter:GetComponentByClass(UCharacterMovementComponent)
  if movementComp then
    movementComp.Velocity = FVector.ZeroVector
    movementComp:SetDisablePlayerPerformMovement(not bEnterPreviewRoom, "PreviewRoomLogicSetCharacter")
  end
  dfmCharacter:SetActorHiddenInGame(not bEnterPreviewRoom)
  USafeHouseRangeUtil.SetAllowAimOn(dfmCharacter, bEnterPreviewRoom)
  if bEnterPreviewRoom then
    dfmCharacter:SendFSMTransitionEvent(EGPFSMTransitionEvent.EGPFSMTransitionEvent_EndWeaponInspect, true, false)
  elseif isvalid(dfmCharacter) then
    USafeHouseRangeUtil.CancelWeaponZoom(dfmCharacter, true)
  end
end

-- Original source @PreviewRoomLogic.lua, lines 841-859.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:_SetConsoleVars]
PreviewRoomLogic.SetConsoleVars = function(bEnterPreviewRoom)
  local cmds = {}
  table.insert(cmds, string.format("fx.PowerFlashFunction %d", bEnterPreviewRoom and 1 or 0))
  table.insert(cmds, string.format("r.CullScreenSizeRatio %f", bEnterPreviewRoom and 0 or 0.5))
  table.insert(cmds, string.format("r.SeparateTranslucency %f", bEnterPreviewRoom and 0 or 1))
  for _, cmd in ipairs(cmds) do
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), cmd, nil)
  end
end

-- Original source @PreviewRoomLogic.lua, lines 862-870.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:_SetSound]
PreviewRoomLogic.SetSound = function(bEnterPreviewRoom)
  if bEnterPreviewRoom then
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.IngameSoundOn)
  else
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.IngameSoundOff)
  end
end

-- Original source @PreviewRoomLogic.lua, lines 878-880.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:OnMainPanelCreateFinished]
PreviewRoomLogic.OnMainPanelCreateFinished = function(uiIns)
  Module.PreviewRoom.Field:SetMainPanel(uiIns)
end

-- Original source @PreviewRoomLogic.lua, lines 882-888.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:CloseMainPanelProcess]
PreviewRoomLogic.CloseMainPanelProcess = function()
end

-- Original source @PreviewRoomLogic.lua, lines 890-892.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:DoSomeThingProcess]
PreviewRoomLogic.DoSomeThingProcess = function(...)
end

-- Original source @PreviewRoomLogic.lua, lines 895-902.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:GetWeaponPropInfoByGid]
PreviewRoomLogic.GetWeaponPropInfoByGid = function(weaponGUID, groupID)
  local weaponItemBase = PreviewRoomLogic.GetItemByGid(weaponGUID, groupID)
  local bIsValid = isvalid(weaponItemBase)
  if not bIsValid then
    return nil
  end
  return weaponItemBase:GetRawPropInfo()
end

-- Original source @PreviewRoomLogic.lua, lines 905-915.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:GetItemByGid]
PreviewRoomLogic.GetItemByGid = function(weaponGUID, groupID)
  local bIsRange = PreviewRoomLogic.GetGroupIDIsRange(groupID)
  if bIsRange then
    local itemBase = PreviewRoomLogic.GetRangeWeaponItemBaseByWeaponGUID(weaponGUID)
    return itemBase
  end
  groupID = groupID or ESlotGroup.Player
  local itemBase = Server.InventoryServer:GetItemByGid(weaponGUID, groupID)
  return itemBase
end

-- Original source @PreviewRoomLogic.lua, lines 918-924.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:GetGroupIDIsRange]
PreviewRoomLogic.GetGroupIDIsRange = function(inGroupID)
  if inGroupID == nil then
    return false
  end
  local bIsInRange = inGroupID == ESlotGroup.SafeHouseRange or inGroupID == ESlotGroup.SafeHouseRangeMP or inGroupID == ESlotGroup.SOLChallengeRange
  return bIsInRange
end

-- Original source @PreviewRoomLogic.lua, lines 927-934.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:GetRangeWeaponItemBaseByWeaponGUID]
PreviewRoomLogic.GetRangeWeaponItemBaseByWeaponGUID = function(weaponGUID)
  local allAvailableWeapons = Module.Range:GetAllAvailableWeapons()
  local bIsValid = isvalid(allAvailableWeapons)
  if not bIsValid then
    return nil
  end
  return allAvailableWeapons[weaponGUID]
end

-- Original source @PreviewRoomLogic.lua, lines 937-968.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:AddEvents]
PreviewRoomLogic.AddEvents = function()
  if IsHD() then
    if not PreviewRoomLogic._OnNotifyInputTypeChangedHandle then
      PreviewRoomLogic._OnNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(PreviewRoomLogic._OnInputTypeChanged)
      local curInputType = WidgetUtil.GetCurrentInputType()
      PreviewRoomLogic._OnInputTypeChanged(curInputType)
    end
    UGPGameplayDelegates.Get(GetGameInstance()).OnOpenSystemSettingHDEntrance:Bind(PreviewRoomLogic.ToggleSettingEntrance, self)
  end
  UDFMGameplayDelegates.Get(GetWorld()).OnProcessPreviewRoomSwitchScene:Add(PreviewRoomLogic.OnProcessPreviewRoomSwitchScene)
  UGPGameHudDelegates.Get(GetWorld()).PostOnGameHudStateChanged:Add(PreviewRoomLogic.PostOnGameHudStateChanged)
  if not PreviewRoomLogic._evtStackUIChangedHandle then
    PreviewRoomLogic._evtStackUIChangedHandle = Facade.UIManager.Events.evtStackUIChanged:AddListener(PreviewRoomLogic._OnStackUIChanged)
  end
  local ctrl = Facade.HallSceneManager:GetSceneCtrlBySubStage(ESubStage.PreviewRoom)
  if ctrl and isvalid(ctrl) then
    if ctrl.OnLevelsLoadingCompleted then
      PreviewRoomLogic._OnLevelsLoadingCompletedHandle = ctrl.OnLevelsLoadingCompleted:Add(PreviewRoomLogic.OnLevelsLoadingCompleted)
      loginfo("[PreviewRoom]", "AddEvents: Subscribed to OnLevelsLoadingCompleted")
    else
      logwarning("AddEvents: DisplayCtrl.OnLevelsLoadingCompleted is nil")
    end
  else
    logwarning("AddEvents: DisplayCtrl is nil or invalid")
  end
end

-- Original source @PreviewRoomLogic.lua, lines 971-1020.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:RemoveEvents]
PreviewRoomLogic.RemoveEvents = function()
  if IsHD() then
    UGPGameplayDelegates.Get(GetGameInstance()).OnOpenSystemSettingHDEntrance:Clear()
    if PreviewRoomLogic._OnNotifyInputTypeChangedHandle then
      UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(PreviewRoomLogic._OnNotifyInputTypeChangedHandle)
      PreviewRoomLogic._OnNotifyInputTypeChangedHandle = nil
    end
  end
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  if PreviewRoomLogic.actionBackHandle then
    inputMonitor:RemoveDisplayActoinBingingForHandle(PreviewRoomLogic.actionBackHandle)
    PreviewRoomLogic.actionBackHandle = nil
  end
  UDFMGameplayDelegates.Get(GetWorld()).OnProcessPreviewRoomSwitchScene:Remove(PreviewRoomLogic.OnProcessPreviewRoomSwitchScene)
  UGPGameHudDelegates.Get(GetWorld()).PostOnGameHudStateChanged:Remove(PreviewRoomLogic.PostOnGameHudStateChanged)
  if PreviewRoomLogic._evtStackUIChangedHandle then
    Facade.UIManager.Events.evtStackUIChanged:RemoveListener(PreviewRoomLogic._evtStackUIChangedHandle)
    PreviewRoomLogic._evtStackUIChangedHandle = nil
  end
  if PreviewRoomLogic._OnLevelsLoadingCompletedHandle then
    local ctrl = Facade.HallSceneManager:GetSceneCtrlBySubStage(ESubStage.PreviewRoom)
    if ctrl and isvalid(ctrl) and ctrl.OnLevelsLoadingCompleted then
      ctrl.OnLevelsLoadingCompleted:Remove(PreviewRoomLogic._OnLevelsLoadingCompletedHandle)
      loginfo("[PreviewRoom]", "RemoveEvents: Unsubscribed from OnLevelsLoadingCompleted")
    end
    PreviewRoomLogic._OnLevelsLoadingCompletedHandle = nil
  end
  if PreviewRoomLogic._OnLevelsLoadingCompleted_LeavePreviewRoomHandle then
    local ctrl = Facade.HallSceneManager:GetSceneCtrlBySubStage(ESubStage.PreviewRoom)
    if ctrl and isvalid(ctrl) and ctrl.OnLevelsLoadingCompleted then
      ctrl.OnLevelsLoadingCompleted:Remove(PreviewRoomLogic._OnLevelsLoadingCompleted_LeavePreviewRoomHandle)
      loginfo("[PreviewRoom]", "RemoveEvents: Unsubscribed from OnLevelsLoadingCompleted_LeavePreviewRoom")
    end
    PreviewRoomLogic._OnLevelsLoadingCompleted_LeavePreviewRoomHandle = nil
  end
  PreviewRoomLogic._pendingTeleportSceneType = nil
  PreviewRoomLogic._CancelShadowGlobalRefreshTimer()
end

-- Original source @PreviewRoomLogic.lua, lines 1023-1030.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:ToggleSettingEntrance]
PreviewRoomLogic.ToggleSettingEntrance = function()
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIBack)
  if Facade.UIManager:GetStackUICount() > 0 then
    return
  end
  Facade.UIManager:AsyncShowUI(UIName2ID.SafeHouse3DExitPanel, nil, nil, nil)
end

-- Original source @PreviewRoomLogic.lua, lines 1033-1072.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:_OnStackUIChanged]
PreviewRoomLogic.OnStackUIChanged = function(uiNavId, eStackAction)
  if not Server.IrisSafeHouseServer.bIsInPreviewRoom then
    return
  end
  local curStackUICount = Facade.UIManager:GetStackUICount()
  loginfo("[PreviewRoom]", "_OnStackUIChanged uiNavId:", uiNavId, "eStackAction:", eStackAction, "curStackUICount:", curStackUICount)
  local curView = Facade.UIManager:GetCurrentStackUI()
  local curStackUICount = Facade.UIManager:GetStackUICount()
  if curStackUICount == 0 then
    Facade.GameFlowManager:EnterSubStage(ESubStage.PreviewRoom)
  elseif Facade.GameFlowManager:GetCurrentSubStage() == ESubStage.PreviewRoom then
    Facade.GameFlowManager:LeaveSubStage()
  end
end

-- Original source @PreviewRoomLogic.lua, lines 1075-1097.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:_OnInputTypeChanged]
PreviewRoomLogic.OnInputTypeChanged = function(InputType)
  if not IsHD() then
    return
  end
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  if InputType == EGPInputType.Gamepad then
    if PreviewRoomLogic.actionBackHandle then
      inputMonitor:RemoveDisplayActoinBingingForHandle(PreviewRoomLogic.actionBackHandle)
      PreviewRoomLogic.actionBackHandle = nil
    end
  else
    PreviewRoomLogic.actionBackHandle = inputMonitor:AddDisplayActionBinding("Back", EInputEvent.IE_Pressed, PreviewRoomLogic.ToggleSettingEntrance, nil, EDisplayInputActionPriority.UI_HUD)
  end
end

-- Original source @PreviewRoomLogic.lua, lines 1099-1138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:OnProcessPreviewRoomSwitchScene]
PreviewRoomLogic.OnProcessPreviewRoomSwitchScene = function()
  loginfo("[PreviewRoom]", "OnProcessPreviewRoomSwitchScene")
  local character = InGameController:Get():GetGPCharacter()
  if isvalid(character) and iscppvalid(character) and character.VaultAndClimbComponent and character.VaultAndClimbComponent:IsVaulting() then
    return
  end
  local ctrl = Facade.HallSceneManager:GetSceneCtrlBySubStage(ESubStage.PreviewRoom)
  if not ctrl then
    return
  end
  local bIsLoading = ctrl:IsLoading()
  if bIsLoading then
    return
  end
  local currentSceneType = ctrl:GetCurrentSceneType()
  local targetSceneType = EPreviewRoomSceneType.OutDoor
  local targetLightGroup = "PreviewOuterDisplay_Main"
  if currentSceneType == EPreviewRoomSceneType.Range then
    targetSceneType = EPreviewRoomSceneType.OutDoor
    targetLightGroup = "PreviewOuterDisplay_Main"
  elseif currentSceneType == EPreviewRoomSceneType.OutDoor then
    targetSceneType = EPreviewRoomSceneType.Range
    targetLightGroup = "RangeDisplay_Main"
  end
  PreviewRoomLogic._pendingTeleportSceneType = targetSceneType
  PreviewRoomLogic._pendingUsedLightGroup = targetLightGroup
  ctrl:LoadPreviewRoomSceneByType(targetSceneType)
end

-- Original source @PreviewRoomLogic.lua, lines 1145-1167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:OnLevelsLoadingCompleted]
PreviewRoomLogic.OnLevelsLoadingCompleted = function(SceneType, bSuccess)
  if not bSuccess then
    logwarning("[PreviewRoom]", "OnLevelsLoadingCompleted: Scene loading failed, SceneType =", SceneType)
    PreviewRoomLogic._pendingTeleportSceneType = nil
    PreviewRoomLogic._pendingUsedLightGroup = nil
    return
  end
  if PreviewRoomLogic._pendingTeleportSceneType then
    loginfo("[PreviewRoom]", "OnLevelsLoadingCompleted: Executing teleport to scene type", PreviewRoomLogic._pendingTeleportSceneType)
    PreviewRoomLogic.Teleport(true, PreviewRoomLogic._pendingTeleportSceneType)
    PreviewRoomLogic._pendingTeleportSceneType = nil
  end
  if PreviewRoomLogic._pendingUsedLightGroup then
    loginfo("[PreviewRoom]", "OnLevelsLoadingCompleted: Executing light group", PreviewRoomLogic._pendingUsedLightGroup)
    FogUtil.SetMiniWorldFog(true, PreviewRoomLogic._pendingUsedLightGroup)
    LightUtil.SetMiniWorld(true, PreviewRoomLogic._pendingUsedLightGroup)
    PreviewRoomLogic._pendingUsedLightGroup = nil
  end
end

-- Original source @PreviewRoomLogic.lua, lines 1172-1203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:OnLevelsLoadingCompleted_LeavePreviewRoom]
PreviewRoomLogic.OnLevelsLoadingCompleted_LeavePreviewRoom = function(SceneType, bSuccess)
  loginfo("[PreviewRoom]", "OnLevelsLoadingCompleted_LeavePreviewRoom", SceneType, bSuccess)
  if not bSuccess then
    logwarning("[PreviewRoom]", "OnLevelsLoadingCompleted_LeavePreviewRoom: Unload failed, SceneType =", SceneType)
    if PreviewRoomLogic._OnLevelsLoadingCompleted_LeavePreviewRoomHandle then
      local ctrl = Facade.HallSceneManager:GetSceneCtrlBySubStage(ESubStage.PreviewRoom)
      if ctrl and isvalid(ctrl) and ctrl.OnLevelsLoadingCompleted then
        ctrl.OnLevelsLoadingCompleted:Remove(PreviewRoomLogic._OnLevelsLoadingCompleted_LeavePreviewRoomHandle)
      end
      PreviewRoomLogic._OnLevelsLoadingCompleted_LeavePreviewRoomHandle = nil
    end
    return
  end
  if SceneType == EPreviewRoomSceneType.None then
    loginfo("[PreviewRoom]", "OnLevelsLoadingCompleted_LeavePreviewRoom: All sub-levels unloaded, now unloading DisplayCtrl level")
    PreviewRoomLogic.UnloadPreviewRoomLvls()
  end
  if PreviewRoomLogic._OnLevelsLoadingCompleted_LeavePreviewRoomHandle then
    local ctrl = Facade.HallSceneManager:GetSceneCtrlBySubStage(ESubStage.PreviewRoom)
    if ctrl and isvalid(ctrl) and ctrl.OnLevelsLoadingCompleted then
      ctrl.OnLevelsLoadingCompleted:Remove(PreviewRoomLogic._OnLevelsLoadingCompleted_LeavePreviewRoomHandle)
      loginfo("[PreviewRoom]", "OnLevelsLoadingCompleted_LeavePreviewRoom: Unsubscribed from OnLevelsLoadingCompleted")
    end
    PreviewRoomLogic._OnLevelsLoadingCompleted_LeavePreviewRoomHandle = nil
  end
end

-- Original source @PreviewRoomLogic.lua, lines 1205-1207.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:RecoverBlackBoxWithTransitionLoadFinish]
PreviewRoomLogic.RecoverBlackBoxWithTransitionLoadFinish = function()
  loginfo("[PreviewRoom]", "RecoverBlackBoxWithTransitionLoadFinish")
end

-- Original source @PreviewRoomLogic.lua, lines 1209-1222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:GetWeaponItemBySkinProp]
PreviewRoomLogic.GetWeaponItemBySkinProp = function(skinProp)
  if not skinProp or not skinProp.id then
    return
  end
  local itembase = ItemBase:NewIns()
  itembase:SetFakeIDs(skinProp.id)
  itembase:SetCollectionRawPropInfo(skinProp)
  local weaponDesc = itembase:GetRawDescObj()
  local weaponPropInfo = WeaponAssemblyTool.Desc_To_PropInfo(weaponDesc)
  local weaponId = Server.CollectionServer:GetBaseWeaponIdBySkinId(skinProp.id)
  local weaponItem = ItemBase:NewIns(weaponId)
  weaponItem:SetRawPropInfo(weaponPropInfo)
  return weaponItem
end

-- Original source @PreviewRoomLogic.lua, lines 1224-1237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:EnterPreviewRoomBySkinProp]
PreviewRoomLogic.EnterPreviewRoomBySkinProp = function(skinProp, selectHeroId)
  if not skinProp then
    return
  end
  local weaponItem = PreviewRoomLogic.GetWeaponItemBySkinProp(skinProp)
  if not weaponItem then
    return
  end
  local weaponProp = weaponItem:GetRawPropInfo()
  if not weaponProp then
    return
  end
  PreviewRoomLogic.EnterPreviewRoom(weaponProp, selectHeroId)
end

-- Original source @PreviewRoomLogic.lua, lines 1239-1241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:GetCurrentWeaponProp]
PreviewRoomLogic.GetCurrentWeaponProp = function()
  return PreviewRoomLogic._currentWeaponProp
end

-- Original source @PreviewRoomLogic.lua, lines 1243-1249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.Logic.PreviewRoomLogic][string:GetCurrentWeaponSkinID]
PreviewRoomLogic.GetCurrentWeaponSkinID = function()
  local weaponProp = PreviewRoomLogic._currentWeaponProp
  if weaponProp and weaponProp.weapon then
    return weaponProp.weapon.skin_id or 0
  end
  return 0
end

return PreviewRoomLogic
