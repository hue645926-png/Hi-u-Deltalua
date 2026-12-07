-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule
-- Debug sources: =?, @IrisSafeHouseModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IrisSafeHouseModule = {}

-- Original source =?, lines 29-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:OnInitModule].<upvalue:(*no name)>.<upvalue:(*no name)>
IrisSafeHouseModule.OnInitModule = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L0_1 = _ENV
  if not L0_1 then
    L0_1 = _UPVALUE1_.REGION_OVERSEAS
    if L0_1 then
      goto lbl_8
    end
  end
  do return end
  ::lbl_8::
  L0_1 = _UPVALUE1_.pcall
  L1_1 = _UPVALUE1_.require
  L2_1 = "DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS"
  L0_1, L1_1 = L0_1(L1_1, L2_1)
  if L0_1 and L1_1 then
    L2_1 = L1_1.ResolveMpHotBoardGroup
    if L2_1 then
      goto lbl_26
    end
  end
  L2_1 = _UPVALUE2_
  L3_1 = "[IrisSafeHouseModule_OS] reset wrap skip: ModeLobbyLogic_OS resolver missing:"
  L4_1 = _UPVALUE1_.tostring
  L5_1 = L1_1
  L4_1, L5_1, L6_1, L7_1 = L4_1(L5_1)
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1)
  do return end
  ::lbl_26::
  L2_1 = _UPVALUE1_.pcall
  L3_1 = _UPVALUE1_.require
  L4_1 = "DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField"
  L2_1, L3_1 = L2_1(L3_1, L4_1)
  if L2_1 then
    L4_1 = _UPVALUE1_.type
    L5_1 = L3_1
    L4_1 = L4_1(L5_1)
    if L4_1 == "table" then
      L4_1 = _UPVALUE1_.type
      L5_1 = L3_1.ResetToDefaultMaps
      L4_1 = L4_1(L5_1)
      if L4_1 == "function" then
        goto lbl_49
      end
    end
  end
  L4_1 = _UPVALUE2_
  L5_1 = "[IrisSafeHouseModule_OS] reset wrap skip: BattlefieldEntryField.ResetToDefaultMaps missing:"
  L6_1 = _UPVALUE1_.tostring
  L7_1 = L3_1
  L6_1, L7_1 = L6_1(L7_1)
  L4_1(L5_1, L6_1, L7_1)
  do return end
  ::lbl_49::
  L4_1 = true
  _ENV = L4_1
  L4_1 = L3_1.ResetToDefaultMaps

  function L5_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
    L1_2 = A0_2._osEntryReq
    if L1_2 then
      L2_2 = _UPVALUE0_.ResolveMpHotBoardGroup
      L3_2 = L1_2.jumpId
      L4_2 = L1_2.matchModeId
      L2_2 = L2_2(L3_2, L4_2)
      L3_2 = _UPVALUE1_.Server
      L3_2 = L3_2.GameModeServer
      if L2_2 and L3_2 then
        L4_2 = L3_2.GetIsModeOpen
        if L4_2 then
          L5_2 = L3_2
          L4_2 = L3_2.GetIsModeOpen
          L6_2 = L2_2
          L4_2 = L4_2(L5_2, L6_2)
          if L4_2 then
            L4_2 = _UPVALUE1_.Module
            L4_2 = L4_2.BattlefieldEntry
            L5_2 = L4_2
            L4_2 = L4_2.GetValidMapsByGroupId
            L6_2 = L2_2
            L4_2 = L4_2(L5_2, L6_2)
            if not L4_2 then
              L4_2 = {}
            end
            L5_2 = #L4_2
            if 0 < L5_2 then
              A0_2._osEntryReq = nil
              L5_2 = _UPVALUE2_
              L6_2 = "[IrisSafeHouseModule_OS] reset honor entryReq board="
              L7_2 = L2_2
              L5_2(L6_2, L7_2)
              L5_2 = _UPVALUE1_.Module
              L5_2 = L5_2.BattlefieldEntry
              L5_2 = L5_2.Config
              L5_2 = L5_2.evtBattlefieldEntryMapChanged
              L6_2 = L5_2
              L5_2 = L5_2.Invoke
              L7_2 = L4_2
              L5_2(L6_2, L7_2)
              return
            end
          end
        end
      end
    end
    L2_2 = _UPVALUE3_
    L3_2 = A0_2
    return L2_2(L3_2)
  end

  L3_1.ResetToDefaultMaps = L5_1
  L5_1 = _UPVALUE3_
  L6_1 = "[IrisSafeHouseModule_OS] BattlefieldEntryField:ResetToDefaultMaps wrapped (entryReq channel)"
  L5_1(L6_1)
end

-- Original source @IrisSafeHouseModule.lua, lines 46-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:OnInitModule].<upvalue:(*no name)>
IrisSafeHouseModule.OnInitModule__L46_75 = function(self)
  local function OnSafeHouseReady()
    if Server.IrisSafeHouseServer.bInIrisWorld then
      Server.IrisSafeHouseServer.bInIrisWorld = false
      
      self:EnterSafeHouse()
      Module.Map:ShowMapHUD()
    end
  end

  UIrisWorldGameplayDelegates.Get().OnIrisSafeHouseReady:Add(OnSafeHouseReady)
  IrisEventLogic.AddIrisListeners()
  self:AddLuaEvent(Server.SDKInfoServer.Events.evtServerHotUpdateInfoChanged, self.OnHotUpdateInfoChanged, self)
  self:AddLuaEvent(Module.LitePackage.Config.evtDownloadManagerNtfModuleDownloadResult, self._OnDownloadStateChange, self)
  self:AddLuaEvent(Module.CommonBar.Config.evtConfirmLeaveGame, self.SendModeHallLogOnQuit, self)
  ULuaSubsystem.Get().OnLuaPostWorldInitialization:Add(IrisSafeHouseSubStageLogic.UpdateEnableWorldComposition_WorldInit)
  if IsStandalone() then
    local function fOnMainFlowNecessaryLevelLoaded()
    end
    
    Facade.LevelLoadManager:AsyncOperateStreamLevelsByMapSceneName("MainFlowNecessaryLevel", true, nil, fOnMainFlowNecessaryLevelLoaded, false, 30)
    Facade.LevelLoadManager:AsyncOperateStreamLevelsByMapSceneName("MainFlowSOLNecessaryLevel", true, nil, nil, false, 30)
  end
end

-- Original source =?, lines 72-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:OnInitModule].<upvalue:(*no name)>.<upvalue:(*no name)>
IrisSafeHouseModule.OnInitModule__L72_105 = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L0_1 = _ENV
  if not L0_1 then
    L0_1 = _UPVALUE1_.REGION_OVERSEAS
    if L0_1 then
      goto lbl_8
    end
  end
  do return end
  ::lbl_8::
  L0_1 = _UPVALUE1_.pcall
  L1_1 = _UPVALUE1_.require
  L2_1 = "DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS"
  L0_1, L1_1 = L0_1(L1_1, L2_1)
  if L0_1 and L1_1 then
    L2_1 = L1_1.ResolveMpHotBoardGroup
    if L2_1 then
      goto lbl_26
    end
  end
  L2_1 = _UPVALUE2_
  L3_1 = "[IrisSafeHouseModule_OS] ChangeTDMMapGroup wrap skip: ModeLobbyLogic_OS resolver missing:"
  L4_1 = _UPVALUE1_.tostring
  L5_1 = L1_1
  L4_1, L5_1, L6_1, L7_1 = L4_1(L5_1)
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1)
  do return end
  ::lbl_26::
  L2_1 = _UPVALUE1_.pcall
  L3_1 = _UPVALUE1_.require
  L4_1 = "DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryLogic"
  L2_1, L3_1 = L2_1(L3_1, L4_1)
  if L2_1 then
    L4_1 = _UPVALUE1_.type
    L5_1 = L3_1
    L4_1 = L4_1(L5_1)
    if L4_1 == "table" then
      L4_1 = _UPVALUE1_.type
      L5_1 = L3_1.ChangeTDMMapGroup
      L4_1 = L4_1(L5_1)
      if L4_1 == "function" then
        goto lbl_49
      end
    end
  end
  L4_1 = _UPVALUE2_
  L5_1 = "[IrisSafeHouseModule_OS] ChangeTDMMapGroup wrap skip: BattlefieldEntryLogic.ChangeTDMMapGroup missing:"
  L6_1 = _UPVALUE1_.tostring
  L7_1 = L3_1
  L6_1, L7_1 = L6_1(L7_1)
  L4_1(L5_1, L6_1, L7_1)
  do return end
  ::lbl_49::
  L4_1 = true
  _ENV = L4_1
  L4_1 = L3_1.ChangeTDMMapGroup

  function L5_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
    if A0_2 then
      L2_2 = _UPVALUE0_.Module
      L2_2 = L2_2.BattlefieldEntry
      if L2_2 then
        L2_2 = _UPVALUE0_.Module
        L2_2 = L2_2.BattlefieldEntry
        L2_2 = L2_2.GetValidMapsByGroupId
        if L2_2 then
          L2_2 = _UPVALUE0_.Module
          L2_2 = L2_2.BattlefieldEntry
          L3_2 = L2_2
          L2_2 = L2_2.GetValidMapsByGroupId
          L4_2 = A0_2
          L2_2 = L2_2(L3_2, L4_2)
          if L2_2 then
            L3_2 = #L2_2
            if L3_2 ~= 0 then
              goto lbl_47
            end
          end
          L3_2 = _UPVALUE1_.ResolveMpHotBoardGroup
          L4_2 = nil
          L5_2 = A0_2
          L3_2 = L3_2(L4_2, L5_2)
          if L3_2 and L3_2 ~= A0_2 then
            L4_2 = _UPVALUE0_.Module
            L4_2 = L4_2.BattlefieldEntry
            L5_2 = L4_2
            L4_2 = L4_2.GetValidMapsByGroupId
            L6_2 = L3_2
            L4_2 = L4_2(L5_2, L6_2)
            if L4_2 then
              L5_2 = #L4_2
              if 0 < L5_2 then
                L5_2 = _UPVALUE2_
                L6_2 = "[IrisSafeHouseModule_OS] ChangeTDMMapGroup resolve aggregate"
                L7_2 = A0_2
                L8_2 = "->"
                L9_2 = L3_2
                L5_2(L6_2, L7_2, L8_2, L9_2)
                A0_2 = L3_2
              end
            end
          end
        end
      end
    end
    ::lbl_47::
    L2_2 = _UPVALUE3_
    L3_2 = A0_2
    L4_2 = A1_2
    return L2_2(L3_2, L4_2)
  end

  L3_1.ChangeTDMMapGroup = L5_1
  L5_1 = _UPVALUE3_
  L6_1 = "[IrisSafeHouseModule_OS] BattlefieldEntryLogic.ChangeTDMMapGroup wrapped (aggregate->board)"
  L5_1(L6_1)
end

-- Original source @IrisSafeHouseModule.lua, lines 80-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:OnDestroyModule]
IrisSafeHouseModule.OnDestroyModule = function(self)
  self:UninitMainTab()
  IrisSafeHouseGameFlowLogic.RemoveEvents()
  IrisSafeHouseEventLogic.RemoveIrisSafeHouseListeners()
  IrisSafeHouseEventLogic.RemoveModeHallListeners()
  self.Field.hud = nil
  IrisEventLogic.RemoveIrisListeners()
  UIrisWorldGameplayDelegates.Get().OnIrisSafeHouseReady:Clear()
  self:RemoveAllLuaEvent()
  ULuaSubsystem.Get().OnLuaPostWorldInitialization:Remove(IrisSafeHouseSubStageLogic.UpdateEnableWorldComposition_WorldInit)
end

-- Original source @IrisSafeHouseModule.lua, lines 95-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:OnGameFlowChangeLeave]
IrisSafeHouseModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
    IrisEventLogic.RemoveIrisListeners()
    logwarning("[ GameFlow Debug ] ******* IrisSafeHouseModule Leave gameFlowType", gameFlowType)
    if Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) then
      IrisSafeHouseSubStageLogic.SetShouldTeleport(true)
      IrisSafeHouseSubStageLogic.CheckLeave3DSafeHouse(false)
      IrisSafeHouseGameFlowLogic.ExitSafeHouse()
      IrisSafeHouseEventLogic.RemoveIrisSafeHouseListeners()
      if DFHD_LUA == 1 then
        self.Field:ClearPreparedOnceFlag()
      end
    else
      if gameFlowType == EGameFlowStageType.ModeHall then
        IrisSafeHouseEventLogic.RemoveModeHallListeners()
        self:CloseModeHallView()
      else
      end
    end
  end
  self.Field:LockOrUnLockLeave3DSafeHouseBtnClick(false)
end

-- Original source =?, lines 109-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:OnInitModule].<upvalue:(*no name)>
IrisSafeHouseModule.OnInitModule__L109_139 = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L0_1 = _ENV
  if not L0_1 then
    L0_1 = _UPVALUE1_.REGION_OVERSEAS
    if L0_1 then
      goto lbl_8
    end
  end
  do return end
  ::lbl_8::
  L0_1 = true
  _ENV = L0_1
  L0_1 = _UPVALUE1_.pcall
  L1_1 = _UPVALUE1_.require
  L2_1 = "DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS"
  L0_1, L1_1 = L0_1(L1_1, L2_1)
  if not L0_1 then
    L2_1 = _UPVALUE2_
    L3_1 = "[IrisSafeHouseModule_OS] ModeLobbyLogic_OS preload failed:"
    L4_1 = _UPVALUE1_.tostring
    L5_1 = L1_1
    L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1 = L4_1(L5_1)
    L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
  elseif L1_1 then
    L2_1 = L1_1.InstallLiteDownloadAutoEnterListener
    if L2_1 then
      L2_1 = L1_1.InstallLiteDownloadAutoEnterListener
      L2_1()
    end
  end
  if L0_1 and L1_1 then
    L2_1 = L1_1.InstallLobbyGamepadSidebarRestoreListener
    if L2_1 then
      L2_1 = L1_1.InstallLobbyGamepadSidebarRestoreListener
      L2_1()
    end
  end
  L2_1 = _UPVALUE1_.pcall

  function L3_1()
    local L0_2, L1_2
    L0_2 = _UPVALUE0_.require
    L1_2 = "DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyViewV1HotScroll_OS"
    L0_2 = L0_2(L1_2)
    L1_2 = L0_2.Install
    L1_2()
  end

  L2_1, L3_1 = L2_1(L3_1)
  if not L2_1 then
    L4_1 = _UPVALUE2_
    L5_1 = "[IrisSafeHouseModule_OS] ModeLobbyViewV1HotScroll_OS.Install failed:"
    L6_1 = _UPVALUE1_.tostring
    L7_1 = L3_1
    L6_1, L7_1, L8_1, L9_1, L10_1, L11_1 = L6_1(L7_1)
    L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
  end
  L4_1 = _UPVALUE1_.pcall
  L5_1 = _UPVALUE3_
  L4_1, L5_1 = L4_1(L5_1)
  if not L4_1 then
    L6_1 = _UPVALUE2_
    L7_1 = "[IrisSafeHouseModule_OS] _InstallBattlefieldEntryResetWrap failed:"
    L8_1 = _UPVALUE1_.tostring
    L9_1 = L5_1
    L8_1, L9_1, L10_1, L11_1 = L8_1(L9_1)
    L6_1(L7_1, L8_1, L9_1, L10_1, L11_1)
  end
  L6_1 = _UPVALUE1_.pcall
  L7_1 = _UPVALUE4_
  L6_1, L7_1 = L6_1(L7_1)
  if not L6_1 then
    L8_1 = _UPVALUE2_
    L9_1 = "[IrisSafeHouseModule_OS] _InstallChangeTDMMapGroupWrap failed:"
    L10_1 = _UPVALUE1_.tostring
    L11_1 = L7_1
    L10_1, L11_1 = L10_1(L11_1)
    L8_1(L9_1, L10_1, L11_1)
  end
end

-- Original source @IrisSafeHouseModule.lua, lines 122-215.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:OnGameFlowChangeEnter].<upvalue:(*no name)>
IrisSafeHouseModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.ModeHall then
    IrisSafeHouseGameFlowLogic.bShouldEnter3DSafeHouse = true
    logwarning("IrisSafeHouseModule:OnGameFlowChangeEnter", gameFlowType, IrisSafeHouseGameFlowLogic.bShouldEnter3DSafeHouse)
  elseif gameFlowType == EGameFlowStageType.Lobby or gameFlowType == EGameFlowStageType.LobbyBHD or gameFlowType == EGameFlowStageType.LobbySOLChallenge then
    IrisSafeHouseGameFlowLogic.bShouldEnter3DSafeHouse = false
    logwarning("IrisSafeHouseModule:OnGameFlowChangeEnter", gameFlowType, IrisSafeHouseGameFlowLogic.bShouldEnter3DSafeHouse)
  elseif gameFlowType == EGameFlowStageType.ModeHallToSafeHouse then
    self:SendModeHallLogOnEnterLobby()
    logwarning("IrisSafeHouseModule:OnGameFlowChangeEnter", gameFlowType, IrisSafeHouseGameFlowLogic.bShouldEnter3DSafeHouse)
  elseif gameFlowType == EGameFlowStageType.ModeHallToLobby then
    self:SendModeHallLogOnEnterLobby()
  elseif gameFlowType == EGameFlowStageType.ModeHallToLobbyBHD then
    self:SendModeHallLogOnEnterLobby()
  elseif gameFlowType == EGameFlowStageType.GameToSafeHouse then
    local gameState = UGameplayStatics.GetGameState(GetWorld())
    IrisSafeHouseGameFlowLogic.bShouldEnter3DSafeHouse = true
    logwarning("IrisSafeHouseModule:OnGameFlowChangeEnter", gameFlowType, IrisSafeHouseGameFlowLogic.bShouldEnter3DSafeHouse)
  elseif gameFlowType == EGameFlowStageType.LoginToSafeHouse or gameFlowType == EGameFlowStageType.BattleFieldToSafeHouse then
    IrisSafeHouseGameFlowLogic.bShouldEnter3DSafeHouse = false
    logwarning("IrisSafeHouseModule:OnGameFlowChangeEnter", gameFlowType, IrisSafeHouseGameFlowLogic.bShouldEnter3DSafeHouse)
  elseif gameFlowType == EGameFlowStageType.LoginToModeHall then
    logwarning("IrisSafeHouseModule:OnGameFlowChangeEnter", gameFlowType)
    if IsHD() and (IrisSafeHouseCGLogic.ShouldPlayCG() or Server.AccountServer:GetPlayerRegisterState() == false) then
      IrisSafeHouseCGLogic.WarmupCGSubtitleFile()
    end
  end
  if gameFlowType == EGameFlowStageType.Login or gameFlowType == EGameFlowStageType.Game then
    IrisSafeHouseSubStageLogic.SetShouldKeepWorldComposition(false)
  end
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
    IrisEventLogic.AddIrisListeners()
    logwarning("[ GameFlow Debug ] ******* IrisSafeHouseModule Enter gameFlowType", gameFlowType)
    if Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) then
      logerror("IrisSafeHouseModule:OnGameFlowChangeEnter, SafeHouse")
      IrisSafeHouseGameFlowLogic.EnterSafeHouse()
      IrisSafeHouseEventLogic.AddIrisSafeHouseListeners()
      IrisSafeHouseEquipLogic.Reset()
      Module.IrisSafeHouse.Config.evtEnterSafeHouse:Invoke()
    elseif gameFlowType == EGameFlowStageType.ModeHall then
      IrisSafeHouseEventLogic.AddModeHallListeners()
      if Server.AccountServer:GetPlayerRegisterState() == false then
        logwarning("ModeLobbyView player not register")
        if IsHD() then
          self:PlayStartCG(true)
        else
          self:OnStartCGPlayEnd()
        end
      else
        local openid = Server.SDKInfoServer:GetOpenIdStr()
        GameLaunchReportTool.ReportGameLaunchStep(LogAnalysisTool.EGameLaunchOutOfLoginStepName.ModeHall_Register, openid, true, "")
        if IsHD() then
          if IrisSafeHouseCGLogic.ShouldPlayCG() then
            self:PlayStartCG(false)
          else
            self:ShowModeHallView()
          end
        else
          self:ShowModeHallView()
        end
      end
    else
      if gameFlowType == EGameFlowStageType.GameToSafeHouse then
      else
      end
    end
  end
end

-- Original source =?, lines 141-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:_OnOSMobileModeHallStackChanged].<upvalue:(*no name)>
IrisSafeHouseModule.OnOSMobileModeHallStackChanged = function(...)
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L0_1 = select
  L1_1 = "#"
  L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1 = ...
  L0_1 = L0_1(L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
  L1_1 = {}
  L2_1 = _UPVALUE1_
  L1_1[1] = L2_1
  L2_1 = 1
  L3_1 = L0_1
  L4_1 = 1
  for L5_1 = L2_1, L3_1, L4_1 do
    L6_1 = #L1_1
    L6_1 = L6_1 + 1
    L7_1 = tostring
    L8_1 = select
    L9_1 = L5_1
    L10_1 = ...
    L8_1, L9_1, L10_1 = L8_1(L9_1, L10_1)
    L7_1 = L7_1(L8_1, L9_1, L10_1)
    L1_1[L6_1] = L7_1
  end
  L2_1 = table
  L2_1 = L2_1.concat
  L3_1 = L1_1
  L4_1 = " "
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = print
  L4_1 = L2_1
  L3_1(L4_1)
  L3_1 = _UPVALUE2_
  L4_1 = L2_1
  L3_1(L4_1)
end

-- Original source =?, lines 152-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:ShowModeSelectView_OS].<upvalue:(*no name)>.<upvalue:(*no name)>
IrisSafeHouseModule.ShowModeSelectView_OS = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
  L0_1 = Server
  L0_1 = L0_1.FriendServer
  if L0_1 then
    L0_1 = Server
    L0_1 = L0_1.FriendServer
    L0_1 = L0_1.GetFriendList
    if L0_1 then
      goto lbl_12
    end
  end
  L0_1 = false
  do return L0_1 end
  ::lbl_12::
  L0_1 = pairs
  L1_1 = Server
  L1_1 = L1_1.FriendServer
  L2_1 = L1_1
  L1_1 = L1_1.GetFriendList
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L1_1 = {}
  end
  L0_1, L1_1, L2_1 = L0_1(L1_1)
  for L3_1 in L0_1, L1_1, L2_1 do
    L4_1 = true
    return L4_1
  end
  L0_1 = false
  return L0_1
end

-- Original source =?, lines 162-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:ShowModeSelectView_OS].<upvalue:(*no name)>
IrisSafeHouseModule.ShowModeSelectView_OS__L162_175 = function()
  local L0_1, L1_1
  L0_1 = REGION_OVERSEAS
  if L0_1 then
    L0_1 = IsBuildRegionCN
    L0_1 = L0_1()
    if not L0_1 then
      goto lbl_9
    end
  end
  do return end
  ::lbl_9::
  L0_1 = Server
  L0_1 = L0_1.ModeHallServer
  if L0_1 then
    L0_1 = Server
    L0_1 = L0_1.ModeHallServer
    L0_1 = L0_1.RequestPlayerModeData
    if L0_1 then
      L0_1 = Server
      L0_1 = L0_1.ModeHallServer
      L1_1 = L0_1
      L0_1 = L0_1.RequestPlayerModeData
      L0_1(L1_1)
    end
  end
  L0_1 = Server
  L0_1 = L0_1.FriendServer
  if L0_1 then
    L0_1 = Server
    L0_1 = L0_1.FriendServer
    L0_1 = L0_1.FetchFriendSectionList
    if L0_1 then
      L0_1 = _UPVALUE1_
      L0_1 = L0_1()
      if not L0_1 then
        L0_1 = Server
        L0_1 = L0_1.FriendServer
        L1_1 = L0_1
        L0_1 = L0_1.FetchFriendSectionList
        L0_1(L1_1)
      end
    end
  end
end

-- Original source =?, lines 177-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:ShowModeSelectView_OS].<upvalue:(*no name)>
IrisSafeHouseModule.ShowModeSelectView_OS__L177_187 = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = REGION_OVERSEAS
  if not L0_1 then
    L0_1 = false
    return L0_1
  end
  L0_1 = Module
  L0_1 = L0_1.IrisSafeHouse
  if L0_1 then
    L0_1 = Module
    L0_1 = L0_1.IrisSafeHouse
    L0_1 = L0_1.Config
  end
  if L0_1 then
    L1_1 = L0_1.IsOverseaHallUIEnabled
    if L1_1 then
      L2_1 = L0_1
      L1_1 = L0_1.IsOverseaHallUIEnabled
      return L1_1(L2_1)
    end
  end
  L1_1 = require
  L2_1 = "DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseConfig"
  L1_1 = L1_1(L2_1)
  L2_1 = L1_1.IsOverseaHallUIEnabled
  if L2_1 then
    L3_1 = L1_1
    L2_1 = L1_1.IsOverseaHallUIEnabled
    L2_1 = L2_1(L3_1)
    if L2_1 then
      goto lbl_32
    end
  end
  L2_1 = false
  ::lbl_32::
  return L2_1
end

-- Original source =?, lines 189-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:_OnOSMobileModeHallTopBarFresh].<upvalue:(*no name)>
IrisSafeHouseModule.OnOSMobileModeHallTopBarFresh = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = REGION_OVERSEAS
  if L0_1 then
    L0_1 = IsHD
    L0_1 = L0_1()
    if not L0_1 then
      goto lbl_10
    end
  end
  L0_1 = false
  do return L0_1 end
  ::lbl_10::
  L0_1 = rawget
  L1_1 = UIName2ID
  L2_1 = "ModeSelectMainPanel_OS"
  L0_1 = L0_1(L1_1, L2_1)
  if L0_1 then
    L0_1 = UIName2ID
    L0_1 = L0_1.ModeSelectMainPanel_OS
  end
  if not L0_1 then
    L1_1 = false
    return L1_1
  end
  L1_1 = Facade
  L1_1 = L1_1.UIManager
  L2_1 = L1_1
  L1_1 = L1_1.GetCurrentStackUI
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L2_1 = getfromweak
    L3_1 = L1_1
    L2_1 = L2_1(L3_1)
    if L2_1 then
      goto lbl_34
    end
  end
  L2_1 = nil
  ::lbl_34::
  L3_1 = L2_1 or L3_1
  if L2_1 then
    L3_1 = L2_1.UINavID
    L3_1 = L3_1 == L0_1
  end
  return L3_1
end

-- Original source =?, lines 202-230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:_OnOSMobileModeHallTopBarFresh].<upvalue:(*no name)>
IrisSafeHouseModule.OnOSMobileModeHallTopBarFresh__L202_230 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = REGION_OVERSEAS
  if L2_1 then
    L2_1 = IsHD
    L2_1 = L2_1()
    if not L2_1 then
      goto lbl_9
    end
  end
  do return end
  ::lbl_9::
  L2_1 = Module
  L2_1 = L2_1.CommonBar
  if not L2_1 then
    return
  end
  L2_1 = _UPVALUE1_
  L3_1 = "[TopBarHide]"
  L4_1 = A0_1
  L5_1 = "stack="
  if A1_1 then
    L6_1 = A1_1._cname
    if L6_1 then
      goto lbl_24
    end
  end
  L6_1 = "nil"
  ::lbl_24::
  L7_1 = "nav="
  if A1_1 then
    L8_1 = A1_1.UINavID
    if L8_1 then
      goto lbl_31
    end
  end
  L8_1 = "nil"
  ::lbl_31::
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1)
  if A1_1 then
    L2_1 = Module
    L2_1 = L2_1.CommonBar
    L3_1 = L2_1
    L2_1 = L2_1.RegStackUITopBarStyle
    L4_1 = A1_1
    L5_1 = Module
    L5_1 = L5_1.CommonBar
    L5_1 = L5_1.Config
    L5_1 = L5_1.TopBarStyle
    L5_1 = L5_1.HideBtn
    L2_1(L3_1, L4_1, L5_1)
    L2_1 = Module
    L2_1 = L2_1.CommonBar
    L3_1 = L2_1
    L2_1 = L2_1.RegStackUITopBarTitle
    L4_1 = A1_1
    L5_1 = ""
    L2_1(L3_1, L4_1, L5_1)
    L2_1 = Module
    L2_1 = L2_1.CommonBar
    L3_1 = L2_1
    L2_1 = L2_1.RegStackUIHideBar
    L4_1 = A1_1
    L2_1(L3_1, L4_1)
  end
  L2_1 = Module
  L2_1 = L2_1.CommonBar
  L3_1 = L2_1
  L2_1 = L2_1.SetBackBtnVisible
  L4_1 = false
  L2_1(L3_1, L4_1)
  L2_1 = Module
  L2_1 = L2_1.CommonBar
  L2_1 = L2_1.Field
  L3_1 = L2_1
  L2_1 = L2_1.GetTopBar
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L3_1 = hasdestroy
    L4_1 = L2_1
    L3_1 = L3_1(L4_1)
    if not L3_1 then
      L3_1 = L2_1.SetBackBtnVisible
      if L3_1 then
        L4_1 = L2_1
        L3_1 = L2_1.SetBackBtnVisible
        L5_1 = false
        L3_1(L4_1, L5_1)
      end
      L3_1 = L2_1._wtCanvasTopBackBtn
      if L3_1 then
        L3_1 = L2_1._wtCanvasTopBackBtn
        L4_1 = L3_1
        L3_1 = L3_1.Collapsed
        L3_1(L4_1)
      end
      L3_1 = L2_1._wtTopBackBtn
      if L3_1 then
        L3_1 = L2_1._wtTopBackBtn
        L3_1 = L3_1.Collapsed
        if L3_1 then
          L3_1 = L2_1._wtTopBackBtn
          L4_1 = L3_1
          L3_1 = L3_1.Collapsed
          L3_1(L4_1)
        end
      end
    end
  end
end

-- Original source @IrisSafeHouseModule.lua, lines 219-232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:PlayStartCG]
IrisSafeHouseModule.PlayStartCG = function(self, bIsUnregisterPlayer)
  loginfo("IrisSafeHouseModule:PlayStartCG()")
  Facade.UIManager:CommitTransition(true)
  if bIsUnregisterPlayer then
    Module.CommonWidget:ShowFullScreenVideoView("StartCG", false, true, self.OnStartCGPlayEnd, self, 3, 5, true, nil, function()
      Facade.UIManager:CommitTransition(false)
    end)
  else
    Module.CommonWidget:ShowFullScreenVideoView("StartCG", false, true, self.OnSeasonCGPlayEnd, self, 3, 5, true, nil, function()
      Facade.UIManager:CommitTransition(false)
    end)
  end
end

-- Original source =?, lines 233-266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:ShowModeHallView].<upvalue:(*no name)>
IrisSafeHouseModule.ShowModeHallView = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L0_1 = REGION_OVERSEAS
  if not L0_1 then
    L0_1 = false
    return L0_1
  end
  L0_1 = Facade
  L0_1 = L0_1.GameFlowManager
  if L0_1 then
    L0_1 = Facade
    L0_1 = L0_1.GameFlowManager
    L1_1 = L0_1
    L0_1 = L0_1.GetCurrentGameFlow
    L0_1 = L0_1(L1_1)
    if L0_1 then
      goto lbl_17
    end
  end
  L0_1 = "nil"
  ::lbl_17::
  L1_1 = _UPVALUE1_
  L2_1 = _UPVALUE2_
  L3_1 = "ShowModeHallView enter HD="
  L4_1 = tostring
  L5_1 = IsHD
  L5_1, L6_1, L7_1, L8_1, L9_1, L10_1 = L5_1()
  L4_1 = L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
  L5_1 = "flow="
  L6_1 = tostring
  L7_1 = L0_1
  L6_1, L7_1, L8_1, L9_1, L10_1 = L6_1(L7_1)
  L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
  L1_1 = require
  L2_1 = "DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS"
  L1_1 = L1_1(L2_1)
  L2_1 = L1_1.EnsureOverseaHallUITableForFlow
  L2_1()
  L2_1 = _UPVALUE1_
  L3_1 = _UPVALUE2_
  L4_1 = "ShowModeHallView flowId="
  L5_1 = L1_1.GetFlowID
  L5_1 = L5_1()
  L6_1 = "isV2="
  L7_1 = tostring
  L8_1 = L1_1.IsV2
  L8_1, L9_1, L10_1 = L8_1()
  L7_1 = L7_1(L8_1, L9_1, L10_1)
  L8_1 = "overseaHallUI="
  L9_1 = tostring
  L10_1 = _UPVALUE3_
  L10_1 = L10_1()
  L9_1, L10_1 = L9_1(L10_1)
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
  L2_1 = L1_1.TryAutoEnterMode
  L2_1 = L2_1()
  if L2_1 then
    L2_1 = _UPVALUE1_
    L3_1 = _UPVALUE2_
    L4_1 = "ShowModeHallView v2 takeover return true (skip UI)"
    L2_1(L3_1, L4_1)
    L2_1 = true
    return L2_1
  end
  L2_1 = _UPVALUE4_
  L2_1()
  L2_1 = _UPVALUE3_
  L2_1 = L2_1()
  if L2_1 then
    L2_1 = IsHD
    L2_1 = L2_1()
    if L2_1 then
      L2_1 = _UPVALUE1_
      L3_1 = _UPVALUE2_
      L4_1 = "ShowModeHallView v1/fallback AsyncShowUI ModeLobbyView_OS"
      L2_1(L3_1, L4_1)
      L2_1 = require
      L3_1 = "DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS"
      L2_1(L3_1)
      L2_1 = Facade
      L2_1 = L2_1.UIManager
      L3_1 = L2_1
      L2_1 = L2_1.AsyncShowUI
      L4_1 = UIName2ID
      L4_1 = L4_1.ModeLobbyView_OS
      L2_1(L3_1, L4_1)
    else
      L2_1 = _UPVALUE1_
      L3_1 = _UPVALUE2_
      L4_1 = "ShowModeHallView v2 mobile -> ShowModeSelectView_OS (no trunk fallback)"
      L2_1(L3_1, L4_1)
      L2_1 = Module
      L2_1 = L2_1.IrisSafeHouse
      L3_1 = L2_1
      L2_1 = L2_1.ShowModeSelectView_OS
      L2_1(L3_1)
    end
    L2_1 = true
    return L2_1
  end
  L2_1 = _UPVALUE1_
  L3_1 = _UPVALUE2_
  L4_1 = "ShowModeHallView fall through trunk"
  L2_1(L3_1, L4_1)
  L2_1 = false
  return L2_1
end

-- Original source @IrisSafeHouseModule.lua, lines 235-242.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:OnSeasonCGPlayEnd]
IrisSafeHouseModule.OnSeasonCGPlayEnd = function(self)
  logwarning("IrisSafeHouseModule:OnSeasonCGPlayEnd()")
  IrisSafeHouseCGLogic.UpdatePlayedCGTime()
  local gameFlowType = Facade.GameFlowManager:GetCurrentGameFlow()
  if gameFlowType == EGameFlowStageType.ModeHall then
    self:ShowModeHallView()
  end
end

-- Original source @IrisSafeHouseModule.lua, lines 245-270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:OnStartCGPlayEnd]
IrisSafeHouseModule.OnStartCGPlayEnd = function(self)
  logwarning("On StartUp CG PlayEnd! Next is player register!")

  local function fCallback()
    local openid = Server.SDKInfoServer:GetOpenIdStr()
    GameLaunchReportTool.ReportGameLaunchStep(LogAnalysisTool.EGameLaunchOutOfLoginStepName.ModeHall_Register, openid, true, "")
    Timer.DelayCall(1.0, function()
      self:ShowModeHallView()
      self:ShowVoDownTipsWindow()
    end, self)
  end

  if IsHD() then
    Module.CommonBar:ShowBottomBar()
  end
  Module.Login:ShowRegisterView(fCallback)
  if IsHD() then
    IrisSafeHouseCGLogic.UpdatePlayedCGTime()
  end
end

-- Original source =?, lines 268-276.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:OnInitModule].<upvalue:(*no name)>
IrisSafeHouseModule.OnInitModule__L268_276 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = REGION_OVERSEAS
  if L1_1 then
    L1_1 = IsHD
    L1_1 = L1_1()
    if not L1_1 then
      L1_1 = _UPVALUE1_
      L1_1 = L1_1()
      if L1_1 then
        goto lbl_13
      end
    end
  end
  do return end
  ::lbl_13::
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = Facade
  L3_1 = L3_1.UIManager
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtStackUIChanged
  L4_1 = A0_1._OnOSMobileModeHallStackChanged
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = Module
  L3_1 = L3_1.CommonBar
  L3_1 = L3_1.Config
  L3_1 = L3_1.evtTopBarFreshFinished
  L4_1 = A0_1._OnOSMobileModeHallTopBarFresh
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = A0_1.Config
  L1_1 = L1_1.evtModeHallShow
  L2_1 = L1_1
  L1_1 = L1_1.AddListener
  L3_1 = A0_1._OnOSMobileModeHallShowHideBack
  L4_1 = A0_1
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE2_
  L2_1 = "OnInitModule mobile modehall TopBar listeners registered"
  L1_1(L2_1)
end

-- Original source @IrisSafeHouseModule.lua, lines 277-279.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:OnLoadingLogin2Frontend]
IrisSafeHouseModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
  IrisSafeHouseLoadLogic.OnLoadingLogin2FrontendProcess(gameFlowType)
end

-- Original source =?, lines 278-326.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:ShowModeSelectView_OS]
IrisSafeHouseModule.ShowModeSelectView_OS__L278_326 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = REGION_OVERSEAS
  if L1_1 then
    L1_1 = IsHD
    L1_1 = L1_1()
    if not L1_1 then
      goto lbl_9
    end
  end
  do return end
  ::lbl_9::
  L1_1 = _UPVALUE1_
  L1_1 = L1_1()
  if not L1_1 then
    L1_1 = _UPVALUE2_
    L2_1 = "ShowModeSelectView_OS fallback trunk ModeLobbyView (bUseOverseaHallUI=false)"
    L1_1(L2_1)
    L2_1 = A0_1
    L1_1 = A0_1.ShowModeHallView
    L1_1(L2_1)
    return
  end
  L1_1 = UIName2ID
  L1_1 = L1_1.ModeSelectMainPanel_OS
  L2_1 = _UPVALUE3_
  L2_1 = L2_1()
  if L2_1 then
    L2_1 = _UPVALUE2_
    L3_1 = "ShowModeSelectView_OS SKIP already on stack navId="
    L4_1 = L1_1
    L2_1(L3_1, L4_1)
    return
  end
  L2_1 = _UPVALUE4_
  if L2_1 then
    L2_1 = _UPVALUE2_
    L3_1 = "ShowModeSelectView_OS SKIP AsyncShowUI in flight"
    L2_1(L3_1)
    return
  end
  L2_1 = require
  L3_1 = "DFM.Business.Module.IrisSafeHouseModule.UI.ModeSelect_OS.ModeSelectMainPanel_OS"
  L2_1(L3_1)
  L2_1 = require
  L3_1 = "DFM.Business.Module.IrisSafeHouseModule.UI.ModeSelect_OS.ModeSelectItem_OS"
  L2_1(L3_1)
  L2_1 = UIName2ID
  L2_1 = L2_1.GetBPFullPathByID
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE2_
  L4_1 = "ShowModeSelectView_OS navId="
  L5_1 = L1_1
  L6_1 = " fullPath="
  L7_1 = L2_1
  L3_1(L4_1, L5_1, L6_1, L7_1)
  if not L2_1 or L2_1 == "" then
    L3_1 = _UPVALUE5_
    L4_1 = "[OS_ModeHall] ModeSelectMainPanel_OS FullPath nil — Lua/cards will not work"
    L3_1(L4_1)
  end
  L3_1 = _UPVALUE6_
  L4_1 = "ShowModeSelectView_OS pre-open"
  L5_1 = nil
  L3_1(L4_1, L5_1)
  L3_1 = _UPVALUE7_
  L3_1()
  L3_1 = true
  _UPVALUE4_ = L3_1
  L3_1 = Facade
  L3_1 = L3_1.UIManager
  L4_1 = L3_1
  L3_1 = L3_1.AsyncShowUI
  L5_1 = L1_1

  function L6_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
    L1_2 = false
    _UPVALUE0_ = L1_2
    L1_2 = _UPVALUE1_
    L2_2 = "ShowModeSelectView_OS AsyncShowUI done cname="
    L3_2 = A0_2 or L3_2
    if A0_2 then
      L3_2 = A0_2._cname
    end
    L4_2 = "cpp="
    L5_2 = A0_2 or L5_2
    if A0_2 then
      L5_2 = A0_2.__cppinst
      if L5_2 then
        L5_2 = LAI
        L5_2 = L5_2.GetObjectClassName
        L6_2 = A0_2.__cppinst
        L5_2 = L5_2(L6_2)
      end
    end
    L1_2(L2_2, L3_2, L4_2, L5_2)
    if A0_2 then
      L1_2 = A0_2._cname
      if L1_2 ~= "ModeSelectMainPanel_OS" then
        L1_2 = _UPVALUE1_
        L2_2 = "WARN ModeSelect lua not bound! cname="
        L3_2 = A0_2 or L3_2
        if A0_2 then
          L3_2 = A0_2._cname
        end
        L4_2 = " BP root must be ULuaUIBaseView + FullPath registered"
        L1_2(L2_2, L3_2, L4_2)
      end
    end
    if A0_2 then
      L1_2 = A0_2._InitViewWidgets
      if L1_2 then
        L2_2 = A0_2
        L1_2 = A0_2._InitViewWidgets
        L1_2(L2_2)
      end
    end
    if A0_2 then
      L1_2 = A0_2._LoadDataForTab
      if L1_2 then
        L1_2 = A0_2._RebuildCards
        if L1_2 then
          L2_2 = A0_2
          L1_2 = A0_2._LoadDataForTab
          L3_2 = A0_2._currentTab
          if not L3_2 then
            L3_2 = 1
          end
          L1_2(L2_2, L3_2)
          L1_2 = A0_2._ApplyGridLayoutType
          if L1_2 then
            L2_2 = A0_2
            L1_2 = A0_2._ApplyGridLayoutType
            L3_2 = A0_2._currentTab
            if not L3_2 then
              L3_2 = 1
            end
            L1_2(L2_2, L3_2)
          end
          L2_2 = A0_2
          L1_2 = A0_2._RebuildCards
          L1_2(L2_2)
        end
      end
    end
    L1_2 = _UPVALUE3_
    L2_2 = "ShowModeSelectView_OS callback"
    L3_2 = A0_2
    L1_2(L2_2, L3_2)
  end

  L3_1(L4_1, L5_1, L6_1)
end

-- Original source @IrisSafeHouseModule.lua, lines 282-284.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:OnLoadingGame2Frontend]
IrisSafeHouseModule.OnLoadingGame2Frontend = function(self, gameFlowType)
  IrisSafeHouseLoadLogic.OnLoadingGame2FrontendProcess(gameFlowType)
end

-- Original source @IrisSafeHouseModule.lua, lines 287-289.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:OnLoadingFrontend2Game]
IrisSafeHouseModule.OnLoadingFrontend2Game = function(self, gameFlowType)
  IrisSafeHouseLoadLogic.OnLoadingFrontend2GameProcess(gameFlowType)
end

-- Original source @IrisSafeHouseModule.lua, lines 303-304.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:HideSafeHouseLevel]
IrisSafeHouseModule.HideSafeHouseLevel = function(self)
end

-- Original source @IrisSafeHouseModule.lua, lines 309-314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:ShowModeHallView].<upvalue:(*no name)>
IrisSafeHouseModule.ShowModeHallView__L309_314 = function(self)
  logwarning("IrisSafeHouseModule:ShowModeHallView()")
  Facade.UIManager:CommitTransition(true, 1)
  local modeHallUIHandle = Facade.UIManager:AsyncShowUI(UIName2ID.ModeLobbyView)
  self.Field:SetModeLobbyViewHandle(modeHallUIHandle)
end

-- Original source @IrisSafeHouseModule.lua, lines 327-328.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:ShowIrisEntranceView]
IrisSafeHouseModule.ShowIrisEntranceView = function(self, targetType, data)
end

-- Original source =?, lines 328-340.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:_OnOSMobileModeHallStackChanged]
IrisSafeHouseModule.OnOSMobileModeHallStackChanged__L328_340 = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  L3_1 = rawget
  L4_1 = UIName2ID
  L5_1 = "ModeSelectMainPanel_OS"
  L3_1 = L3_1(L4_1, L5_1)
  if L3_1 then
    L3_1 = UIName2ID
    L3_1 = L3_1.ModeSelectMainPanel_OS
  end
  L4_1 = EStackAction
  L4_1 = L4_1.Push
  if A2_1 == L4_1 then
    L4_1 = "Push"
    if L4_1 then
      goto lbl_26
    end
  end
  L4_1 = EStackAction
  L4_1 = L4_1.Pop
  if A2_1 == L4_1 then
    L4_1 = "Pop"
    if L4_1 then
      goto lbl_26
    end
  end
  L4_1 = tostring
  L5_1 = A2_1
  L4_1 = L4_1(L5_1)
  ::lbl_26::
  L5_1 = Facade
  L5_1 = L5_1.UIManager
  L5_1 = L5_1.GetCurrentStackUIId
  if L5_1 then
    L5_1 = Facade
    L5_1 = L5_1.UIManager
    L6_1 = L5_1
    L5_1 = L5_1.GetCurrentStackUIId
    L5_1 = L5_1(L6_1)
  end
  L6_1 = _UPVALUE1_
  L7_1 = "[StackChanged]"
  L8_1 = L4_1
  L9_1 = "operaViewId="
  L10_1 = A1_1
  L11_1 = "modeSelectNavId="
  L12_1 = L3_1
  L13_1 = "stackTopId="
  L14_1 = L5_1
  L6_1(L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1)
  L6_1 = _UPVALUE2_
  L6_1 = L6_1()
  if L6_1 then
    L6_1 = Facade
    L6_1 = L6_1.UIManager
    L7_1 = L6_1
    L6_1 = L6_1.GetCurrentStackUI
    L6_1 = L6_1(L7_1)
    L7_1 = _UPVALUE3_
    L8_1 = "evtStackUIChanged"
    L9_1 = L6_1 or L9_1
    if L6_1 then
      L9_1 = getfromweak
      L10_1 = L6_1
      L9_1 = L9_1(L10_1)
    end
    L7_1(L8_1, L9_1)
  end
end

-- Original source @IrisSafeHouseModule.lua, lines 330-334.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:CloseIrisEntranceView]
IrisSafeHouseModule.CloseIrisEntranceView = function(self)
  if self.Field.entranceViewHandle then
    Facade.UIManager:CloseUIByHandle(self.Field.entranceViewHandle)
  end
end

-- Original source @IrisSafeHouseModule.lua, lines 336-341.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:CloseMatchTipsHD]
IrisSafeHouseModule.CloseMatchTipsHD = function(self)
  local uiIns = self.Field:GetMatchTipsHD()
  if uiIns and not hasdestroy(uiIns) then
    Facade.UIManager:CloseUI(uiIns)
  end
end

-- Original source =?, lines 342-347.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:_OnOSMobileModeHallTopBarFresh]
IrisSafeHouseModule.OnOSMobileModeHallTopBarFresh__L342_347 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = _ENV
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = _UPVALUE1_.Facade
    L1_1 = L1_1.UIManager
    L2_1 = L1_1
    L1_1 = L1_1.GetCurrentStackUI
    L1_1 = L1_1(L2_1)
    L2_1 = _UPVALUE2_
    L3_1 = "evtTopBarFreshFinished"
    L4_1 = L1_1 or L4_1
    if L1_1 then
      L4_1 = _UPVALUE1_.getfromweak
      L5_1 = L1_1
      L4_1 = L4_1(L5_1)
    end
    L2_1(L3_1, L4_1)
  end
end

-- Original source @IrisSafeHouseModule.lua, lines 343-350.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:ShowVoDownTipsWindow]
IrisSafeHouseModule.ShowVoDownTipsWindow = function(self)
  local curLanguage = LocalizeTool.GetCurrentCulture()
  logwarning("curLanguage" .. curLanguage)
  if IrisVoiceDownLogic.IsGuideDownLoad(curLanguage) then
    IrisVoiceDownLogic.ShowVoiceDownTipWindow()
  end
end

-- Original source =?, lines 349-355.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:_OnOSMobileModeHallShowHideBack]
IrisSafeHouseModule.OnOSMobileModeHallShowHideBack = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = _ENV
  L1_1 = L1_1()
  if not L1_1 then
    return
  end
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.UIManager
  L2_1 = L1_1
  L1_1 = L1_1.GetCurrentStackUI
  L1_1 = L1_1(L2_1)
  L2_1 = _UPVALUE2_
  L3_1 = "evtModeHallShow ModeSelect"
  L4_1 = L1_1 or L4_1
  if L1_1 then
    L4_1 = _UPVALUE1_.getfromweak
    L5_1 = L1_1
    L4_1 = L4_1(L5_1)
  end
  L2_1(L3_1, L4_1)
end

-- Original source @IrisSafeHouseModule.lua, lines 352-354.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:ShowVoDownFinishTipsWindow]
IrisSafeHouseModule.ShowVoDownFinishTipsWindow = function(self)
  IrisVoiceDownLogic.ShowVoiceDownFinishTipWindow()
end

-- Original source @IrisSafeHouseModule.lua, lines 356-358.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:ShowVoiceDownBreakTipWindow]
IrisSafeHouseModule.ShowVoiceDownBreakTipWindow = function(self, confirm_func, cancel_func)
  IrisVoiceDownLogic.ShowVoiceDownBreakTipWindow(confirm_func, cancel_func)
end

-- Original source @IrisSafeHouseModule.lua, lines 361-365.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:OnStartMatch]
IrisSafeHouseModule.OnStartMatch = function(self, map_id)
  if map_id == 24 then
    self:PendingEnterIrisWorld()
  end
end

-- Original source =?, lines 361-378.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:OnGameFlowChangeEnter].<upvalue:(*no name)>.<upvalue:(*no name)>.<upvalue:(*no name)>
IrisSafeHouseModule.OnGameFlowChangeEnter__L361_378 = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
  L0_1 = _ENV
  if L0_1 then
    return
  end
  L0_1 = true
  _ENV = L0_1
  L0_1 = _UPVALUE1_
  L1_1 = "[IrisSafeHouseModule_OS] lobby entry disconnected & reconnect blocked -> show back-to-login guard"
  L0_1(L1_1)

  function L0_1()
    local L0_2, L1_2, L2_2
    L0_2 = false
    _ENV = L0_2
    L0_2 = _UPVALUE1_.Module
    L0_2 = L0_2.Login
    L1_2 = L0_2
    L0_2 = L0_2.BackToLogin
    L2_2 = true
    L0_2(L1_2, L2_2)
  end

  L1_1 = _UPVALUE2_.Module
  L1_1 = L1_1.CommonTips
  L2_1 = L1_1
  L1_1 = L1_1.ShowConfirmWindowWithSingleBtnAlwaysCallback
  L3_1 = _UPVALUE2_.Module
  L3_1 = L3_1.CommonTips
  L3_1 = L3_1.Config
  L3_1 = L3_1.Loc
  L3_1 = L3_1.ConnectNotLinkBackToLogin
  L4_1 = L0_1
  L5_1 = _UPVALUE2_.Module
  L5_1 = L5_1.Login
  L5_1 = L5_1.Config
  L5_1 = L5_1.Loc
  L5_1 = L5_1.BackToLogin
  L1_1(L2_1, L3_1, L4_1, L5_1)
end

-- Original source @IrisSafeHouseModule.lua, lines 379-381.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:EnterIrisWorld]
IrisSafeHouseModule.EnterIrisWorld = function(self, spotGroup, bNewLocalDS, bReqDSA)
  EnterIrisWorldLogic.EnterIrisWorld(spotGroup, bNewLocalDS, bReqDSA)
end

-- Original source =?, lines 380-389.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:OnGameFlowChangeEnter].<upvalue:(*no name)>.<upvalue:(*no name)>.<upvalue:(*no name)>
IrisSafeHouseModule.OnGameFlowChangeEnter__L380_389 = function()
  local L0_1, L1_1, L2_1
  L0_1 = pcall

  function L1_1()
    local L0_2, L1_2, L2_2
    L0_2 = import
    L1_2 = "DFMGameLoadingManager"
    L0_2 = L0_2(L1_2)
    L0_2 = L0_2.GetGameLoadingManager
    L1_2 = GetGameInstance
    L1_2, L2_2 = L1_2()
    L0_2 = L0_2(L1_2, L2_2)
    if L0_2 then
      L2_2 = L0_2
      L1_2 = L0_2.IsLoading
      L1_2 = L1_2(L2_2)
      if L1_2 then
        goto lbl_15
      end
    end
    L1_2 = false
    ::lbl_15::
    return L1_2
  end

  L0_1, L1_1 = L0_1(L1_1)
  if not L0_1 then
    L2_1 = false
    return L2_1
  end
  return L1_1
end

-- Original source @IrisSafeHouseModule.lua, lines 385-387.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:AddInteractorComponent]
IrisSafeHouseModule.AddInteractorComponent = function(self, inComp)
  self.Field:AddInteractorComponent(inComp)
end

-- Original source @IrisSafeHouseModule.lua, lines 389-391.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:ReleaseInteractorComponent]
IrisSafeHouseModule.ReleaseInteractorComponent = function(self, inComp)
  self.Field:ReleaseInteractorComponent(inComp)
end

-- Original source =?, lines 393-429.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:OnGameFlowChangeEnter].<upvalue:(*no name)>.<upvalue:(*no name)>
IrisSafeHouseModule.OnGameFlowChangeEnter__L393_429 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = _ENV
  if A0_1 ~= L2_1 then
    return
  end
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.GameFlowManager
  L3_1 = L2_1
  L2_1 = L2_1.CheckIsInFrontEnd
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    return
  end
  L2_1 = _UPVALUE2_
  L2_1 = L2_1()
  if L2_1 then
    if A1_1 < 15 then
      L2_1 = _UPVALUE1_.Timer
      L2_1 = L2_1.DelayCall
      L3_1 = 2
      
      function L4_1()
        local L0_2, L1_2, L2_2
        L0_2 = _UPVALUE0_
        L1_2 = A0_1
        L2_2 = _UPVALUE2_
        L2_2 = L2_2 + 1
        L0_2(L1_2, L2_2)
      end
      
      L2_1(L3_1, L4_1)
    end
    return
  end
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ProtoManager
  L3_1 = L2_1
  L2_1 = L2_1.IsConnected
  L2_1 = L2_1(L3_1)
  if L2_1 then
    return
  end
  L2_1 = _UPVALUE1_.pcall
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ProtoManager
  L3_1 = L3_1.GetEnableReconnect
  L4_1 = _UPVALUE1_.Facade
  L4_1 = L4_1.ProtoManager
  L2_1, L3_1 = L2_1(L3_1, L4_1)
  if not L2_1 then
    L4_1 = _UPVALUE4_
    if not L4_1 then
      L4_1 = true
      _UPVALUE4_ = L4_1
      L4_1 = _UPVALUE5_
      L5_1 = "[IrisSafeHouseModule_OS] GetEnableReconnect unavailable (C++ getter not bound) -> lobby disconnect guard degraded, skip popup:"
      L6_1 = _UPVALUE1_.tostring
      L7_1 = L3_1
      L6_1, L7_1 = L6_1(L7_1)
      L4_1(L5_1, L6_1, L7_1)
    end
    return
  end
  if L3_1 then
    return
  end
  L4_1 = _UPVALUE6_
  L4_1()
end

-- Original source @IrisSafeHouseModule.lua, lines 394-396.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:GetIsInIrisWorld]
IrisSafeHouseModule.GetIsInIrisWorld = function(self)
  return Server.IrisSafeHouseServer.bInIrisWorld
end

-- Original source @IrisSafeHouseModule.lua, lines 398-400.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:SetIsInIrisWorld]
IrisSafeHouseModule.SetIsInIrisWorld = function(self, bInIrisWorld)
  Server.IrisSafeHouseServer.bInIrisWorld = bInIrisWorld
end

-- Original source @IrisSafeHouseModule.lua, lines 402-404.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:GetIrisWorldStartSpot]
IrisSafeHouseModule.GetIrisWorldStartSpot = function(self)
  return Server.IrisSafeHouseServer.irisStartSpot
end

-- Original source @IrisSafeHouseModule.lua, lines 406-417.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:ShowTeamInvitePanel]
IrisSafeHouseModule.ShowTeamInvitePanel = function(self)
  if not self.Field.teamInvitePanel then
    local function loadInvitePanelFin(ui)
      self.Field.teamInvitePanel = ui
    end
    
    Module.Social:OpenInvitePanel(loadInvitePanelFin)
  else
    Module.Social:OpenInvitePanel()
  end
end

-- Original source @IrisSafeHouseModule.lua, lines 419-424.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:ShowTeamReadyPanel]
IrisSafeHouseModule.ShowTeamReadyPanel = function(self)
  loginfo("ruochen: IrisSafeHouseModule: ShowTeamReadyPanel")
end

-- Original source @IrisSafeHouseModule.lua, lines 426-436.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:SpawnTeamMateCharacter]
IrisSafeHouseModule.SpawnTeamMateCharacter = function(self, playerId)
  if not self.Field.teamActorTable then
    self.Field.teamActorTable = {}
  end
  if self.Field.teamActorTable[playerId] then
    return
  end
  local TeammateActor = UIrisWorldGamePlayUtils.SpawnTeamMateCharacter(GetWorld())
  self.Field.teamActorTable[playerId] = TeammateActor
end

-- Original source =?, lines 431-444.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:OnGameFlowChangeEnter].<upvalue:(*no name)>
IrisSafeHouseModule.OnGameFlowChangeEnter__L431_444 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = REGION_OVERSEAS
  if not L1_1 then
    return
  end
  L1_1 = Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.CheckIsInFrontEnd
  L3_1 = A0_1
  L1_1 = L1_1(L2_1, L3_1)
  if not L1_1 then
    return
  end
  L1_1 = _UPVALUE1_
  L1_1 = L1_1 + 1
  _UPVALUE1_ = L1_1
  L1_1 = _UPVALUE1_
  L2_1 = Timer
  L2_1 = L2_1.DelayCall
  L3_1 = 2

  function L4_1()
    local L0_2, L1_2, L2_2
    L0_2 = _UPVALUE0_
    L1_2 = _UPVALUE1_
    L2_2 = 1
    L0_2(L1_2, L2_2)
  end

  L2_1(L3_1, L4_1)
end

-- Original source @IrisSafeHouseModule.lua, lines 438-445.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:DestroyTeamMateCharacter]
IrisSafeHouseModule.DestroyTeamMateCharacter = function(self, playerId)
  if not self.Field.teamActorTable or not self.Field.teamActorTable[playerId] then
    return
  end
  UIrisWorldGamePlayUtils.DestroyTeamMateCharacter(GetWorld(), self.Field.teamActorTable[playerId])
  self.Field.teamActorTable[playerId] = nil
end

-- Original source @IrisSafeHouseModule.lua, lines 447-457.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:ClearTeamMateCharacter]
IrisSafeHouseModule.ClearTeamMateCharacter = function(self)
  if not self.Field.teamActorTable then
    return
  end
  for id, actor in pairs(self.Field.teamActorTable) do
    UIrisWorldGamePlayUtils.DestroyTeamMateCharacter(GetWorld(), actor)
    self.Field.teamActorTable[id] = nil
  end
  self.Field.teamActorTable = {}
end

-- Original source =?, lines 448-452.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:OnInitModule]
IrisSafeHouseModule.OnInitModule__L448_452 = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = A0_1
  L1_1(L2_1)
  L1_1 = _UPVALUE1_
  L2_1 = A0_1
  L1_1(L2_1)
  L1_1 = _UPVALUE2_
  L1_1()
end

-- Original source =?, lines 455-458.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:OnGameFlowChangeEnter]
IrisSafeHouseModule.OnGameFlowChangeEnter__L455_458 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = A0_1
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_
  L3_1 = A1_1
  L2_1(L3_1)
end

-- Original source =?, lines 461-468.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:ShowModeHallView]
IrisSafeHouseModule.ShowModeHallView__L461_468 = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = _UPVALUE1_
  L3_1 = "IrisSafeHouseModule:ShowModeHallView wrapped"
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE2_
  L1_1 = L1_1()
  if L1_1 then
    return
  end
  L1_1 = _ENV
  L2_1 = _UPVALUE1_
  L3_1 = "IrisSafeHouseModule:ShowModeHallView -> trunk ModeLobbyView"
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE3_
  L2_1 = A0_1
  L1_1(L2_1)
end

-- Original source @IrisSafeHouseModule.lua, lines 462-464.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:ActivateMission]
IrisSafeHouseModule.ActivateMission = function(self, mission_id)
  UIrisWorldGamePlayUtils.ActivateMission(GetWorld(), mission_id)
end

-- Original source @IrisSafeHouseModule.lua, lines 466-470.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:OnSubStageChangeEnter]
IrisSafeHouseModule.OnSubStageChangeEnter = function(self, enterSubStageType)
  if enterSubStageType == ESubStage.SafeHouse3D then
    IrisSafeHouseSubStageLogic.OnEnterSafeHouse3DSubStage()
  end
end

-- Original source =?, lines 471-491.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:CloseModeHallView]
IrisSafeHouseModule.CloseModeHallView = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = _ENV
  L2_1 = "IrisSafeHouseModule:CloseModeHallView() [OS wrap]"
  L1_1(L2_1)
  L1_1 = A0_1.Field
  if not L1_1 then
    return
  end
  L2_1 = nil
  L3_1 = L1_1.GetModeLobbyViewHandle
  if L3_1 then
    L4_1 = L1_1
    L3_1 = L1_1.GetModeLobbyViewHandle
    L3_1 = L3_1(L4_1)
    L2_1 = L3_1
  else
    L2_1 = L1_1._modeHallViewHandle
  end
  if L2_1 then
    L3_1 = _UPVALUE1_.Facade
    L3_1 = L3_1.UIManager
    L4_1 = L3_1
    L3_1 = L3_1.CloseUIByHandle
    L5_1 = L2_1
    L3_1(L4_1, L5_1)
    L3_1 = L1_1.SetModeLobbyViewHandle
    if L3_1 then
      L4_1 = L1_1
      L3_1 = L1_1.SetModeLobbyViewHandle
      L5_1 = nil
      L3_1(L4_1, L5_1)
    else
      L1_1._modeHallViewHandle = nil
    end
  end
end

-- Original source @IrisSafeHouseModule.lua, lines 472-476.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:OnSubStageChangeLeave]
IrisSafeHouseModule.OnSubStageChangeLeave = function(self, leaveSubStageType)
  if leaveSubStageType == ESubStage.SafeHouse3D then
    IrisSafeHouseSubStageLogic.OnLeaveSafeHouse3DSubStage(false)
  end
end

-- Original source @IrisSafeHouseModule.lua, lines 478-488.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:PostInitMainFlowLobby]
IrisSafeHouseModule.PostInitMainFlowLobby = function(self)
  loginfo("PostInitMainFlowLobby")
  IrisSafeHouseSubStageLogic.OnLeaveSafeHouse3DSubStage(true)
  if IsHD() then
  else
    IrisSafeHouseSubStageLogic.TeleportTo3DSafeHouseOutsideLoc()
  end
end

-- Original source @IrisSafeHouseModule.lua, lines 491-501.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:GetSafeHouseAreaLevels]
IrisSafeHouseModule.GetSafeHouseAreaLevels = function(self, areaName)
  local areaID = IrisSafeHouseBuildingLogic.AreaNameToAreaID(areaName)
  local areaInfo = IrisSafeHouseBuildingLogic.GetAreaInfo(areaID)
  local areaLevelInfo = areaInfo and areaInfo[areaInfo.curLevel] or nil
  local levelNames = areaLevelInfo and areaLevelInfo.levelNames or {}
  local levels = {}
  for _, levelName in pairs(levelNames) do
    table.insert(levels, _SafeHouseLevelPre .. levelName)
  end
  return levels
end

-- Original source @IrisSafeHouseModule.lua, lines 503-507.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:DialogShowUI]
IrisSafeHouseModule.DialogShowUI = function(self, uiName)
  if uiName == "Insurance" then
    Module.Insurance:OpenInsuranceMainPanel()
  end
end

-- Original source @IrisSafeHouseModule.lua, lines 509-533.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:StartMatchFromDialog]
IrisSafeHouseModule.StartMatchFromDialog = function(self)
  local matchMode = Server.GameModeServer:GetMatchMode()
  if Server.GameModeServer:CheckUnknowMode(matchMode) then
    Module.CommonTips:ShowSimpleTip(Module.Preparation.Config.Tips.NeedTarget)
    return
  end
  Module.ArmedForce:SendAnalysisData(Module.ArmedForce.Config.EAnalysisType.Modify)
  if Server.TeamServer:IsCaptial() then
    Server.TeamServer:SendTeamMatching()
  else
    local autoMatch = Server.TeamServer:GetAutoMatchTeamMates()
    
    local function fSendMatch()
      Server.TeamServer:SendPersonMatchingWithParams({matchMode}, autoMatch, 0, 0)
    end
    
    if Server.RoomServer:GetIsInRoom() then
      Module.Room:ExitRoom(fSendMatch)
    else
      fSendMatch()
    end
  end
end

-- Original source @IrisSafeHouseModule.lua, lines 535-551.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:GetTODConfig]
IrisSafeHouseModule.GetTODConfig = function(self)
  local matchModeInfo = Server.GameModeServer:GetMatchMode()
  if matchModeInfo then
    if matchModeInfo.tod_info then
      local todId = matchModeInfo.tod_info.tod_id
      todId = todId == 0 and 2 or todId
      todId = tostring(todId)
      local todCfg = Facade.TableManager:GetRowByKey("TODConfig", todId)
      return todCfg
    else
      logwarning("IrisSafeHouseModule:GetTODConfig tod_info is nil")
    end
  else
    logwarning("IrisSafeHouseModule:GetTODConfig matchModeInfo is nil")
  end
  return nil
end

-- Original source @IrisSafeHouseModule.lua, lines 553-560.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:GetWeatherId]
IrisSafeHouseModule.GetWeatherId = function(self)
  local todCfg = self:GetTODConfig()
  if todCfg then
    local WeatherId = todCfg.WeatherId
    return WeatherId
  end
  return nil
end

-- Original source @IrisSafeHouseModule.lua, lines 562-567.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:GetTODEventId]
IrisSafeHouseModule.GetTODEventId = function(self)
  local todCfg = self:GetTODConfig()
  if todCfg then
    return todCfg.EventId
  end
end

-- Original source @IrisSafeHouseModule.lua, lines 569-571.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:SetPreparedOnceFlag]
IrisSafeHouseModule.SetPreparedOnceFlag = function(self)
  self.Field:SetPreparedOnceFlag()
end

-- Original source @IrisSafeHouseModule.lua, lines 573-578.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:OnHotUpdateInfoChanged]
IrisSafeHouseModule.OnHotUpdateInfoChanged = function(self)
  local function comfirmCallback()
    Module.Login:BackToLogin()
  end

  Module.CommonTips:ShowConfirmWindowWithSingleBtn(Module.HotUpdate.Config.Loc.NeedBackLogin2DoHotFix, comfirmCallback)
end

-- Original source @IrisSafeHouseModule.lua, lines 580-586.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:GetPlayerLocInSafeHouse]
IrisSafeHouseModule.GetPlayerLocInSafeHouse = function(self)
  local absLoc = Server.IrisSafeHouseServer:GetSafeHouseLoc()
  if absLoc then
    return true, absLoc
  end
  return false
end

-- Original source @IrisSafeHouseModule.lua, lines 593-639.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:SavePlayerLocInSafeHouse]
IrisSafeHouseModule.SavePlayerLocInSafeHouse = function(self, bIsInSafeHouse)
  if not isvalid(GetWorld()) then
    logwarning("IrisSafeHouseModule:SavePlayerLocInSafeHouse world not valid")
    return
  end
  local worldName = UKismetSystemLibrary.GetObjectName(GetWorld())
  if not string.find(worldName, "Iris_Entry") then
    logwarning("IrisSafeHouseModule:SavePlayerLocInSafeHouse world error : ", worldName)
    return
  end
  if not Server.GuideServer:IsNewPlayerMatchFinished() then
    logwarning("IrisSafeHouseModule:SavePlayerLocInSafeHouse before new match finish")
    return
  end
  local dfmIrisEnterSubsystem = UDFMIrisEnterSubsystem:Get(GetWorld())
  if not isvalid(dfmIrisEnterSubsystem) or not not dfmIrisEnterSubsystem:IsInSeamlessEnter() then
    logwarning("IrisSafeHouseModule:SavePlayerLocInSafeHouse is in seamless enter")
    return
  end
  if not bIsInSafeHouse and not Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow()) then
    logwarning("IrisSafeHouseModule:SavePlayerLocInSafeHouse not in safehouse")
    return
  end
  if Server.IrisSafeHouseServer.bIsInRange then
    logwarning("IrisSafeHouseModule:SavePlayerLocInSafeHouse in safehouse range")
    return
  end
  local localCtrl = UGameplayStatics.GetPlayerController(GetWorld(), 0)
  if not isvalid(localCtrl) then
    logwarning("IrisSafeHouseModule:SavePlayerLocInSafeHouse localCtrl not valid")
    return
  end
  local dfmCharacter = localCtrl:GetPawn()
  if not isvalid(dfmCharacter) then
    logwarning("IrisSafeHouseModule:SavePlayerLocInSafeHouse pawn not valid")
    return
  end
  local loc = dfmCharacter:K2_GetActorLocation()
  local absLoc = UGameplayStatics.RebaseLocalOriginOntoZero(dfmCharacter, loc)
  Server.IrisSafeHouseServer:SaveSafeHouseLoc(absLoc)
end

-- Original source @IrisSafeHouseModule.lua, lines 641-643.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:Get3DSafeHouseDefaultLoc]
IrisSafeHouseModule.Get3DSafeHouseDefaultLoc = function(self)
  return IrisSafeHouseSubStageLogic.Get3DSafeHouseDefaultLoc()
end

-- Original source @IrisSafeHouseModule.lua, lines 650-660.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:SendModeHallLogOnQuit]
IrisSafeHouseModule.SendModeHallLogOnQuit = function(self)
  local lastTimespan = LogAnalysisTool.GetModeHallTimespan()
  if lastTimespan ~= 0 then
    LogAnalysisTool.SetModeHallEnterGameMode(0)
    LogAnalysisTool.SetModeHallDeviceArea(Module.LitePackage:GetDeviceRegionCode())
    local curTimespan = Facade.ClockManager:GetLocalTimestamp()
    LogAnalysisTool.DoSendModeHallLog(curTimespan)
    LogAnalysisTool.SetModeHallTimespan(0)
  end
end

-- Original source @IrisSafeHouseModule.lua, lines 663-670.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:SendModeHallLogOnEnterLobby]
IrisSafeHouseModule.SendModeHallLogOnEnterLobby = function(self)
  local lastTimespan = LogAnalysisTool.GetModeHallTimespan()
  if lastTimespan ~= 0 then
    local curTimespan = Facade.ClockManager:GetLocalTimestamp()
    LogAnalysisTool.DoSendModeHallLog(curTimespan)
    LogAnalysisTool.SetModeHallTimespan(0)
  end
end

-- Original source @IrisSafeHouseModule.lua, lines 673-675.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:SetEquipTotalValue]
IrisSafeHouseModule.SetEquipTotalValue = function(self, totalValue)
  IrisSafeHouseEquipLogic.SetEquipTotalValue(totalValue)
end

-- Original source @IrisSafeHouseModule.lua, lines 677-679.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:GetEquipTotalValue]
IrisSafeHouseModule.GetEquipTotalValue = function(self)
  return IrisSafeHouseEquipLogic.GetEquipTotalValue()
end

-- Original source @IrisSafeHouseModule.lua, lines 681-692.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:OpenMainTabView]
IrisSafeHouseModule.OpenMainTabView = function(self, openIdx)
  if DFHD_LUA == 1 then
    local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
    if Facade.GameFlowManager:CheckMainFlowSOL(curGameFlow, EMainFlowStageType.SOL) then
      HDIrisSafeHouseUINavLogic.OpenMainTabView(openIdx)
    else
      HDLobbySOLChallengeUINavLogic.OpenMainTabView(openIdx)
    end
  else
    Facade.UIManager:AsyncShowUI(UIName2ID.IrisWorldEntryMainPanel)
  end
end

-- Original source @IrisSafeHouseModule.lua, lines 694-703.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:InitMainTab]
IrisSafeHouseModule.InitMainTab = function(self)
  if DFHD_LUA == 1 then
    local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
    if Facade.GameFlowManager:CheckMainFlowSOL(curGameFlow, EMainFlowStageType.SOL) then
      HDIrisSafeHouseUINavLogic.Init()
    else
      HDLobbySOLChallengeUINavLogic.Init()
    end
  end
end

-- Original source @IrisSafeHouseModule.lua, lines 705-714.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:UninitMainTab]
IrisSafeHouseModule.UninitMainTab = function(self)
  if DFHD_LUA == 1 then
    local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
    if Facade.GameFlowManager:CheckMainFlowSOL(curGameFlow, EMainFlowStageType.SOL) then
      HDIrisSafeHouseUINavLogic.Uninit()
    else
      HDLobbySOLChallengeUINavLogic.Uninit()
    end
  end
end

-- Original source @IrisSafeHouseModule.lua, lines 716-719.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:ShowSOLMainFlowTestView]
IrisSafeHouseModule.ShowSOLMainFlowTestView = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.SOLMainFlowTestView)
end

-- Original source @IrisSafeHouseModule.lua, lines 724-728.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:Enter3DSafeHouse]
IrisSafeHouseModule.Enter3DSafeHouse = function(self)
  LogAnalysisTool.SetBlackSiteEfficient(false)
  IrisSafeHouseSubStageLogic.Enter3DSafeHouse()
  LogAnalysisTool.DoSendEnterBlackSiteLog()
end

-- Original source @IrisSafeHouseModule.lua, lines 730-733.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:Leave3DSafeHouse]
IrisSafeHouseModule.Leave3DSafeHouse = function(self, bOpenMainPanel, mainTabIndex)
  IrisSafeHouseSubStageLogic.Leave3DSafeHouse(bOpenMainPanel, mainTabIndex)
  LogAnalysisTool.DoSendQuitBlackSiteLog()
end

-- Original source @IrisSafeHouseModule.lua, lines 735-737.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:SeamlessFailReturn2SafeHouse]
IrisSafeHouseModule.SeamlessFailReturn2SafeHouse = function(self)
  IrisSafeHouseGameFlowLogic.SeamlessFailReturn2SafeHouse()
end

-- Original source @IrisSafeHouseModule.lua, lines 739-741.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:TeleportTo3DSafeHouseDefaultLoc]
IrisSafeHouseModule.TeleportTo3DSafeHouseDefaultLoc = function(self)
  IrisSafeHouseSubStageLogic.TeleportTo3DSafeHouseDefaultLoc()
end

-- Original source @IrisSafeHouseModule.lua, lines 743-745.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:Preload3DSafeHouse]
IrisSafeHouseModule.Preload3DSafeHouse = function(self, timeout, fPreloadFinishCallback)
  IrisSafeHouseSubStageLogic.Load3DSafeHouse(timeout, fPreloadFinishCallback)
end

-- Original source @IrisSafeHouseModule.lua, lines 753-755.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:EnterBattlefield]
IrisSafeHouseModule.EnterBattlefield = function(self)
  return IrisSafeHouseGameFlowLogic.EnterBattlefield()
end

-- Original source @IrisSafeHouseModule.lua, lines 757-759.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:EnterSafeHouseFlow]
IrisSafeHouseModule.EnterSafeHouseFlow = function(self, bForceEnter2DLobby)
  return IrisSafeHouseGameFlowLogic.EnterSafeHouseFlow(bForceEnter2DLobby)
end

-- Original source @IrisSafeHouseModule.lua, lines 761-763.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:SetForceEnter3DSafeHouse]
IrisSafeHouseModule.SetForceEnter3DSafeHouse = function(self, bShouldEnter3DSafeHouse)
  IrisSafeHouseGameFlowLogic.SetForceEnter3DSafeHouse(bShouldEnter3DSafeHouse)
end

-- Original source @IrisSafeHouseModule.lua, lines 765-767.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:EnterBHDHallFlow]
IrisSafeHouseModule.EnterBHDHallFlow = function(self)
  return IrisSafeHouseGameFlowLogic.EnterBHDHallFlow()
end

-- Original source @IrisSafeHouseModule.lua, lines 769-771.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:ReEnterSafeHouseFlow]
IrisSafeHouseModule.ReEnterSafeHouseFlow = function(self)
  return IrisSafeHouseGameFlowLogic.ReEnterSafeHouseFlow()
end

-- Original source @IrisSafeHouseModule.lua, lines 773-775.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:ReEnterBattleFieldFlow]
IrisSafeHouseModule.ReEnterBattleFieldFlow = function(self)
  return IrisSafeHouseGameFlowLogic.ReEnterBattleFieldFlow()
end

-- Original source @IrisSafeHouseModule.lua, lines 778-781.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:EnterModeHallFlow]
IrisSafeHouseModule.EnterModeHallFlow = function(self)
  Server.GameModeServer:FetchServerData()
  return IrisSafeHouseGameFlowLogic.EnterModeHallFlowProcess()
end

-- Original source @IrisSafeHouseModule.lua, lines 783-786.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:EnterModeHallDontForceExitTeamFlow]
IrisSafeHouseModule.EnterModeHallDontForceExitTeamFlow = function(self)
  Server.GameModeServer:FetchServerData()
  return IrisSafeHouseGameFlowLogic.EnterModeHallDontForceExitTeamFlowProcess()
end

-- Original source @IrisSafeHouseModule.lua, lines 790-793.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:RedirectEnterToModeHallFlow]
IrisSafeHouseModule.RedirectEnterToModeHallFlow = function(self)
  Server.GameModeServer:FetchServerData()
  return IrisSafeHouseGameFlowLogic.RedirectToModeHallProcess()
end

-- Original source @IrisSafeHouseModule.lua, lines 795-797.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:SetPreloadSandBoxMap]
IrisSafeHouseModule.SetPreloadSandBoxMap = function(self, preloadNum)
  self.Field:SetPreloadSandBoxMap(preloadNum)
end

-- Original source @IrisSafeHouseModule.lua, lines 799-801.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:SetMatchTipsHD]
IrisSafeHouseModule.SetMatchTipsHD = function(self, uiIns)
  self.Field:SetMatchTipsHD(uiIns)
end

-- Original source @IrisSafeHouseModule.lua, lines 804-811.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:JumpToMainPanelHD]
IrisSafeHouseModule.JumpToMainPanelHD = function(self)
  local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  if Facade.GameFlowManager:CheckMainFlowSOL(curGameFlow, EMainFlowStageType.SOL) then
    HDIrisSafeHouseUINavLogic.JumpToMainPanel()
  else
    HDLobbySOLChallengeUINavLogic.JumpToMainPanel()
  end
end

-- Original source @IrisSafeHouseModule.lua, lines 814-816.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:IsEnteringSafeHouse]
IrisSafeHouseModule.IsEnteringSafeHouse = function(self)
  return self.Field.bEnteringSafeHouse
end

-- Original source @IrisSafeHouseModule.lua, lines 818-820.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:SetNeedJumpToArena]
IrisSafeHouseModule.SetNeedJumpToArena = function(self, bNeedJumpToArena)
  self.Field:SetNeedJumpToArena(bNeedJumpToArena)
end

-- Original source @IrisSafeHouseModule.lua, lines 822-824.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:GetNeedJumpToArena]
IrisSafeHouseModule.GetNeedJumpToArena = function(self)
  return self.Field:GetNeedJumpToArena()
end

-- Original source @IrisSafeHouseModule.lua, lines 826-863.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:_OnDownloadStateChange]
IrisSafeHouseModule.OnDownloadStateChange = function(self, moduleName, bSuccess, errorCode)
  local solModuleName = LiteDownloadManager:GetSystemDownloadModuleName(EDownloadSystem.SOLModule)
  if moduleName == solModuleName and bSuccess then
    loginfo("_OnDownloadStateChange solModuleName, bSuccess:", bSuccess)
    local worldComposition = GetWorld().WorldComposition
    if worldComposition then
      worldComposition:Reinitialize()
    end
    local bCommitTransition = true
    Facade.UIManager:CommitTransition(true)
    Timer.DelayCall(10, function()
      if bCommitTransition then
        loginfo("_OnDownloadStateChange DelayCall CommitTransition")
        Facade.UIManager:CommitTransition(false)
        bCommitTransition = false
      end
    end)
    
    local function fSOLLevelFinishCallback(list, reason)
      loginfo(string.format("fSOLLevelFinishCallback result:%d", reason))
      Facade.UIManager:CommitTransition(false)
      bCommitTransition = false
    end
    
    local allLevels, allNoExistLevels = {}, {}
    
    local function fCollectLevelsBySceneName(sceneName, allLevels, allNoExistLevels)
      local a, b = GetMapSceneName2SceneSubLevelNames(sceneName)
      table.append(allLevels, a)
      table.append(allNoExistLevels, b)
    end
    
    fCollectLevelsBySceneName("MainFlowSOLNecessaryLevel", allLevels, allNoExistLevels)
    Facade.LevelLoadManager:AsyncOperateStreamLevels(allLevels, allNoExistLevels, true, nil, fSOLLevelFinishCallback, false, 30)
  end
end

-- Original source @IrisSafeHouseModule.lua, lines 869-882.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:PreloadWeaponBlueprints]
IrisSafeHouseModule.PreloadWeaponBlueprints = function(self, reason)
  if reasons[reason] then
    return true
  end
  local bShouldPreload = table.isempty(reasons)
  reasons[reason] = true
  loginfo("[WeaponBlueprints]PreloadWeaponBlueprints", bShouldPreload, reason)
  if bShouldPreload then
    loginfo("[WeaponBlueprints]TryPreloadWeaponConstAssets")
    UWeaponSystem.Get(GetWorld()):TryPreloadWeaponConstAssets()
  end
end

-- Original source @IrisSafeHouseModule.lua, lines 884-897.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:ReleaseWeaponBlueprints]
IrisSafeHouseModule.ReleaseWeaponBlueprints = function(self, reason)
  if not reasons[reason] then
    return false
  end
  reasons[reason] = nil
  local bShouldRelease = table.isempty(reasons)
  local bGlobalShouldRelease = UKismetSystemLibrary.GetConsoleVariableIntValue("Weapon.Preload.PreloadWeaponConfigAssetSetting") ~= 0
  loginfo("[WeaponBlueprints]ReleaseWeaponBlueprints", bShouldRelease, bGlobalShouldRelease, reason)
  if bShouldRelease and bGlobalShouldRelease then
    loginfo("[WeaponBlueprints]ReleasePreloadWeaponConstAssets")
    UWeaponSystem.Get(GetWorld()):ReleasePreloadWeaponConstAssets()
  end
end

-- Original source @IrisSafeHouseModule.lua, lines 903-905.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:EnableMatchClientCheck]
IrisSafeHouseModule.EnableMatchClientCheck = function(self, bEnable)
  self.Field:EnableMatchClientCheck(bEnable)
end

-- Original source @IrisSafeHouseModule.lua, lines 908-910.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:GetEnableMatchClientCheck]
IrisSafeHouseModule.GetEnableMatchClientCheck = function(self)
  return self.Field:GetEnableMatchClientCheck()
end

-- Original source @IrisSafeHouseModule.lua, lines 912-914.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:SetNextJumpToBlackSiteUIIdx]
IrisSafeHouseModule.SetNextJumpToBlackSiteUIIdx = function(self, idx)
  self.Field.nextJumpToBlackSiteUIIdx = idx
end

-- Original source @IrisSafeHouseModule.lua, lines 916-948.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:PreloadModeHallImage]
IrisSafeHouseModule.PreloadModeHallImage = function(self)
  loginfo("[IrisSafeHouseModule] PreloadModeHallImage")
  local gameConfig = Facade.TableManager:GetTable("ModeHallGameConfig")
  for key, value in pairs(gameConfig) do
    if value.IsActivityMode then
      if value.IsActivityOpen then
        local imagePath = value.ImagePath
        local imageAssetCache = Facade.UIManager.stubUIImageRes:TryGetResByPath(imagePath)
        if imageAssetCache == nil or not isvalid(imageAssetCache) then
          local function fOnImageLoadFinished(mapPath2ResIns)
            local _, asset = next(mapPath2ResIns)
            
            if not asset or isvalid(asset) then
            end
          end
          
          Facade.ResourceManager:AsyncLoadResource(Facade.UIManager.stubUIImageRes, imagePath, fOnImageLoadFinished)
        end
      end
    elseif value.MatchModeID == MatchGameMode.WorldGameMode then
      local imagePath = value.ImagePath
      local imageAssetCache = Facade.UIManager.stubUIImageRes:TryGetResByPath(imagePath)
      if imageAssetCache == nil or not isvalid(imageAssetCache) then
        local function fOnImageLoadFinished(mapPath2ResIns)
          local _, asset = next(mapPath2ResIns)
          
          if not asset or isvalid(asset) then
          end
        end
        
        Facade.ResourceManager:AsyncLoadResource(Facade.UIManager.stubUIImageRes, imagePath, fOnImageLoadFinished)
      end
    end
  end
end

-- Original source @IrisSafeHouseModule.lua, lines 950-953.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:CheckItemCantTaken]
IrisSafeHouseModule.CheckItemCantTaken = function(self, item)
  local IrisSafeHousePrepareLogic = require("DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic")
  return IrisSafeHousePrepareLogic.CheckItemCantTaken(item)
end

-- Original source @IrisSafeHouseModule.lua, lines 955-957.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:LockOrUnLockLeave3DSafeHouseBtnClick]
IrisSafeHouseModule.LockOrUnLockLeave3DSafeHouseBtnClick = function(self, bLock)
  self.Field:LockOrUnLockLeave3DSafeHouseBtnClick(bLock)
end

-- Original source @IrisSafeHouseModule.lua, lines 959-962.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:GetSecurityDeposit]
IrisSafeHouseModule.GetSecurityDeposit = function(self)
  local IrisSafeHousePrepareLogic = require("DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic")
  return IrisSafeHousePrepareLogic.GetSecurityDeposit()
end

-- Original source @IrisSafeHouseModule.lua, lines 964-966.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule][string:Unload3DSafeHouse]
IrisSafeHouseModule.Unload3DSafeHouse = function(self)
  IrisSafeHouseSubStageLogic._UnloadSafeHouseConfig()
end

return IrisSafeHouseModule
