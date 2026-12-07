-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.GameFlow.GameFlowManager
-- Debug sources: @GameFlowManager.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GameFlowManager = {}

-- Original source @GameFlowManager.lua, lines 50-79.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:Ctor]
GameFlowManager.Ctor = function(self)
  local gameInst = GetGameInstance()
  local gameflowDelegatesIns = UGameFlowDelegates.GetGameFlowDelegates(gameInst)
  self._curGameFlow = gameflowDelegatesIns:GetCurGameFlowStage()
  self._preGameFlow = gameflowDelegatesIns:GetPreGameFlowStage()
  self._stageSignalEmitter = StageSignalEmitter:Get()
  self._inGameController = InGameController:Get()
  if DFHD_LUA == 1 then
    self._bhdGameController = BHDGameController:Get()
  end
  self._enterHandler = gameflowDelegatesIns.OnEnterGameFlowStage:Add(CreateCPlusCallBack(self.OnEnterGameFlowStage, self))
  self._leaveHandler = gameflowDelegatesIns.OnLeaveGameFlowStage:Add(CreateCPlusCallBack(self.OnLeaveGameFlowStage, self))
  self._procssor = GameFlowProcessor:NewIns()
  self._bIsWaitingForLoading = false
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.DFLoading.EnableNewDFLoading 1", nil)
  if DFMGameLoadingManager then
    if DFMGameLoadingManager:EnableNewDFLoading() then
      self._enterTargetLevelHandler = GPGameLoadingDelegates.OnEnterTargetLevel:Add(CreateCPlusCallBack(self.OnEnterTargetLevel, self))
    else
      self._enterTargetLevelHandler = DFMGameLoadingManager.OnEnterTargetLevel:Add(CreateCPlusCallBack(self.OnEnterTargetLevel, self))
    end
  end
end

-- Original source @GameFlowManager.lua, lines 81-107.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:Destroy]
GameFlowManager.Destroy = function(self)
  self._curGameFlow = EGameFlowStageType.None
  self._preGameFlow = EGameFlowStageType.None
  local gameInst = GetGameInstance()
  if isvalid(self._enterHandler) then
    UGameFlowDelegates.GetGameFlowDelegates(gameInst).OnEnterGameFlowStage:Remove(self._enterHandler)
  end
  if isvalid(self._leaveHandler) then
    UGameFlowDelegates.GetGameFlowDelegates(gameInst).OnLeaveGameFlowStage:Remove(self._leaveHandler)
  end
  self._stageSignalEmitter:Release()
  self._inGameController:Release()
  if DFHD_LUA == 1 then
    self._bhdGameController:Release()
  end
  releaseobject(self._procssor)
  if isvalid(self._enterTargetLevelHandler) then
    if DFMGameLoadingManager:EnableNewDFLoading() then
      GPGameLoadingDelegates.OnEnterTargetLevel:Remove(self._enterTargetLevelHandler)
    else
      DFMGameLoadingManager.OnEnterTargetLevel:Remove(self._enterTargetLevelHandler)
    end
  end
end

-- Original source @GameFlowManager.lua, lines 113-115.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:GetCurrentGameFlow]
GameFlowManager.GetCurrentGameFlow = function(self)
  return self._curGameFlow
end

-- Original source @GameFlowManager.lua, lines 118-120.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:GetPreGameFlow]
GameFlowManager.GetPreGameFlow = function(self)
  return self._preGameFlow
end

-- Original source @GameFlowManager.lua, lines 158-169.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:CheckIsInFrontEnd]
GameFlowManager.CheckIsInFrontEnd = function(self, gameFlowType)
  gameFlowType = setdefault(gameFlowType, self:GetCurrentGameFlow())
  local bInFrontEnd = InGameFlowTypes[gameFlowType] == nil
  if bInFrontEnd then
    return true
  else
    return false
  end
end

-- Original source @GameFlowManager.lua, lines 171-173.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:CheckIsInLoadingGameFlow]
GameFlowManager.CheckIsInLoadingGameFlow = function(self)
  return GF_CheckIsLoadingFlowType(self._curGameFlow)
end

-- Original source @GameFlowManager.lua, lines 183-189.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:IsInFrontendFromProcessor]
GameFlowManager.IsInFrontendFromProcessor = function(self)
  if isinvalid(self._procssor) then
    return false
  end
  local bResult = self._procssor:IsInFrontEnd()
  return bResult
end

-- Original source @GameFlowManager.lua, lines 194-204.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:OnLeaveGameFlowStage]
GameFlowManager.OnLeaveGameFlowStage = function(self, gameFlowType)
  if self._preGameFlow ~= gameFlowType then
    logframe("[ GameFlow Debug ] ******* GameFlowManager.OnLeaveGameFlowStage", __DebugOnly_GameFlowName(gameFlowType), "-------Leave")
    self._preGameFlow = clone(self._curGameFlow)
    self._curGameFlow = EGameFlowStageType.None
    LuaGlobalEvents.evtGameFlowChangeLeave:Invoke(gameFlowType)
    self._procssor:ProcessLeave(gameFlowType)
  end
end

-- Original source @GameFlowManager.lua, lines 206-220.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:OnEnterTargetLevel]
GameFlowManager.OnEnterTargetLevel = function(self)
  logwarning("GameFlowManager:OnEnterTargetLevel()")
  if bEnablePostProcessGame2FrontEnd and self._bIsWaitingForLoading then
    self._bIsWaitingForLoading = false
    logwarning("GameFlowManager: Process GameflowEnter After TargetLevelEnter!")
    if isvalid(self) and isvalid(self._procssor) then
      self._procssor:ProcessEnter(self._curGameFlow)
    else
      logerror("GameFlowManager:OnEnterTargetLevel _procssor is invalid!")
    end
  end
end

-- Original source @GameFlowManager.lua, lines 223-248.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:OnEnterGameFlowStage]
GameFlowManager.OnEnterGameFlowStage = function(self, gameFlowType)
  if self._curGameFlow ~= gameFlowType then
    logframe("[ GameFlow Debug ] ******* GameFlowManager.OnEnterGameFlowStage", __DebugOnly_GameFlowName(gameFlowType), "-------Enter")
    self._curGameFlow = gameFlowType
    LuaGlobalEvents.evtGameFlowChangeEnter:Invoke(gameFlowType)
    if self:CanProcessFlowStage(gameFlowType) then
      self._procssor:ProcessEnter(gameFlowType)
    end
  end
end

-- Original source @GameFlowManager.lua, lines 251-274.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:CanProcessFlowStage]
GameFlowManager.CanProcessFlowStage = function(self, gameFlowType)
  if bEnablePostProcessGame2FrontEnd and (gameFlowType == EGameFlowStageType.GameToLobby or gameFlowType == EGameFlowStageType.GameToSafeHouse) then
    self._bIsWaitingForLoading = true
    logwarning("GameFlowManager: Is waiting for EnterTargetLevel broadcast!")
    return false
  end
  if DFMGameLoadingManager and DFMGameLoadingManager:IsEnablePostProcessLogin2FrontEnd() and (gameFlowType == EGameFlowStageType.LoginToModeHall or gameFlowType == EGameFlowStageType.LoginToLobbyBHD) then
    if self._preGameFlow == EGameFlowStageType.Game then
      self._bIsWaitingForLoading = true
    end
    logwarning("GameFlowManager: Is waiting for Login Finish And EnterTargetLevel broadcast!")
    return false
  end
  return true
end

-- Original source @GameFlowManager.lua, lines 278-284.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:ProcessLogin2FrontEndManually]
GameFlowManager.ProcessLogin2FrontEndManually = function(self)
  logwarning("GameFlowManager:ProcessLogin2FrontEnd()")
  local targetFlow = self._curGameFlow or EGameFlowStageType.LoginToModeHall
  self._procssor:ProcessEnter(targetFlow)
end

-- Original source @GameFlowManager.lua, lines 289-297.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:GetPlayerController]
GameFlowManager.GetPlayerController = function(self)
  local gameInst = GetGameInstance()
  if self._inGameController:GetIsInited() then
    return self._inGameController:GetGPPlayerController()
  else
    return nil
  end
end

-- Original source @GameFlowManager.lua, lines 299-305.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:GetCharacter]
GameFlowManager.GetCharacter = function(self)
  if self._inGameController:GetIsInited() then
    return self._inGameController:GetGPCharacter()
  else
    return nil
  end
end

-- Original source @GameFlowManager.lua, lines 307-314.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:GetPlayerState]
GameFlowManager.GetPlayerState = function(self)
  local pc = self:GetPlayerController()
  if isvalid(pc) and isvalid(pc.PlayerState) then
    return pc.PlayerState
  end
  return nil
end

-- Original source @GameFlowManager.lua, lines 316-323.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:GetPlayerUin]
GameFlowManager.GetPlayerUin = function(self)
  local ps = self:GetPlayerState()
  if ps then
    return ps.Uin
  end
  return 0
end

-- Original source @GameFlowManager.lua, lines 325-332.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:GetOBPlayerUin]
GameFlowManager.GetOBPlayerUin = function(self)
  local obInvMgr = self:GetOBInvMgr()
  if isvalid(obInvMgr) then
    return obInvMgr.PlayerUin
  end
  return 0
end

-- Original source @GameFlowManager.lua, lines 334-340.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:GetCharacterInventoryMgr]
GameFlowManager.GetCharacterInventoryMgr = function(self)
  if self._inGameController:GetIsInited() then
    return self._inGameController:GetGPCharacterInventoryMgr()
  else
    return nil
  end
end

-- Original source @GameFlowManager.lua, lines 342-348.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:GetPlayerSettlementComponent]
GameFlowManager.GetPlayerSettlementComponent = function(self)
  if self._inGameController:GetIsInited() then
    return self._inGameController:GetPlayerSettlementComponent()
  else
    return nil
  end
end

-- Original source @GameFlowManager.lua, lines 350-357.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:GetOBInvMgr]
GameFlowManager.GetOBInvMgr = function(self)
  if self:IsInOBMode() then
    local controller = self:GetPlayerController()
    if isvalid(controller) then
      return controller.OBInventoryManager
    end
  end
end

-- Original source @GameFlowManager.lua, lines 360-370.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:IsInOBMode]
GameFlowManager.IsInOBMode = function(self, bIncludeSpectate)
  bIncludeSpectate = setdefault(bIncludeSpectate, true)
  local controller = self:GetPlayerController()
  if isvalid(controller) then
    if bIncludeSpectate and controller.bIsLiveSpectating then
      return true
    end
    return controller.bIsInObserverMode
  end
  return false
end

-- Original source @GameFlowManager.lua, lines 372-375.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:IsInSpectateMode]
GameFlowManager.IsInSpectateMode = function(self)
  local controller = self:GetPlayerController()
  return isvalid(controller) and controller.bIsLiveSpectating and not controller.bIsInObserverMode
end

-- Original source @GameFlowManager.lua, lines 377-385.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:GetOBOrLocalPlayerState]
GameFlowManager.GetOBOrLocalPlayerState = function(self)
  local playerUin = self:GetOBPlayerUin()
  if playerUin ~= 0 then
    local fUIN = FGPPlayerUIN()
    fUIN.Uin = playerUin
    return UGameplayBlueprintHelper.GetPlayerStateByUin(GetWorld(), fUIN)
  end
  return UGPBattleFieldSystem.Get(GetWorld()):GetCurrentLocalPlayerOrOBPlayerState()
end

-- Original source @GameFlowManager.lua, lines 387-389.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:IsInTDMMode]
GameFlowManager.IsInTDMMode = function(self)
  return InGameController:Get():IsTDMMode() or Server.MatchServer:IsInTDMGameMode()
end

-- Original source @GameFlowManager.lua, lines 391-393.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:GetInputManager]
GameFlowManager.GetInputManager = function(self)
  return self._inGameController and self._inGameController:GetInputManager()
end

-- Original source @GameFlowManager.lua, lines 395-397.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:GetIsInGameControlInited]
GameFlowManager.GetIsInGameControlInited = function(self)
  return self._inGameController:GetIsInited()
end

-- Original source @GameFlowManager.lua, lines 399-402.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:IsUseNewHUDFramework]
GameFlowManager.IsUseNewHUDFramework = function(self)
  local hud = ABaseHUD.GetHUD(GetWorld(), EHUDType.DefaultHUD)
  return hud and hud:IsUseNewHudFramework() or false
end

-- Original source @GameFlowManager.lua, lines 405-414.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:GetNewHUDManager]
GameFlowManager.GetNewHUDManager = function(self, bAutonomousFirst)
  bAutonomousFirst = setdefault(bAutonomousFirst, false)
  if bAutonomousFirst then
    local hudManager = ABaseHUD.GetHudMananger(GetWorld(), EHUDType.AutonomousHUD)
    if isvalid(hudManager) then
      return hudManager
    end
  end
  return ABaseHUD.GetHudMananger(GetWorld(), EHUDType.DefaultHUD)
end

-- Original source @GameFlowManager.lua, lines 417-434.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:HasHUDState]
GameFlowManager.HasHUDState = function(self, hudName)
  if self:IsUseNewHUDFramework() then
    local newHudManager = self:GetNewHUDManager()
    if isvalid(newHudManager) then
      return newHudManager:HasState(hudName)
    end
  elseif GameHUDState[hudName] then
    local hudLayerController = Facade.UIManager:GetHUDLayerController()
    if hudLayerController and hudLayerController.state then
      return hudLayerController.state:HasState(GameHUDState[hudName])
    end
  else
    logerror("GameFlowManager:HasHUDState GameHUDState doesn't have", hudName)
  end
  return false
end

-- Original source @GameFlowManager.lua, lines 437-451.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:AddHUDState]
GameFlowManager.AddHUDState = function(self, hudName, hudOwner, bForceRefreshHudState)
  bForceRefreshHudState = setdefault(bForceRefreshHudState, false)
  if self:IsUseNewHUDFramework() then
    local newHudManager = self:GetNewHUDManager()
    if isvalid(newHudManager) then
      return newHudManager:AddHudOrState(hudName, hudOwner, bForceRefreshHudState)
    end
  else
    local hudLayerController = Facade.UIManager:GetHUDLayerController()
    if hudLayerController then
      return hudLayerController:AddState(GameHUDState[hudName], bForceRefreshHudState)
    end
  end
  return false
end

-- Original source @GameFlowManager.lua, lines 454-469.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:RemoveHUDState]
GameFlowManager.RemoveHUDState = function(self, hudName, bReleasePanel, bForceRefreshHudState)
  bForceRefreshHudState = setdefault(bForceRefreshHudState, false)
  bReleasePanel = setdefault(bReleasePanel, false)
  if self:IsUseNewHUDFramework() then
    local newHudManager = self:GetNewHUDManager()
    if isvalid(newHudManager) then
      return newHudManager:RemoveHudOrState(hudName, bReleasePanel, bForceRefreshHudState)
    end
  else
    local hudLayerController = Facade.UIManager:GetHUDLayerController()
    if hudLayerController then
      return hudLayerController:RemoveState(GameHUDState[hudName], bForceRefreshHudState)
    end
  end
  return false
end

-- Original source @GameFlowManager.lua, lines 476-478.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:LeaveSubStage]
GameFlowManager.LeaveSubStage = function(self)
  return self._stageSignalEmitter:StartLeavingStage()
end

-- Original source @GameFlowManager.lua, lines 492-499.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:EnterSubStage]
GameFlowManager.EnterSubStage = function(self, nextStageType)
  if nextStageType ~= self:GetCurrentSubStage() then
    logwarning("GameFlowManager:EnterSubStage() ", nextStageType)
    logwarning(debug.traceback())
    self._stageSignalEmitter:StartLeavingStage()
    self._stageSignalEmitter:FinishEnteringStage(nextStageType)
  end
end

-- Original source @GameFlowManager.lua, lines 502-504.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:GetCurrentSubStage]
GameFlowManager.GetCurrentSubStage = function(self)
  return self._stageSignalEmitter:GetCurrentStage()
end

-- Original source @GameFlowManager.lua, lines 507-509.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:GetPreSubStage]
GameFlowManager.GetPreSubStage = function(self)
  return self._stageSignalEmitter:GetPreStage()
end

-- Original source @GameFlowManager.lua, lines 515-534.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:CheckIsInGame]
GameFlowManager.CheckIsInGame = function(self, bIncludeLoading, bIncludeBHD)
  bIncludeLoading = setdefault(bIncludeLoading, false)
  bIncludeBHD = setdefault(bIncludeBHD, false)
  local bFinalResult = true
  local bInGame = self:GetCurrentGameFlow() == EGameFlowStageType.Game
  if bIncludeLoading then
    local DFMGameLoadingManager = UDFMGameLoadingManager.GetGameLoadingManager(GetGameInstance())
    local bInDFLoading = false
    if DFMGameLoadingManager then
      bInDFLoading = DFMGameLoadingManager:IsLoading()
    end
    bFinalResult = bFinalResult or bInDFLoading
  end
  if bIncludeBHD then
    local bInBHDGame = self:CheckIsInBHDGame()
    bFinalResult = bFinalResult or bIncludeBHD
  end
  bFinalResult = bFinalResult or bInGame
end

-- Original source @GameFlowManager.lua, lines 539-541.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:GetBHDGameController]
GameFlowManager.GetBHDGameController = function(self)
  return self._bhdGameController
end

-- Original source @GameFlowManager.lua, lines 543-557.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:CheckIsInBHDGame]
GameFlowManager.CheckIsInBHDGame = function(self)
  local bInBHDGame = false
  if DFHD_LUA == 1 then
    local bhdGameController = self._bhdGameController
    if bhdGameController then
      if bhdGameController.connectBHDState == EDFConnectBHDState.WaitBHDStart or bhdGameController.connectBHDState == EDFConnectBHDState.BHDStartSuccess then
        bInBHDGame = true
      end
      logwarning("GameFlowManager:CheckIsInBHDGame() connectBHDState, bInBHDGame:", __DebugOnly_ConnectBHDStateName(bhdGameController.connectBHDState), bInBHDGame)
      return bInBHDGame
    end
  end
  return bInBHDGame
end

-- Original source @GameFlowManager.lua, lines 562-564.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:Reset]
GameFlowManager.Reset = function(self, bResetIGC)
  self._stageSignalEmitter:ResetStage()
end

-- Original source @GameFlowManager.lua, lines 567-573.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:OnGameFlowChangeLeave]
GameFlowManager.OnGameFlowChangeLeave = function(self, gameFlowType)
  self:Reset()
end

-- Original source @GameFlowManager.lua, lines 576-577.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:OnGameFlowChangeEnter]
GameFlowManager.OnGameFlowChangeEnter = function(self, gameFlowType)
end

-- Original source @GameFlowManager.lua, lines 580-589.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:RecoveryState]
GameFlowManager.RecoveryState = function(self, bEnableDispatch)
  local gameInst = GetGameInstance()
  self._curGameFlow = UGameFlowDelegates.GetGameFlowDelegates(gameInst):GetCurGameFlowStage()
  self._preGameFlow = UGameFlowDelegates.GetGameFlowDelegates(gameInst):GetPreGameFlowStage()
  if bEnableDispatch then
    LuaGlobalEvents.evtGameFlowChangeEnter:Invoke(self._curGameFlow)
    self._procssor:ProcessEnter(self._curGameFlow)
  end
end

-- Original source @GameFlowManager.lua, lines 591-593.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:OnPostManagerCleanUp]
GameFlowManager.OnPostManagerCleanUp = function(self)
  self:Reset()
end

-- Original source @GameFlowManager.lua, lines 599-601.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:OnLoadingGame2Frontend]
GameFlowManager.OnLoadingGame2Frontend = function(self, gameFlowType, context)
end

-- Original source @GameFlowManager.lua, lines 606-618.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowManager][string:CheckMainFlowSOL]
GameFlowManager.CheckMainFlowSOL = function(self, gameFlowType, mainFlowType)
  if mainFlowType == nil then
    return gameFlowType == EGameFlowStageType.SafeHouse or gameFlowType == EGameFlowStageType.LobbySOLChallenge
  end
  if mainFlowType == EMainFlowStageType.SOLChallenge then
    return gameFlowType == EGameFlowStageType.LobbySOLChallenge
  elseif mainFlowType == EMainFlowStageType.SOL then
    return gameFlowType == EGameFlowStageType.SafeHouse
  end
  return false
end

return GameFlowManager
