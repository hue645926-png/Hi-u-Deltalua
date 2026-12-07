-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GameModeModule.GameModeField
-- Debug sources: @GameModeField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GameModeField = {}

-- Original source @GameModeField.lua, lines 5-7.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeField][string:_DoCancelSwitchModeOperation].<upvalue:log>
GameModeField.DoCancelSwitchModeOperation = function(...)
  loginfo("[ Runtime SwitchMode ] ", ...)
end

-- Original source @GameModeField.lua, lines 17-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeField][string:Ctor]
GameModeField.Ctor = function(self)
  if rawget(Server, "ModuleUnlockServer") then
    self:AddLuaEvent(Server.ModuleUnlockServer.Events.evtMoudleUnlockDataLoaded, self._ModuleUnlockDataLoaded, self)
    self:AddLuaEvent(Server.ModuleUnlockServer.Events.evtSwitchMoudleUnlock, self._ShowModuleNtf, self)
  end
  if rawget(Server, "ModuleSwitcherServer") then
    self:AddLuaEvent(Server.ModuleSwitcherServer.Events.evtModuleSwitcherUpdated, self._ModuleSwitcherDataLoaded, self)
  end
  self._unlockStatusLoaded = false
end

-- Original source @GameModeField.lua, lines 34-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeField][string:_ModuleSwitcherDataLoaded]
GameModeField.ModuleSwitcherDataLoaded = function(self)
  logwarning("[ GameMode Lock Check ] GameModeField:_ModuleSwitcherDataLoaded()")
  self:_RefreshModeFlagStatus()
end

-- Original source @GameModeField.lua, lines 39-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeField][string:_ModuleUnlockDataLoaded]
GameModeField.ModuleUnlockDataLoaded = function(self)
  logwarning("[ GameMode Lock Check ] GameModeField:_ModuleUnlockDataLoaded()")
  self:_RefreshModeFlagStatus()
end

-- Original source @GameModeField.lua, lines 44-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeField][string:_ShowModuleNtf]
GameModeField.ShowModuleNtf = function(self, moduleId, isUnlock)
  if moduleId == SwitchSystemID.SwitchSyetemLobbyEntranceSOL or moduleId == SwitchModuleID.ModuleABTLobbyMP then
    self:_RefreshModeFlagStatus()
  end
end

-- Original source @GameModeField.lua, lines 50-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeField][string:CheckHaavkWarfareIsUnLock]
GameModeField.CheckHaavkWarfareIsUnLock = function(self)
  if Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSyetemLobbyEntranceMP) == EFirstLockResult.Open then
    return Server.ModuleUnlockServer:IsModuleUnlock(SwitchModuleID.ModuleABTLobbyMP)
  end
  return false
end

-- Original source @GameModeField.lua, lines 57-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeField][string:_RefreshModeFlagStatus]
GameModeField.RefreshModeFlagStatus = function(self)
  Module.GameMode.Config.evtGameModeUnlockChanged:Invoke()
  self._unlockStatusLoaded = true
end

-- Original source @GameModeField.lua, lines 62-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeField][string:IsModeUnlocked]
GameModeField.IsModeUnlocked = function(self, eArmedForceMode)
  local bResult = false
  if eArmedForceMode == EArmedForceMode.MP then
    local bIsBattleFieldUnlocked = self:CheckHaavkWarfareIsUnLock()
    bResult = bIsBattleFieldUnlocked
  elseif eArmedForceMode == EArmedForceMode.SOL then
    local bIsIrisWorldUnlocked = Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSyetemLobbyEntranceSOL) == EFirstLockResult.Open
    bResult = bIsIrisWorldUnlocked
  elseif eArmedForceMode == EArmedForceMode.BHD then
    local bIsBHDUnlocked = Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSystemBHD, nil, nil, false) == EFirstLockResult.Open
    bResult = bIsBHDUnlocked
  end
  if self._unlockStatusLoaded == false then
    logwarning("GameModeField:IsModeUnlocked, unlockStatusLoaded is false", bResult)
  end
  return bResult
end

-- Original source @GameModeField.lua, lines 80-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeField][string:TrySwitchMode]
GameModeField.TrySwitchMode = function(self, eSwitchMode, bKeepTeamState)
  bKeepTeamState = setdefault(bKeepTeamState, false)
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  local ESwitchMode = Module.GameMode.Config.ESwitchMode
  local currentGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  logerror("GameModeField:TrySwitchMode", armedForceMode, eSwitchMode, bKeepTeamState, currentGameFlow)
  if armedForceMode == EArmedForceMode.MP then
    if eSwitchMode == ESwitchMode.MP then
      Module.CommonTips:ShowSimpleTip(Module.CommonBar.Config.Loc.AlreadyInTheMode)
      return
    end
  elseif armedForceMode == EArmedForceMode.BHD then
    if eSwitchMode == ESwitchMode.BHD then
      Module.CommonTips:ShowSimpleTip(Module.CommonBar.Config.Loc.AlreadyInTheMode)
      return
    end
  elseif armedForceMode == EArmedForceMode.SOL then
    if (eSwitchMode == ESwitchMode.SOL or eSwitchMode == ESwitchMode.DEBUGSOL) and Facade.GameFlowManager:CheckMainFlowSOL(currentGameFlow) then
      Module.CommonTips:ShowSimpleTip(Module.CommonBar.Config.Loc.AlreadyInTheMode)
      return
    end
  else
    logerror("GameModeField:TrySwitchMode, invalid armedForceMode!!!", armedForceMode)
    return
  end
  if Server.MatchServer:GetIsWaitForGotoGame() then
    logerror("GameModeField:TrySwitchMode, now is WaitForGotoGame!!!")
    return
  end
  if Server.TeamServer:IsSendingMatching() then
    logerror("GameModeField:TrySwitchMode, now is SendingMatching!!!")
    return
  end
  if Facade.ProtoManager:GetConnectionState() ~= ConnectionState.Connected then
    logerror("GameModeField:TrySwitchMode, now is not connected!!!")
    return
  end
  if (Server.TeamServer:GetTeamNum() >= 2 or Server.MatchServer:GetIsMatching()) and not bKeepTeamState then
    local function fOnConfirmCallbackIns()
      self:_DoBtnClickAnalysisData(armedForceMode, eSwitchMode, true)
      
      self:_DoSwitchModeOperation(eSwitchMode, false, bKeepTeamState)
    end
    
    local fOnCancelCallbackIns = CreateCallBack(self._DoCancelSwitchModeOperation, self)
    Module.Preparation:ShowExitTeamConfirm(fOnConfirmCallbackIns, fOnCancelCallbackIns)
  else
    local fExitTeamCallback = CreateCallBack(function(self)
      self:_DoBtnClickAnalysisData(armedForceMode, eSwitchMode, false)
      self:_DoSwitchModeOperation(eSwitchMode, false, bKeepTeamState)
    end, self)
    if Server.TeamServer:IsInTeam() and not bKeepTeamState then
      Server.TeamServer:ExitTeam(fExitTeamCallback)
    else
      fExitTeamCallback()
    end
    if Server.AccountServer:IsInRoom() then
      Server.RoomServer:ReqQuitRoom()
    end
  end
end

-- Original source @GameModeField.lua, lines 149-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeField][string:_DoCancelSwitchModeOperation]
GameModeField.DoCancelSwitchModeOperation__L149_151 = function(self)
  log("GameModeField:_DoCancelSwitchModeOperation()")
end

-- Original source @GameModeField.lua, lines 155-232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeField][string:_DoBtnClickAnalysisData]
GameModeField.DoBtnClickAnalysisData = function(self, armedForceMode, eSwitchMode, bConfirmTwice)
  local btnId = 0
  local ESwitchMode = Module.GameMode.Config.ESwitchMode
  local SwitchModeBtnId = Module.GameMode.Config.SwitchModeBtnId
  if DFHD_LUA == 0 then
    if eSwitchMode == ESwitchMode.SOL then
      if bConfirmTwice then
        btnId = ButtonIdEnum.MPLobbyConfirmSwitchToSOL
      else
        btnId = ButtonIdEnum.MPLobbySwitchToSOL
      end
    elseif eSwitchMode == ESwitchMode.MP then
      if bConfirmTwice then
        btnId = ButtonIdEnum.SOLLobbyConfirmMP
      else
        btnId = ButtonIdEnum.SOLLobbySwitchToMP
      end
    elseif eSwitchMode == ESwitchMode.BHD then
    end
  elseif armedForceMode == EArmedForceMode.SOL then
    if eSwitchMode == ESwitchMode.MP then
      if bConfirmTwice then
        btnId = SwitchModeBtnId.Confirm_Twice_MP
      else
        btnId = SwitchModeBtnId.MP
      end
    elseif eSwitchMode == ESwitchMode.BHD then
      if bConfirmTwice then
        btnId = SwitchModeBtnId.Confirm_Twice_SOLToBHD
      else
        btnId = SwitchModeBtnId.SOLToBHD
      end
    end
  elseif armedForceMode == EArmedForceMode.MP then
    if eSwitchMode == ESwitchMode.SOL then
      if bConfirmTwice then
        btnId = SwitchModeBtnId.Confirm_Twice_SOL
      else
        btnId = SwitchModeBtnId.SOL
      end
    elseif eSwitchMode == ESwitchMode.BHD then
      if bConfirmTwice then
        btnId = SwitchModeBtnId.Confirm_Twice_MPToBHD
      else
        btnId = SwitchModeBtnId.MPToBHD
      end
    end
  elseif armedForceMode == EArmedForceMode.BHD then
    if eSwitchMode == ESwitchMode.SOL then
      if bConfirmTwice then
        btnId = SwitchModeBtnId.Confirm_Twice_BHDToSOL
      else
        btnId = SwitchModeBtnId.BHDToSOL
      end
    elseif eSwitchMode == ESwitchMode.MP then
      if bConfirmTwice then
        btnId = SwitchModeBtnId.Confirm_Twice_BHDToMP
      else
        btnId = SwitchModeBtnId.BHDToMP
      end
    end
  end
  if btnId == 0 then
    return
  end
  if DFHD_LUA == 0 then
    log("GameModeField:_DoBtnClickAnalysisData() Mobild, bConfirmTwice = ", tostring(bConfirmTwice), "BtnId = ", tostring(btnId))
  else
    log("GameModeField:_DoBtnClickAnalysisData() PC, bConfirmTwice = ", tostring(bConfirmTwice), "BtnId = ", tostring(btnId))
  end
  LogAnalysisTool.SignButtonClicked(btnId)
end

-- Original source @GameModeField.lua, lines 234-340.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeField][string:_DoSwitchModeOperation]
GameModeField.DoSwitchModeOperation = function(self, eSwitchMode, bIgnoredUnlockState, bKeepModes)
  bKeepModes = setdefault(bKeepModes, false)
  Module.GameMode.Config.evtOnPreDoSwitchModeOperation:Invoke(eSwitchMode, bIgnoredUnlockState)
  local ESwitchMode = Module.GameMode.Config.ESwitchMode
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIModeConfirm)
  local bIsIrisWorldUnlocked = Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSyetemLobbyEntranceSOL) == EFirstLockResult.Open
  local bIsBattleFieldUnlocked = self:CheckHaavkWarfareIsUnLock()
  local bBHDUnlocked = Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSystemBHD, nil, nil, false) == EFirstLockResult.Open
  Facade.GameFlowManager:EnterSubStage(ESubStage.None)
  if eSwitchMode == ESwitchMode.SOL or eSwitchMode == ESwitchMode.DEBUGSOL then
    if bIgnoredUnlockState or bIsIrisWorldUnlocked then
      if Facade.ConfigManager:GetBoolean("PreSOLLobbyIsChallenge", false) then
        Facade.ConfigManager:SetBoolean("PreSOLLobbyIsChallenge", false)
        if Server.LobbySOLChallengeServer:IsModeOnOpen() and Server.LobbySOLChallengeServer:GetHasRegistered() then
          local matchMode = Module.LobbySOLChallenge:GetNextMatchMode()
          if matchMode then
            Server.GameModeServer:SetMatchMode(matchMode, nil, false)
            Server.GameModeServer:SetMatchModes({matchMode})
            Module.LobbySOLChallenge:FlowToEnterLobbySOLChallenge()
            return
          end
        end
      end
      if not bKeepModes then
        Server.GameModeServer:SetMatchMode(Server.GameModeServer:GetUnknownGameMode())
        Server.GameModeServer:SetMatchModes({})
        Module.ArmedForce:ClearOutfitFlowFlag()
      end
      Module.Team:EnterSafeHouse()
      if Server.ArmedForceServer:CheckIsRentalStatus() then
        Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.MainRental)
      elseif Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
        Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.SOLChallenge)
      else
        Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.Player)
      end
      log(string.format("[GameModeField] _DoSwitchModeOperation SOL", bIgnoredUnlockState))
      Facade.UIManager:PopAllUI(false, false, MapPopAllUIReason2Str.SwitchToSOLMode)
    elseif self._unlockStatusLoaded then
      self:_ShowUnlockTimeTips(eSwitchMode)
    else
      Module.CommonTips:ShowSimpleTip(Module.IrisSafeHouse.Config.Loc.ModeLoading)
      log(string.format("[GameModeField] _DoSwitchModeOperation SOL", bIgnoredUnlockState), "Modeloading. PleaseWait")
    end
  elseif eSwitchMode == ESwitchMode.MP then
    if bIgnoredUnlockState or bIsBattleFieldUnlocked then
      if not bKeepModes then
        Facade.ConfigManager:SetBoolean("PreSOLLobbyIsChallenge", Server.GameModeServer:CheckMatchModeIsSOLChallenge())
        Server.GameModeServer:SetMatchMode(Server.GameModeServer:GetUnknownGameMode())
        Server.GameModeServer:SetMatchModes({})
        Module.ArmedForce:ClearOutfitFlowFlag()
      end
      Module.Team:EnterBattlefield()
      if Module.BattlefieldEntry:GetEnableNewHallModule() then
        Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.MPApply)
      elseif Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
        Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.SOLChallenge)
      else
        Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.Player)
      end
      log(string.format("[GameModeField] _DoSwitchModeOperation MP", bIgnoredUnlockState))
      Facade.UIManager:PopAllUI(false, false, MapPopAllUIReason2Str.SwitchToMPMode)
    elseif self._unlockStatusLoaded then
      self:_ShowUnlockTimeTips(eSwitchMode)
    else
      Module.CommonTips:ShowSimpleTip(Module.IrisSafeHouse.Config.Loc.ModeLoading)
      log(string.format("[GameModeField] _DoSwitchModeOperation MP", bIgnoredUnlockState), "Modeloading. PleaseWait")
    end
  elseif eSwitchMode == ESwitchMode.BHD then
    if DFHD_LUA == 0 then
      Module.CommonTips:ShowSimpleTip(Module.IrisSafeHouse.Config.Loc.PleaseWaitMobile)
      return
    end
    if bIgnoredUnlockState or bBHDUnlocked then
      if not bKeepModes then
        Server.GameModeServer:SetMatchMode(Server.GameModeServer:GetUnknownGameMode())
        Server.GameModeServer:SetMatchModes({})
        Module.ArmedForce:ClearOutfitFlowFlag()
      end
      Module.Team:EnterLobbyBHD()
      if Server.ArmedForceServer:CheckIsRentalStatus() then
        Module.ArmedForce:CancelRental()
      end
      Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.BHD)
      Facade.UIManager:PopAllUI(false, true, MapPopAllUIReason2Str.SwitchToBHDMode)
    elseif self._unlockStatusLoaded then
      Module.CommonTips:ShowSimpleTip(Module.IrisSafeHouse.Config.Loc.PleaseWait)
      log(string.format("[GameModeField] _DoSwitchModeOperation LobbyBHD", bIgnoredUnlockState), "Locked. PleaseWait")
      self:_ShowUnlockTimeTips(eSwitchMode)
    else
      Module.CommonTips:ShowSimpleTip(Module.IrisSafeHouse.Config.Loc.ModeLoading)
      log(string.format("[GameModeField] _DoSwitchModeOperation LobbyBHD", bIgnoredUnlockState), "Modeloading. PleaseWait")
    end
    log("[GameModeField] _DoSwitchModeOperation LobbyBHD bIgnoredUnlockState=", bIgnoredUnlockState, "bBHDUnlocked=", bBHDUnlocked)
  end
end

-- Original source @GameModeField.lua, lines 342-366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeField][string:_ShowUnlockTimeTips]
GameModeField.ShowUnlockTimeTips = function(self, eSwitchMode)
  local timeAreaSecondsDiff = os.difftime(os.time(), os.time(os.date("!*t", os.time()))) / 3600 * 60 * 60
  local ESwitchMode = Module.GameMode.Config.ESwitchMode
  if eSwitchMode == ESwitchMode.SOL or eSwitchMode == ESwitchMode.BHD or eSwitchMode == ESwitchMode.DEBUGSOL then
    local unlockConfig = Server.ModuleSwitcherServer:GetModuleSwitcherConfigById(SwitchSystemID.SwitchSyetemLobbyEntranceSOL)
    if unlockConfig and unlockConfig.unlock_timestamp ~= 0 then
      local unlockTimestamp = Module.ModuleSwitcher:GetSystemEnableTime(SwitchSystemID.SwitchSyetemLobbyEntranceSOL)
      Module.CommonTips:ShowSimpleTip(string.format(Module.IrisSafeHouse.Config.Loc.ModeLockedTip, TimeUtil.TransUnixTimestamp2YYMMDDHHMMSSString((unlockTimestamp or 0) + timeAreaSecondsDiff)))
    elseif eSwitchMode == ESwitchMode.SOL or eSwitchMode == ESwitchMode.DEBUGSOL then
      Module.CommonTips:ShowConfirmWindowWithSingleBtn(Module.IrisSafeHouse.Config.Loc.SOLLockReasonForOld)
    else
      Module.CommonTips:ShowSimpleTip(Module.IrisSafeHouse.Config.Loc.PleaseWait)
    end
  else
    local unlockConfig = Server.ModuleSwitcherServer:GetModuleSwitcherConfigById(SwitchSystemID.SwitchSyetemLobbyEntranceMP)
    if unlockConfig and unlockConfig.unlock_timestamp ~= 0 then
      local unlockTimestamp = Module.ModuleSwitcher:GetSystemEnableTime(SwitchSystemID.SwitchSyetemLobbyEntranceMP)
      Module.CommonTips:ShowSimpleTip(string.format(Module.IrisSafeHouse.Config.Loc.ModeLockedTip, TimeUtil.TransUnixTimestamp2YYMMDDHHMMSSString((unlockTimestamp or 0) + timeAreaSecondsDiff)))
    else
      Module.CommonTips:ShowSimpleTip(Module.IrisSafeHouse.Config.Loc.PleaseWait)
    end
  end
end

-- Original source @GameModeField.lua, lines 372-375.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeField][string:SetIsGameModeVar]
GameModeField.SetIsGameModeVar = function(self, bGameModeVar)
end

-- Original source @GameModeField.lua, lines 382-384.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeField][string:SetMainPanel]
GameModeField.SetMainPanel = function(self, mainPanel)
end

-- Original source @GameModeField.lua, lines 390-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeField][string:OnDeclareField]
GameModeField.OnDeclareField = function(self)
  self:_RefreshModeFlagStatus()
end

-- Original source @GameModeField.lua, lines 399-400.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeField][string:OnDestroyField]
GameModeField.OnDestroyField = function(self)
end

-- Original source @GameModeField.lua, lines 405-407.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeField][string:GetModeNameList]
GameModeField.GetModeNameList = function(self)
  return self._modeNameList
end

-- Original source @GameModeField.lua, lines 409-411.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeField][string:SetModeNameList]
GameModeField.SetModeNameList = function(self, modeNameList)
  self._modeNameList = modeNameList
end

return GameModeField
