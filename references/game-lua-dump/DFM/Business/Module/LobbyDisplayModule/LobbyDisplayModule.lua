-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule
-- Debug sources: @LobbyDisplayModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LobbyDisplayModule = {}

-- Original source @LobbyDisplayModule.lua, lines 41-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:Ctor]
LobbyDisplayModule.Ctor = function(self)
  self._GMTestSceneType = 0
  self._GMTestEnableCharacterAvatarSuit = false
  self._LobbyDisplayPerfGearEnable = false
  self._LobbyDisplayLastPerfGearMode = ""
  self._ItemId = 0
  self._newOffset = 0
  self._meshName = ""
  self._sceneRootName = ""
  self._offsetType = 0
  self._destoryDelegate = {}
end

-- Original source @LobbyDisplayModule.lua, lines 58-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:OnInitModule]
LobbyDisplayModule.OnInitModule = function(self)
  DisplayEventLogic.AddLobbyStageListeners()
  self:AddLuaEvent(Module.LobbyDisplay.Config.Events.evtToggleCharacterFashion, self._RefreshCharacterDisplay, self)
  self:AddLuaEvent(Module.LobbyDisplay.Config.Events.evtPOPUISwitchLevel, self._RefreshPOPUISwitchLevel, self)
  self:AddLuaEvent(Server.ArmedForceServer.Events.evtArmedForceRentalStatusChanged, self._CheckRentalStatus, self)
  self:AddLuaEvent(Module.LobbyDisplay.Config.Events.evtResetMobileLobbyMSAA, self._OnResetMobileLobbyMSAA, self)
  self:AddLuaEvent(Module.LobbyDisplay.Config.Events.evtHDSwitchSuperResolution, self._OnHDSwitchSuperResolution, self)
  self:AddLuaEvent(LuaGlobalEvents.evtLobbySceneLoaded, self._SceneLoaded, self)
  UGPGameplayGlobalDelegates.Get(GetWorld()).OnStartLocalFocus:Add(self.UpdateTargetFPS, self)
  UGPGameplayGlobalDelegates.Get(GetWorld()).OnStopLocalFocus:Add(self.UpdateTargetFPS, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtTeamPlayAnimShow, self._OnTeamPlayAnimShow, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtTeammateEquipChange, self._OnLobbyActionInterrupt, self)
  self:AddLuaEvent(Module.Team.Config.evtSeatInfoChanged, self._OnLobbyActionInterrupt, self)
  self:AddLuaEvent(Module.Team.Config.evtIsInTeamChanged, self._OnLobbyActionInterrupt, self)
end

-- Original source @LobbyDisplayModule.lua, lines 78-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:OnDestroyModule]
LobbyDisplayModule.OnDestroyModule = function(self)
  DisplayEventLogic.RemoveLobbyStageListeners()
  DisplayEventLogic.RemoveDisplayListeners()
  self:RemoveLuaEvent(Module.LobbyDisplay.Config.Events.evtToggleCharacterFashion)
  self:RemoveLuaEvent(Module.LobbyDisplay.Config.Events.evtPOPUISwitchLevel)
  self:RemoveLuaEvent(Server.ArmedForceServer.Events.evtArmedForceRentalStatusChanged, self._CheckRentalStatus, self)
  self:RemoveLuaEvent(Module.LobbyDisplay.Config.Events.evtResetMobileLobbyMSAA, self._OnResetMobileLobbyMSAA, self)
  self:RemoveLuaEvent(Module.LobbyDisplay.Config.Events.evtHDSwitchSuperResolution, self._OnHDSwitchSuperResolution, self)
  self:RemoveLuaEvent(LuaGlobalEvents.evtLobbySceneLoaded, self._SceneLoaded, self)
  self:RemoveLuaEvent(Server.TeamServer.Events.evtTeamPlayAnimShow, self._OnTeamPlayAnimShow, self)
  self:RemoveLuaEvent(Server.TeamServer.Events.evtTeammateEquipChange, self._OnLobbyActionInterrupt, self)
  self:RemoveLuaEvent(Module.Team.Config.evtSeatInfoChanged, self._OnLobbyActionInterrupt, self)
  self:RemoveLuaEvent(Module.Team.Config.evtIsInTeamChanged, self._OnLobbyActionInterrupt, self)
  UGPGameplayGlobalDelegates.Get(GetWorld()).OnStartLocalFocus:Remove(self.UpdateTargetFPS, self)
  UGPGameplayGlobalDelegates.Get(GetWorld()).OnStopLocalFocus:Remove(self.UpdateTargetFPS, self)
end

-- Original source @LobbyDisplayModule.lua, lines 98-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:OnFoldStatusChanged]
LobbyDisplayModule.OnFoldStatusChanged = function(self)
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  if armedForceMode == EArmedForceMode.BHD then
    loginfo("【LobbyDisplayModule】 BHD跳过Display阶段")
    return
  end
  local InMainFlowCtrl = armedForceMode - 1
  LobbyDisplayLogic.SetCameraType(InMainFlowCtrl)
end

-- Original source @LobbyDisplayModule.lua, lines 108-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:OnGameFlowChangeLeave]
LobbyDisplayModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  self:SetSwitchingMainFlow(true)
  if gameFlowType == EGameFlowStageType.Lobby or Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) then
    self:RestoreLobbyDisplayMSAA()
    DisplayEventLogic.RemoveDisplayListeners()
    if LobbyDisplayLogic.UseCharacterCache then
      Facade.HallSceneManager:FoceCallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "DestoryCharcter")
    end
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "fashion.useCacheItemFashionConfig 1", nil)
    Facade.HallSceneManager:SetEmptyCamera()
  end
  if gameFlowType == EGameFlowStageType.ModeHall or gameFlowType == EGameFlowStageType.GameToLobby or gameFlowType == EGameFlowStageType.LoginToBattleField or gameFlowType == EGameFlowStageType.LobbyBHDToLobby or gameFlowType == EGameFlowStageType.LobbyBHDToSafeHouse then
    Facade.UIManager:CommitTransition(true)
    Facade.UIManager:SetIsJumpRollbackTransition(true)
  end
end

-- Original source @LobbyDisplayModule.lua, lines 131-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:OnGameFlowChangeEnter]
LobbyDisplayModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  self:SetSwitchingMainFlow(false)
  if gameFlowType == EGameFlowStageType.ModeHall then
    self:SetSwitchMainFlowEnd(true)
    if not IsHD() then
      local LiteDownloadManager = require("DFM.Business.Module.LitePackageModule.Logic.LiteDownloadManager")
      LiteDownloadManager:CheckModuleAsyncWithQueue("Fashion")
      LiteDownloadManager:CheckModuleAsyncWithQueue("Character")
    end
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "showDebug.EnableLevelOptimization true", nil)
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "showDebug.EnableLevelOptimization2 true", nil)
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "showDebug.CVarEnableHighLevelSceneNewJudge true", nil)
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "showDebug.CVarEnableLightHFogSwitchFix true", nil)
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "showDebug.EnableOperatorSubLevelUnload true", nil)
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "showDebug.EnableMediaUrlBlankFrameFix true", nil)
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "showDebug.EnableSeqOptimization true", nil)
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "hall.CVarEnableSeqMotionBlur true", nil)
    loginfo("showDebug.EnableLevelOptimization false")
  elseif gameFlowType == EGameFlowStageType.Lobby or Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) then
    self:SetLobbyDisplayMSAA()
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "fashion.useCacheItemFashionConfig 0", nil)
    local CharacterItemFashionManager = UDFMCharacterItemFashionManager:Get()
    if CharacterItemFashionManager then
      CharacterItemFashionManager:ResetCachedFashionConfigs()
    end
  elseif gameFlowType == EGameFlowStageType.Game then
    Facade.UIManager:TryUnloadLinkSubStage(ESubStage.HallMain)
    self.Field:ClearLobbyLevel()
    self:SetSwitchMainFlowEnd(true)
  end
  local GameInstance = GetGameInstance()
  UKismetSystemLibrary.ExecuteConsoleCommand(GameInstance, "r.EnableSyncLoadSubLevel 0")
end

-- Original source @LobbyDisplayModule.lua, lines 177-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:OnLoadingFrontend2Game]
LobbyDisplayModule.OnLoadingFrontend2Game = function(self)
end

-- Original source @LobbyDisplayModule.lua, lines 181-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:OnLobbyEnvAuxRHIEnable]
LobbyDisplayModule.OnLobbyEnvAuxRHIEnable = function(self, bEnable)
  if IsHD() then
    return
  end
  local EnableParam = 1
  if not bEnable then
    EnableParam = 0
  end
  print("LobbyDisplayModule:OnLobbyEnvAuxRHIEnable" .. EnableParam)
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.RuntimeAuxRHI.Enable " .. EnableParam, nil)
end

-- Original source @LobbyDisplayModule.lua, lines 197-295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:OnSubStageChangeEnter]
LobbyDisplayModule.OnSubStageChangeEnter = function(self, curSubStageType)
  print("[LobbyDisplayModule]-----------OnSubStageChangeEnter", curSubStageType)
  if curSubStageType == ESubStage.HallMain then
    local currentGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
    Module.LobbyDisplay.Field:SetCurrentGameFlow(currentGameFlow)
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "ToggleEnable", true)
    DisplayEventLogic.InitAndAddDisplayListeners()
    local isSOLHighValue = false
    if not Module.BattlefieldEntry:IsInMPLobby() then
      isSOLHighValue = Server.GameModeServer:CheckIsSOLHighOrMidValue()
    end
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "ToggleCustomScene", isSOLHighValue)
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "ToggleFogEnable", true)
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "ToggleInputEnable", true)
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "ToggleMainCtrlPureMode", true)
    Module.LobbyDisplay:EnterLobbyDisplayPerfGear()
    Module.LobbyDisplay.Config.Events.evtEnterStageHallMain:Invoke()
  elseif curSubStageType == ESubStage.HallMall or curSubStageType == ESubStage.HallIndividual or curSubStageType == ESubStage.HallCollections or curSubStageType == ESubStage.HallLevelUnlock or curSubStageType == ESubStage.HallBlueprint or curSubStageType == ESubStage.HallSceneCapture2D or curSubStageType == ESubStage.HallHero or curSubStageType == ESubStage.HallMatch or curSubStageType == ESubStage.HallSecretService or curSubStageType == ESubStage.HallMpLobby or curSubStageType == ESubStage.HallWeaponShow or curSubStageType == ESubStage.Lottery or curSubStageType == ESubStage.LotteryV2 or curSubStageType == ESubStage.HallCollectionNew or curSubStageType == ESubStage.HallCollectionV2 or curSubStageType == ESubStage.HallLevelUp or curSubStageType == ESubStage.HallVehicle or curSubStageType == ESubStage.MainFlowLobby or curSubStageType == ESubStage.WeaponDisplay or curSubStageType == ESubStage.HallBattlePass or curSubStageType == ESubStage.LotteryCollection or curSubStageType == ESubStage.OperatorItem or curSubStageType == ESubStage.OperatorWatch or curSubStageType == ESubStage.CollectionKnife or curSubStageType == ESubStage.HallPendantShow or curSubStageType == ESubStage.CollectionHanging or curSubStageType == ESubStage.WeaponSequence or curSubStageType == ESubStage.Armory or curSubStageType == ESubStage.CollectionLibrary or curSubStageType == ESubStage.EquippedActivity or curSubStageType == ESubStage.LuckyNest or curSubStageType == ESubStage.LuckyChest or curSubStageType == ESubStage.WhiteoutStoryTeller then
    if curSubStageType == ESubStage.MainFlowLobby then
      LobbyDisplayLogic.ResetToCurGroupHero()
    end
    Module.LobbyDisplay:EnterLobbyDisplayPerfGear()
    LobbyDisplayLogic.OnDisplayCtrlInitWithSubStage(curSubStageType)
    if curSubStageType ~= ESubStage.MainFlowLobby then
      LuaGlobalEvents.evtSceneLoaded:Invoke(curSubStageType)
    else
      LobbyDisplayLogic.SwitchMainFlow2()
    end
  elseif curSubStageType == ESubStage.MagicTower then
    if IsHD() then
      Module.LobbyDisplay.Config.Events.evtHDSwitchSuperResolution:Invoke(false)
    end
    Module.LobbyDisplay:EnterLobbyDisplayPerfGear()
    LobbyDisplayLogic.OnDisplayCtrlInitWithSubStage(curSubStageType)
    LuaGlobalEvents.evtSceneLoaded:Invoke(curSubStageType)
  elseif curSubStageType == ESubStage.WeaponAssemble then
  elseif curSubStageType == ESubStage.Range or curSubStageType == ESubStage.CollectionRoom or curSubStageType == ESubStage.PreviewRoom then
    if not IsHD() then
      self:UpdateTargetFPS()
    end
    Module.LobbyDisplay:EnterLobbyDisplayPerfGear()
    LuaGlobalEvents.evtSceneLoaded:Invoke(curSubStageType)
  elseif curSubStageType == ESubStage.None then
  elseif curSubStageType == ESubStage.SafeHouse3D then
    Module.LobbyDisplay:ExitLobbyDisplayPerfGear()
  end
end

-- Original source @LobbyDisplayModule.lua, lines 297-369.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:OnSubStageChangeLeave]
LobbyDisplayModule.OnSubStageChangeLeave = function(self, leaveSubStageType)
  if leaveSubStageType == ESubStage.MainFlowLobby then
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "CloseHallLobbySeq")
  end
  if leaveSubStageType == ESubStage.HallMain then
    DisplayEventLogic.RemoveDisplayListeners()
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "ToggleInputEnable", false)
    Facade.HallSceneManager:CallSceneCharacterCtrlFunctionBySubstage(ESubStage.HallMain, "DestroyPlayerCharacter")
    Facade.HallSceneManager:CallSceneCharacterCtrlFunctionBySubstage(ESubStage.HallMain, "TurnOffAllHallLights")
    local EHallCharacterDisplayStage = import("EHallCharacterDisplayStage")
    Module.LobbyDisplay.Field:SetCharacterDisplayStage(EHallCharacterDisplayStage.Nothing)
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "ToggleFogEnable", false)
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "ResetHallMainCameraDOFParams")
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "ToggleMainCtrlPureMode", false)
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "ResetDisplayWeapon")
  elseif leaveSubStageType == ESubStage.HallMall or leaveSubStageType == ESubStage.HallIndividual or leaveSubStageType == ESubStage.HallCollections or leaveSubStageType == ESubStage.HallLevelUnlock or leaveSubStageType == ESubStage.HallBlueprint or leaveSubStageType == ESubStage.HallSceneCapture2D or leaveSubStageType == ESubStage.HallMpLobby or leaveSubStageType == ESubStage.HallHero or leaveSubStageType == ESubStage.HallMatch or leaveSubStageType == ESubStage.HallSecretService or leaveSubStageType == ESubStage.HallWeaponShow or leaveSubStageType == ESubStage.Lottery or leaveSubStageType == ESubStage.LotteryV2 or leaveSubStageType == ESubStage.HallCollectionNew or leaveSubStageType == ESubStage.HallCollectionV2 or leaveSubStageType == ESubStage.HallLevelUp or leaveSubStageType == ESubStage.HallVehicle or leaveSubStageType == ESubStage.MainFlowLobby or leaveSubStageType == ESubStage.WeaponDisplay or leaveSubStageType == ESubStage.HallBattlePass or leaveSubStageType == ESubStage.LotteryCollection or leaveSubStageType == ESubStage.OperatorItem or leaveSubStageType == ESubStage.CollectionKnife or leaveSubStageType == ESubStage.CollectionHanging or leaveSubStageType == ESubStage.Armory or leaveSubStageType == ESubStage.CollectionLibrary or leaveSubStageType == ESubStage.EquippedActivity or leaveSubStageType == ESubStage.WhiteoutStoryTeller or leaveSubStageType == ESubStage.None or leaveSubStageType == ESubStage.LuckyChest or leaveSubStageType == ESubStage.OperatorWatch then
    if leaveSubStageType == ESubStage.MainFlowLobby then
      LobbyDisplayLogic.SetTeammateAnimEnd()
      Facade.HallSceneManager:SetEmptyCamera()
    end
    LobbyDisplayLogic.OnDisplayCtrlUnInitWithSubStage(leaveSubStageType)
  elseif leaveSubStageType == ESubStage.MagicTower then
    if IsHD() then
      Module.LobbyDisplay.Config.Events.evtHDSwitchSuperResolution:Invoke(true)
    end
    LobbyDisplayLogic.OnDisplayCtrlUnInitWithSubStage(leaveSubStageType)
  elseif leaveSubStageType == ESubStage.WeaponAssemble then
    FogUtil.DeactiveHeightFog("WeaponAssembleDisplay_Main")
  elseif leaveSubStageType == ESubStage.Range or leaveSubStageType == ESubStage.CollectionRoom or curSubStageType == ESubStage.PreviewRoom then
    if not IsHD() then
      self:UpdateTargetFPS()
    end
    LobbyDisplayLogic.OnDisplayCtrlUnInitWithSubStage(leaveSubStageType)
  end
end

-- Original source @LobbyDisplayModule.lua, lines 382-418.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:CalculateTargetFPS]
LobbyDisplayModule.CalculateTargetFPS = function(self)
  local currentStage = Facade.GameFlowManager:GetCurrentSubStage()
  if not STAGES_ALLOW_HIGH_FPS[currentStage] then
    return FRONTEND_DEFAULT_FPS
  end
  local pc = Facade.GameFlowManager:GetPlayerController()
  local viewTarget = pc and pc:GetViewTarget()
  local character = InGameController:Get():GetGPCharacter()
  if not viewTarget or viewTarget ~= character then
    return FRONTEND_DEFAULT_FPS
  end
  local MaxFPS = 60
  local FPSLevel = PerfGearPipelineInst:GetFPSLevel()
  if FPSLevel == EPerfGearQualityLevel.EQuality_VeryLow then
    MaxFPS = 25
  elseif FPSLevel == EPerfGearQualityLevel.EQuality_Low then
    MaxFPS = 30
  elseif FPSLevel == EPerfGearQualityLevel.EQuality_Medium then
    MaxFPS = 40
  elseif FPSLevel == EPerfGearQualityLevel.EQuality_High then
    MaxFPS = 50
  elseif FPSLevel == EPerfGearQualityLevel.EQuality_VeryHigh then
    MaxFPS = 60
  elseif FPSLevel == EPerfGearQualityLevel.EQuality_Custom90 then
    MaxFPS = 90
  elseif FPSLevel == EPerfGearQualityLevel.EQuality_Custom120 then
    MaxFPS = 120
  elseif FPSLevel == EPerfGearQualityLevel.EQuality_Custom144 then
    MaxFPS = 144
  elseif FPSLevel == EPerfGearQualityLevel.EQuality_Custom165 then
    MaxFPS = 165
  end
  return MaxFPS
end

-- Original source @LobbyDisplayModule.lua, lines 443-445.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:_OnViewTargetChanged]
LobbyDisplayModule.OnViewTargetChanged = function(self)
  self:UpdateTargetFPS()
end

-- Original source @LobbyDisplayModule.lua, lines 454-456.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:PlayerCharacterEquipWeapon]
LobbyDisplayModule.PlayerCharacterEquipWeapon = function(self, weaponDesc)
  LobbyDisplayLogic._PlayerCharacterEquipWeapon(weaponDesc)
end

-- Original source @LobbyDisplayModule.lua, lines 458-473.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:SetHallDisplayZoomType]
LobbyDisplayModule.SetHallDisplayZoomType = function(self, isZoom)
  local curDisplayType = Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "GetDisplayType")
  if isZoom then
    if curDisplayType == EHallMainDisplayType.Weapon_Item1 then
      Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "SetDisplayType", EHallMainDisplayType.WeaponZoom)
    elseif curDisplayType == EHallMainDisplayType.TakingMedicine then
      Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "SetDisplayType", EHallMainDisplayType.WeaponZoom_2)
    end
  elseif curDisplayType == EHallMainDisplayType.WeaponZoom then
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "SetDisplayType", EHallMainDisplayType.Weapon_Item1)
  elseif curDisplayType == EHallMainDisplayType.WeaponZoom_2 then
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "SetDisplayType", EHallMainDisplayType.TakingMedicine)
  end
end

-- Original source @LobbyDisplayModule.lua, lines 475-483.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:SetIsPlayerCharacterVisible]
LobbyDisplayModule.SetIsPlayerCharacterVisible = function(self, bVisible, uiNavId)
  Facade.HallSceneManager:CallSceneCharacterAvatarFunctionBySubstage(ESubStage.HallMain, "SetActorHiddenInGame", not bVisible)
  if uiNavId then
    self.Field:AddCustomCharVisible(uiNavId, bVisible)
    loginfo("LobbyDisplayModule:SetIsPlayerCharacterVisible 该栈UI:", uiNavId, "自定义角色显示配置为:", bVisible, "GameFlown内保持本设置")
  else
    loginfo("LobbyDisplayModule:SetIsPlayerCharacterVisible 自定义角色显示配置为:", bVisible, "但未传入栈UINavID，不保存此操作")
  end
end

-- Original source @LobbyDisplayModule.lua, lines 485-487.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:CharacterEmptyBody]
LobbyDisplayModule.CharacterEmptyBody = function(self)
  return LobbyDisplayLogic.ClearWearingEquipmentsAndWeapons()
end

-- Original source @LobbyDisplayModule.lua, lines 493-495.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:GetCharacterLocationInUILocalSpace]
LobbyDisplayModule.GetCharacterLocationInUILocalSpace = function(self, slot, parentWidget)
  return LobbyDisplayLogic.GetCharacterLocationInUILocalSpace(slot, parentWidget)
end

-- Original source @LobbyDisplayModule.lua, lines 500-502.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:GetCharacterLocation]
LobbyDisplayModule.GetCharacterLocation = function(self, slot)
  return LobbyDisplayLogic.GetCharacterLocation(slot)
end

-- Original source @LobbyDisplayModule.lua, lines 504-506.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:ProjectWorldToScreen]
LobbyDisplayModule.ProjectWorldToScreen = function(playerCtrl, worldPos, bViewportRelative)
  return LobbyDisplayLogic.ProjectWorldToScreen(playerCtrl, worldPos, bViewportRelative)
end

-- Original source @LobbyDisplayModule.lua, lines 508-510.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:GetCharacterDisplayStage]
LobbyDisplayModule.GetCharacterDisplayStage = function(self)
  return Module.LobbyDisplay.Field:GetCharacterDisplayStage()
end

-- Original source @LobbyDisplayModule.lua, lines 512-514.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:SetWearSuit]
LobbyDisplayModule.SetWearSuit = function(self, bWearSuit)
  return Module.LobbyDisplay.Field:SetWearSuit(bWearSuit)
end

-- Original source @LobbyDisplayModule.lua, lines 517-519.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:IsInCustomTeam]
LobbyDisplayModule.IsInCustomTeam = function()
  return LobbyDisplayLogic.IsInCustomTeam()
end

-- Original source @LobbyDisplayModule.lua, lines 521-523.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:SetGMTestSceneType]
LobbyDisplayModule.SetGMTestSceneType = function(self, inSceneType)
  self._GMTestSceneType = inSceneType
end

-- Original source @LobbyDisplayModule.lua, lines 525-527.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:GetGMTestSceneType]
LobbyDisplayModule.GetGMTestSceneType = function(self)
  return self._GMTestSceneType
end

-- Original source @LobbyDisplayModule.lua, lines 529-531.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:SetGMTestEnableCharacterAvatarSuit]
LobbyDisplayModule.SetGMTestEnableCharacterAvatarSuit = function(self, enable)
  self._GMTestEnableCharacterAvatarSuit = enable
end

-- Original source @LobbyDisplayModule.lua, lines 533-535.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:GetGMTestEnableCharacterAvatarSuit]
LobbyDisplayModule.GetGMTestEnableCharacterAvatarSuit = function(self)
  return self._GMTestEnableCharacterAvatarSuit
end

-- Original source @LobbyDisplayModule.lua, lines 537-539.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:IsEnableChatarcterSuitAvatarView]
LobbyDisplayModule.IsEnableChatarcterSuitAvatarView = function(self)
  return ViewSwitchLogic.IsEnableChatarcterSuitAvatarView()
end

-- Original source @LobbyDisplayModule.lua, lines 541-563.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:InitSceneCapture2D]
LobbyDisplayModule.InitSceneCapture2D = function(self, imageWidget, callback)
  if not imageWidget then
    return
  end
  local HallSceneCapture2DDisplayCtrl = Facade.HallSceneManager:GetSceneCtrlByStr("SceneCapture2DDisplay")
  if HallSceneCapture2DDisplayCtrl then
    local imgMat = imageWidget:GetDynamicMaterial()
    if imgMat then
      local geometry = imageWidget:GetCachedGeometry()
      local size = geometry:GetAbsoluteSize()
      local x, y = math.ceil(size.X), math.ceil(size.Y)
      local sceneCapture2dTex = HallSceneCapture2DDisplayCtrl:InitSceneCapture2DTexture(x, y)
      imgMat:SetTextureParameterValue("CaptureTexture", sceneCapture2dTex)
      if callback then
        callback()
      end
    end
  end
end

-- Original source @LobbyDisplayModule.lua, lines 565-581.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:EnterLobbyDisplayPerfGear]
LobbyDisplayModule.EnterLobbyDisplayPerfGear = function(self)
  local curPerfGearMode = PerfGearPipelineInst:GetCurMode()
  if curPerfGearMode == LobbyDisplayModule.PerfGearModeName then
    return
  end
  print("LobbyDisplayModule:EnterLobbyDisplayPerfGear")
  self._LobbyDisplayLastPerfGearMode = curPerfGearMode
  PerfGearPipelineInst:SetCurMode(LobbyDisplayModule.PerfGearModeName)
  PerfGearPipelineInst:Apply(false, false, false)
  self:SetLobbyDisplayMSAA()
end

-- Original source @LobbyDisplayModule.lua, lines 585-605.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:ExitLobbyDisplayPerfGear]
LobbyDisplayModule.ExitLobbyDisplayPerfGear = function(self)
  if self._LobbyDisplayLastPerfGearMode == "" then
    logerror("LobbyDisplayModule:ExitLobbyDisplayPerfGear LastPerfGearMode = null")
    return
  end
  if self._LobbyDisplayLastPerfGearMode == LobbyDisplayModule.PerfGearModeName then
    logerror("LobbyDisplayModule:ExitLobbyDisplayPerfGear LastPerfGearMode = LobbyDisplay")
    return
  end
  print("LobbyDisplayModule:ExitLobbyDisplayPerfGear")
  self:RestoreLobbyDisplayMSAA()
  PerfGearPipelineInst:SetCurMode(self._LobbyDisplayLastPerfGearMode)
  PerfGearPipelineInst:Apply(false, false, false)
  self._LobbyDisplayPerfGearEnable = false
  self._LobbyDisplayLastPerfGearMode = ""
end

-- Original source @LobbyDisplayModule.lua, lines 607-613.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:SetLobbyDisplayMSAA]
LobbyDisplayModule.SetLobbyDisplayMSAA = function(self)
  print("LobbyDisplayModule:SetLobbyDisplayMSAA")
  if not IsHD() then
    self:ProcessLobbyDisplayMSAA()
  end
end

-- Original source @LobbyDisplayModule.lua, lines 615-653.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:ProcessLobbyDisplayMSAA]
LobbyDisplayModule.ProcessLobbyDisplayMSAA = function(self)
  print("LobbyDisplayModule:ProcessLobbyDisplayMSAA")
  if IsInEditor() then
    local worldContext = GetGameInstance()
    if worldContext then
      if not LobbyDisplayModule.MobileMsaaCacheFlag then
        LobbyDisplayModule.MobileMsaaCacheFlag = true
        LobbyDisplayModule.LastMobileMsaa = UKismetSystemLibrary.GetConsoleVariableIntValue("r.mobilemsaa")
      end
      UKismetSystemLibrary.ExecuteConsoleCommand(worldContext, "r.mobilemsaa 4")
    end
  elseif not PerfGearPipelineInst:IsParamInBlackList("MSAANumSample") then
    local worldContext = GetGameInstance()
    if worldContext then
      local oriQualityLv = PerfGearPipelineInst:GetCurApplyQuality()
      local ingoreMsaaSetup = oriQualityLv == EPerfGearQualityLevel.EQuality_VeryLow or oriQualityLv == EPerfGearQualityLevel.EQuality_Low or oriQualityLv == EPerfGearQualityLevel.EQuality_Medium
      if not LobbyDisplayModule.MobileMsaaCacheFlag then
        LobbyDisplayModule.MobileMsaaCacheFlag = true
        LobbyDisplayModule.LastMobileMsaa = UKismetSystemLibrary.GetConsoleVariableIntValue("r.mobilemsaa")
      end
      local curMSAA = 1
      if ingoreMsaaSetup or PerfGearPipelineInst:GetDeviceLevel() == 3 then
        CurMSAA = 1
      elseif PerfGearPipelineInst:GetDeviceLevel() == 5 then
        CurMSAA = 4
      else
        CurMSAA = 2
      end
      UKismetSystemLibrary.ExecuteConsoleCommand(worldContext, "r.mobilemsaa " .. CurMSAA)
    end
  end
end

-- Original source @LobbyDisplayModule.lua, lines 655-666.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:_OnResetMobileLobbyMSAA]
LobbyDisplayModule.OnResetMobileLobbyMSAA = function(self)
  if IsHD() then
    return
  end
  local CurGF = Facade.GameFlowManager:GetCurrentGameFlow()
  if (CurGF == EGameFlowStageType.Lobby or Facade.GameFlowManager:CheckMainFlowSOL(CurGF)) and LobbyDisplayModule.MobileMsaaCacheFlag then
    self:ProcessLobbyDisplayMSAA()
  end
end

-- Original source @LobbyDisplayModule.lua, lines 668-670.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:_OnHDSwitchSuperResolution]
LobbyDisplayModule.OnHDSwitchSuperResolution = function(self, bSwitch)
  print("LobbyDisplayModule:_OnHDSwitchSuperResolution", bSwitch)
end

-- Original source @LobbyDisplayModule.lua, lines 672-682.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:RestoreLobbyDisplayMSAA]
LobbyDisplayModule.RestoreLobbyDisplayMSAA = function(self)
  print("LobbyDisplayModule:RestoreLobbyDisplayMSAA")
  if LobbyDisplayModule.MobileMsaaCacheFlag then
    LobbyDisplayModule.MobileMsaaCacheFlag = false
    local worldContext = GetGameInstance()
    if worldContext then
      UKismetSystemLibrary.ExecuteConsoleCommand(worldContext, "r.mobilemsaa " .. LobbyDisplayModule.LastMobileMsaa)
    end
  end
end

-- Original source @LobbyDisplayModule.lua, lines 685-688.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:_RefreshCharacterDisplay]
LobbyDisplayModule.RefreshCharacterDisplay = function(self)
  LobbyDisplayLogic.FreshSOLWearingEquipmentsAndWeapons()
  LobbyDisplayLogic.RefreshHeroDisplay()
end

-- Original source @LobbyDisplayModule.lua, lines 691-695.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:_RefreshPOPUISwitchLevel]
LobbyDisplayModule.RefreshPOPUISwitchLevel = function(self, StageType)
  if StageType then
    Facade.GameFlowManager:EnterSubStage(StageType)
  end
end

-- Original source @LobbyDisplayModule.lua, lines 698-700.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:SetSwitchMainFlowEnd]
LobbyDisplayModule.SetSwitchMainFlowEnd = function(self, isEnd)
  self.Field.OnSwitchMainFlowEnd = isEnd
end

-- Original source @LobbyDisplayModule.lua, lines 702-704.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:GetSwitchMainFlowEnd]
LobbyDisplayModule.GetSwitchMainFlowEnd = function(self)
  return self.Field.OnSwitchMainFlowEnd
end

-- Original source @LobbyDisplayModule.lua, lines 706-708.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:SetSwitchingMainFlow]
LobbyDisplayModule.SetSwitchingMainFlow = function(self, isFlag)
  self.Field.OnSwitchingMainFlow = isFlag
end

-- Original source @LobbyDisplayModule.lua, lines 710-712.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:GetSwitchingMainFlow]
LobbyDisplayModule.GetSwitchingMainFlow = function(self)
  return self.Field.OnSwitchingMainFlow
end

-- Original source @LobbyDisplayModule.lua, lines 714-716.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:SwitchMainFlow]
LobbyDisplayModule.SwitchMainFlow = function(self, inMainFlowCtrl)
  LobbyDisplayLogic.SwitchMainFlow(inMainFlowCtrl)
end

-- Original source @LobbyDisplayModule.lua, lines 718-720.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:SwitchMainFlow2]
LobbyDisplayModule.SwitchMainFlow2 = function(self)
  LobbyDisplayLogic.SwitchMainFlow2()
end

-- Original source @LobbyDisplayModule.lua, lines 722-724.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:SetCameraType]
LobbyDisplayModule.SetCameraType = function(self, inMainFlowCtrl)
  LobbyDisplayLogic.SetCameraType(inMainFlowCtrl)
end

-- Original source @LobbyDisplayModule.lua, lines 726-728.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:SetMainFlowSetCharacterInfo]
LobbyDisplayModule.SetMainFlowSetCharacterInfo = function(self, inMainFlowCtrl, bRefreshDisplayType)
  LobbyDisplayLogic.SetMainFlowSetCharacterInfo(inMainFlowCtrl, bRefreshDisplayType)
end

-- Original source @LobbyDisplayModule.lua, lines 730-732.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:RefreshPlayerModelByInfo]
LobbyDisplayModule.RefreshPlayerModelByInfo = function(self, inMainFlowCtrl, playerInfo)
  LobbyDisplayLogic.RefreshPlayerModelByInfo(inMainFlowCtrl, playerInfo)
end

-- Original source @LobbyDisplayModule.lua, lines 734-736.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:ClearPlayerModel]
LobbyDisplayModule.ClearPlayerModel = function(self, inMainFlowCtrl)
  LobbyDisplayLogic.ClearPlayerModel(inMainFlowCtrl)
end

-- Original source @LobbyDisplayModule.lua, lines 738-740.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:SetMainFlowDefaultDisplayType]
LobbyDisplayModule.SetMainFlowDefaultDisplayType = function(self, inMainFlowCtrl)
  LobbyDisplayLogic.SetMainFlowDefaultDisplayType(inMainFlowCtrl)
end

-- Original source @LobbyDisplayModule.lua, lines 742-744.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:RefreshTeammateByEquipChange]
LobbyDisplayModule.RefreshTeammateByEquipChange = function(self, InMainFlowCtrl, playerInfo, addEquips, removeEquips, reModel)
  LobbyDisplayLogic.RefreshTeammateByEquipChange(InMainFlowCtrl, playerInfo, addEquips, removeEquips, reModel)
end

-- Original source @LobbyDisplayModule.lua, lines 746-748.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:SetMainFlowFullfillSelfCharacter]
LobbyDisplayModule.SetMainFlowFullfillSelfCharacter = function(self, bFullfill)
  self.Field.bFullfillSelfCharacter = bFullfill
end

-- Original source @LobbyDisplayModule.lua, lines 750-752.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:GetMainFlowFullfillSelfCharacter]
LobbyDisplayModule.GetMainFlowFullfillSelfCharacter = function(self)
  return self.Field.bFullfillSelfCharacter
end

-- Original source @LobbyDisplayModule.lua, lines 754-756.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:SetMainFlowAlwaysPlayAnim]
LobbyDisplayModule.SetMainFlowAlwaysPlayAnim = function(self, bPlay)
  self.Field.bMainFlowAlwaysPlayAnim = bPlay
end

-- Original source @LobbyDisplayModule.lua, lines 758-760.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:GetMainFlowAlwaysPlayAnim]
LobbyDisplayModule.GetMainFlowAlwaysPlayAnim = function(self)
  return self.Field.bMainFlowAlwaysPlayAnim
end

-- Original source @LobbyDisplayModule.lua, lines 762-764.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:GetMainWeaponItemForShow]
LobbyDisplayModule.GetMainWeaponItemForShow = function(self)
  return LobbyDisplayLogic.GetMainWeaponItemForShow()
end

-- Original source @LobbyDisplayModule.lua, lines 767-775.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:SetCharacterDisplayEquipment]
LobbyDisplayModule.SetCharacterDisplayEquipment = function(self, bDisplayEquipment)
  self:StopAllActionShow()
  local tipServer = Server.TipsRecordServer
  local oldValue = tipServer:GetBoolean(tipServer.keys.LobbyShowSkin)
  Server.TipsRecordServer:SetBoolean(tipServer.keys.LobbyShowSkin, bDisplayEquipment)
  if oldValue ~= bDisplayEquipment then
    LogAnalysisTool.DoSendModelDisplayFlow(bDisplayEquipment and 2 or 1)
  end
end

-- Original source @LobbyDisplayModule.lua, lines 778-782.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:GetCharacterDisplayEquipment]
LobbyDisplayModule.GetCharacterDisplayEquipment = function(self)
  local tipServer = Server.TipsRecordServer
  local bDisplayEquipment = tipServer:GetBoolean(tipServer.keys.LobbyShowSkin)
  return bDisplayEquipment
end

-- Original source @LobbyDisplayModule.lua, lines 784-792.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:CreateHallCharacterSetupDelegate]
LobbyDisplayModule.CreateHallCharacterSetupDelegate = function(self, character, inMainFlowCtrl, slot)
  if character then
    local handle = character.HallCharacterSetup:Add(CreateCPlusCallBack(self.OnHallCharacterSetup, self, inMainFlowCtrl, slot))
    if not self._destoryDelegate[character] then
      self._destoryDelegate[character] = {}
    end
    self._destoryDelegate[character].SetUp = handle
  end
end

-- Original source @LobbyDisplayModule.lua, lines 794-802.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:CreateViewSwitchCharacterSetupDelegate]
LobbyDisplayModule.CreateViewSwitchCharacterSetupDelegate = function(self, character, firstMainWeapon)
  if character then
    local handle = character.HallCharacterSetup:Add(CreateCPlusCallBack(self.OnViewSwitchHallCharacterSetup, self, firstMainWeapon))
    if not self._destoryDelegate[character] then
      self._destoryDelegate[character] = {}
    end
    self._destoryDelegate[character].SetUp = handle
  end
end

-- Original source @LobbyDisplayModule.lua, lines 804-812.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:CreateHallMainCharacterSetupDelegate]
LobbyDisplayModule.CreateHallMainCharacterSetupDelegate = function(self, character)
  if character then
    local handle = character.HallCharacterSetup:Add(CreateCPlusCallBack(self.OnHallMainCharacterSetup, self))
    if not self._destoryDelegate[character] then
      self._destoryDelegate[character] = {}
    end
    self._destoryDelegate[character].SetUp = handle
  end
end

-- Original source @LobbyDisplayModule.lua, lines 814-822.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:CreateHallCharacterAnimSetChangedDelegate]
LobbyDisplayModule.CreateHallCharacterAnimSetChangedDelegate = function(self, character, inMainFlowCtrl, slot)
  if character then
    local handle = character.OnHallCharacterAnimSetChanged:Add(CreateCPlusCallBack(self.OnAnimSetChange, self, inMainFlowCtrl, slot))
    if not self._destoryDelegate[character] then
      self._destoryDelegate[character] = {}
    end
    self._destoryDelegate[character].AnimSet = handle
  end
end

-- Original source @LobbyDisplayModule.lua, lines 824-832.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:CreateHallCharacterDestroyDelegate]
LobbyDisplayModule.CreateHallCharacterDestroyDelegate = function(self, character)
  if character then
    local handle = character.HallCharacterDestroy:Add(CreateCPlusCallBack(self.OnHallCharacterDestroy, self, character))
    if not self._destoryDelegate[character] then
      self._destoryDelegate[character] = {}
    end
    self._destoryDelegate[character].Destory = handle
  end
end

-- Original source @LobbyDisplayModule.lua, lines 834-859.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:OnHallCharacterDestroy]
LobbyDisplayModule.OnHallCharacterDestroy = function(self, character)
  if self._destoryDelegate[character] then
    local delegate = self._destoryDelegate[character].SetUp
    if delegate then
      character.HallCharacterSetup:Remove(delegate)
      delegate = nil
    end
    delegate = self._destoryDelegate[character].AnimSet
    if delegate then
      character.OnHallCharacterAnimSetChanged:Remove(delegate)
      delegate = nil
    end
    delegate = self._destoryDelegate[character].Destory
    if delegate then
      character.HallCharacterDestroy:Remove(delegate)
      delegate = nil
    end
    delegate = self._destoryDelegate[character].AnimEnd
    if delegate then
      print("LobbyDisplayModule:Character OnHallCharacterAnimPlayEnd   " .. tostring(character))
      character.OnHallCharacterAnimPlayEnd:Remove(delegate)
      delegate = nil
    end
    self._destoryDelegate[character] = nil
  end
end

-- Original source @LobbyDisplayModule.lua, lines 861-863.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:OnHallMainCharacterSetup]
LobbyDisplayModule.OnHallMainCharacterSetup = function(self)
  LobbyDisplayLogic.OnHallMainCharacterSetup()
end

-- Original source @LobbyDisplayModule.lua, lines 864-866.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:OnHallCharacterSetup]
LobbyDisplayModule.OnHallCharacterSetup = function(self, inMainFlowCtrl, slot)
  LobbyDisplayLogic.OnHallCharacterSetup(inMainFlowCtrl, slot)
end

-- Original source @LobbyDisplayModule.lua, lines 868-876.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:OnViewSwitchHallCharacterSetup]
LobbyDisplayModule.OnViewSwitchHallCharacterSetup = function(self, firstMainWeapon)
  Facade.HallSceneManager:CallSceneCharacterAvatarFunctionBySubstage(ESubStage.HallMain, "UnequipWeapon")
  if firstMainWeapon then
    local weaponDesc = WeaponAssemblyTool.PropInfo_To_Desc(firstMainWeapon.rawPropInfo)
    Facade.HallSceneManager:CallSceneCharacterAvatarFunctionBySubstage(ESubStage.HallMain, "EquipWeapon", weaponDesc)
  else
  end
end

-- Original source @LobbyDisplayModule.lua, lines 878-880.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:OnAnimSetChange]
LobbyDisplayModule.OnAnimSetChange = function(self, inMainFlowCtrl, slot)
  LobbyDisplayLogic.OnAnimSetChange(inMainFlowCtrl, slot)
end

-- Original source @LobbyDisplayModule.lua, lines 882-889.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:CreateHallModeSeqDelegate]
LobbyDisplayModule.CreateHallModeSeqDelegate = function(self)
  local displayCtrl = Facade.HallSceneManager:GetSceneCtrlBySubStage(ESubStage.MainFlowLobby)
  if displayCtrl and displayCtrl.OnMainFlowHallModeSeqFinishedEvent then
    displayCtrl.OnMainFlowHallModeSeqFinishedEvent:Add(CreateCPlusCallBack(self.OnPlaySeqFished, self))
  end
end

-- Original source @LobbyDisplayModule.lua, lines 891-900.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:CreateHallCharacterAnimDelegate]
LobbyDisplayModule.CreateHallCharacterAnimDelegate = function(self, character, inMainFlowCtrl, slot, playerID)
  if character then
    print("LobbyDisplayModule:Character CreateHallCharacterAnimDelegate   " .. tostring(character) .. "   slot : " .. slot)
    local handle = character.OnHallCharacterAnimPlayEnd:Add(CreateCPlusCallBack(self.OnHallCharacterAnimPlayEnd, self, inMainFlowCtrl, slot, playerID))
    if not self._destoryDelegate[character] then
      self._destoryDelegate[character] = {}
    end
    self._destoryDelegate[character].AnimEnd = handle
  end
end

-- Original source @LobbyDisplayModule.lua, lines 902-904.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:OnPlaySeqFished]
LobbyDisplayModule.OnPlaySeqFished = function(self)
  LobbyDisplayLogic.OnPlaySeqFished()
end

-- Original source @LobbyDisplayModule.lua, lines 906-908.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:OnHallCharacterAnimPlayEnd]
LobbyDisplayModule.OnHallCharacterAnimPlayEnd = function(self, inMainFlowCtrl, slot, playerID)
  LobbyDisplayLogic.OnHallCharacterAnimPlayEnd(inMainFlowCtrl, slot, playerID)
end

-- Original source @LobbyDisplayModule.lua, lines 910-912.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:SetDisplayWatchItemId]
LobbyDisplayModule.SetDisplayWatchItemId = function(self, inWatchItemId)
  self.Field:SetDisplayWatchItemId(inWatchItemId)
end

-- Original source @LobbyDisplayModule.lua, lines 914-916.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:GetDisplayWatchItemId]
LobbyDisplayModule.GetDisplayWatchItemId = function(self)
  return self.Field._LobbyDisplayWatchDisplayItemId or 0
end

-- Original source @LobbyDisplayModule.lua, lines 919-927.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:_CheckRentalStatus]
LobbyDisplayModule.CheckRentalStatus = function(self, bRentState)
  if Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow()) then
    LobbyDisplayLogic.RefreshMySelfPlayerByUnEquip(EMainFlowCtrlType.MainFlowCtrl_SOL)
    if not bRentState then
      LobbyDisplayLogic.FreshSOLWearingEquipmentsAndWeapons()
      LobbyDisplayLogic.ResetCharacterRotation()
    end
  end
end

-- Original source @LobbyDisplayModule.lua, lines 929-931.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:OnTeammateLeft]
LobbyDisplayModule.OnTeammateLeft = function(self, playerId, teammateName, teamId, slot)
  LobbyDisplayLogic.SetTeammateAnimState(playerId, LobbyDisplayLogic.AnimState.PlayEnd)
end

-- Original source @LobbyDisplayModule.lua, lines 933-935.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:OnMainRoleLeft]
LobbyDisplayModule.OnMainRoleLeft = function(self)
  LobbyDisplayLogic.ClearTeammateAnimState()
end

-- Original source @LobbyDisplayModule.lua, lines 937-944.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:OnFacePopClosed]
LobbyDisplayModule.OnFacePopClosed = function(self)
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  if armedForceMode == EArmedForceMode.BHD then
    loginfo("【LobbyDisplayModule】 BHD跳过Display阶段")
    return
  end
  local ctrl = armedForceMode - 1
  LobbyDisplayLogic.ClearAllRoleAnimState(ctrl)
  Facade.HallSceneManager:FoceCallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "DestoryCharcter")
  LobbyDisplayLogic.SetMainFlowSetCharacterInfo(ctrl, false)
end

-- Original source @LobbyDisplayModule.lua, lines 946-951.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:OnFacePopJumped]
LobbyDisplayModule.OnFacePopJumped = function(self)
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  if armedForceMode == EArmedForceMode.BHD then
    loginfo("【LobbyDisplayModule】 BHD跳过Display阶段")
    return
  end
  local ctrl = armedForceMode - 1
  LobbyDisplayLogic.SetSelfAnimState(ctrl, LobbyDisplayLogic.AnimState.PlayEnd)
end

-- Original source @LobbyDisplayModule.lua, lines 953-955.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:GetTeammateAnimState]
LobbyDisplayModule.GetTeammateAnimState = function(self)
  return LobbyDisplayLogic.GetTeammateAnimState()
end

-- Original source @LobbyDisplayModule.lua, lines 957-962.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:GetMainRoleAnimState]
LobbyDisplayModule.GetMainRoleAnimState = function(self)
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  if armedForceMode == EArmedForceMode.BHD then
    loginfo("【LobbyDisplayModule】 BHD跳过Display阶段")
    return
  end
  local ctrl = armedForceMode - 1
  return LobbyDisplayLogic.GetMainRoleAnimState(ctrl)
end

-- Original source @LobbyDisplayModule.lua, lines 964-966.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:IsAnimStatePlayEnd]
LobbyDisplayModule.IsAnimStatePlayEnd = function(self, state)
  return LobbyDisplayLogic.IsAnimStatePlayEnd(state)
end

-- Original source @LobbyDisplayModule.lua, lines 968-970.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:IsAnimStatePlaying]
LobbyDisplayModule.IsAnimStatePlaying = function(self, state)
  return LobbyDisplayLogic.IsAnimStatePlaying(state)
end

-- Original source @LobbyDisplayModule.lua, lines 972-974.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:SetAllAnimEnd]
LobbyDisplayModule.SetAllAnimEnd = function(self)
  LobbyDisplayLogic.SetAllAnimEnd()
end

-- Original source @LobbyDisplayModule.lua, lines 976-978.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:PlayMainFlowSeqByName]
LobbyDisplayModule.PlayMainFlowSeqByName = function(self, InMainFlowCtrl, SeqName)
  LobbyDisplayLogic.PlayMainFlowSeqByName(InMainFlowCtrl, SeqName)
end

-- Original source @LobbyDisplayModule.lua, lines 980-982.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:ForceUpdateRangeDisplay]
LobbyDisplayModule.ForceUpdateRangeDisplay = function(self)
  ViewSwitchLogic.OnSwitchView_Range()
end

-- Original source @LobbyDisplayModule.lua, lines 986-1002.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:RefreshWeaponOfMainHall]
LobbyDisplayModule.RefreshWeaponOfMainHall = function(self)
  local curViewId = ViewSwitchLogic.GetCurrentViewIDCompatibly()
  local slotType = Module.ArmedForce:GetCurSlotType()
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  if armedForceMode == EArmedForceMode.MP then
    if curViewId == UIName2ID.BattleFieldPresetPanel or curViewId == UIName2ID.BattleFieldPresetPanelHD then
      local curArmId = Server.ArmedForceServer:GetMPArmedForceId()
      LobbyDisplayLogic.TryOnMPPresetByArmId(curArmId)
    else
      LobbyDisplayLogic.FreshMPWearingEquipmentsAndWeapons()
    end
  elseif armedForceMode ~= EArmedForceMode.BHD then
    LobbyDisplayLogic.FreshSOLWearingEquipmentsAndWeapons()
  end
end

-- Original source @LobbyDisplayModule.lua, lines 1004-1008.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:_SceneLoaded]
LobbyDisplayModule.SceneLoaded = function(self, curSubstage)
  LobbyDisplayLogic.SwitchMainFlow2()
end

-- Original source @LobbyDisplayModule.lua, lines 1010-1012.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:SetHallCharacterEquip]
LobbyDisplayModule.SetHallCharacterEquip = function(self, inMainFlowCtrl, equipid, slot)
  LobbyDisplayLogic.SetHallCharacterEquip(inMainFlowCtrl, equipid, slot)
end

-- Original source @LobbyDisplayModule.lua, lines 1014-1016.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:SeHallCharacterAvatar]
LobbyDisplayModule.SeHallCharacterAvatar = function(self, inMainFlowCtrl, avtarString, slot)
  LobbyDisplayLogic.SeHallCharacterAvatar(inMainFlowCtrl, avtarString, slot)
end

-- Original source @LobbyDisplayModule.lua, lines 1018-1020.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:SetCharacterNotPlayAnim]
LobbyDisplayModule.SetCharacterNotPlayAnim = function(self, bPlay)
  self.Field.bNotPlayAnim = bPlay
end

-- Original source @LobbyDisplayModule.lua, lines 1022-1024.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:GetCharacterPlayAnimOnece]
LobbyDisplayModule.GetCharacterPlayAnimOnece = function(self)
  return self.Field.bNotPlayAnim
end

-- Original source @LobbyDisplayModule.lua, lines 1026-1028.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:SetChangeTabState]
LobbyDisplayModule.SetChangeTabState = function(self, State)
  self.Field:SetChangeTabState(State)
end

-- Original source @LobbyDisplayModule.lua, lines 1030-1032.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:GetChangeTabState]
LobbyDisplayModule.GetChangeTabState = function(self)
  return self.Field:GetChangeTabState()
end

-- Original source @LobbyDisplayModule.lua, lines 1034-1036.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:PlayHallVedio]
LobbyDisplayModule.PlayHallVedio = function(self)
  LobbyDisplayLogic.PlayHallVedio()
end

-- Original source @LobbyDisplayModule.lua, lines 1038-1040.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:SetSpecialCameraType]
LobbyDisplayModule.SetSpecialCameraType = function(self, subStage, displayType)
  LobbyDisplayLogic.SetSpecialCameraType(subStage, displayType)
end

-- Original source @LobbyDisplayModule.lua, lines 1042-1044.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:SetMpScreenMaterial]
LobbyDisplayModule.SetMpScreenMaterial = function(self, subStage, Key)
  LobbyDisplayLogic.SetMpScreenMaterial(subStage, Key)
end

-- Original source @LobbyDisplayModule.lua, lines 1070-1096.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:TestPlayActionShow]
LobbyDisplayModule.TestPlayActionShow = function(self, slot, avatarId, actionId)
  loginfo("[TestPlayActionShow] slot=", slot, " avatar=", tostring(avatarId), " action=", tostring(actionId))
  if type(slot) ~= "number" or slot < 1 or 4 < slot then
    logwarning("[TestPlayActionShow] slot 必须是 1~4 的数字，当前=", tostring(slot))
    return
  end
  if type(avatarId) ~= "string" or avatarId == "" then
    logwarning("[TestPlayActionShow] avatarId 不能为空（必须是字符串）")
    return
  end
  if type(actionId) ~= "string" or actionId == "" then
    logwarning("[TestPlayActionShow] actionId 不能为空（必须是字符串）")
    return
  end
  local curSubstage = Facade.GameFlowManager:GetCurrentSubStage()
  if curSubstage ~= ESubStage.MainFlowLobby then
    logwarning("[TestPlayActionShow] 必须处于 MainFlowLobby 子关卡，当前=", tostring(curSubstage))
    return
  end
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "PlayCharacterActionShow", slot, avatarId, actionId)
end

-- Original source @LobbyDisplayModule.lua, lines 1101-1139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:TestPlayActionShowAuto]
LobbyDisplayModule.TestPlayActionShowAuto = function(self, slot, actionId)
  loginfo("[TestPlayActionShowAuto] slot=", slot, " action=", tostring(actionId))
  if type(slot) ~= "number" or slot < 1 or 4 < slot then
    logwarning("[TestPlayActionShowAuto] slot 必须是 1~4 的数字，当前=", tostring(slot))
    return
  end
  if type(actionId) ~= "string" or actionId == "" then
    logwarning("[TestPlayActionShowAuto] actionId 不能为空（必须是字符串）")
    return
  end
  local curSubstage = Facade.GameFlowManager:GetCurrentSubStage()
  if curSubstage ~= ESubStage.MainFlowLobby then
    logwarning("[TestPlayActionShowAuto] 必须处于 MainFlowLobby 子关卡，当前=", tostring(curSubstage))
    return
  end
  local character = Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "GetCharacterBySlotId", slot)
  if not character or not ULuautils.IsObjValid(character) then
    logwarning("[TestPlayActionShowAuto] slot=", slot, " 上没有有效角色，请先确保该 slot 有玩家在")
    return
  end
  local avatarId = character:GetAvatarID()
  if not avatarId or avatarId == "" then
    logwarning("[TestPlayActionShowAuto] slot=", slot, " 角色 AvatarID 为空（可能资源还在异步加载中），可稍后重试")
    return
  end
  loginfo("[TestPlayActionShowAuto] auto-detect avatarId=", tostring(avatarId))
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "PlayCharacterActionShow", slot, avatarId, actionId)
end

-- Original source @LobbyDisplayModule.lua, lines 1142-1158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:TestStopActionShow]
LobbyDisplayModule.TestStopActionShow = function(self, slot)
  loginfo("[TestStopActionShow] slot=", slot)
  if type(slot) ~= "number" or slot < 1 or 4 < slot then
    logwarning("[TestStopActionShow] slot 必须是 1~4 的数字，当前=", tostring(slot))
    return
  end
  local curSubstage = Facade.GameFlowManager:GetCurrentSubStage()
  if curSubstage ~= ESubStage.MainFlowLobby then
    logwarning("[TestStopActionShow] 必须处于 MainFlowLobby 子关卡，当前=", tostring(curSubstage))
    return
  end
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "StopCharacterActionShow", slot)
end

-- Original source @LobbyDisplayModule.lua, lines 1161-1174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:TestStopAllActionShow]
LobbyDisplayModule.TestStopAllActionShow = function(self)
  loginfo("[TestStopAllActionShow]")
  local curSubstage = Facade.GameFlowManager:GetCurrentSubStage()
  if curSubstage ~= ESubStage.MainFlowLobby then
    logwarning("[TestStopAllActionShow] 必须处于 MainFlowLobby 子关卡，当前=", tostring(curSubstage))
    return
  end
  for i = 1, 4 do
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "StopCharacterActionShow", i)
  end
end

-- Original source @LobbyDisplayModule.lua, lines 1177-1181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:PlayLocalActionShow]
LobbyDisplayModule.PlayLocalActionShow = function(self, animShowID)
  if animShowID == nil then
    return
  end
  self:TestStopActionShow(1)
  self:TestPlayActionShowAuto(1, tostring(animShowID))
end

-- Original source @LobbyDisplayModule.lua, lines 1184-1186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:StopLocalActionShow]
LobbyDisplayModule.StopLocalActionShow = function(self)
  self:TestStopActionShow(1)
end

-- Original source @LobbyDisplayModule.lua, lines 1189-1191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:StopAllActionShow]
LobbyDisplayModule.StopAllActionShow = function(self)
  self:TestStopAllActionShow()
end

-- Original source @LobbyDisplayModule.lua, lines 1194-1200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:_OnTeamPlayAnimShow]
LobbyDisplayModule.OnTeamPlayAnimShow = function(self, playerId, animShowID)
  if not playerId or not animShowID then
    return
  end
  local slot = Server.TeamServer:FindSeat(playerId)
  if not slot or slot < 1 or 4 < slot then
    return
  end
  self:TestStopActionShow(slot)
  self:TestPlayActionShowAuto(slot, tostring(animShowID))
end

-- Original source @LobbyDisplayModule.lua, lines 1202-1204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:_OnLobbyActionInterrupt]
LobbyDisplayModule.OnLobbyActionInterrupt = function(self)
  self:StopAllActionShow()
end

return LobbyDisplayModule
