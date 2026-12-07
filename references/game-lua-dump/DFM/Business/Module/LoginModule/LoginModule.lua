-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LoginModule.LoginModule
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LoginModule = {}

-- Original source =?, lines 24-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:OnInitModule].<upvalue:(*no name)>
LoginModule.OnInitModule = function(...)
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "[LoginModule]"
  L2_1 = ...
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 28-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:OnGameFlowChangeLeave]
LoginModule.OnGameFlowChangeLeave = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = EGameFlowStageType
  L2_1 = L2_1.Login
  if A1_1 == L2_1 then
    L2_1 = _UPVALUE1_.RemoveLoginListeners
    L2_1()
    L2_1 = Server
    L2_1 = L2_1.SDKInfoServer
    L3_1 = L2_1
    L2_1 = L2_1.GetOpenIdStr
    L2_1 = L2_1(L3_1)
    L3_1 = _UPVALUE2_.ReportGameLaunchStep
    L4_1 = _UPVALUE3_.EGameLaunchOutOfLoginStepName
    L4_1 = L4_1.Loading_LoginToModeHall_Start
    L5_1 = L2_1
    L6_1 = true
    L7_1 = ""
    L3_1(L4_1, L5_1, L6_1, L7_1)
  end
  L2_1 = EGameFlowStageType
  L2_1 = L2_1.LoginToModeHall
  if A1_1 == L2_1 then
    L2_1 = Server
    L2_1 = L2_1.SDKInfoServer
    L3_1 = L2_1
    L2_1 = L2_1.GetOpenIdStr
    L2_1 = L2_1(L3_1)
    L3_1 = _UPVALUE2_.ReportGameLaunchStep
    L4_1 = _UPVALUE3_.EGameLaunchOutOfLoginStepName
    L4_1 = L4_1.Loading_LoginToModeHall_End
    L5_1 = L2_1
    L6_1 = true
    L7_1 = ""
    L3_1(L4_1, L5_1, L6_1, L7_1)
  end
end

-- Original source =?, lines 43-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:OnGameFlowChangeEnter]
LoginModule.OnGameFlowChangeEnter = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L2_1 = _ENV
  L3_1 = "LoginModule:OnGameFlowChangeEnter"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_.IsPS5Family
  L2_1 = L2_1()
  if L2_1 then
    L2_1 = _UPVALUE2_.Get
    L3_1 = _UPVALUE1_.GetGameInstance
    L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1 = L3_1()
    L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1)
    L3_1 = _UPVALUE1_.EGameFlowStageType
    L3_1 = L3_1.Login
    if A1_1 == L3_1 then
      L4_1 = L2_1
      L3_1 = L2_1.SetUsingPlatformPremiumFeatures
      L5_1 = _UPVALUE1_.EPlatformPremiumFeaturesType
      L5_1 = L5_1.RealtimeMultiplay
      L6_1 = false
      L3_1(L4_1, L5_1, L6_1)
    else
      L3_1 = _UPVALUE1_.EGameFlowStageType
      L3_1 = L3_1.ModeHall
      if A1_1 ~= L3_1 then
        L3_1 = _UPVALUE1_.EGameFlowStageType
        L3_1 = L3_1.Intro
        if A1_1 ~= L3_1 then
          goto lbl_49
        end
      end
      L3_1 = _UPVALUE1_.Server
      L3_1 = L3_1.TeamServer
      L4_1 = L3_1
      L3_1 = L3_1.IsInTeam
      L3_1 = L3_1(L4_1)
      if L3_1 then
        L3_1 = _UPVALUE1_.Server
        L3_1 = L3_1.TeamServer
        L4_1 = L3_1
        L3_1 = L3_1.GetTeamNum
        L3_1 = L3_1(L4_1)
        if not (L3_1 < 2) then
          goto lbl_128
        end
      end
      L4_1 = L2_1
      L3_1 = L2_1.SetUsingPlatformPremiumFeatures
      L5_1 = _UPVALUE1_.EPlatformPremiumFeaturesType
      L5_1 = L5_1.RealtimeMultiplay
      L6_1 = false
      L3_1(L4_1, L5_1, L6_1)
      goto lbl_128
      ::lbl_49::
      L3_1 = _UPVALUE1_.EGameFlowStageType
      L3_1 = L3_1.Game
      if A1_1 == L3_1 then
        L3_1 = false
        L4_1 = _UPVALUE1_.import
        L5_1 = "DFMIrisEnterSubsystem"
        L4_1 = L4_1(L5_1)
        L5_1 = L4_1.Get
        L6_1 = _UPVALUE1_.GetWorld
        L6_1, L7_1, L8_1, L9_1 = L6_1()
        L5_1 = L5_1(L6_1, L7_1, L8_1, L9_1)
        if L5_1 then
          L3_1 = L5_1.IsTutorial
        end
        if not L3_1 then
          L7_1 = L2_1
          L6_1 = L2_1.SetUsingPlatformPremiumFeatures
          L8_1 = _UPVALUE1_.EPlatformPremiumFeaturesType
          L8_1 = L8_1.RealtimeMultiplay
          L9_1 = true
          L6_1(L7_1, L8_1, L9_1)
        end
      else
        L3_1 = _UPVALUE1_.Facade
        L3_1 = L3_1.GameFlowManager
        L4_1 = L3_1
        L3_1 = L3_1.CheckMainFlowSOL
        L5_1 = A1_1
        L3_1 = L3_1(L4_1, L5_1)
        if not L3_1 then
          L3_1 = _UPVALUE1_.EGameFlowStageType
          L3_1 = L3_1.Lobby
          if A1_1 ~= L3_1 then
            goto lbl_114
          end
        end
        L3_1 = _UPVALUE1_.Server
        L3_1 = L3_1.TeamServer
        L4_1 = L3_1
        L3_1 = L3_1.IsInTeam
        L3_1 = L3_1(L4_1)
        if L3_1 then
          L3_1 = _UPVALUE1_.Server
          L3_1 = L3_1.TeamServer
          L4_1 = L3_1
          L3_1 = L3_1.GetTeamNum
          L3_1 = L3_1(L4_1)
          if 1 < L3_1 then
            L4_1 = L2_1
            L3_1 = L2_1.SetUsingPlatformPremiumFeatures
            L5_1 = _UPVALUE1_.EPlatformPremiumFeaturesType
            L5_1 = L5_1.RealtimeMultiplay
            L6_1 = true
            L3_1(L4_1, L5_1, L6_1)
        end
        else
          L4_1 = L2_1
          L3_1 = L2_1.SetUsingPlatformPremiumFeatures
          L5_1 = _UPVALUE1_.EPlatformPremiumFeaturesType
          L5_1 = L5_1.RealtimeMultiplay
          L6_1 = false
          L3_1(L4_1, L5_1, L6_1)
        end
        L4_1 = L2_1
        L3_1 = L2_1.SetUsingPlatformPremiumFeatures
        L5_1 = _UPVALUE1_.EPlatformPremiumFeaturesType
        L5_1 = L5_1.CrossPlatform
        L6_1 = _UPVALUE1_.Server
        L6_1 = L6_1.PlatformPrivilegeServer
        L6_1 = L6_1.hasCrossPlayPrivilege
        L3_1(L4_1, L5_1, L6_1)
        goto lbl_128
        ::lbl_114::
        L3_1 = _UPVALUE1_.EGameFlowStageType
        L3_1 = L3_1.LobbyBHD
        if A1_1 == L3_1 then
          L4_1 = L2_1
          L3_1 = L2_1.SetUsingPlatformPremiumFeatures
          L5_1 = _UPVALUE1_.EPlatformPremiumFeaturesType
          L5_1 = L5_1.RealtimeMultiplay
          L6_1 = false
          L3_1(L4_1, L5_1, L6_1)
          L4_1 = L2_1
          L3_1 = L2_1.SetUsingPlatformPremiumFeatures
          L5_1 = _UPVALUE1_.EPlatformPremiumFeaturesType
          L5_1 = L5_1.CrossPlatform
          L6_1 = false
          L3_1(L4_1, L5_1, L6_1)
        end
      end
    end
  end
  ::lbl_128::
  L2_1 = _UPVALUE1_.EGameFlowStageType
  L2_1 = L2_1.Login
  if A1_1 == L2_1 then
    L2_1 = _UPVALUE3_.AddLoginListeners
    L2_1()
    L2_1 = _UPVALUE1_.LoginUtil
    L2_1 = L2_1.GetClientInfoStr
    L2_1 = L2_1()
    L3_1 = _UPVALUE1_.logkey
    L4_1 = L2_1
    L3_1(L4_1)
    L3_1 = _UPVALUE4_.BuildRandomKey
    L3_1 = L3_1()
    L4_1 = _UPVALUE1_.Module
    L4_1 = L4_1.Login
    L4_1 = L4_1.Field
    L5_1 = L4_1
    L4_1 = L4_1.SetRandomKey
    L6_1 = L3_1
    L4_1(L5_1, L6_1)
  end
  L2_1 = _UPVALUE1_.EGameFlowStageType
  L2_1 = L2_1.ModeHall
  if A1_1 ~= L2_1 then
    L2_1 = _UPVALUE1_.EGameFlowStageType
    L2_1 = L2_1.LobbyBHD
    if A1_1 ~= L2_1 then
      goto lbl_173
    end
  end
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.LocalizeServer
  L3_1 = L2_1
  L2_1 = L2_1.FetchServerData
  L2_1(L3_1)
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.LogUploadServer
  L3_1 = L2_1
  L2_1 = L2_1.OnUploadCodeUsageTrack
  L2_1(L3_1)

  function L2_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2
    L0_2 = _UPVALUE0_.CreateCallBack
    
    function L1_2(A0_3, A1_3)
      local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
      L2_3 = _UPVALUE0_
      L3_3 = "LoginModule:fURLCallbackIns, lastUrl:"
      L4_3 = A1_3
      L2_3(L3_3, L4_3)
      L2_3 = _UPVALUE1_.import
      L3_3 = "DFMGameLogin"
      L2_3 = L2_3(L3_3)
      L3_3 = L2_3.Get
      L4_3 = _UPVALUE1_.GetGameInstance
      L4_3, L5_3, L6_3, L7_3 = L4_3()
      L3_3 = L3_3(L4_3, L5_3, L6_3, L7_3)
      if L3_3 then
        L5_3 = L3_3
        L4_3 = L3_3.GetHandleGameCenter
        L4_3 = L4_3(L5_3)
        if L4_3 then
          L4_3 = _UPVALUE1_.Server
          L4_3 = L4_3.SDKInfoServer
          L5_3 = L4_3
          L4_3 = L4_3.SetLaunchForm
          L6_3 = A1_3
          L4_3(L5_3, L6_3)
          L4_3 = _UPVALUE1_.Server
          L4_3 = L4_3.SDKInfoServer
          L5_3 = L4_3
          L4_3 = L4_3.GetLaunchChannelId
          L4_3 = L4_3(L5_3)
          L5_3 = _UPVALUE1_.Server
          L5_3 = L5_3.AccountServer
          L6_3 = L5_3
          L5_3 = L5_3.ReportAccountLaunchId
          L7_3 = L4_3
          L5_3(L6_3, L7_3)
          L5_3 = _UPVALUE1_.Server
          L5_3 = L5_3.SDKInfoServer
          L6_3 = L5_3
          L5_3 = L5_3.SetLaunchForm
          L7_3 = 0
          L5_3(L6_3, L7_3)
        end
      end
      L4_3 = _UPVALUE1_.Module
      L4_3 = L4_3.Team
      L5_3 = L4_3
      L4_3 = L4_3.JoinTeamFromMiniProgram
      L6_3 = A1_3
      return L4_3(L5_3, L6_3)
    end
    
    L2_2 = A0_1
    L0_2 = L0_2(L1_2, L2_2)
    L1_2 = _UPVALUE0_.Module
    L1_2 = L1_2.DeepLink
    L2_2 = L1_2
    L1_2 = L1_2.AddDeepLinkCallback
    L3_2 = L0_2
    L1_2(L2_2, L3_2)
    L1_2 = _UPVALUE0_.Server
    L1_2 = L1_2.AccountServer
    L2_2 = L1_2
    L1_2 = L1_2.IsPlayerInGame
    L1_2 = L1_2(L2_2)
    L2_2 = _UPVALUE3_
    L3_2 = "LoginModule:OnGameFlowChangeEnter, 模式大厅判断是否还在局内"
    L4_2 = L1_2
    L2_2(L3_2, L4_2)
    
    function L2_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
      L0_3 = _UPVALUE0_.IsConsole
      L0_3 = L0_3()
      if L0_3 then
        L0_3 = _UPVALUE0_.Server
        L0_3 = L0_3.PlatformPrivilegeServer
        L1_3 = L0_3
        L0_3 = L0_3.FetchPlatformPrivileges
        L2_3 = false
        L0_3(L1_3, L2_3)
        L0_3 = _UPVALUE0_.import
        L1_3 = "DFMOnlineSessionManager"
        L0_3 = L0_3(L1_3)
        L1_3 = L0_3.Get
        L2_3 = _UPVALUE0_.GetWorld
        L2_3, L3_3, L4_3, L5_3, L6_3, L7_3 = L2_3()
        L1_3 = L1_3(L2_3, L3_3, L4_3, L5_3, L6_3, L7_3)
        if L1_3 then
          L3_3 = L1_3
          L2_3 = L1_3.OnPlatformPrivilegesCheckCompleted
          L2_3(L3_3)
        end
      end
      L0_3 = _UPVALUE1_
      if L0_3 then
        L0_3 = _UPVALUE0_.Module
        L0_3 = L0_3.Reconnect
        L1_3 = L0_3
        L0_3 = L0_3.OpenReconnectPanel
        L0_3(L1_3)
      else
        L0_3 = _UPVALUE0_.Server
        L0_3 = L0_3.AccountServer
        L1_3 = L0_3
        L0_3 = L0_3.IsInTeam
        L0_3 = L0_3(L1_3)
        if L0_3 then
          L0_3 = _UPVALUE0_.Server
          L0_3 = L0_3.TeamServer
          L0_3 = L0_3.Events
          L0_3 = L0_3.evtTeamInfosUpdated
          L1_3 = L0_3
          L0_3 = L0_3.AddListener
          L2_3 = _UPVALUE2_._OnTeamInfoUpdated
          L0_3(L1_3, L2_3)
        else
          L0_3 = _UPVALUE0_.Server
          L0_3 = L0_3.AccountServer
          L1_3 = L0_3
          L0_3 = L0_3.IsInPickHeroStage
          L0_3 = L0_3(L1_3)
          if L0_3 then
            L0_3 = _UPVALUE3_
            L1_3 = "LoginModule:OnGameFlowChangeEnter, IsInPickHeroStage true"
            L0_3(L1_3)
            L0_3 = _UPVALUE0_.Server
            L0_3 = L0_3.MatchServer
            L1_3 = L0_3
            L0_3 = L0_3.GetMatchModeInfo
            L0_3 = L0_3(L1_3)
            L1_3 = nil
            L2_3 = _UPVALUE0_.table
            L2_3 = L2_3.isempty
            L3_3 = L0_3
            L2_3 = L2_3(L3_3)
            if not L2_3 then
              L2_3 = _UPVALUE3_
              L3_3 = "LoginModule:OnGameFlowChangeEnter matchModeInfo game_mode:"
              L4_3 = L0_3.game_mode
              L2_3(L3_3, L4_3)
              L1_3 = L0_3.game_mode
            else
              L2_3 = _UPVALUE4_
              L3_3 = "LoginModule:OnGameFlowChangeEnter no matchModeInfo"
              L2_3(L3_3)
            end
            L2_3 = _UPVALUE0_.MatchGameMode
            L2_3 = L2_3.WorldGameMode
            if L1_3 == L2_3 then
              L2_3 = _UPVALUE0_.Module
              L2_3 = L2_3.IrisSafeHouse
              L2_3 = L2_3.Config
              L2_3 = L2_3.flowEvtToEnterSafeHouse
              L3_3 = L2_3
              L2_3 = L2_3.Invoke
              L4_3 = ""
              L5_3 = ""
              L6_3 = "TransitionLobby"
              L7_3 = _UPVALUE0_.EGPLoadingDestination
              L7_3 = L7_3.EGPLD_SOLHall
              L2_3(L3_3, L4_3, L5_3, L6_3, L7_3)
            else
              L2_3 = _UPVALUE0_.MatchGameMode
              L2_3 = L2_3.TDMGameMode
              if L1_3 == L2_3 then
                L2_3 = _UPVALUE0_.Module
                L2_3 = L2_3.IrisSafeHouse
                L2_3 = L2_3.Config
                L2_3 = L2_3.flowEvtToEnterLobby
                L3_3 = L2_3
                L2_3 = L2_3.Invoke
                L4_3 = ""
                L5_3 = ""
                L6_3 = "TransitionLobby"
                L7_3 = _UPVALUE0_.EGPLoadingDestination
                L7_3 = L7_3.EGPLD_BattlefieldHall
                L2_3(L3_3, L4_3, L5_3, L6_3, L7_3)
              else
                L2_3 = _UPVALUE0_.MatchGameMode
                L2_3 = L2_3.BlackHawkDown
                if L1_3 == L2_3 then
                  L2_3 = _UPVALUE0_.Module
                  L2_3 = L2_3.IrisSafeHouse
                  L2_3 = L2_3.Config
                  L2_3 = L2_3.flowEvtToEnterLobbyBHD
                  L3_3 = L2_3
                  L2_3 = L2_3.Invoke
                  L4_3 = "LobbyBHD"
                  L5_3 = _UPVALUE0_.GGameLevelUrl
                  L5_3 = L5_3.LobbyBHD
                  L6_3 = "Loading2BHD"
                  L7_3 = _UPVALUE0_.EGPLoadingDestination
                  L7_3 = L7_3.EGPLD_MainHall
                  L2_3(L3_3, L4_3, L5_3, L6_3, L7_3)
                else
                  L2_3 = _UPVALUE0_.Module
                  L2_3 = L2_3.IrisSafeHouse
                  L2_3 = L2_3.Config
                  L2_3 = L2_3.flowEvtToEnterSafeHouse
                  L3_3 = L2_3
                  L2_3 = L2_3.Invoke
                  L4_3 = ""
                  L5_3 = ""
                  L6_3 = "TransitionLobby"
                  L7_3 = _UPVALUE0_.EGPLoadingDestination
                  L7_3 = L7_3.EGPLD_SOLHall
                  L2_3(L3_3, L4_3, L5_3, L6_3, L7_3)
                end
              end
            end
          else
            L0_3 = _UPVALUE0_.Module
            L0_3 = L0_3.Team
            L1_3 = L0_3
            L0_3 = L0_3.JoinTeamFromMiniProgram
            L0_3(L1_3)
          end
        end
      end
    end
    
    L3_2 = _UPVALUE0_.IsConsole
    L3_2 = L3_2()
    if L3_2 then
      L3_2 = A0_1.Field
      L3_2 = L3_2.bHasCheckedPlatformMultiplayerPrivilege
      if L3_2 == false then
        L3_2 = L2_2
        L3_2()
        L3_2 = A0_1
        L4_2 = L3_2
        L3_2 = L3_2.CheckPlatformMultiplayerPrivilege
        
        function L5_2()
          local L0_3, L1_3
        end
        
        L3_2(L4_2, L5_2)
    end
    else
      L3_2 = L2_2
      L3_2()
    end
  end

  L3_1 = _UPVALUE1_.Module
  L3_1 = L3_1.Login
  L4_1 = L3_1
  L3_1 = L3_1.GetStateInfo
  L5_1 = L2_1
  L3_1(L4_1, L5_1)
  L3_1 = _UPVALUE4_.BindFirstLoginReward
  L3_1()
  goto lbl_195
  ::lbl_173::
  L2_1 = _UPVALUE1_.EGameFlowStageType
  L2_1 = L2_1.GameToSafeHouse
  if A1_1 ~= L2_1 then
    L2_1 = _UPVALUE1_.EGameFlowStageType
    L2_1 = L2_1.GameToLobby
    if A1_1 ~= L2_1 then
      L2_1 = _UPVALUE1_.EGameFlowStageType
      L2_1 = L2_1.GameToLobbySOLChallenge
      if A1_1 ~= L2_1 then
        goto lbl_195
      end
    end
  end
  L2_1 = _UPVALUE5_
  L3_1 = "Refresh Token now"
  L2_1(L3_1)
  L2_1 = _UPVALUE1_.Module
  L2_1 = L2_1.Login
  L2_1 = L2_1.Config
  L2_1 = L2_1.Events
  L2_1 = L2_1.evtOnRefreshToken
  L3_1 = L2_1
  L2_1 = L2_1.Invoke
  L2_1(L3_1)
  ::lbl_195::
end

-- Original source =?, lines 174-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:OnInitModule]
LoginModule.OnInitModule__L174_193 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = _ENV
  L2_1 = "LoginModule:OnInitModule"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.AddListeners
  L1_1()
  L1_1 = _UPVALUE2_.BindCallbacks
  L1_1()
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = _UPVALUE3_.Server
  L3_1 = L3_1.HopeServer
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtOpenUrl
  L4_1 = A0_1.OpenUrl
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = _UPVALUE3_.Server
  L3_1 = L3_1.HopeServer
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtShowHopePanel
  L4_1 = A0_1.delayCreateHopePanelUI
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = _UPVALUE3_.Server
  L3_1 = L3_1.HopeServer
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtBackToLogin
  L4_1 = A0_1.BackToLogin
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = _UPVALUE3_.Server
  L3_1 = L3_1.SDKInfoServer
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtServerAddrNotfound
  L4_1 = A0_1.OnServerAddrNotfound
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = _UPVALUE3_.DFMGlobalEvents
  L3_1 = L3_1.evtWorldCleanUp
  L4_1 = A0_1.WorldCleanUp
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = _UPVALUE3_.Server
  L3_1 = L3_1.HopeServer
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtRequestAppStoreWindow
  L4_1 = A0_1.SetOpenAppStoreFlag
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = _UPVALUE3_.Server
  L3_1 = L3_1.AccountServer
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtCheckParentControl
  L4_1 = A0_1.CheckParentControl
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = _UPVALUE3_.Facade
  L3_1 = L3_1.ProtoManager
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtOnStartReconnected
  L4_1 = A0_1.UpdateLoginInfo
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.PreloadWaitView
  L1_1(L2_1)
  L1_1 = _UPVALUE4_
  if L1_1 then
    L1_1 = _UPVALUE3_.GetGameInstance
    L1_1 = L1_1()
    L2_1 = _UPVALUE4_.Get
    L3_1 = L1_1
    L2_1 = L2_1(L3_1)
    L2_1 = L2_1.OnCultureChanged
    L3_1 = L2_1
    L2_1 = L2_1.Add
    L4_1 = A0_1._OnCultureChanged
    L5_1 = A0_1
    L2_1(L3_1, L4_1, L5_1)
  end
end

-- Original source =?, lines 195-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:OnDestroyModule]
LoginModule.OnDestroyModule = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = _ENV
  L2_1 = "LoginModule:OnDestroyModule"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.RemoveListens
  L1_1()
  L2_1 = A0_1
  L1_1 = A0_1.RemoveAllLuaEvent
  L1_1(L2_1)
  L1_1 = _UPVALUE2_.UnbindCallbacks
  L1_1()
  L1_1 = _UPVALUE3_
  if L1_1 then
    L1_1 = _UPVALUE4_.GetGameInstance
    L1_1 = L1_1()
    L2_1 = _UPVALUE3_.Get
    L3_1 = L1_1
    L2_1 = L2_1(L3_1)
    L2_1 = L2_1.OnCultureChanged
    L3_1 = L2_1
    L2_1 = L2_1.Remove
    L4_1 = A0_1._OnCultureChanged
    L5_1 = A0_1
    L2_1(L3_1, L4_1, L5_1)
  end
end

-- Original source =?, lines 228-231.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:SwitchUser]
LoginModule.SwitchUser = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = "LoginModule:SwitchUser"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_.CallGameLoginFunc
  L3_1 = "SwitchUser"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 233-237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:AutoLogin]
LoginModule.AutoLogin = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = "LoginModule:AutoLogin"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L3_1 = A0_1
  L2_1 = A0_1.PreloadWaitView
  L2_1(L3_1)
  L2_1 = _UPVALUE1_.CallGameLoginFunc
  L3_1 = "AutoLogin"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 239-243.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:GameAutoLogin]
LoginModule.GameAutoLogin = function(A0_1)
  local L1_1, L2_1
  L2_1 = A0_1
  L1_1 = A0_1.PreloadWaitView
  L1_1(L2_1)
  L1_1 = _ENV
  L2_1 = "LoginModule:GameAutoLogin"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.GameAutoLogin
  L1_1()
end

-- Original source =?, lines 245-247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:SetLIUIRoot]
LoginModule.SetLIUIRoot = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = SetLIUIRoot
  L3_1 = A1_1
  L2_1(L3_1)
end

-- Original source =?, lines 249-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:OpenLILoginPanel]
LoginModule.OpenLILoginPanel = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = "LoginModule:OpenLILoginPanel"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.CallGameLoginFunc
  L2_1 = "OpenLILoginPanel"
  L1_1(L2_1)
end

-- Original source =?, lines 255-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:LoginChannelWithLIPass]
LoginModule.LoginChannelWithLIPass = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = "LoginModule:LoginChannelWithLIPass"
  L2_1(L3_1)
  L2_1 = _UPVALUE1_.CallGameLoginFunc
  L3_1 = "LoginChannelWithLIPass"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 260-263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:BindChannelWithLIPassQueryInfo]
LoginModule.BindChannelWithLIPassQueryInfo = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = "LoginModule:BindChannelWithLIPassQueryInfo"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.CallGameLoginFunc
  L2_1 = "BindChannelWithLIPassQueryInfo"
  L1_1(L2_1)
end

-- Original source =?, lines 266-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:OpenLIAccountCenter]
LoginModule.OpenLIAccountCenter = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = "LoginModule:OpenLIAccountCenter"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.CallGameLoginFunc
  L2_1 = "OpenLIAccountCenter"
  L1_1(L2_1)
end

-- Original source =?, lines 271-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:ResetGuest]
LoginModule.ResetGuest = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = "LoginModule:ResetGuest"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.CallGameLoginFunc
  L2_1 = "ResetGuest"
  L1_1(L2_1)
end

-- Original source =?, lines 276-279.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:LoginWithConfirmCode]
LoginModule.LoginWithConfirmCode = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = "LoginModule:LoginWithConfirmCode"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.CallGameLoginFunc
  L2_1 = "LoginWithConfirmCode"
  L1_1(L2_1)
end

-- Original source =?, lines 281-286.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:Logout]
LoginModule.Logout = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = "LoginModule:Logout"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.Login
  L1_1 = L1_1.Config
  L1_1 = L1_1.Events
  L1_1 = L1_1.evtOnPreLogOut
  L2_1 = L1_1
  L1_1 = L1_1.Invoke
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1.SendModeHallLogOnQuit
  L1_1(L2_1)
  L1_1 = _UPVALUE2_.CallGameLogoutFunc
  L2_1 = "Logout"
  L1_1(L2_1)
end

-- Original source =?, lines 289-299.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:SendModeHallLogOnQuit]
LoginModule.SendModeHallLogOnQuit = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = GetModeHallTimespan
  L1_1 = L1_1()
  if L1_1 ~= 0 then
    L2_1 = SetModeHallEnterGameMode
    L3_1 = 0
    L2_1(L3_1)
    L2_1 = SetModeHallDeviceArea
    L3_1 = _UPVALUE1_.Module
    L3_1 = L3_1.LitePackage
    L4_1 = L3_1
    L3_1 = L3_1.GetDeviceRegionCode
    L3_1, L4_1 = L3_1(L4_1)
    L2_1(L3_1, L4_1)
    L2_1 = _UPVALUE1_.Facade
    L2_1 = L2_1.ClockManager
    L3_1 = L2_1
    L2_1 = L2_1.GetLocalTimestamp
    L2_1 = L2_1(L3_1)
    L3_1 = DoSendModeHallLog
    L4_1 = L2_1
    L3_1(L4_1)
    L3_1 = SetModeHallTimespan
    L4_1 = 0
    L3_1(L4_1)
  end
end

-- Original source =?, lines 306-316.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:OpenUrl]
LoginModule.OpenUrl = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = "LoginModule:OpenUrl"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_.CallGameToolsFunc
  L3_1 = "OpenURL"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L2_1 = false
  if L2_1 then
    L2_1 = _UPVALUE2_.import
    L3_1 = "DFMGameBrowser"
    L2_1 = L2_1(L3_1)
    if L2_1 then
      L3_1 = L2_1.OpenGreenUrl
      if L3_1 then
        L3_1 = L2_1.OpenGreenUrl
        L4_1 = A1_1
        L3_1(L4_1)
      end
    end
  end
end

-- Original source =?, lines 318-328.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:WorldCleanUp]
LoginModule.WorldCleanUp = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = _ENV
  L2_1 = "LoginModule:WorldCleanUp"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.Login
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetStackUI
  L1_1 = L1_1(L2_1)
  L2_1 = _UPVALUE1_.ipairs
  L3_1 = L1_1
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    if L6_1 then
      L7_1 = _UPVALUE1_.Facade
      L7_1 = L7_1.UIManager
      L8_1 = L7_1
      L7_1 = L7_1.CloseUIByHandle
      L9_1 = L6_1
      L7_1(L8_1, L9_1)
    end
  end
  L2_1 = _UPVALUE1_.Module
  L2_1 = L2_1.Login
  L2_1 = L2_1.Field
  L3_1 = L2_1
  L2_1 = L2_1.ClearStackUI
  L2_1(L3_1)
end

-- Original source =?, lines 331-338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:CheckStateInfoBeSet]
LoginModule.CheckStateInfoBeSet = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = Server
  L1_1 = L1_1.AccountServer
  L2_1 = L1_1
  L1_1 = L1_1.IsPlayerInGame
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = _UPVALUE1_
    L2_1 = "LoginModule:CheckStateInfo"
    L3_1 = true
    L1_1(L2_1, L3_1)
    L1_1 = true
    return L1_1
  else
    L1_1 = false
    return L1_1
  end
end

-- Original source =?, lines 341-343.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:GetStateInfo]
LoginModule.GetStateInfo = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1
  L3_1 = Server
  L3_1 = L3_1.AccountServer
  L4_1 = L3_1
  L3_1 = L3_1.GetStateInfo
  L5_1 = A1_1
  L6_1 = A2_1
  L3_1(L4_1, L5_1, L6_1)
end

-- Original source =?, lines 345-351.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:ShowMainPanel]
LoginModule.ShowMainPanel = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = ResetPlayerState
  L1_1()
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.UIManager
  L2_1 = L1_1
  L1_1 = L1_1.AsyncShowUI
  L3_1 = _UPVALUE1_.UIName2ID
  L3_1 = L3_1.LoginInterface
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = _UPVALUE1_.Module
  L2_1 = L2_1.Login
  L2_1 = L2_1.Field
  L3_1 = L2_1
  L2_1 = L2_1.AddStackUI
  L4_1 = L1_1
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_.trycall
  L3_1 = _UPVALUE1_.require
  L4_1 = "DFM.YxFramework.Util.ApmUtil"
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_.ApmUtil
  L2_1 = L2_1.GetDeviceLevel
  L2_1()
end

-- Original source =?, lines 355-357.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:ShowINTLPanel]
LoginModule.ShowINTLPanel = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = ShowINTLPanel
  L3_1 = A1_1
  L2_1(L3_1)
end

-- Original source =?, lines 366-368.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:HandleAutomationLoginMP]
LoginModule.HandleAutomationLoginMP = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1, A6_1)
  local L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  L7_1 = TestAutomationLogin
  L8_1 = A1_1
  L9_1 = A2_1
  L10_1 = A3_1
  L11_1 = _UPVALUE1_.MatchGameMode
  L11_1 = L11_1.TDMGameMode
  L12_1 = {}
  L13_1 = A4_1
  L14_1 = A5_1
  L12_1[1] = L13_1
  L12_1[2] = L14_1
  L13_1 = A6_1
  L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1)
end

-- Original source =?, lines 377-379.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:HandleAutomationLogin]
LoginModule.HandleAutomationLogin = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1, A6_1)
  local L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  L7_1 = TestAutomationLogin
  L8_1 = A1_1
  L9_1 = A2_1
  L10_1 = A3_1
  L11_1 = _UPVALUE1_.MatchGameMode
  L11_1 = L11_1.WorldGameMode
  L12_1 = {}
  L13_1 = A4_1
  L14_1 = A5_1
  L12_1[1] = L13_1
  L12_1[2] = L14_1
  L13_1 = A6_1
  L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1)
end

-- Original source =?, lines 392-394.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:FriendSendMessage]
LoginModule.FriendSendMessage = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1, A6_1, A7_1, A8_1)
  local L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
  L9_1 = FriendSendMessage
  L10_1 = A1_1
  L11_1 = A2_1
  L12_1 = A3_1
  L13_1 = A4_1
  L14_1 = A5_1
  L15_1 = A6_1
  L16_1 = A7_1
  L17_1 = A8_1
  L9_1(L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1)
end

-- Original source =?, lines 397-399.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:GetCurrentCulture]
LoginModule.GetCurrentCulture = function(A0_1)
  local L1_1
  L1_1 = GetCurrentCulture
  return L1_1()
end

-- Original source =?, lines 401-420.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:OnServerAddrNotfound]
LoginModule.OnServerAddrNotfound = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = Module
  L1_1 = L1_1.Login
  L1_1 = L1_1.Config
  L1_1 = L1_1.Loc
  L1_1 = L1_1.BackToLogin
  L2_1 = IsHD
  L2_1 = L2_1()
  if L2_1 then
    L2_1 = IsWeGameEnabled
    L2_1 = L2_1()
    if L2_1 then
      L2_1 = Module
      L2_1 = L2_1.Login
      L2_1 = L2_1.Config
      L2_1 = L2_1.Loc
      L1_1 = L2_1.ExitClient
    end
  end
  L2_1 = Module
  L2_1 = L2_1.CommonTips
  L3_1 = L2_1
  L2_1 = L2_1.ShowConfirmWindowWithSingleBtnAlwaysCallback
  L4_1 = Module
  L4_1 = L4_1.Login
  L4_1 = L4_1.Config
  L4_1 = L4_1.Loc
  L4_1 = L4_1.ServerInfoNotFound

  function L5_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
    L0_2 = IsHD
    L0_2 = L0_2()
    if L0_2 then
      L0_2 = IsWeGameEnabled
      L0_2 = L0_2()
      if L0_2 then
        L0_2 = import
        L1_2 = "KismetSystemLibrary"
        L0_2 = L0_2(L1_2)
        L1_2 = import
        L2_2 = "EQuitPreference"
        L1_2 = L1_2(L2_2)
        L2_2 = L0_2.QuitGame
        L3_2 = GetGameInstance
        L3_2 = L3_2()
        L4_2 = nil
        L5_2 = L1_2.Quit
        L6_2 = false
        L2_2(L3_2, L4_2, L5_2, L6_2)
    end
    else
      L0_2 = Module
      L0_2 = L0_2.Login
      L0_2 = L0_2.Config
      L0_2 = L0_2.Events
      L0_2 = L0_2.evtOnLoginFailed
      L1_2 = L0_2
      L0_2 = L0_2.Invoke
      L0_2(L1_2)
      L0_2 = A0_1
      L1_2 = L0_2
      L0_2 = L0_2.BackToLogin
      L0_2(L1_2)
    end
  end

  L6_1 = L1_1
  L2_1(L3_1, L4_1, L5_1, L6_1)
end

-- Original source =?, lines 422-435.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:delayCreateHopePanelUI]
LoginModule.delayCreateHopePanelUI = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1

  function L4_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2
    L0_2 = _UPVALUE0_
    if L0_2 == 2 then
      L0_2 = Facade
      L0_2 = L0_2.ProtoManager
      L1_2 = L0_2
      L0_2 = L0_2.SetEnableReconnect
      L2_2 = false
      L0_2(L1_2, L2_2)
      L0_2 = CreateCallBack
      
      function L1_2()
        local L0_3, L1_3
        L0_3 = _UPVALUE0_._ReturnToLoginScene
        L0_3()
      end
      
      L2_2 = A0_1
      L0_2 = L0_2(L1_2, L2_2)
      L1_2 = Module
      L1_2 = L1_2.GCloudSDK
      L2_2 = L1_2
      L1_2 = L1_2.CreateHopeMainPanel
      L3_2 = _UPVALUE4_
      L4_2 = _UPVALUE5_
      L5_2 = L0_2
      L1_2(L2_2, L3_2, L4_2, L5_2)
    else
      L0_2 = Module
      L0_2 = L0_2.GCloudSDK
      L1_2 = L0_2
      L0_2 = L0_2.CreateHopeMainPanel
      L2_2 = _UPVALUE4_
      L3_2 = _UPVALUE5_
      L0_2(L1_2, L2_2, L3_2)
    end
  end

  L5_1 = Timer
  L5_1 = L5_1.DelayCall
  L6_1 = 0.1
  L7_1 = L4_1
  L5_1(L6_1, L7_1)
end

-- Original source =?, lines 437-439.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:GetTestAutoLoginMatch]
LoginModule.GetTestAutoLoginMatch = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetTestAutoLoginMatch
  return L1_1(L2_1)
end

-- Original source =?, lines 441-443.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:GetTestMatchId]
LoginModule.GetTestMatchId = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetTestMatchId
  return L1_1(L2_1)
end

-- Original source =?, lines 445-447.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:SetTestAutoLoginMatch]
LoginModule.SetTestAutoLoginMatch = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = A0_1.Field
  L3_1 = L2_1
  L2_1 = L2_1.SetTestAutoLoginMatch
  L4_1 = A1_1
  return L2_1(L3_1, L4_1)
end

-- Original source =?, lines 449-451.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:GetTestAutoLoginMatchGameMode]
LoginModule.GetTestAutoLoginMatchGameMode = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetTestAutoLoginMatchGameMode
  return L1_1(L2_1)
end

-- Original source =?, lines 453-455.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:GetTestAutoLoginParam]
LoginModule.GetTestAutoLoginParam = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetTestAutoLoginParam
  return L1_1(L2_1)
end

-- Original source =?, lines 458-508.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:BackToLogin]
LoginModule.BackToLogin = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = _ENV
  L3_1 = "LoginModule:BackToLogin"
  L2_1(L3_1)
  L2_1 = _UPVALUE1_.IsPS5Family
  L2_1 = L2_1()
  if L2_1 then
    L2_1 = _UPVALUE2_.Get
    L3_1 = _UPVALUE1_.GetGameInstance
    L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1 = L3_1()
    L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
    L4_1 = L2_1
    L3_1 = L2_1.SetUsingPlatformPremiumFeatures
    L5_1 = _UPVALUE1_.EPlatformPremiumFeaturesType
    L5_1 = L5_1.RealtimeMultiplay
    L6_1 = false
    L3_1(L4_1, L5_1, L6_1)
  end
  L2_1 = _UPVALUE1_.import
  L3_1 = "GameSDKManager"
  L2_1 = L2_1(L3_1)
  L3_1 = L2_1.GetGameIdcSelectorIns
  L4_1 = _UPVALUE1_.GetGameInstance
  L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1 = L4_1()
  L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
  if L3_1 then
  end
  L4_1 = _UPVALUE1_.Facade
  L4_1 = L4_1.ProtoManager
  L5_1 = L4_1
  L4_1 = L4_1.SetReconnectState
  L6_1 = false
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.Facade
  L4_1 = L4_1.ProtoManager
  L5_1 = L4_1
  L4_1 = L4_1.SetQuickReconnectState
  L6_1 = false
  L4_1(L5_1, L6_1)
  L4_1 = A0_1.Field
  L5_1 = L4_1
  L4_1 = L4_1.SetAutoLogin
  L6_1 = false
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.Server
  L4_1 = L4_1.SDKInfoServer
  L5_1 = L4_1
  L4_1 = L4_1.SetLastConnectChannelID
  L6_1 = 0
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.Server
  L4_1 = L4_1.SDKInfoServer
  L5_1 = L4_1
  L4_1 = L4_1.SetLastSubChannelID
  L6_1 = 0
  L4_1(L5_1, L6_1)
  L4_1 = A0_1.Field
  L5_1 = L4_1
  L4_1 = L4_1.SetServiceAgreeFlag
  L6_1 = false
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.Facade
  L4_1 = L4_1.ProtoManager
  L5_1 = L4_1
  L4_1 = L4_1.TryDisConnectServer
  L6_1 = true
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.Facade
  L4_1 = L4_1.ProtoManager
  L5_1 = L4_1
  L4_1 = L4_1.StopHeartbeatTimer
  L4_1(L5_1)
  L4_1 = _UPVALUE1_.Module
  L4_1 = L4_1.Tss
  L5_1 = L4_1
  L4_1 = L4_1.Logout
  L4_1(L5_1)
  L5_1 = A0_1
  L4_1 = A0_1.Logout
  L4_1(L5_1)
  L4_1 = _UPVALUE1_.import
  L5_1 = "DFMGameLoadingManager"
  L4_1 = L4_1(L5_1)
  L4_1 = L4_1.GetGameLoadingManager
  L5_1 = _UPVALUE1_.GetGameInstance
  L5_1, L6_1, L7_1, L8_1, L9_1, L10_1 = L5_1()
  L4_1 = L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
  if L4_1 then
    L5_1 = L4_1.IsLoading
    if L5_1 then
      if not A1_1 then
        L6_1 = L4_1
        L5_1 = L4_1.IsLoading
        L5_1 = L5_1(L6_1)
        if not L5_1 then
          goto lbl_90
        end
      end
      L6_1 = L4_1
      L5_1 = L4_1.BroadcastLoadingFailed2Login
      L5_1(L6_1)
      goto lbl_111
      ::lbl_90::
      L5_1 = A0_1.Config
      L5_1 = L5_1.flowEvtToEnterLogin
      L6_1 = L5_1
      L5_1 = L5_1.Invoke
      L7_1 = ""
      L8_1 = _UPVALUE1_.GGameLevelUrl
      L8_1 = L8_1.Login
      L9_1 = "Loading2Login"
      L10_1 = _UPVALUE1_.EGPLoadingDestination
      L10_1 = L10_1.EGPLD_Login
      L5_1(L6_1, L7_1, L8_1, L9_1, L10_1)
  end
  else
    L5_1 = A0_1.Config
    L5_1 = L5_1.flowEvtToEnterLogin
    L6_1 = L5_1
    L5_1 = L5_1.Invoke
    L7_1 = ""
    L8_1 = _UPVALUE1_.GGameLevelUrl
    L8_1 = L8_1.Login
    L9_1 = "Loading2Login"
    L10_1 = _UPVALUE1_.EGPLoadingDestination
    L10_1 = L10_1.EGPLD_Login
    L5_1(L6_1, L7_1, L8_1, L9_1, L10_1)
  end
  ::lbl_111::
  L5_1 = _UPVALUE1_.Facade
  L5_1 = L5_1.UIManager
  L6_1 = L5_1
  L5_1 = L5_1.GetLayerControllerByType
  L7_1 = _UPVALUE1_.EUILayer
  L7_1 = L7_1.HUD
  L5_1 = L5_1(L6_1, L7_1)
  if L5_1 then
    L7_1 = L5_1
    L6_1 = L5_1.Reset
    L6_1(L7_1)
  end
  L6_1 = _UPVALUE1_.Facade
  L6_1 = L6_1.ProtoManager
  L7_1 = L6_1
  L6_1 = L6_1.ClearWaitingProto
  L6_1(L7_1)
  L6_1 = _UPVALUE3_
  L7_1 = L6_1
  L6_1 = L6_1.CancelAll
  L6_1(L7_1)
end

-- Original source =?, lines 510-512.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:GetCurGuideStage]
LoginModule.GetCurGuideStage = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetCurGuideStage
  return L1_1(L2_1)
end

-- Original source =?, lines 514-525.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:ShowRegisterView]
LoginModule.ShowRegisterView = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = Server
  L2_1 = L2_1.AccountServer
  L3_1 = L2_1
  L2_1 = L2_1.GetPlayerRegisterState
  L2_1 = L2_1(L3_1)
  if L2_1 == false then
    L3_1 = Facade
    L3_1 = L3_1.UIManager
    L4_1 = L3_1
    L3_1 = L3_1.AsyncShowUI
    L5_1 = UIName2ID
    L5_1 = L5_1.RegisterView
    L6_1 = nil
    L7_1 = nil
    L8_1 = nil
    L9_1 = nil
    L10_1 = A1_1
    L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
  end
end

-- Original source =?, lines 527-533.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:PreloadWaitView]
LoginModule.PreloadWaitView = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = import
  L2_1 = "GameSDKManager"
  L1_1 = L1_1(L2_1)
  L2_1 = L1_1.Get
  L3_1 = GetGameInstance
  L3_1, L4_1 = L3_1()
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
    L4_1 = L2_1
    L3_1 = L2_1.PreLoadWaitView
    L3_1(L4_1)
  end
end

-- Original source =?, lines 535-540.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:CheckLockNow]
LoginModule.CheckLockNow = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetLoginFailedNum
  L1_1 = L1_1(L2_1)
  if L1_1 < 50 then
    L1_1 = false
    return L1_1
  end
  L1_1 = A0_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetForbidLoginTime
  L1_1 = L1_1(L2_1)
  L2_1 = TimeUtil
  L2_1 = L2_1.GetCurrentTime
  L2_1 = L2_1()
  L1_1 = L1_1 - L2_1
  L1_1 = 0 < L1_1
  return L1_1
end

-- Original source =?, lines 542-562.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:UpdateLoginFailedInfo]
LoginModule.UpdateLoginFailedInfo = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.GetCurrentGameFlow
  L1_1 = L1_1(L2_1)
  L2_1 = EGameFlowStageType
  L2_1 = L2_1.Login
  L2_1 = L1_1 == L2_1
  if not L2_1 then
    L3_1 = _UPVALUE1_
    L4_1 = "[LoginField] UpdateLoginFailedInfo, curflow"
    L5_1 = L1_1
    L3_1(L4_1, L5_1)
    return
  end
  L3_1 = A0_1.Field
  L4_1 = L3_1
  L3_1 = L3_1.GetLoginFailedNum
  L3_1 = L3_1(L4_1)
  L3_1 = L3_1 + 1
  L4_1 = A0_1.Field
  L5_1 = L4_1
  L4_1 = L4_1.SetLoginFailedNum
  L6_1 = L3_1
  L4_1(L5_1, L6_1)
  if 3 <= L3_1 and L3_1 < 6 then
    L4_1 = TimeUtil
    L4_1 = L4_1.GetCurrentTime
    L4_1 = L4_1()
    L4_1 = L4_1 + 10
    L5_1 = A0_1.Field
    L6_1 = L5_1
    L5_1 = L5_1.SetForbidLoginTime
    L7_1 = L4_1
    L5_1(L6_1, L7_1)
  elseif 6 <= L3_1 then
    L4_1 = TimeUtil
    L4_1 = L4_1.GetCurrentTime
    L4_1 = L4_1()
    L4_1 = L4_1 + 300
    L5_1 = A0_1.Field
    L6_1 = L5_1
    L5_1 = L5_1.SetForbidLoginTime
    L7_1 = L4_1
    L5_1(L6_1, L7_1)
  end
end

-- Original source =?, lines 564-567.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:ResetLoginFailedInfo]
LoginModule.ResetLoginFailedInfo = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = Facade
  L1_1 = L1_1.ConfigManager
  L2_1 = L1_1
  L1_1 = L1_1.SetNumber
  L3_1 = "LoginFailedNum"
  L4_1 = 0
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = Facade
  L1_1 = L1_1.ConfigManager
  L2_1 = L1_1
  L1_1 = L1_1.SetNumber
  L3_1 = "LoginForbidTime"
  L4_1 = 0
  L1_1(L2_1, L3_1, L4_1)
end

-- Original source =?, lines 569-571.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:IsPlayerKickOut]
LoginModule.IsPlayerKickOut = function(A0_1)
  local L1_1, L2_1
  L1_1 = Module
  L1_1 = L1_1.Login
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.IsPlayerKickOut
  return L1_1(L2_1)
end

-- Original source =?, lines 573-575.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:DeleteAccount]
LoginModule.DeleteAccount = function(A0_1)
  local L1_1
  L1_1 = DeleteAccount
  L1_1()
end

-- Original source =?, lines 577-582.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:IsServiceAgree]
LoginModule.IsServiceAgree = function(A0_1)
  local L1_1, L2_1
  L1_1 = IsBuildRegionGA
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = true
    return L1_1
  end
  L1_1 = Module
  L1_1 = L1_1.Login
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetServiceAgreeFlag
  return L1_1(L2_1)
end

-- Original source =?, lines 586-608.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:CheckPlatformMultiplayerPrivilege]
LoginModule.CheckPlatformMultiplayerPrivilege = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = _ENV
  L3_1 = "LoginModule:CheckPlatformMultiplayerPrivilege"
  L2_1(L3_1)
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.PlatformPrivilegeServer
  L3_1 = L2_1
  L2_1 = L2_1.CheckPlatformPrivilege
  L4_1 = _UPVALUE1_.EPlatformUserPrivileges
  L4_1 = L4_1.CanPlayOnline
  L5_1 = true

  function L6_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
    L2_2 = A0_1.Field
    L2_2.bHasCheckedPlatformMultiplayerPrivilege = true
    L2_2 = A0_1.Field
    L2_2.bCanEnterMultiplayerMode = A0_2
    if A1_2 then
      L2_2 = _ENV
      L3_2 = "LoginModule:CheckPlatformMultiplayerPrivilege bInternalError"
      L2_2(L3_2)
    end
    if A0_2 then
      L2_2 = _UPVALUE2_
      L2_2()
    else
      L2_2 = _UPVALUE3_.IsPS5Family
      L2_2 = L2_2()
      if L2_2 then
        L2_2 = _UPVALUE3_.Module
        L2_2 = L2_2.Hall
        L2_2 = L2_2.Config
        L2_2 = L2_2.Loc
        L2_2 = L2_2.MultiplayerResolveWindowTxtPS5
        if L2_2 then
          goto lbl_38
        end
      end
      L2_2 = _UPVALUE3_.IsXboxSeries
      L2_2 = L2_2()
      if L2_2 then
        L2_2 = _UPVALUE3_.Module
        L2_2 = L2_2.Hall
        L2_2 = L2_2.Config
        L2_2 = L2_2.Loc
        L2_2 = L2_2.MultiplayerResolveWindowTxt
        if L2_2 then
          goto lbl_38
        end
      end
      L2_2 = ""
      ::lbl_38::
      L3_2 = _UPVALUE3_.Module
      L3_2 = L3_2.CommonTips
      L4_2 = L3_2
      L3_2 = L3_2.ShowConfirmWindowWithSingleBtnAlwaysCallback
      L5_2 = L2_2
      
      function L6_2()
        local L0_3, L1_3, L2_3
        L0_3 = A0_1
        L1_3 = L0_3
        L0_3 = L0_3.CheckPlatformMultiplayerPrivilege
        L2_3 = _UPVALUE1_
        L0_3(L1_3, L2_3)
      end
      
      L7_2 = _UPVALUE3_.Module
      L7_2 = L7_2.Hall
      L7_2 = L7_2.Config
      L7_2 = L7_2.Loc
      L7_2 = L7_2.PrivilegeResolveWindowConfirm
      L3_2(L4_2, L5_2, L6_2, L7_2)
    end
  end

  L2_1(L3_1, L4_1, L5_1, L6_1)
end

-- Original source =?, lines 611-613.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:SetOpenAppStoreFlag]
LoginModule.SetOpenAppStoreFlag = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = Module
  L2_1 = L2_1.GCloudSDK
  L3_1 = L2_1
  L2_1 = L2_1.SetAppStoreFlag
  L4_1 = true
  L5_1 = A1_1
  L2_1(L3_1, L4_1, L5_1)
end

-- Original source =?, lines 615-685.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:CheckParentControl]
LoginModule.CheckParentControl = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1
  L3_1 = A0_1.CheckParentControlHandle
  if L3_1 then
    L3_1 = Timer
    L3_1 = L3_1.CancelDelay
    L4_1 = A0_1.CheckParentControlHandle
    L3_1(L4_1)
    A0_1.CheckParentControlHandle = nil
  end
  if A2_1 then
    A0_1.isInGameTip = false
  end
  L3_1 = IsHD
  L3_1 = L3_1()
  if not L3_1 then
    L3_1 = _UPVALUE1_
    L4_1 = "LoginModule:CheckParentControl() skip on non PC"
    L3_1(L4_1)
    return
  end
  L3_1 = Server
  L3_1 = L3_1.SDKInfoServer
  L4_1 = L3_1
  L3_1 = L3_1.GetRegionNumericCode
  L3_1 = L3_1(L4_1)
  if L3_1 ~= "410" then
    L4_1 = _UPVALUE1_
    L5_1 = "LoginModule:CheckParentControl() skip when 410 != region "
    L6_1 = L3_1
    L4_1(L5_1, L6_1)
    return
  end

  function L4_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
    L0_2 = import
    L1_2 = "DFMGameLoadingManager"
    L0_2 = L0_2(L1_2)
    L0_2 = L0_2.GetGameLoadingManager
    L1_2 = GetGameInstance
    L1_2, L2_2, L3_2, L4_2, L5_2, L6_2 = L1_2()
    L0_2 = L0_2(L1_2, L2_2, L3_2, L4_2, L5_2, L6_2)
    L2_2 = L0_2
    L1_2 = L0_2.IsLoading
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L1_2 = _UPVALUE1_
      L2_2 = "LoginModule:CheckParentControl() skip while loading"
      L1_2(L2_2)
      L1_2 = Module
      L1_2 = L1_2.Login
      L2_2 = L1_2
      L1_2 = L1_2.CheckParentControl
      L3_2 = 1.0
      return L1_2(L2_2, L3_2)
    end
    L1_2 = pb
    L1_2 = L1_2.CSHopeCheckParentControlReq
    L2_2 = L1_2
    L1_2 = L1_2.New
    L1_2 = L1_2(L2_2)
    L2_2 = _UPVALUE2_
    L3_2 = "LoginModule:CheckParentControl()"
    L2_2(L3_2)
    L2_2 = logtable
    L3_2 = L1_2
    L4_2 = true
    L2_2(L3_2, L4_2)
    
    function L2_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
      L1_3 = _UPVALUE0_
      L2_3 = "LoginModule:CheckParentControl() OnCSHopeCheckParentControlRes"
      L1_3(L2_3)
      L1_3 = logtable
      L2_3 = A0_3
      L3_3 = true
      L1_3(L2_3, L3_3)
      
      function L1_3()
        local L0_4, L1_4, L2_4
        L0_4 = IsConsole
        L0_4 = L0_4()
        if L0_4 then
          L0_4 = Module
          L0_4 = L0_4.Login
          L1_4 = L0_4
          L0_4 = L0_4.BackToLogin
          L0_4(L1_4)
        else
          L0_4 = Module
          L0_4 = L0_4.SystemSetting
          L1_4 = L0_4
          L0_4 = L0_4.RequestQuitGame
          L2_4 = true
          L0_4(L1_4, L2_4)
        end
      end
      
      L2_3 = A0_3.result
      if L2_3 == 0 then
        L2_3 = A0_3.check_result
        if L2_3 == 0 then
          A0_1.isInGameTip = true
          L3_3 = Module
          L3_3 = L3_3.Login
          L4_3 = L3_3
          L3_3 = L3_3.CheckParentControl
          L5_3 = A0_3.check_interval
          if not L5_3 then
            L5_3 = 10.0
          end
          L3_3(L4_3, L5_3)
        elseif L2_3 == 1 then
          L3_3 = IsHD
          L3_3 = L3_3()
          if L3_3 then
            L3_3 = _UPVALUE3_
            L4_3 = "CSHopeCheckParentControlRes Kill ue5 now"
            L3_3(L4_3)
            L3_3 = Module
            L3_3 = L3_3.LobbyBHD
            L4_3 = L3_3
            L3_3 = L3_3.KillUE5
            L5_3 = EDFKillBHDReason
            L5_3 = L5_3.ParentPolicy
            L3_3(L4_3, L5_3)
          end
          L3_3 = Module
          L3_3 = L3_3.CommonTips
          L4_3 = L3_3
          L3_3 = L3_3.ShowConfirmWindowWithSingleBtn
          L5_3 = A0_1.isInGameTip
          if not L5_3 then
            L5_3 = Module
            L5_3 = L5_3.Login
            L5_3 = L5_3.Config
            L5_3 = L5_3.Loc
            L5_3 = L5_3.TipParentControlOverTimeLimit
            if L5_3 then
              goto lbl_58
            end
          end
          L5_3 = Module
          L5_3 = L5_3.Login
          L5_3 = L5_3.Config
          L5_3 = L5_3.Loc
          L5_3 = L5_3.TipParentControlOverTimeLimitInGame
          ::lbl_58::
          L6_3 = L1_3
          L3_3(L4_3, L5_3, L6_3)
          L3_3 = Module
          L3_3 = L3_3.Login
          L4_3 = L3_3
          L3_3 = L3_3.CheckParentControl
          L5_3 = 60.0
          L3_3(L4_3, L5_3)
        else
          if L2_3 ~= 2 then
            goto lbl_112
          end
          L3_3 = IsHD
          L3_3 = L3_3()
          if L3_3 then
            L3_3 = _UPVALUE3_
            L4_3 = "CSHopeCheckParentControlRes Kill ue5 now"
            L3_3(L4_3)
            L3_3 = Module
            L3_3 = L3_3.LobbyBHD
            L4_3 = L3_3
            L3_3 = L3_3.KillUE5
            L5_3 = EDFKillBHDReason
            L5_3 = L5_3.ParentPolicy
            L3_3(L4_3, L5_3)
          end
          L3_3 = Module
          L3_3 = L3_3.CommonTips
          L4_3 = L3_3
          L3_3 = L3_3.ShowConfirmWindowWithSingleBtn
          L5_3 = A0_1.isInGameTip
          if not L5_3 then
            L5_3 = Module
            L5_3 = L5_3.Login
            L5_3 = L5_3.Config
            L5_3 = L5_3.Loc
            L5_3 = L5_3.TipParentControlOverNoAccess
            if L5_3 then
              goto lbl_99
            end
          end
          L5_3 = Module
          L5_3 = L5_3.Login
          L5_3 = L5_3.Config
          L5_3 = L5_3.Loc
          L5_3 = L5_3.TipParentControlOverNoAccessInGame
          ::lbl_99::
          L6_3 = L1_3
          L3_3(L4_3, L5_3, L6_3)
          L3_3 = Module
          L3_3 = L3_3.Login
          L4_3 = L3_3
          L3_3 = L3_3.CheckParentControl
          L5_3 = 60.0
          L3_3(L4_3, L5_3)
        end
      else
        L2_3 = Module
        L2_3 = L2_3.Login
        L3_3 = L2_3
        L2_3 = L2_3.CheckParentControl
        L4_3 = 10.0
        L2_3(L3_3, L4_3)
      end
      ::lbl_112::
    end
    
    L4_2 = L1_2
    L3_2 = L1_2.Request
    L5_2 = L2_2
    L6_2 = {}
    L6_2.bShowErrTip = false
    L3_2(L4_2, L5_2, L6_2)
  end

  if 0 < A1_1 then
    L5_1 = Timer
    L5_1 = L5_1.DelayCall
    L6_1 = A1_1
    L7_1 = L4_1
    L5_1 = L5_1(L6_1, L7_1)
    A0_1.CheckParentControlHandle = L5_1
  end
end

-- Original source =?, lines 692-705.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:SetLIUILanguage]
LoginModule.SetLIUILanguage = function(A0_1, A1_1)
  local L2_1, L3_1
  if A1_1 == "zh" then
    A1_1 = "zh-Hans"
  end
  L2_1 = REGION_CN
  if L2_1 then
    A1_1 = "zh-CN"
  end
  L2_1 = IsBuildRegionGlobal
  L2_1 = L2_1()
  if L2_1 then
    L2_1 = UE
    L2_1 = L2_1.LevelInfiniteAPI
    L2_1 = L2_1.SetLanguage
    L3_1 = A1_1
    L2_1(L3_1)
  end
end

-- Original source =?, lines 707-764.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:RefreshToken]
LoginModule.RefreshToken = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = Module
  L1_1 = L1_1.Login
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.CheckRefreshTokenLock
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = _UPVALUE1_
    L2_1 = "LoginModule:RefreshToken skip while lock"
    L1_1(L2_1)
    return
  end
  L1_1 = _UPVALUE1_
  L2_1 = "LoginModule:RefreshToken"
  L1_1(L2_1)
  L1_1 = IsBuildRegionCN
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = IsMobile
    L1_1 = L1_1()
    if L1_1 then
      L1_1 = Server
      L1_1 = L1_1.SDKInfoServer
      L2_1 = L1_1
      L1_1 = L1_1.GetLastConnectChannelID
      L1_1 = L1_1(L2_1)
      L2_1 = _UPVALUE1_
      L3_1 = "LoginModule:RefreshToken AutoLogin lastId:"
      L4_1 = L1_1
      L2_1(L3_1, L4_1)
      if L1_1 then
        L2_1 = Module
        L2_1 = L2_1.Login
        L3_1 = L2_1
        L2_1 = L2_1.AutoLogin
        L4_1 = L1_1
        L2_1(L3_1, L4_1)
        L2_1 = Module
        L2_1 = L2_1.Login
        L2_1 = L2_1.Field
        L3_1 = L2_1
        L2_1 = L2_1.SetRefreshTokenFlag
        L4_1 = true
        L2_1(L3_1, L4_1)
        L2_1 = Module
        L2_1 = L2_1.Login
        L2_1 = L2_1.Field
        L3_1 = L2_1
        L2_1 = L2_1.SaveRefreshTokenTimeStamp
        L2_1(L3_1)
      end
    else
      L1_1 = PLATFORM_WINDOWS
      if L1_1 then
        L1_1 = IsWeGameEnabled
        L1_1 = L1_1()
        if L1_1 then
          L1_1 = nil
          L2_1 = nil
          L3_1 = import
          L4_1 = "WeGameSDKManager"
          L3_1 = L3_1(L4_1)
          L1_1 = L3_1
          L3_1 = L1_1.Get
          L4_1 = GetGameInstance
          L4_1, L5_1, L6_1, L7_1, L8_1, L9_1 = L4_1()
          L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1)
          L2_1 = L3_1
          L3_1 = _UPVALUE1_
          L4_1 = "LoginModule:RefreshToken GetAccountInfo"
          L3_1(L4_1)
          if L2_1 then
            L3_1 = import
            L4_1 = "WeGameAcccountInfo"
            L3_1 = L3_1(L4_1)
            L4_1 = L3_1
            L4_1 = L4_1()
            L6_1 = L2_1
            L5_1 = L2_1.GetAccountInfo
            L7_1 = L4_1
            L5_1, L6_1 = L5_1(L6_1, L7_1)
            L7_1 = _UPVALUE1_
            L8_1 = "LoginModule:RefreshToken successful:"
            L9_1 = L5_1
            L7_1(L8_1, L9_1)
            if L5_1 and L6_1 then
              L7_1 = _UPVALUE1_
              L8_1 = "LoginModule:RefreshToken updateToken:"
              L9_1 = L6_1.Token
              L7_1(L8_1, L9_1)
              L7_1 = L6_1.Token
              if L7_1 then
                L7_1 = L6_1.Token
                if L7_1 ~= "" then
                  L7_1 = _UPVALUE1_
                  L8_1 = "LoginModule:RefreshToken update token"
                  L7_1(L8_1)
                  L7_1 = Server
                  L7_1 = L7_1.SDKInfoServer
                  L8_1 = L7_1
                  L7_1 = L7_1.SetToken
                  L9_1 = L6_1.Token
                  L7_1(L8_1, L9_1)
                  L7_1 = Server
                  L7_1 = L7_1.PayServer
                  L8_1 = L7_1
                  L7_1 = L7_1.ReqAccountUpdatePayToken
                  L7_1(L8_1)
              end
              else
                L7_1 = _UPVALUE1_
                L8_1 = "LoginModule:RefreshToken token is empty"
                L7_1(L8_1)
              end
              L7_1 = Server
              L7_1 = L7_1.PayServer
              L8_1 = L7_1
              L7_1 = L7_1.ReqAccountUpdatePayToken
              L7_1(L8_1)
              L7_1 = Module
              L7_1 = L7_1.Login
              L7_1 = L7_1.Field
              L8_1 = L7_1
              L7_1 = L7_1.SaveRefreshTokenTimeStamp
              L7_1(L8_1)
            end
          end
        end
      end
    end
  else
    L1_1 = IsBuildRegionGlobal
    L1_1 = L1_1()
    if L1_1 then
      L1_1 = IsPS5Family
      L1_1 = L1_1()
      if L1_1 then
        L1_1 = "psn:s2s openid id_token:psn.basic_claims"
        L2_1 = UE
        L2_1 = L2_1.LevelInfiniteAPI
        L2_1 = L2_1.LoginChannelWithLIPass
        L3_1 = EChannelType
        L3_1 = L3_1.kChannelPS5
        L4_1 = L1_1
        L5_1 = "{}"
        L2_1(L3_1, L4_1, L5_1)
        L2_1 = Module
        L2_1 = L2_1.Login
        L2_1 = L2_1.Field
        L3_1 = L2_1
        L2_1 = L2_1.SetRefreshTokenFlag
        L4_1 = true
        L2_1(L3_1, L4_1)
        L2_1 = Module
        L2_1 = L2_1.Login
        L2_1 = L2_1.Field
        L3_1 = L2_1
        L2_1 = L2_1.SaveRefreshTokenTimeStamp
        L2_1(L3_1)
      end
      L1_1 = Server
      L1_1 = L1_1.PayServer
      L2_1 = L1_1
      L1_1 = L1_1.ReqAccountUpdatePayToken
      L1_1(L2_1)
    end
  end
end

-- Original source =?, lines 766-769.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:SetIsQRCodeLogin]
LoginModule.SetIsQRCodeLogin = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = _ENV
  L3_1 = "LoginModule:SetIsQRCodeLogin bIsQRCodeLogin:"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ConfigManager
  L3_1 = L2_1
  L2_1 = L2_1.SetBoolean
  L4_1 = "bIsQRCodeLogin"
  L5_1 = A1_1
  L2_1(L3_1, L4_1, L5_1)
end

-- Original source =?, lines 771-782.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:GOpenIdEncryption]
LoginModule.GOpenIdEncryption = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  if not A1_1 then
    L2_1 = ""
    return L2_1
  end
  L2_1 = ""
  L3_1 = #A1_1
  L4_1 = string
  L4_1 = L4_1.sub
  L5_1 = A1_1
  L6_1 = 1
  L7_1 = 1
  L4_1 = L4_1(L5_1, L6_1, L7_1)
  L5_1 = 1
  L6_1 = L3_1
  L7_1 = 1
  for L8_1 = L5_1, L6_1, L7_1 do
    L9_1 = L2_1
    L10_1 = tonumber
    L11_1 = string
    L11_1 = L11_1.sub
    L12_1 = A1_1
    L13_1 = L8_1
    L14_1 = L8_1
    L11_1, L12_1, L13_1, L14_1 = L11_1(L12_1, L13_1, L14_1)
    L10_1 = L10_1(L11_1, L12_1, L13_1, L14_1)
    L10_1 = 9 - L10_1
    L2_1 = L9_1 .. L10_1
  end
  L5_1 = L4_1
  L6_1 = L2_1
  L5_1 = L5_1 .. L6_1
  return L5_1
end

-- Original source =?, lines 784-787.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:SaveAccountLimitStatus]
LoginModule.SaveAccountLimitStatus = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1
  L3_1 = _ENV
  L4_1 = "LoginModule:SetAccountLimited bIsLimited:"
  L5_1 = A1_1
  L6_1 = A2_1
  L3_1(L4_1, L5_1, L6_1)
  L3_1 = _UPVALUE1_.Module
  L3_1 = L3_1.Login
  L3_1 = L3_1.Field
  L4_1 = L3_1
  L3_1 = L3_1.SaveAccountLimitStatus
  L5_1 = A1_1
  L6_1 = A2_1
  L3_1(L4_1, L5_1, L6_1)
end

-- Original source =?, lines 789-791.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:GetAccountLimitStatus]
LoginModule.GetAccountLimitStatus = function(A0_1)
  local L1_1, L2_1
  L1_1 = Module
  L1_1 = L1_1.Login
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetAccountLimitStatus
  return L1_1(L2_1)
end

-- Original source =?, lines 794-796.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:SetHasBoundLiPass]
LoginModule.SetHasBoundLiPass = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = Module
  L2_1 = L2_1.Login
  L2_1 = L2_1.Field
  L3_1 = L2_1
  L2_1 = L2_1.SetHasBoundLiPass
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 798-800.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:GetHasBoundLiPass]
LoginModule.GetHasBoundLiPass = function(A0_1)
  local L1_1, L2_1
  L1_1 = Module
  L1_1 = L1_1.Login
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetHasBoundLiPass
  return L1_1(L2_1)
end

-- Original source =?, lines 804-835.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:UpdateLoginInfo]
LoginModule.UpdateLoginInfo = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = IsWeGameEnabled
    L1_1 = L1_1()
    if L1_1 then
      L1_1 = import
      L2_1 = "WeGameSDKManager"
      L1_1 = L1_1(L2_1)
      UWeGameManager = L1_1
      L1_1 = UWeGameManager
      L1_1 = L1_1.Get
      L2_1 = GetGameInstance
      L2_1, L3_1, L4_1, L5_1, L6_1, L7_1 = L2_1()
      L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1)
      WeGameManager = L1_1
      L1_1 = _UPVALUE1_
      L2_1 = "LoginModule:UpdateLoginInfo.."
      L1_1(L2_1)
      L1_1 = WeGameManager
      if L1_1 then
        L1_1 = import
        L2_1 = "WeGameAcccountInfo"
        L1_1 = L1_1(L2_1)
        L2_1 = L1_1
        L2_1 = L2_1()
        L3_1 = WeGameManager
        L4_1 = L3_1
        L3_1 = L3_1.GetAccountInfo
        L5_1 = L2_1
        L3_1, L4_1 = L3_1(L4_1, L5_1)
        if L4_1 then
          L5_1 = L4_1.Token
          if L5_1 then
            L5_1 = L4_1.Token
            if L5_1 ~= "" then
              L5_1 = _UPVALUE1_
              L6_1 = "LoginModule:UpdateLoginInfo update token"
              L7_1 = L4_1.Token
              L5_1(L6_1, L7_1)
              L5_1 = Server
              L5_1 = L5_1.SDKInfoServer
              L6_1 = L5_1
              L5_1 = L5_1.SetToken
              L7_1 = L4_1.Token
              L5_1(L6_1, L7_1)
          end
          else
            L5_1 = _UPVALUE1_
            L6_1 = "LoginModule:UpdateLoginInfo token is empty"
            L5_1(L6_1)
          end
          L5_1 = L4_1.ExtStr
          if L5_1 then
            L5_1 = L4_1.ExtStr
            if L5_1 ~= "" then
              L5_1 = _UPVALUE1_
              L6_1 = "LoginModule:UpdateLoginInfo update ext_str:"
              L7_1 = L4_1.ExtStr
              L5_1(L6_1, L7_1)
              L5_1 = Server
              L5_1 = L5_1.SDKInfoServer
              L6_1 = L5_1
              L5_1 = L5_1.SetWeLoginInfo
              L7_1 = L4_1.ExtStr
              L5_1(L6_1, L7_1)
          end
          else
            L5_1 = _UPVALUE1_
            L6_1 = "LoginModule:UpdateLoginInfo ext_str is empty"
            L5_1(L6_1)
          end
        else
          L5_1 = _UPVALUE1_
          L6_1 = "LoginModule:UpdateLoginInfo GetAccountInfo failed, info is nil"
          L5_1(L6_1)
        end
      end
  end
  else
    L1_1 = _UPVALUE1_
    L2_1 = "LoginModule:UpdateLoginInfo not wegame"
    L1_1(L2_1)
  end
end

-- Original source =?, lines 837-839.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:GetCanEnterMultiplayerMode]
LoginModule.GetCanEnterMultiplayerMode = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetCanEnterMultiplayerMode
  return L1_1(L2_1)
end

-- Original source =?, lines 841-843.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginModule][string:ReportToWeGame]
LoginModule.ReportToWeGame = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1
  L3_1 = ReportToWeGame
  L4_1 = A1_1
  L5_1 = A2_1
  L3_1(L4_1, L5_1)
end

return LoginModule
