-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GuideModule.GuideModule
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideModule = {}

-- Original source =?, lines 26-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:ResetNewPlayerMatchGuideVariables].<upvalue:(*no name)>
GuideModule.ResetNewPlayerMatchGuideVariables = function(...)
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "[GuideModule]"
  L2_1 = ...
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 31-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:Ctor]
GuideModule.Ctor = function(A0_1)
  local L1_1
end

-- Original source =?, lines 38-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OnInitModule]
GuideModule.OnInitModule = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "OnInitModule"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.GetLauncherParamsByKey
  L2_1 = "skipGuide"
  L1_1 = L1_1(L2_1)
  if L1_1 == "yes" then
    L2_1 = _ENV
    L3_1 = "Launcher Skip All Guide"
    L2_1(L3_1)
    L3_1 = A0_1
    L2_1 = A0_1.SkipAllGuide
    L2_1(L3_1)
  end
  A0_1._bRegisterTick = false
  L2_1 = _UPVALUE2_.FlagEnableGuide
  if not L2_1 then
    return
  end
  L2_1 = _UPVALUE3_.BindLuaEventsGlobal
  L2_1()
  L2_1 = _UPVALUE3_.InitMsgDispatcher
  L2_1()
end

-- Original source =?, lines 58-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OnLoadModule]
GuideModule.OnLoadModule = function(A0_1)
  local L1_1
  L1_1 = FlagEnableGuide
  if not L1_1 then
    return
  end
end

-- Original source =?, lines 67-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OnUnloadModule]
GuideModule.OnUnloadModule = function(A0_1)
  local L1_1, L2_1
  L1_1 = FlagEnableGuide
  if not L1_1 then
    return
  end
  L2_1 = A0_1
  L1_1 = A0_1._RemoveGuideMainUI
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1._ClearAutoPlayGuideInfo
  L1_1(L2_1)
end

-- Original source =?, lines 76-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OnDestroyModule]
GuideModule.OnDestroyModule = function(A0_1)
  local L1_1, L2_1
  L1_1 = CloseGmUI
  L1_1()
  L1_1 = _UPVALUE1_.UnBindInGameEvents
  L1_1()
  L1_1 = _UPVALUE1_.UnBindLuaEventsGlobal
  L1_1()
  L2_1 = A0_1
  L1_1 = A0_1._ClearAutoPlayGuideInfo
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1.RemoveAllLuaEvent
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1.RemoveSelfTick
  L1_1(L2_1)
end

-- Original source =?, lines 86-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OnGameFlowChangeLeave]
GuideModule.OnGameFlowChangeLeave = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = FlagEnableGuide
  if not L2_1 then
    return
  end
  L2_1 = A0_1.Field
  L3_1 = L2_1
  L2_1 = L2_1.ClearCurShowUIState
  L2_1(L3_1)
  L2_1 = _UPVALUE1_.EGameFlowStageType
  L2_1 = L2_1.GameToLobby
  if A1_1 == L2_1 then
    L2_1 = _UPVALUE1_.IsHD
    L2_1 = L2_1()
    if L2_1 then
      L2_1 = _UPVALUE2_.CloseGmUI
      L2_1()
      L3_1 = A0_1
      L2_1 = A0_1.StopAllGuide
      L2_1(L3_1)
    end
  else
    L2_1 = _UPVALUE2_.CloseGmUI
    L2_1()
    L3_1 = A0_1
    L2_1 = A0_1.StopAllGuide
    L2_1(L3_1)
  end
  L2_1 = _UPVALUE1_.EGameFlowStageType
  L2_1 = L2_1.Game
  if A1_1 == L2_1 then
    L2_1 = _UPVALUE3_.UnBindInGameEvents
    L2_1()
    L3_1 = A0_1
    L2_1 = A0_1.RemoveSelfTick
    L2_1(L3_1)
    L2_1 = A0_1.Field
    L3_1 = L2_1
    L2_1 = L2_1.ClearInGameInfo
    L2_1(L3_1)
    L2_1 = _UPVALUE2_.StopTimerForGuideInGame
    L2_1()
    L2_1 = _UPVALUE2_.SetWaitSettlementState
    L3_1 = true
    L2_1(L3_1)
    L2_1 = A0_1.Field
    L2_1.bEnteringNewPlayerMatch = false
  else
    L2_1 = _UPVALUE1_.Facade
    L2_1 = L2_1.GameFlowManager
    L3_1 = L2_1
    L2_1 = L2_1.CheckMainFlowSOL
    L4_1 = A1_1
    L2_1 = L2_1(L3_1, L4_1)
    if L2_1 then
      L2_1 = EGuideEvent
      L2_1 = L2_1.evtGuideLeaveSafeHouse
      L3_1 = L2_1
      L2_1 = L2_1.Invoke
      L2_1(L3_1)
      L2_1 = A0_1.Field
      L3_1 = L2_1
      L2_1 = L2_1.ResetNewPlayerGuidePassed
      L2_1(L3_1)
    else
      L2_1 = _UPVALUE1_.EGameFlowStageType
      L2_1 = L2_1.Intro
      if A1_1 == L2_1 then
        L2_1 = _UPVALUE2_.IsIntroFinished
        L2_1 = L2_1()
        if not L2_1 then
          L2_1 = _UPVALUE2_.SetIntroFinished
          L2_1()
        end
      else
        L2_1 = _UPVALUE1_.EGameFlowStageType
        L2_1 = L2_1.ModeHallToSafeHouse
        if A1_1 == L2_1 then
        end
      end
    end
  end
  L3_1 = A0_1
  L2_1 = A0_1._ClearAutoPlayGuideInfo
  L2_1(L3_1)
  L2_1 = _UPVALUE3_.OnGameFlowChangeLeave
  L3_1 = A1_1
  L2_1(L3_1)
end

-- Original source =?, lines 128-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OnGameFlowChangeEnter]
GuideModule.OnGameFlowChangeEnter = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  L2_1 = FlagEnableGuide
  if not L2_1 then
    return
  end
  L2_1 = _UPVALUE1_.GetConsoleVariableRefBoolValue
  L3_1 = "r.DataTableLiteForceCloseBatchLoad"
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L3_1 = _UPVALUE2_
    L4_1 = "bDebugForceUnloadDatatable is true, force init guide config"
    L3_1(L4_1)
    L3_1 = A0_1.Field
    L4_1 = L3_1
    L3_1 = L3_1._InitCfgTable
    L3_1(L4_1)
  end
  L3_1 = false
  L4_1 = false
  L5_1 = _UPVALUE3_.Facade
  L5_1 = L5_1.GameFlowManager
  L6_1 = L5_1
  L5_1 = L5_1.CheckMainFlowSOL
  L7_1 = A1_1
  L5_1 = L5_1(L6_1, L7_1)
  if L5_1 then
    L5_1 = _UPVALUE4_.SetWaitSettlementState
    L6_1 = true
    L5_1(L6_1)
    L5_1 = _UPVALUE4_.IsIntroFinished
    L5_1 = L5_1()
    if not L5_1 then
      L5_1 = _UPVALUE4_.SetIntroFinished
      L5_1()
    end
  else
    L5_1 = _UPVALUE3_.EGameFlowStageType
    L5_1 = L5_1.Game
    if A1_1 == L5_1 then
      L5_1 = _UPVALUE4_.DelayOpenUIInGame
      L5_1()
      L5_1 = A0_1.Field
      L6_1 = L5_1
      L5_1 = L5_1.ClearInGameInfo
      L5_1(L6_1)
      L6_1 = A0_1
      L5_1 = A0_1.ProcessInGame
      L7_1 = A1_1
      L5_1(L6_1, L7_1)
      L5_1 = _UPVALUE3_.UE
      L5_1 = L5_1.DFMIrisEnterSubsystem
      L6_1 = L5_1
      L5_1 = L5_1.Get
      L7_1 = _UPVALUE3_.GetWorld
      L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1 = L7_1()
      L5_1 = L5_1(L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1)
      L7_1 = L5_1
      L6_1 = L5_1.EnableNewSeamlessTravel
      L6_1 = L6_1(L7_1)
      L7_1 = _UPVALUE5_
      L8_1 = "bEnableNewSeamlessTravel"
      L9_1 = L6_1
      L7_1(L8_1, L9_1)
      if not L6_1 then
        L7_1 = _UPVALUE4_.StopNewPlayerLoadingViewControl
        L8_1 = "GameflowChangeEnter(Game)"
        L7_1(L8_1)
      end
      L7_1 = A0_1.Field
      L7_1.bEnteringNewPlayerMatch = false
    else
      L5_1 = _UPVALUE3_.EGameFlowStageType
      L5_1 = L5_1.GameToSafeHouse
      if A1_1 == L5_1 then
        L4_1 = true
        L3_1 = true
        L5_1 = A0_1.Field
        L5_1.bSolSettlementPopEnd = false
      else
        L5_1 = _UPVALUE3_.EGameFlowStageType
        L5_1 = L5_1.BattleFieldToSafeHouse
        if A1_1 == L5_1 then
          L4_1 = true
          L3_1 = true
          L5_1 = A0_1.Field
          L5_1.bMpSettlementPopEnd = false
        else
          L5_1 = _UPVALUE3_.EGameFlowStageType
          L5_1 = L5_1.GameToLobby
          if A1_1 == L5_1 then
            L5_1 = A0_1.Field
            L5_1.bMpSettlementPopEnd = false
            L5_1 = _UPVALUE3_.Module
            L5_1 = L5_1.Guide
            L5_1 = L5_1.Config
            L5_1 = L5_1.bMa2MpPrePullMatchCount
            if L5_1 then
              L5_1 = _UPVALUE4_.FetchMpMatchData
              L6_1 = nil
              L7_1 = true
              L5_1(L6_1, L7_1)
            end
          else
            L5_1 = _UPVALUE3_.EGameFlowStageType
            L5_1 = L5_1.ModeHallToSafeHouse
            if A1_1 ~= L5_1 then
              L5_1 = _UPVALUE3_.EGameFlowStageType
              L5_1 = L5_1.LobbyBHDToSafeHouse
              if A1_1 ~= L5_1 then
                goto lbl_112
              end
            end
            L4_1 = true
            L3_1 = true
          end
        end
      end
    end
  end
  ::lbl_112::
  if L3_1 then
    L5_1 = _UPVALUE3_.Server
    L5_1 = L5_1.GuideServer
    L6_1 = L5_1
    L5_1 = L5_1.IsNewPlayerMatchFinished
    L5_1 = L5_1(L6_1)
    L6_1 = _UPVALUE2_
    L7_1 = "OnGameFlowChangeLeave, fake loading"
    L8_1 = L3_1
    L9_1 = L4_1
    L10_1 = L5_1
    L6_1(L7_1, L8_1, L9_1, L10_1)
    L6_1 = _UPVALUE6_.GetGameLoadingManager
    L7_1 = _UPVALUE3_.GetGameInstance
    L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1 = L7_1()
    L6_1 = L6_1(L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1)
    if L6_1 then
      L8_1 = L6_1
      L7_1 = L6_1.SetCloseLoadingViewAfterLoading
      L9_1 = L5_1
      L7_1(L8_1, L9_1)
      L7_1 = A0_1.Field
      L8_1 = L7_1
      L7_1 = L7_1.SetNewPlayerLoadingViewControl
      L9_1 = not L5_1
      L10_1 = "OnGameFlowChangeEnter"
      L7_1(L8_1, L9_1, L10_1)
      L7_1 = _UPVALUE2_
      L8_1 = "OnGameFlowChangeEnter loading control state"
      L9_1 = "newPlayer"
      L10_1 = A0_1.Field
      L10_1 = L10_1.bControlNewPlayerLoadingView
      L11_1 = "reflow"
      L12_1 = A0_1.Field
      L12_1 = L12_1.bControlReflowLoadingView
      L13_1 = "closeAfterLoading"
      L14_1 = L5_1
      L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1)
      if not L5_1 and L4_1 then
        L7_1 = _UPVALUE2_
        L8_1 = "use fake loading for new player match"
        L9_1 = "newPlayer"
        L10_1 = A0_1.Field
        L10_1 = L10_1.bControlNewPlayerLoadingView
        L11_1 = "reflow"
        L12_1 = A0_1.Field
        L12_1 = L12_1.bControlReflowLoadingView
        L7_1(L8_1, L9_1, L10_1, L11_1, L12_1)
        L7_1 = _UPVALUE3_.import
        L8_1 = "EGPLoadingDestination"
        L7_1 = L7_1(L8_1)
        L8_1 = _UPVALUE3_.LuaGlobalEvents
        L8_1 = L8_1.evtStartPreshowLoadingView
        L9_1 = L8_1
        L8_1 = L8_1.Invoke
        L10_1 = L7_1.EGPLD_MainHall
        L8_1(L9_1, L10_1)
        L8_1 = A0_1.Field
        L9_1 = L8_1
        L8_1 = L8_1.StartFakeLoadingTimer
        L10_1 = 8
        L8_1(L9_1, L10_1)
      end
    else
      L7_1 = _UPVALUE7_
      L8_1 = "OnGameFlowChangeLeave, DFMGameLoadingManager is nil !!!"
      L7_1(L8_1)
    end
  end
  L5_1 = _UPVALUE8_.OnGameFlowChangeEnter
  L6_1 = A1_1
  L5_1(L6_1)
end

-- Original source =?, lines 219-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OnLoadingLogin2Frontend]
GuideModule.OnLoadingLogin2Frontend = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = OnLoadingLogin2FrontendProcess
  L3_1 = A1_1
  L2_1(L3_1)
end

-- Original source =?, lines 224-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OnLoadingGame2Frontend]
GuideModule.OnLoadingGame2Frontend = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = OnLoadingGame2FrontendProcess
  L3_1 = A1_1
  L2_1(L3_1)
end

-- Original source =?, lines 229-231.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OnLoadingFrontend2Game]
GuideModule.OnLoadingFrontend2Game = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = OnLoadingFrontend2GameProcess
  L3_1 = A1_1
  L2_1(L3_1)
end

-- Original source =?, lines 233-247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:ProcessInGame]
GuideModule.ProcessInGame = function(A0_1, A1_1)
  local L2_1
  L2_1 = BindInGameEvents
  L2_1()
end

-- Original source =?, lines 262-266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:_RemoveGuideMainUI]
GuideModule.RemoveGuideMainUI = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = _ENV
  L3_1 = "GuideModule:_RemoveGuideMainUI"
  L2_1(L3_1)
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.UIManager
  L3_1 = L2_1
  L2_1 = L2_1.CloseUIByHandle
  L4_1 = A0_1.Field
  L5_1 = L4_1
  L4_1 = L4_1.GetMainUIHandle
  L4_1, L5_1 = L4_1(L5_1)
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = A0_1.Field
  L3_1 = L2_1
  L2_1 = L2_1.SetMainUIHandle
  L4_1 = nil
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 278-283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:RemoveSelfTick]
GuideModule.RemoveSelfTick = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = A0_1._bRegisterTick
  if L1_1 then
    L1_1 = LuaTickController
    L2_1 = L1_1
    L1_1 = L1_1.Get
    L1_1 = L1_1(L2_1)
    L2_1 = L1_1
    L1_1 = L1_1.RemoveTick
    L3_1 = A0_1
    L1_1(L2_1, L3_1)
    A0_1._bRegisterTick = false
  end
end

-- Original source =?, lines 285-287.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:LateUpdate]
GuideModule.LateUpdate = function(A0_1)
  local L1_1
  L1_1 = LateUpdate
  L1_1()
end

-- Original source =?, lines 289-291.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:_TryStartGuide]
GuideModule.TryStartGuide = function(A0_1)
  local L1_1
  L1_1 = OnGuideOpenSafehouse
  L1_1()
end

-- Original source =?, lines 293-295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:_InitAutoPlayGuideInfo]
GuideModule.InitAutoPlayGuideInfo = function(A0_1)
  local L1_1
  L1_1 = InitAutoPlayGuideInfo
  L1_1()
end

-- Original source =?, lines 297-299.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:_ClearAutoPlayGuideInfo]
GuideModule.ClearAutoPlayGuideInfo = function(A0_1)
  local L1_1
  L1_1 = ClearAutoPlayGuideInfo
  L1_1()
end

-- Original source =?, lines 307-311.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:StartStageGuide]
GuideModule.StartStageGuide = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = FlagEnableGuide
  if not L2_1 then
    return
  end
  L2_1 = _UPVALUE1_.DoStartStageGuide
  L3_1 = A1_1
  return L2_1(L3_1)
end

-- Original source =?, lines 315-319.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:ShowPopWindowGuide]
GuideModule.ShowPopWindowGuide = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = FlagEnableGuide
  if not L2_1 then
    return
  end
  L2_1 = _UPVALUE1_.ShowPopWindowGuide
  L3_1 = A1_1
  return L2_1(L3_1)
end

-- Original source =?, lines 324-328.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:StartNewPlayerGuideInFrontEnd]
GuideModule.StartNewPlayerGuideInFrontEnd = function(A0_1)
  local L1_1
  L1_1 = FlagEnableGuide
  if not L1_1 then
    return
  end
  L1_1 = _UPVALUE1_.TryStartNewPlayerGuideInFrontEnd
  L1_1()
end

-- Original source =?, lines 331-335.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:AddGuideWidgetProxy]
GuideModule.AddGuideWidgetProxy = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1
  L3_1 = FlagEnableGuide
  if not L3_1 then
    return
  end
  L3_1 = _UPVALUE1_.AddGuideWidgetProxy
  L4_1 = A1_1
  L5_1 = A2_1
  return L3_1(L4_1, L5_1)
end

-- Original source =?, lines 337-341.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:RemoveGuideWidgetProxy]
GuideModule.RemoveGuideWidgetProxy = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = FlagEnableGuide
  if not L2_1 then
    return
  end
  L2_1 = _UPVALUE1_.RemoveGuideWidgetProxy
  L3_1 = A1_1
  return L2_1(L3_1)
end

-- Original source =?, lines 345-349.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:ForceStartGuide]
GuideModule.ForceStartGuide = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = FlagEnableGuide
  if not L2_1 then
    return
  end
  L2_1 = _UPVALUE1_.DoForceStartGuide
  L3_1 = A1_1
  return L2_1(L3_1)
end

-- Original source =?, lines 352-356.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:StopAllGuide]
GuideModule.StopAllGuide = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = FlagEnableGuide
  if not L2_1 then
    return
  end
  L2_1 = _UPVALUE1_.DoStopAllGuide
  L3_1 = A1_1
  return L2_1(L3_1)
end

-- Original source =?, lines 358-360.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:StopLoadingViewControl]
GuideModule.StopLoadingViewControl = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = StopLoadingViewControl
  L3_1 = A1_1
  return L2_1(L3_1)
end

-- Original source =?, lines 362-372.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:SkipAllGuide]
GuideModule.SkipAllGuide = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = "SkipAllGuide"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.UnBindInGameEvents
  L1_1()
  L1_1 = _UPVALUE1_.UnBindLuaEventsGlobal
  L1_1()
  L1_1 = A0_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.ClearCurShowUIState
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1._ClearAutoPlayGuideInfo
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1.RemoveSelfTick
  L1_1(L2_1)
  L1_1 = _UPVALUE2_.Server
  L1_1 = L1_1.GuideServer
  L1_1.FlagEnableGuide = false
  _UPVALUE3_.FlagEnableGuide = false
end

-- Original source =?, lines 374-376.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:IsGuiding]
GuideModule.IsGuiding = function(A0_1)
  local L1_1
  L1_1 = IsGuiding
  return L1_1()
end

-- Original source =?, lines 380-400.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:IsSolMainGuiding]
GuideModule.IsSolMainGuiding = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = IsGuiding
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = A0_1.Field
    L2_1 = L1_1
    L1_1 = L1_1.GetCurGuideId
    L1_1 = L1_1(L2_1)
    if not L1_1 then
      L2_1 = false
      return L2_1
    end
    L2_1 = A0_1.Field
    L3_1 = L2_1
    L2_1 = L2_1.GetGuideCfg
    L4_1 = L1_1
    L2_1 = L2_1(L3_1, L4_1)
    L2_1 = L2_1.GuideStageId
    L3_1 = {}
    L4_1 = _UPVALUE1_.EGuideStage
    L4_1 = L4_1.newPlayerGuideStage1
    L5_1 = _UPVALUE1_.EGuideStage
    L5_1 = L5_1.newPlayerGuideStage2
    L6_1 = _UPVALUE1_.EGuideStage
    L6_1 = L6_1.newPlayerGuideStage3
    L3_1[1] = L4_1
    L3_1[2] = L5_1
    L3_1[3] = L6_1
    L4_1 = _UPVALUE2_.table
    L4_1 = L4_1.contains
    L5_1 = L3_1
    L6_1 = L2_1
    L4_1 = L4_1(L5_1, L6_1)
    if L4_1 then
      L4_1 = true
      return L4_1
    end
    L4_1 = IsSolFailGuide
    L4_1 = L4_1()
    if L4_1 then
      L4_1 = true
      return L4_1
    end
  end
  L1_1 = false
  return L1_1
end

-- Original source =?, lines 402-404.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:IsNewPlayerGuiding]
GuideModule.IsNewPlayerGuiding = function(A0_1)
  local L1_1
  L1_1 = IsNewPlayerGuiding
  return L1_1()
end

-- Original source =?, lines 408-410.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:IsNewPlayerMatchGuiding]
GuideModule.IsNewPlayerMatchGuiding = function(A0_1)
  local L1_1
  L1_1 = IsNewPlayerMatchGuiding
  return L1_1()
end

-- Original source =?, lines 413-415.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:IsNewPlayerMatchFinish]
GuideModule.IsNewPlayerMatchFinish = function(A0_1)
  local L1_1
  L1_1 = IsNewPlayerMatchFinish
  return L1_1()
end

-- Original source =?, lines 418-427.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:IsInNewPlayerMatch]
GuideModule.IsInNewPlayerMatch = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = false
  L2_1 = import
  L3_1 = "GameplayBlueprintHelper"
  L2_1 = L2_1(L3_1)
  L3_1 = L2_1.GetGPGameState
  L4_1 = GetGameInstance
  L4_1, L5_1, L6_1 = L4_1()
  L3_1 = L3_1(L4_1, L5_1, L6_1)
  L4_1 = hasdestroy
  L5_1 = L3_1
  L4_1 = L4_1(L5_1)
  if not L4_1 then
    L4_1 = L3_1.HasFinished3CGuide
    L1_1 = not L4_1
  end
  L4_1 = _UPVALUE1_
  L5_1 = "IsInNewPlayerMatch"
  L6_1 = L1_1
  L4_1(L5_1, L6_1)
  return L1_1
end

-- Original source =?, lines 429-436.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:GetMatchInfo]
GuideModule.GetMatchInfo = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = import
  L2_1 = "GameplayBlueprintHelper"
  L1_1 = L1_1(L2_1)
  L2_1 = L1_1.GetGPGameState
  L3_1 = GetGameInstance
  L3_1, L4_1 = L3_1()
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = hasdestroy
  L4_1 = L2_1
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    L3_1 = L2_1.MatchInfo
    return L3_1
  end
  L3_1 = nil
  return L3_1
end

-- Original source =?, lines 439-448.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:IsInNewPlayerMap]
GuideModule.IsInNewPlayerMap = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = A0_1
  L1_1 = A0_1.GetMatchInfo
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L2_1 = L1_1.MapId
    L3_1 = _ENV
    L4_1 = "IsInNewPlayerMap"
    L5_1 = L2_1
    L6_1 = L1_1.MatchType
    L3_1(L4_1, L5_1, L6_1)
    L3_1 = L2_1 == 80
    return L3_1
  end
  L2_1 = _UPVALUE1_
  L3_1 = "IsInNewPlayerMap matchInfo is nil"
  L2_1(L3_1)
  L2_1 = false
  return L2_1
end

-- Original source =?, lines 451-453.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:IsNewPlayerGuideFinished]
GuideModule.IsNewPlayerGuideFinished = function(A0_1)
  local L1_1
  L1_1 = IsNewPlayerGuideFinished
  return L1_1()
end

-- Original source =?, lines 455-457.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:GetMatchCount]
GuideModule.GetMatchCount = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = GetMatchCount
  L3_1 = A1_1
  return L2_1(L3_1)
end

-- Original source =?, lines 459-461.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:CheckMeetGuideStageStartCondition]
GuideModule.CheckMeetGuideStageStartCondition = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = CheckMeetGuideStageStartCondition
  L3_1 = A1_1
  return L2_1(L3_1)
end

-- Original source =?, lines 464-466.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:IsGuidingOrWaitGuide]
GuideModule.IsGuidingOrWaitGuide = function(A0_1)
  local L1_1
  L1_1 = IsGuidingOrWaitGuide
  return L1_1()
end

-- Original source =?, lines 468-470.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:IsForceGuideByData]
GuideModule.IsForceGuideByData = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = IsForceGuideByData
  L3_1 = A1_1
  return L2_1(L3_1)
end

-- Original source =?, lines 474-476.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:IsForcedGuideActive]
GuideModule.IsForcedGuideActive = function(A0_1)
  local L1_1
  L1_1 = IsGuidingOrWaitGuide
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = IsForceGuide
    L1_1 = L1_1()
  end
  return L1_1
end

-- Original source =?, lines 478-492.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:IsLobbyGuideFinished]
GuideModule.IsLobbyGuideFinished = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.GetCurrentGameFlow
  L1_1 = L1_1(L2_1)
  L2_1 = _UPVALUE1_
  L3_1 = "IsLobbyGuideFinished"
  L4_1 = L1_1
  L5_1 = table
  L5_1 = L5_1.concat
  L6_1 = Server
  L6_1 = L6_1.GuideServer
  L6_1 = L6_1.newPlayerGuideStage
  L7_1 = ","
  L5_1, L6_1, L7_1, L8_1, L9_1 = L5_1(L6_1, L7_1)
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1)
  L2_1 = EGameFlowStageType
  L2_1 = L2_1.Lobby
  if L1_1 == L2_1 then
    L2_1 = pairs
    L3_1 = _UPVALUE2_.MpNewPlayerGuideStageList
    if not L3_1 then
      L3_1 = {}
    end
    L2_1, L3_1, L4_1 = L2_1(L3_1)
    for L5_1, L6_1 in L2_1, L3_1, L4_1 do
      L7_1 = _UPVALUE3_.CheckMeetGuideStageStartCondition
      L8_1 = L6_1
      L7_1 = L7_1(L8_1)
      if L7_1 then
        L7_1 = _UPVALUE4_
        L8_1 = "IsGuidingOrWaitGuide, mp guide not finish: "
        L9_1 = L5_1
        L7_1(L8_1, L9_1)
        L7_1 = false
        return L7_1
      end
    end
    L2_1 = true
    return L2_1
  end
  L2_1 = Server
  L2_1 = L2_1.GuideServer
  L3_1 = L2_1
  L2_1 = L2_1.IsLobbyGuideFinished
  return L2_1(L3_1)
end

-- Original source =?, lines 496-508.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:GetNewPlayerGuideItemInfo]
GuideModule.GetNewPlayerGuideItemInfo = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = TableGuideItemConfig
  L2_1 = L2_1[A1_1]
  if not L2_1 then
    L3_1 = _UPVALUE1_.logbox
    L4_1 = "GuideItemConfig 表格配置有误，找不到对应id的道具配置"
    L3_1(L4_1)
    return
  end
  L3_1 = A0_1.Field
  L3_1 = L3_1.cacheSpecItems
  L3_1 = L3_1[A1_1]
  if L3_1 then
    L3_1 = A0_1.Field
    L3_1 = L3_1.cacheSpecItems
    L3_1 = L3_1[A1_1]
    return L3_1
  end
  L3_1 = _UPVALUE1_.StringUtil
  L3_1 = L3_1.StringSplit
  L4_1 = TableGuideItemConfig
  L4_1 = L4_1[A1_1]
  L4_1 = L4_1.ItemInfoList
  L5_1 = ","
  L3_1 = L3_1(L4_1, L5_1)
  L4_1 = A0_1.Field
  L4_1 = L4_1.cacheSpecItems
  L4_1[A1_1] = L3_1
  return L3_1
end

-- Original source =?, lines 511-515.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:AddLoadingUINumUpSafeHouse]
GuideModule.AddLoadingUINumUpSafeHouse = function(A0_1)
  local L1_1, L2_1
  L1_1 = FlagEnableGuide
  if not L1_1 then
    return
  end
  L1_1 = A0_1.Field
  L2_1 = A0_1.Field
  L2_1 = L2_1.loadingUINumUpSafeHouse
  L2_1 = L2_1 + 1
  L1_1.loadingUINumUpSafeHouse = L2_1
end

-- Original source =?, lines 518-522.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:ReduceLoadingUINumUpSafeHouse]
GuideModule.ReduceLoadingUINumUpSafeHouse = function(A0_1)
  local L1_1, L2_1
  L1_1 = FlagEnableGuide
  if not L1_1 then
    return
  end
  L1_1 = A0_1.Field
  L2_1 = A0_1.Field
  L2_1 = L2_1.loadingUINumUpSafeHouse
  L2_1 = L2_1 - 1
  L1_1.loadingUINumUpSafeHouse = L2_1
end

-- Original source =?, lines 525-529.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:AddIgnorePauseUINum]
GuideModule.AddIgnorePauseUINum = function(A0_1)
  local L1_1, L2_1
  L1_1 = FlagEnableGuide
  if not L1_1 then
    return
  end
  L1_1 = A0_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.AddIgnorePauseUINum
  L1_1(L2_1)
end

-- Original source =?, lines 532-536.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:ReduceIgnorePauseUINum]
GuideModule.ReduceIgnorePauseUINum = function(A0_1)
  local L1_1, L2_1
  L1_1 = FlagEnableGuide
  if not L1_1 then
    return
  end
  L1_1 = A0_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.ReduceIgnorePauseUINum
  L1_1(L2_1)
end

-- Original source =?, lines 538-542.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:Set3CFinished]
GuideModule.Set3CFinished = function(A0_1)
  local L1_1
  L1_1 = FlagEnableGuide
  if not L1_1 then
    return
  end
  L1_1 = _UPVALUE1_.Set3CFinished
  return L1_1()
end

-- Original source =?, lines 545-547.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:SetUIOpenAnimFinish]
GuideModule.SetUIOpenAnimFinish = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = EGuideEvent
  L2_1 = L2_1.evtGuideUIOpenFinish
  L3_1 = L2_1
  L2_1 = L2_1.Invoke
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 549-551.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:InvokeGuideEvent]
GuideModule.InvokeGuideEvent = function(A0_1, A1_1, ...)
  local L2_1, L3_1, L4_1
  L3_1 = A1_1
  L2_1 = A1_1.Invoke
  L4_1 = ...
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 554-556.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:IsIntroFinished]
GuideModule.IsIntroFinished = function(A0_1)
  local L1_1
  L1_1 = IsIntroFinished
  return L1_1()
end

-- Original source =?, lines 559-563.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:SetIntroFinished]
GuideModule.SetIntroFinished = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = _ENV
  L3_1 = "SetIntroFinished"
  L2_1(L3_1)
  L2_1 = _UPVALUE1_.EGuideEvent
  L2_1 = L2_1.evtOnIntroFinished
  L3_1 = L2_1
  L2_1 = L2_1.Invoke
  L2_1(L3_1)
  L2_1 = _UPVALUE2_.SetIntroFinished
  L3_1 = A1_1
  return L2_1(L3_1)
end

-- Original source =?, lines 566-568.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:IsRenameFinished]
GuideModule.IsRenameFinished = function(A0_1)
  local L1_1
  L1_1 = true
  return L1_1
end

-- Original source =?, lines 575-577.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:IsGuideItemDisableOp]
GuideModule.IsGuideItemDisableOp = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = Server
  L2_1 = L2_1.GuideServer
  L3_1 = L2_1
  L2_1 = L2_1.IsGuideItemDisableOp
  L4_1 = A1_1
  return L2_1(L3_1, L4_1)
end

-- Original source =?, lines 584-586.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:SetGuideStateInGame]
GuideModule.SetGuideStateInGame = function(A0_1, A1_1)
  local L2_1
  L2_1 = A0_1.Field
  L2_1.isGuidingInGame = A1_1
end

-- Original source =?, lines 588-590.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:ForceEnableGuide]
GuideModule.ForceEnableGuide = function(A0_1)
  local L1_1
  FlagEnableGuide = true
end

-- Original source =?, lines 592-634.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:DisplayHUDPanel]
GuideModule.DisplayHUDPanel = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  if A1_1 == nil then
    return
  end
  L2_1 = Facade
  L2_1 = L2_1.UIManager
  L3_1 = L2_1
  L2_1 = L2_1.GetLayerControllerByType
  L4_1 = EUILayer
  L4_1 = L4_1.HUD
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 == nil then
    return
  end
  L3_1 = ipairs
  L4_1 = A1_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = string
    L8_1 = L8_1.find
    L9_1 = L7_1
    L10_1 = "WBP_ToolbarWeapon"
    L8_1 = L8_1(L9_1, L10_1)
    if L8_1 then
      L9_1 = L2_1
      L8_1 = L2_1.GetHudByName
      L10_1 = "WBP_ToolbarWeapon"
      L8_1 = L8_1(L9_1, L10_1)
      if L8_1 then
        if L7_1 == "WBP_ToolbarWeapon_1" then
          L10_1 = L8_1
          L9_1 = L8_1.Wnd
          L11_1 = "WBP_ControllerRouletteKill_PC"
          L12_1 = UIWidgetBase
          L9_1 = L9_1(L10_1, L11_1, L12_1)
          L11_1 = L9_1
          L10_1 = L9_1.RemoveStateFromInVisibleGameHudState
          L12_1 = _UPVALUE1_.GHS_Tutorial
          L10_1(L11_1, L12_1)
          L11_1 = L9_1
          L10_1 = L9_1.SetVisibility
          L12_1 = ESlateVisibility
          L12_1 = L12_1.SelfHitTestInvisible
          L10_1(L11_1, L12_1)
        elseif L7_1 == "WBP_ToolbarWeapon_2" then
          L10_1 = L8_1
          L9_1 = L8_1.Wnd
          L11_1 = "WBP_ControllerRouletteEquip_PC"
          L12_1 = UIWidgetBase
          L9_1 = L9_1(L10_1, L11_1, L12_1)
          L11_1 = L9_1
          L10_1 = L9_1.RemoveStateFromInVisibleGameHudState
          L12_1 = _UPVALUE1_.GHS_Tutorial
          L10_1(L11_1, L12_1)
          L11_1 = L9_1
          L10_1 = L9_1.SetVisibility
          L12_1 = ESlateVisibility
          L12_1 = L12_1.SelfHitTestInvisible
          L10_1(L11_1, L12_1)
        elseif L7_1 == "WBP_ToolbarWeapon_3" then
          L10_1 = L8_1
          L9_1 = L8_1.Wnd
          L11_1 = "WBP_ControllerRouletteEquip2_PC"
          L12_1 = UIWidgetBase
          L9_1 = L9_1(L10_1, L11_1, L12_1)
          L11_1 = L9_1
          L10_1 = L9_1.RemoveStateFromInVisibleGameHudState
          L12_1 = _UPVALUE1_.GHS_Tutorial
          L10_1(L11_1, L12_1)
          L11_1 = L9_1
          L10_1 = L9_1.SetVisibility
          L12_1 = ESlateVisibility
          L12_1 = L12_1.SelfHitTestInvisible
          L10_1(L11_1, L12_1)
        elseif L7_1 == "WBP_ToolbarWeapon_Box" then
          L10_1 = L8_1
          L9_1 = L8_1.Wnd
          L11_1 = "CanvasPanel_Ability"
          L12_1 = UIWidgetBase
          L9_1 = L9_1(L10_1, L11_1, L12_1)
          L11_1 = L9_1
          L10_1 = L9_1.SetVisibility
          L12_1 = ESlateVisibility
          L12_1 = L12_1.SelfHitTestInvisible
          L10_1(L11_1, L12_1)
        else
          L10_1 = L8_1
          L9_1 = L8_1.RemoveStateFromInVisibleGameHudState
          L11_1 = _UPVALUE1_.GHS_Tutorial
          L9_1(L10_1, L11_1)
          L10_1 = L8_1
          L9_1 = L8_1.Show
          L11_1 = true
          L12_1 = true
          L9_1(L10_1, L11_1, L12_1)
        end
      end
    else
      L9_1 = L2_1
      L8_1 = L2_1.GetHudByName
      L10_1 = L7_1
      L8_1 = L8_1(L9_1, L10_1)
      if L8_1 then
        L10_1 = L8_1
        L9_1 = L8_1.RemoveStateFromInVisibleGameHudState
        L11_1 = _UPVALUE1_.GHS_Tutorial
        L9_1(L10_1, L11_1)
        L10_1 = L8_1
        L9_1 = L8_1.Show
        L11_1 = true
        L12_1 = true
        L9_1(L10_1, L11_1, L12_1)
      end
    end
  end
end

-- Original source =?, lines 636-678.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:HideHUDPanel]
GuideModule.HideHUDPanel = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  if A1_1 == nil then
    return
  end
  L2_1 = Facade
  L2_1 = L2_1.UIManager
  L3_1 = L2_1
  L2_1 = L2_1.GetLayerControllerByType
  L4_1 = EUILayer
  L4_1 = L4_1.HUD
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 == nil then
    return
  end
  L3_1 = ipairs
  L4_1 = A1_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = string
    L8_1 = L8_1.find
    L9_1 = L7_1
    L10_1 = "WBP_ToolbarWeapon"
    L8_1 = L8_1(L9_1, L10_1)
    if L8_1 then
      L9_1 = L2_1
      L8_1 = L2_1.GetHudByName
      L10_1 = "WBP_ToolbarWeapon"
      L8_1 = L8_1(L9_1, L10_1)
      if L8_1 then
        if L7_1 == "WBP_ToolbarWeapon_1" then
          L10_1 = L8_1
          L9_1 = L8_1.Wnd
          L11_1 = "WBP_ControllerRouletteKill_PC"
          L12_1 = UIWidgetBase
          L9_1 = L9_1(L10_1, L11_1, L12_1)
          L11_1 = L9_1
          L10_1 = L9_1.AddStateToInVisibleGameHudState
          L12_1 = _UPVALUE1_.GHS_Tutorial
          L10_1(L11_1, L12_1)
          L11_1 = L9_1
          L10_1 = L9_1.SetVisibility
          L12_1 = ESlateVisibility
          L12_1 = L12_1.Collapsed
          L10_1(L11_1, L12_1)
        elseif L7_1 == "WBP_ToolbarWeapon_2" then
          L10_1 = L8_1
          L9_1 = L8_1.Wnd
          L11_1 = "WBP_ControllerRouletteEquip_PC"
          L12_1 = UIWidgetBase
          L9_1 = L9_1(L10_1, L11_1, L12_1)
          L11_1 = L9_1
          L10_1 = L9_1.AddStateToInVisibleGameHudState
          L12_1 = _UPVALUE1_.GHS_Tutorial
          L10_1(L11_1, L12_1)
          L11_1 = L9_1
          L10_1 = L9_1.SetVisibility
          L12_1 = ESlateVisibility
          L12_1 = L12_1.Collapsed
          L10_1(L11_1, L12_1)
        elseif L7_1 == "WBP_ToolbarWeapon_3" then
          L10_1 = L8_1
          L9_1 = L8_1.Wnd
          L11_1 = "WBP_ControllerRouletteEquip2_PC"
          L12_1 = UIWidgetBase
          L9_1 = L9_1(L10_1, L11_1, L12_1)
          L11_1 = L9_1
          L10_1 = L9_1.AddStateToInVisibleGameHudState
          L12_1 = _UPVALUE1_.GHS_Tutorial
          L10_1(L11_1, L12_1)
          L11_1 = L9_1
          L10_1 = L9_1.SetVisibility
          L12_1 = ESlateVisibility
          L12_1 = L12_1.Collapsed
          L10_1(L11_1, L12_1)
        elseif L7_1 == "WBP_ToolbarWeapon_Box" then
          L10_1 = L8_1
          L9_1 = L8_1.Wnd
          L11_1 = "CanvasPanel_Ability"
          L12_1 = UIWidgetBase
          L9_1 = L9_1(L10_1, L11_1, L12_1)
          L11_1 = L9_1
          L10_1 = L9_1.SetVisibility
          L12_1 = ESlateVisibility
          L12_1 = L12_1.Collapsed
          L10_1(L11_1, L12_1)
        else
          L10_1 = L8_1
          L9_1 = L8_1.AddStateToInVisibleGameHudState
          L11_1 = _UPVALUE1_.GHS_Tutorial
          L9_1(L10_1, L11_1)
          L10_1 = L8_1
          L9_1 = L8_1.Hide
          L11_1 = true
          L12_1 = true
          L9_1(L10_1, L11_1, L12_1)
        end
      end
    else
      L9_1 = L2_1
      L8_1 = L2_1.GetHudByName
      L10_1 = L7_1
      L8_1 = L8_1(L9_1, L10_1)
      if L8_1 then
        L10_1 = L8_1
        L9_1 = L8_1.AddStateToInVisibleGameHudState
        L11_1 = _UPVALUE1_.GHS_Tutorial
        L9_1(L10_1, L11_1)
        L10_1 = L8_1
        L9_1 = L8_1.Hide
        L11_1 = true
        L12_1 = true
        L9_1(L10_1, L11_1, L12_1)
      end
    end
  end
end

-- Original source =?, lines 690-696.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OpenGuideClickUI]
GuideModule.OpenGuideClickUI = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1
  if A3_1 then
    L5_1 = A0_1
    L4_1 = A0_1.OpenGuideClickUINew
    L6_1 = A1_1
    L4_1(L5_1, L6_1)
  else
    L5_1 = A0_1
    L4_1 = A0_1.OpenGuideWeakClickUINew
    L6_1 = A1_1
    L4_1(L5_1, L6_1)
  end
end

-- Original source =?, lines 698-716.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:CloseGuideClickUI]
GuideModule.CloseGuideClickUI = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1
  if A2_1 == nil then
    L4_1 = A0_1
    L3_1 = A0_1.CloseGuideClickUINew
    L5_1 = A1_1
    L3_1(L4_1, L5_1)
    L4_1 = A0_1
    L3_1 = A0_1.CloseGuideWeakClickUINew
    L5_1 = A1_1
    L3_1(L4_1, L5_1)
  elseif A2_1 then
    L4_1 = A0_1
    L3_1 = A0_1.CloseGuideClickUINew
    L5_1 = A1_1
    L3_1(L4_1, L5_1)
  else
    L4_1 = A0_1
    L3_1 = A0_1.CloseGuideWeakClickUINew
    L5_1 = A1_1
    L3_1(L4_1, L5_1)
  end
end

-- Original source =?, lines 719-783.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OpenGuideClickUINew].<upvalue:orig>
GuideModule.OpenGuideClickUINew = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
  L3_1 = A0_1
  L2_1 = A0_1.CloseGuideClickUINew
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L2_1 = _ENV
  L3_1 = "OpenGuideClickUINew"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  if not A1_1 then
    return
  end
  L2_1 = _UPVALUE1_.TableGuideClickConfig
  L2_1 = L2_1[A1_1]
  if not L2_1 then
    L3_1 = _ENV
    L4_1 = "OpenGuideClickUINew, guideClickDataCfg is nil"
    L5_1 = A1_1
    L3_1(L4_1, L5_1)
    return
  end
  L3_1 = {}
  L4_1 = _UPVALUE2_.GetRealClickTipsText
  L5_1 = L2_1
  L4_1 = L4_1(L5_1)
  L3_1.tipsText = L4_1
  L4_1 = _UPVALUE2_.GetRealClickTipsAudio
  L5_1 = L2_1
  L4_1 = L4_1(L5_1)
  L3_1.tipsAudio = L4_1
  L4_1 = L2_1.TipsPosType
  L3_1.tipsPosType = L4_1
  L4_1 = L2_1.ExLoopAnimType
  L3_1.exLoopAnimType = L4_1
  L4_1 = L2_1.IsNotRealClick
  L3_1.bNotRealClick = L4_1
  L4_1 = {}
  L3_1.clipDataList = L4_1
  L4_1 = L2_1.Options
  L3_1.options = L4_1
  L4_1 = _UPVALUE3_.ipairs
  L5_1 = L2_1.UIWidgetId
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = _UPVALUE1_.TableGuideWidgetConfig
    L9_1 = L9_1[L8_1]
    L10_1 = _ENV
    L11_1 = _UPVALUE3_.string
    L11_1 = L11_1.format
    L12_1 = "UIWidgetId: %s, BpPath: %s, WidgetName: %s, UIName: %s, IsHUD: %s"
    L13_1 = L8_1
    L14_1 = L9_1.BpPath
    L15_1 = L9_1.WidgetName
    L16_1 = L9_1.UIName
    L17_1 = L9_1.IsHudUI
    L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1 = L11_1(L12_1, L13_1, L14_1, L15_1, L16_1, L17_1)
    L10_1(L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1)
    L10_1 = _UPVALUE2_.GetWidgetByConfig
    L11_1 = L9_1
    L10_1, L11_1, L12_1 = L10_1(L11_1)
    if L10_1 or L12_1 then
      L13_1 = _UPVALUE1_.EMaskTexturePath
      L14_1 = L2_1.MaskImageType
      L14_1 = L14_1[L7_1]
      L13_1 = L13_1[L14_1]
      if not L13_1 then
        L14_1 = _UPVALUE4_
        L15_1 = "OpenGuideClickUINew, guideClickDataCfg.MaskImageType is nil"
        L16_1 = A1_1
        L17_1 = L7_1
        L14_1(L15_1, L16_1, L17_1)
        L13_1 = _UPVALUE1_.DefaultMaskTexturePath
      end
      
      function L14_1(A0_2)
        local L1_2, L2_2, L3_2, L4_2
        L1_2 = {}
        L1_2.targetWidget = A0_2
        L2_2 = _UPVALUE0_
        L1_2.maskImg = L2_2
        L2_2 = _UPVALUE1_.IsGoNextOnClickAny
        L1_2.bGoNextOnClickAny = L2_2
        L2_2 = _UPVALUE1_.UIOffset
        L1_2.uiOffset = L2_2
        L2_2 = _UPVALUE1_.TriangleUIOffset
        L1_2.triangleUIOffset = L2_2
        L2_2 = _UPVALUE1_.TriangleScale
        L1_2.triangleScale = L2_2
        L2_2 = _UPVALUE1_.UIType
        L3_2 = _UPVALUE2_
        L2_2 = L2_2[L3_2]
        if L2_2 ~= 0 then
          L2_2 = _UPVALUE1_.UIType
          L3_2 = _UPVALUE2_
          L2_2 = L2_2[L3_2]
          if L2_2 then
            goto lbl_26
          end
        end
        L2_2 = _UPVALUE1_.MaskImageType
        L3_2 = _UPVALUE2_
        L2_2 = L2_2[L3_2]
        ::lbl_26::
        L1_2.uiType = L2_2
        L2_2 = _UPVALUE3_.table
        L2_2 = L2_2.insert
        L3_2 = _UPVALUE4_.clipDataList
        L4_2 = L1_2
        L2_2(L3_2, L4_2)
      end
      
      if L12_1 then
        L15_1 = _UPVALUE3_.pairs
        L16_1 = L12_1
        L15_1, L16_1, L17_1 = L15_1(L16_1)
        for L18_1, L19_1 in L15_1, L16_1, L17_1 do
          L20_1 = L14_1
          L21_1 = L19_1
          L20_1(L21_1)
        end
      else
        L15_1 = L14_1
        L16_1 = L10_1
        L15_1(L16_1)
      end
    else
      L13_1 = _UPVALUE3_.logbox
      L14_1 = "this step guide target widget is nil,"
      L15_1 = A1_1
      L16_1 = L9_1.BpPath
      L17_1 = L9_1.WidgetName
      L18_1 = L9_1.UIName
      L13_1(L14_1, L15_1, L16_1, L17_1, L18_1)
    end
  end
  L4_1 = _UPVALUE2_.CommonOpenCacheGuideUI
  L5_1 = _UPVALUE3_.UIName2ID
  L5_1 = L5_1.GuideClickUI
  L6_1 = A1_1
  L7_1 = L3_1
  L4_1(L5_1, L6_1, L7_1)
end

-- Original source =?, lines 785-787.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:_DoCloseGuideClickUINew]
GuideModule.DoCloseGuideClickUINew = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = CommonCloseCacheGuideUI
  L3_1 = _UPVALUE1_.UIName2ID
  L3_1 = L3_1.GuideClickUI
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 789-792.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:CloseGuideClickUINew]
GuideModule.CloseGuideClickUINew = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = "CloseGuideClickUINew"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L3_1 = A0_1
  L2_1 = A0_1._DoCloseGuideClickUINew
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 794-859.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OpenGuideWeakClickUINew].<upvalue:orig>
GuideModule.OpenGuideWeakClickUINew = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
  L3_1 = A0_1
  L2_1 = A0_1.CloseGuideWeakClickUINew
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L2_1 = _ENV
  L3_1 = "OpenGuideWeakClickUINew"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  if not A1_1 then
    return
  end
  L2_1 = _UPVALUE1_.TableGuideClickConfig
  L2_1 = L2_1[A1_1]
  if not L2_1 then
    L3_1 = _ENV
    L4_1 = "OpenGuideWeakClickUINew, guideClickDataCfg is nil"
    L5_1 = A1_1
    L3_1(L4_1, L5_1)
    return
  end
  L3_1 = {}
  L4_1 = _UPVALUE2_.GetRealClickTipsText
  L5_1 = L2_1
  L4_1 = L4_1(L5_1)
  L3_1.tipsText = L4_1
  L4_1 = _UPVALUE2_.GetRealClickTipsAudio
  L5_1 = L2_1
  L4_1 = L4_1(L5_1)
  L3_1.tipsAudio = L4_1
  L4_1 = L2_1.TipsPosType
  L3_1.tipsPosType = L4_1
  L4_1 = _ENV
  L5_1 = "OpenGuideWeakClickUINew tipsPosType"
  L6_1 = L3_1.tipsPosType
  L7_1 = L3_1.tipsText
  L4_1(L5_1, L6_1, L7_1)
  L4_1 = L2_1.ExLoopAnimType
  L3_1.exLoopAnimType = L4_1
  L4_1 = {}
  L3_1.clipDataList = L4_1
  L4_1 = _UPVALUE3_.ipairs
  L5_1 = L2_1.UIWidgetId
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = _UPVALUE1_.TableGuideWidgetConfig
    L9_1 = L9_1[L8_1]
    L10_1 = _UPVALUE2_.GetWidgetByConfig
    L11_1 = L9_1
    L10_1, L11_1, L12_1 = L10_1(L11_1)
    if L10_1 or L12_1 then
      function L13_1(A0_2)
        local L1_2, L2_2, L3_2, L4_2
        
        L1_2 = {}
        L1_2.targetWidget = A0_2
        L2_2 = _UPVALUE0_.EMaskTexturePath
        L3_2 = _UPVALUE1_.MaskImageType
        L4_2 = _UPVALUE2_
        L3_2 = L3_2[L4_2]
        L2_2 = L2_2[L3_2]
        if not L2_2 then
          L2_2 = _UPVALUE0_.DefaultMaskTexturePath
        end
        L1_2.maskImg = L2_2
        L2_2 = _UPVALUE1_.IsGoNextOnClickAny
        L1_2.bGoNextOnClickAny = L2_2
        L2_2 = _UPVALUE1_.UIOffset
        L1_2.uiOffset = L2_2
        L2_2 = _UPVALUE1_.TriangleUIOffset
        L1_2.triangleUIOffset = L2_2
        L2_2 = _UPVALUE1_.TriangleScale
        L1_2.triangleScale = L2_2
        L2_2 = _UPVALUE1_.UIType
        L3_2 = _UPVALUE2_
        L2_2 = L2_2[L3_2]
        if L2_2 ~= 0 then
          L2_2 = _UPVALUE1_.UIType
          L3_2 = _UPVALUE2_
          L2_2 = L2_2[L3_2]
          if L2_2 then
            goto lbl_33
          end
        end
        L2_2 = _UPVALUE1_.MaskImageType
        L3_2 = _UPVALUE2_
        L2_2 = L2_2[L3_2]
        ::lbl_33::
        L1_2.uiType = L2_2
        L2_2 = _UPVALUE3_.table
        L2_2 = L2_2.insert
        L3_2 = _UPVALUE4_.clipDataList
        L4_2 = L1_2
        L2_2(L3_2, L4_2)
      end
      
      if L12_1 then
        L14_1 = _UPVALUE3_.pairs
        L15_1 = L12_1
        L14_1, L15_1, L16_1 = L14_1(L15_1)
        for L17_1, L18_1 in L14_1, L15_1, L16_1 do
          L19_1 = L13_1
          L20_1 = L18_1
          L19_1(L20_1)
        end
      else
        L14_1 = L13_1
        L15_1 = L10_1
        L14_1(L15_1)
      end
    else
      L13_1 = _UPVALUE4_
      L14_1 = "this step guide target widget is nil,"
      L15_1 = A1_1
      L16_1 = L9_1.BpPath
      L17_1 = L9_1.WidgetName
      L18_1 = L9_1.UIName
      L13_1(L14_1, L15_1, L16_1, L17_1, L18_1)
    end
  end
  L4_1 = L2_1.UIWidgetIdForCalSizeAndPos
  if 0 < L4_1 then
    L4_1 = _UPVALUE1_.TableGuideWidgetConfig
    L5_1 = L2_1.UIWidgetIdForCalSizeAndPos
    L4_1 = L4_1[L5_1]
    L5_1 = _UPVALUE2_.GetWidgetByConfig
    L6_1 = L4_1
    L5_1, L6_1, L7_1 = L5_1(L6_1)
    if L5_1 then
      L8_1 = {}
      L8_1.targetWidget = L5_1
      L9_1 = L2_1.UIOffset
      L8_1.uiOffset = L9_1
      L9_1 = L2_1.TriangleUIOffset
      L8_1.triangleUIOffset = L9_1
      L9_1 = L2_1.TriangleScale
      L8_1.triangleScale = L9_1
      L9_1 = L2_1.UIType
      L9_1 = L9_1[1]
      if L9_1 ~= 0 then
        L9_1 = L2_1.UIType
        L9_1 = L9_1[1]
        if L9_1 then
          goto lbl_109
        end
      end
      L9_1 = L2_1.MaskImageType
      L9_1 = L9_1[1]
      ::lbl_109::
      L8_1.uiType = L9_1
      L3_1.uiForCalSizeAndPosData = L8_1
    else
      L8_1 = _UPVALUE4_
      L9_1 = "this step widget ForCalSizeAndPos is nil,"
      L10_1 = L2_1.UIWidgetIdForCalSizeAndPos
      L11_1 = L4_1.BpPath
      L12_1 = L4_1.WidgetName
      L13_1 = L4_1.UIName
      L8_1(L9_1, L10_1, L11_1, L12_1, L13_1)
    end
  end
  L4_1 = _UPVALUE2_.CommonOpenCacheGuideUI
  L5_1 = _UPVALUE3_.UIName2ID
  L5_1 = L5_1.GuideWeakClickBigUI
  L6_1 = A1_1
  L7_1 = L3_1
  L4_1(L5_1, L6_1, L7_1)
end

-- Original source =?, lines 861-864.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:CloseGuideWeakClickUINew]
GuideModule.CloseGuideWeakClickUINew = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = CommonCloseCacheGuideUI
  L3_1 = _UPVALUE1_.UIName2ID
  L3_1 = L3_1.GuideWeakClickBigUI
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 871-912.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OpenGuideDialogUI]
GuideModule.OpenGuideDialogUI = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
  L5_1 = A0_1
  L4_1 = A0_1.CloseGuideDialogUI
  L4_1(L5_1)
  L4_1 = _ENV
  L5_1 = "OpenGuideDialogUI"
  L6_1 = A1_1
  L7_1 = A3_1
  L4_1(L5_1, L6_1, L7_1)
  L4_1 = _UPVALUE1_.setdefault
  L5_1 = A3_1
  L6_1 = 0
  L4_1 = L4_1(L5_1, L6_1)
  A3_1 = L4_1
  L4_1 = _UPVALUE2_.TableGuideDialogConfig
  L4_1 = L4_1[A1_1]
  L5_1 = {}
  L6_1 = {}
  L7_1 = _UPVALUE1_.ipairs
  L8_1 = L4_1.Dialog
  L7_1, L8_1, L9_1 = L7_1(L8_1)
  for L10_1, L11_1 in L7_1, L8_1, L9_1 do
    L12_1 = L4_1.NPCName
    if L12_1 then
      L12_1 = L4_1.NPCName
      if L12_1 ~= "" then
        L12_1 = _UPVALUE1_.table
        L12_1 = L12_1.insert
        L13_1 = L6_1
        L14_1 = _UPVALUE1_.string
        L14_1 = L14_1.format
        L15_1 = "<customstyle color=\"Color_Highlight02\">%s：</>"
        L16_1 = L4_1.NPCName
        L14_1, L15_1, L16_1 = L14_1(L15_1, L16_1)
        L12_1(L13_1, L14_1, L15_1, L16_1)
    end
    else
      L12_1 = _UPVALUE1_.table
      L12_1 = L12_1.insert
      L13_1 = L6_1
      L14_1 = _UPVALUE1_.string
      L14_1 = L14_1.format
      L15_1 = _UPVALUE2_.Loc
      L15_1 = L15_1.guideDialogNpcName
      L16_1 = ""
      L14_1, L15_1, L16_1 = L14_1(L15_1, L16_1)
      L12_1(L13_1, L14_1, L15_1, L16_1)
    end
  end
  L5_1.npcNameList = L6_1
  L7_1 = L4_1.Dialog
  L5_1.textList = L7_1
  L7_1 = L4_1.NpcSound
  L5_1.audioList = L7_1
  L5_1.bEndCallback = A2_1
  L5_1.bHideBg = true
  L7_1 = L4_1.UIOffset
  if L7_1 then
    L7_1 = {}
    L8_1 = L4_1.UIOffset
    L8_1 = L8_1[1]
    L9_1 = L4_1.UIOffset
    L9_1 = L9_1[2]
    if not L9_1 then
      L9_1 = 0
    end
    L9_1 = L9_1 + A3_1
    L7_1[1] = L8_1
    L7_1[2] = L9_1
    L5_1.uiOffset = L7_1
  end
  L7_1 = _UPVALUE1_.IsHD
  L7_1 = L7_1()
  if L7_1 then
    L7_1 = L4_1.DialogForGamePad
    L5_1.textListGamepad = L7_1
    L7_1 = L4_1.NpcSoundForGamePad
    L5_1.audioListGamepad = L7_1
  end
  L7_1 = _UPVALUE1_.IsHD
  L7_1 = L7_1()
  if L7_1 then
    L7_1 = L4_1.DialogForConsole
    L5_1.textListConsole = L7_1
    L7_1 = L4_1.NpcSoundForConsole
    L5_1.audioListConsole = L7_1
  end
  L7_1 = _UPVALUE1_.Facade
  L7_1 = L7_1.UIManager
  L8_1 = L7_1
  L7_1 = L7_1.AsyncShowUI
  L9_1 = _UPVALUE1_.UIName2ID
  L9_1 = L9_1.GuideDialogUI
  L10_1 = nil
  L11_1 = nil
  L12_1 = L5_1
  L7_1 = L7_1(L8_1, L9_1, L10_1, L11_1, L12_1)
  L8_1 = _UPVALUE1_.Module
  L8_1 = L8_1.Guide
  L8_1 = L8_1.Field
  L8_1.guideDialogHandleInGame = L7_1
end

-- Original source =?, lines 914-919.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:CloseGuideDialogUI]
GuideModule.CloseGuideDialogUI = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = _ENV
  L2_1 = "CloseGuideDialogUI"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.Guide
  L1_1 = L1_1.Field
  L1_1 = L1_1.guideDialogHandleInGame
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.UIManager
  L3_1 = L2_1
  L2_1 = L2_1.CloseUIByHandle
  L4_1 = L1_1
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_.Module
  L2_1 = L2_1.Guide
  L2_1 = L2_1.Field
  L2_1.guideDialogHandleInGame = nil
end

-- Original source =?, lines 923-943.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OpenGuideNounExplainUI]
GuideModule.OpenGuideNounExplainUI = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L3_1 = setdefault
  L4_1 = A2_1
  L5_1 = 5
  L3_1 = L3_1(L4_1, L5_1)
  A2_1 = L3_1
  L4_1 = A0_1
  L3_1 = A0_1.CloseGuideNounExplainUI
  L3_1(L4_1)
  L3_1 = _UPVALUE1_
  L4_1 = "OpenGuideNounExplainUI"
  L5_1 = A1_1
  L6_1 = A2_1
  L3_1(L4_1, L5_1, L6_1)
  L3_1 = _UPVALUE2_.TableGuidePopWindowConfig
  L3_1 = L3_1[A1_1]
  L4_1 = {}
  L5_1 = _UPVALUE3_.GetRealPopWindowDesc
  L6_1 = L3_1
  L5_1 = L5_1(L6_1)
  L6_1 = L5_1[1]
  L6_1 = L6_1.Title
  L4_1.title = L6_1
  L6_1 = L5_1[1]
  L6_1 = L6_1.DescText
  L4_1.descText = L6_1
  L6_1 = L5_1[1]
  L6_1 = L6_1.Image
  L4_1.image = L6_1
  L6_1 = L5_1[1]
  L6_1 = L6_1.ExContentType
  L4_1.exContentType = L6_1
  L6_1 = L5_1[1]
  L6_1 = L6_1.ExContentParams
  L4_1.exContentParams = L6_1
  L4_1.AutoNextGuideTime = A2_1

  function L6_1()
    local L0_2, L1_2
    L0_2 = A0_1
    L1_2 = L0_2
    L0_2 = L0_2.CloseGuideNounExplainUI
    L0_2(L1_2)
  end

  L4_1.endCallback = L6_1
  L6_1 = Facade
  L6_1 = L6_1.UIManager
  L7_1 = L6_1
  L6_1 = L6_1.AsyncShowUI
  L8_1 = UIName2ID
  L8_1 = L8_1.GuideLittlePopWindowUI
  L9_1 = nil
  L10_1 = nil
  L11_1 = L4_1
  L6_1 = L6_1(L7_1, L8_1, L9_1, L10_1, L11_1)
  L7_1 = Module
  L7_1 = L7_1.Guide
  L7_1 = L7_1.Field
  L7_1.guideNounExplainHandleInGame = L6_1
end

-- Original source =?, lines 945-953.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:CloseGuideNounExplainUI]
GuideModule.CloseGuideNounExplainUI = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = _ENV
  L2_1 = "CloseGuideDialogUI"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.Guide
  L1_1 = L1_1.Field
  L1_1 = L1_1.guideNounExplainHandleInGame
  if L1_1 then
    L2_1 = _UPVALUE1_.Facade
    L2_1 = L2_1.UIManager
    L3_1 = L2_1
    L2_1 = L2_1.CloseUIByHandle
    L4_1 = L1_1
    L2_1(L3_1, L4_1)
    L2_1 = _UPVALUE1_.Module
    L2_1 = L2_1.Guide
    L2_1 = L2_1.Field
    L2_1.guideNounExplainHandleInGame = nil
  end
end

-- Original source =?, lines 956-977.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:Show3CGuideDialogue]
GuideModule.Show3CGuideDialogue = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = _ENV
  L3_1 = "[georgecgong11] Show3CGuideDialogue(), guide3CStage: "
  L4_1 = A1_1
  L3_1 = L3_1 .. L4_1
  L2_1(L3_1)
  L2_1 = _UPVALUE1_.Module
  L2_1 = L2_1.Guide
  L2_1 = L2_1.Field
  L2_1 = L2_1.guideDialogue3CUiIns
  if L2_1 then
    L2_1 = _UPVALUE1_.Module
    L2_1 = L2_1.Guide
    L2_1 = L2_1.Field
    L2_1 = L2_1.guideDialogue3CUiIns
    L3_1 = L2_1
    L2_1 = L2_1.Show
    L2_1(L3_1)
  else
    if A1_1 == nil or A1_1 < 0 then
      return
    end
    L2_1 = {}
    L3_1 = {}
    L4_1 = _UPVALUE2_.Guide3CDialogueText
    L4_1 = L4_1[A1_1]
    L3_1[1] = L4_1
    L2_1.textList = L3_1
    
    function L3_1()
      local L0_2, L1_2
    end
    
    L2_1.endCallback = L3_1
    L2_1.bHideBg = true
    
    function L3_1(A0_2)
      local L1_2, L2_2, L3_2
      L1_2 = _UPVALUE0_.Module
      L1_2 = L1_2.Guide
      L1_2 = L1_2.Field
      L1_2.guideDialogue3CUiIns = A0_2
      L1_2 = A0_2._wtDialog
      L2_2 = L1_2
      L1_2 = L1_2.SetVisibility
      L3_2 = _UPVALUE0_.ESlateVisibility
      L3_2 = L3_2.Collapsed
      L1_2(L2_2, L3_2)
      L1_2 = A0_2._wt3cStageContents
      L2_2 = _UPVALUE1_
      L1_2 = L1_2[L2_2]
      L2_2 = L1_2
      L1_2 = L1_2.SetVisibility
      L3_2 = _UPVALUE0_.ESlateVisibility
      L3_2 = L3_2.SelfHitTestInvisible
      L1_2(L2_2, L3_2)
    end
    
    L4_1 = _UPVALUE1_.Module
    L4_1 = L4_1.Guide
    L4_1 = L4_1.Field
    L5_1 = _UPVALUE1_.Facade
    L5_1 = L5_1.UIManager
    L6_1 = L5_1
    L5_1 = L5_1.AsyncShowUI
    L7_1 = _UPVALUE1_.UIName2ID
    L7_1 = L7_1.GuideDialogUI
    L8_1 = L3_1
    L9_1 = nil
    L10_1 = L2_1
    L5_1 = L5_1(L6_1, L7_1, L8_1, L9_1, L10_1)
    L4_1.guideDialogue3CUiHandle = L5_1
  end
end

-- Original source =?, lines 979-984.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:Hide3CGuideDialogue]
GuideModule.Hide3CGuideDialogue = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = "[georgecgong11] Hide3CGuideDialogue()"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.Guide
  L1_1 = L1_1.Field
  L1_1 = L1_1.guideDialogue3CUiIns
  if L1_1 then
    L1_1 = _UPVALUE1_.Module
    L1_1 = L1_1.Guide
    L1_1 = L1_1.Field
    L1_1 = L1_1.guideDialogue3CUiIns
    L2_1 = L1_1
    L1_1 = L1_1.Hide
    L1_1(L2_1)
  end
end

-- Original source =?, lines 986-990.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:Close3CGuideDialogue]
GuideModule.Close3CGuideDialogue = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "[georgecgong11] Close3CGuideDialogue()"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.UIManager
  L2_1 = L1_1
  L1_1 = L1_1.CloseUI
  L3_1 = _UPVALUE1_.Module
  L3_1 = L3_1.Guide
  L3_1 = L3_1.Field
  L3_1 = L3_1.guideDialogue3CUiIns
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.Guide
  L1_1 = L1_1.Field
  L1_1.guideDialogue3CUiIns = nil
end

-- Original source =?, lines 993-997.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:Set3CFinishedState]
GuideModule.Set3CFinishedState = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = FlagEnableGuide
  if not L2_1 then
    return
  end
  L2_1 = _UPVALUE1_.Set3CFinishedState
  L3_1 = A1_1
  return L2_1(L3_1)
end

-- Original source =?, lines 999-1003.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:Is3CFinished]
GuideModule.Is3CFinished = function(A0_1)
  local L1_1
  L1_1 = FlagEnableGuide
  if not L1_1 then
    return
  end
  L1_1 = _UPVALUE1_.Is3CFinished
  return L1_1()
end

-- Original source =?, lines 1006-1024.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:ResetNewPlayerMatchGuideVariables]
GuideModule.ResetNewPlayerMatchGuideVariables__L1006_1024 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L2_1 = FlagEnableGuide
  if not L2_1 then
    return
  end
  L2_1 = _UPVALUE1_.setdefault
  L3_1 = A1_1
  L4_1 = true
  L2_1 = L2_1(L3_1, L4_1)
  _UPVALUE1_.bResetTransferAllGuide = L2_1
  L2_1 = ""
  L3_1 = ""
  L4_1 = _UPVALUE1_.Server
  L4_1 = L4_1.TipsRecordServer
  L5_1 = L4_1
  L4_1 = L4_1.GetMap
  L6_1 = _UPVALUE1_.Server
  L6_1 = L6_1.TipsRecordServer
  L6_1 = L6_1.keys
  L6_1 = L6_1.GuideStageFinished
  L4_1 = L4_1(L5_1, L6_1)
  L5_1 = _UPVALUE1_.pairs
  L6_1 = NewPlayerLevelGuideStageWhiteList
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L10_1 = _UPVALUE1_.string
    L10_1 = L10_1.format
    L11_1 = "%s|%s=%s"
    L12_1 = L2_1
    L13_1 = L8_1
    L14_1 = _UPVALUE1_.tostring
    L15_1 = L8_1
    L14_1 = L14_1(L15_1)
    L14_1 = L4_1[L14_1]
    L10_1 = L10_1(L11_1, L12_1, L13_1, L14_1)
    L2_1 = L10_1
    L10_1 = EGuideStage
    L10_1 = L10_1.solMarkEarnings
    if L8_1 == L10_1 then
      L10_1 = _UPVALUE1_.bResetTransferAllGuide
      if not L10_1 then
    end
    else
      L10_1 = _UPVALUE1_.tostring
      L11_1 = L8_1
      L10_1 = L10_1(L11_1)
      L4_1[L10_1] = 0
    end
    L10_1 = _UPVALUE1_.string
    L10_1 = L10_1.format
    L11_1 = "%s|%s=%s"
    L12_1 = L3_1
    L13_1 = L8_1
    L14_1 = _UPVALUE1_.tostring
    L15_1 = L8_1
    L14_1 = L14_1(L15_1)
    L14_1 = L4_1[L14_1]
    L10_1 = L10_1(L11_1, L12_1, L13_1, L14_1)
    L3_1 = L10_1
  end
  L5_1 = _UPVALUE1_.Server
  L5_1 = L5_1.TipsRecordServer
  L6_1 = L5_1
  L5_1 = L5_1.SetMap
  L7_1 = _UPVALUE1_.Server
  L7_1 = L7_1.TipsRecordServer
  L7_1 = L7_1.keys
  L7_1 = L7_1.GuideStageFinished
  L8_1 = L4_1
  L5_1(L6_1, L7_1, L8_1)
  L5_1 = _UPVALUE1_.Server
  L5_1 = L5_1.TipsRecordServer
  L6_1 = L5_1
  L5_1 = L5_1.SetNumber
  L7_1 = _UPVALUE1_.Server
  L7_1 = L7_1.TipsRecordServer
  L7_1 = L7_1.keys
  L7_1 = L7_1.GuideIntroFirstDeadBody
  L8_1 = 0
  L5_1(L6_1, L7_1, L8_1)
  L5_1 = _UPVALUE2_
  L6_1 = L2_1
  L7_1 = "\n"
  L8_1 = L3_1
  L5_1(L6_1, L7_1, L8_1)
end

-- Original source =?, lines 1026-1040.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:SendClientCommonEventLog]
GuideModule.SendClientCommonEventLog = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = FlagEnableGuide
  if not L2_1 then
    return
  end
  L2_1 = A1_1 // 100000
  if L2_1 == 142 or L2_1 == 242 or L2_1 == 141 or L2_1 == 142 then
    L3_1 = _UPVALUE1_.table
    L3_1 = L3_1.contains
    L4_1 = A0_1.Field
    L4_1 = L4_1.sendOnceSpecLogIds
    L5_1 = A1_1
    L3_1 = L3_1(L4_1, L5_1)
    if L3_1 then
      L3_1 = _UPVALUE2_
      L4_1 = "SendClientCommonEventLog same id start with:"
      L5_1 = L2_1
      L6_1 = A1_1
      L3_1(L4_1, L5_1, L6_1)
      return
    end
    L3_1 = _UPVALUE1_.table
    L3_1 = L3_1.insert
    L4_1 = A0_1.Field
    L4_1 = L4_1.sendOnceSpecLogIds
    L5_1 = A1_1
    L3_1(L4_1, L5_1)
  end
  L3_1 = _UPVALUE1_.LogAnalysisTool
  L3_1 = L3_1.DoSendClientCommonEventLog
  L4_1 = A1_1
  L3_1(L4_1)
end

-- Original source =?, lines 1042-1046.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:SetCustomRooleteeMedItem]
GuideModule.SetCustomRooleteeMedItem = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1
  L3_1 = FlagEnableGuide
  if not L3_1 then
    return
  end
  L3_1 = _UPVALUE1_.SetCustomRooleteeMedItem
  L4_1 = A1_1
  L5_1 = A2_1
  L3_1(L4_1, L5_1)
end

-- Original source =?, lines 1048-1050.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:CommonSetGuideUIValidState]
GuideModule.CommonSetGuideUIValidState = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1
  L4_1 = CommonSetGuideUIValidState
  L5_1 = A1_1
  L6_1 = A2_1
  L7_1 = A3_1
  L4_1(L5_1, L6_1, L7_1)
end

-- Original source =?, lines 1055-1061.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OnPauseGuideUI]
GuideModule.OnPauseGuideUI = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1
  if A2_1 then
    L3_1 = A0_1.Field
    L4_1 = L3_1
    L3_1 = L3_1.AddPauseGuideUINum
    L5_1 = A1_1
    L3_1(L4_1, L5_1)
  else
    L3_1 = A0_1.Field
    L4_1 = L3_1
    L3_1 = L3_1.ReducePauseGuideUINum
    L5_1 = A1_1
    L3_1(L4_1, L5_1)
  end
end

-- Original source =?, lines 1065-1067.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:CloseAllUI]
GuideModule.CloseAllUI = function(A0_1)
  local L1_1
  L1_1 = CommonCloseAllCacheGuideUI
  L1_1()
end

-- Original source =?, lines 1074-1093.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OpenGuidePopWindowUI]
GuideModule.OpenGuidePopWindowUI = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L4_1 = A0_1
  L3_1 = A0_1.CloseGuidePopWindowUI
  L5_1 = A1_1
  L3_1(L4_1, L5_1)
  L3_1 = _ENV
  L4_1 = "OpenGuidePopWindowUI"
  L5_1 = A1_1
  L3_1(L4_1, L5_1)
  L3_1 = _UPVALUE1_.GetGuidePopWindowShowData
  L4_1 = A1_1
  L3_1 = L3_1(L4_1)

  function L4_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    L1_2 = A0_1
    L2_2 = L1_2
    L1_2 = L1_2.CloseGuidePopWindowUI
    L3_2 = _UPVALUE1_
    L1_2(L2_2, L3_2)
    L1_2 = _UPVALUE2_
    if L1_2 then
      L1_2 = _UPVALUE2_
      L2_2 = A0_2
      L1_2(L2_2)
    end
    L1_2 = _UPVALUE3_.EPopWindowCloseLogId
    L2_2 = _UPVALUE1_
    L1_2 = L1_2[L2_2]
    if L1_2 then
      L1_2 = A0_1
      L2_2 = L1_2
      L1_2 = L1_2.SendGuideSpecLog
      L3_2 = _UPVALUE3_.EPopWindowCloseLogId
      L4_2 = _UPVALUE1_
      L3_2 = L3_2[L4_2]
      L1_2(L2_2, L3_2)
    end
  end

  L3_1.callbackOnEnd = L4_1
  L4_1 = _UPVALUE3_.IsHD
  L4_1 = L4_1()
  if L4_1 then
    L4_1 = _UPVALUE3_.UIName2ID
    L4_1 = L4_1.GuideHDPopWindowUI
    if L4_1 then
      goto lbl_23
    end
  end
  L4_1 = _UPVALUE3_.UIName2ID
  L4_1 = L4_1.GuidePopWindowUI
  ::lbl_23::
  L5_1 = _UPVALUE1_.CommonOpenCacheGuideUI
  L6_1 = L4_1
  L7_1 = A1_1
  L8_1 = L3_1
  L5_1(L6_1, L7_1, L8_1)
end

-- Original source =?, lines 1096-1109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:CloseGuidePopWindowUI]
GuideModule.CloseGuidePopWindowUI = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = _ENV
  L3_1 = "CloseGuidePopWindowUI"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_.IsHD
  L2_1 = L2_1()
  if L2_1 then
    L2_1 = _UPVALUE1_.UIName2ID
    L2_1 = L2_1.GuideHDPopWindowUI
    if L2_1 then
      goto lbl_15
    end
  end
  L2_1 = _UPVALUE1_.UIName2ID
  L2_1 = L2_1.GuidePopWindowUI
  ::lbl_15::
  L3_1 = _UPVALUE2_.CommonCloseCacheGuideUI
  L4_1 = L2_1
  L5_1 = A1_1
  L3_1 = L3_1(L4_1, L5_1)
  if A1_1 and L3_1 then
    L4_1 = _ENV
    L5_1 = "CloseGuidePopWindowUI success"
    L6_1 = A1_1
    L4_1(L5_1, L6_1)
    L4_1 = _UPVALUE3_.Get
    L5_1 = _UPVALUE1_.GetWorld
    L5_1, L6_1, L7_1 = L5_1()
    L4_1 = L4_1(L5_1, L6_1, L7_1)
    L6_1 = L4_1
    L5_1 = L4_1.NtfGuidePopWindowClose
    L7_1 = A1_1
    L5_1(L6_1, L7_1)
    L5_1 = _UPVALUE4_.TutorialLevelFirstBattlePopWindowId
    if A1_1 == L5_1 then
      L5_1 = _UPVALUE1_.Module
      L5_1 = L5_1.GCloudSDK
      L6_1 = L5_1
      L5_1 = L5_1.OnNewPlayerGuideStartReport
      L5_1(L6_1)
    end
  end
end

-- Original source =?, lines 1112-1114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OpenGuideHDPopWindowUI]
GuideModule.OpenGuideHDPopWindowUI = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.OpenGuidePopWindowUI
  L4_1 = A1_1
  L5_1 = nil
  L2_1(L3_1, L4_1, L5_1)
end

-- Original source =?, lines 1115-1117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:CloseGuideHDPopWindowUI]
GuideModule.CloseGuideHDPopWindowUI = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.CloseGuidePopWindowUI
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 1128-1135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OpenGuideHDPopButtonUI]
GuideModule.OpenGuideHDPopButtonUI = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = IsHD
  L2_1 = L2_1()
  if not L2_1 then
    return
  end
  L3_1 = A0_1
  L2_1 = A0_1.CloseGuideHDPopButtonUI
  L2_1(L3_1)
  L2_1 = _UPVALUE1_
  L3_1 = "OpenGuideHDPopButtonUI"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L2_1 = {}
  L2_1.word = A1_1
  L3_1 = _UPVALUE2_.CommonOpenCacheGuideUI
  L4_1 = UIName2ID
  L4_1 = L4_1.GuideHDPopButtonUI
  L5_1 = 0
  L6_1 = L2_1
  L3_1(L4_1, L5_1, L6_1)
end

-- Original source =?, lines 1142-1154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:ChangeGuideHDPopButtonStrengh]
GuideModule.ChangeGuideHDPopButtonStrengh = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = _ENV
  L3_1 = "ChangeGuideHDPopButtonStrengh"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_.IsHD
  L2_1 = L2_1()
  if not L2_1 then
    return
  end
  L2_1 = _UPVALUE1_.Module
  L2_1 = L2_1.Guide
  L2_1 = L2_1.Field
  L2_1 = L2_1.curUseUIDict
  L3_1 = _UPVALUE1_.UIName2ID
  L3_1 = L3_1.GuideHDPopButtonUI
  L2_1 = L2_1[L3_1]
  if not L2_1 then
    return
  end
  if L2_1 then
    L3_1 = L2_1[0]
    if L3_1 then
      L5_1 = L3_1
      L4_1 = L3_1.ChangeStrengh
      L6_1 = A1_1
      L4_1(L5_1, L6_1)
    end
  end
end

-- Original source =?, lines 1156-1160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:CloseGuideHDPopButtonUI]
GuideModule.CloseGuideHDPopButtonUI = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = "CloseGuideHDPopButtonUI"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.IsHD
  L1_1 = L1_1()
  if not L1_1 then
    return
  end
  L1_1 = _UPVALUE2_.CommonCloseCacheGuideUI
  L2_1 = _UPVALUE1_.UIName2ID
  L2_1 = L2_1.GuideHDPopButtonUI
  L1_1(L2_1)
end

-- Original source =?, lines 1173-1227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OpenGuideHDPopTipsUI]
GuideModule.OpenGuideHDPopTipsUI = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L4_1 = IsHD
  L4_1 = L4_1()
  if not L4_1 then
    return
  end
  L5_1 = A0_1
  L4_1 = A0_1.CloseGuideHDPopTipsUI
  L6_1 = A1_1
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_
  L5_1 = "OpenGuideHDPopTipsUI"
  L6_1 = A1_1
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE2_.TableGuidePopWindowConfig
  L4_1 = L4_1[A1_1]
  L5_1 = {}
  L6_1 = _UPVALUE3_.GetRealPopWindowDesc
  L7_1 = L4_1
  L6_1 = L6_1(L7_1)
  L7_1 = ipairs
  L8_1 = L6_1
  L7_1, L8_1, L9_1 = L7_1(L8_1)
  for L10_1, L11_1 in L7_1, L8_1, L9_1 do
    L12_1 = {}
    L13_1 = L11_1.Title
    L12_1.title = L13_1
    L13_1 = L11_1.DescText
    L12_1.descText = L13_1
    L13_1 = L11_1.ExContentType
    L12_1.exContentType = L13_1
    L13_1 = L11_1.ExContentParams
    L12_1.exContentParams = L13_1
    L13_1 = L11_1.Image
    L12_1.Image = L13_1
    L13_1 = L11_1.CompleteConditionText
    L12_1.completeText = L13_1
    L13_1 = L11_1.CompleteConditionTextAndKey
    L13_1 = L13_1.ActionName
    if L13_1 ~= "None" then
      L13_1 = L11_1.CompleteConditionTextAndKey
      L13_1 = L13_1.ActionName
      if L13_1 ~= "" then
        L13_1 = {}
        L14_1 = L11_1.CompleteConditionTextAndKey
        L14_1 = L14_1.ActionName
        L13_1.ActionName = L14_1
        L14_1 = L11_1.CompleteConditionTextAndKey
        L14_1 = L14_1.LeftText
        L13_1.LeftText = L14_1
        L12_1.completeTextAndKey = L13_1
      end
    end
    L13_1 = table
    L13_1 = L13_1.insert
    L14_1 = L5_1
    L15_1 = L12_1
    L13_1(L14_1, L15_1)
  end
  L7_1 = {}
  L8_1 = L6_1[1]
  L8_1 = L8_1.Title
  L7_1.title = L8_1
  L7_1.descInfo = L5_1
  L7_1.bNotShowCompleteUI = A2_1
  L8_1 = A1_1 % 2
  L7_1.useMediaIndex = L8_1
  L8_1 = L4_1.ShowType
  L7_1.showType = L8_1
  L8_1 = L4_1.AutoTime
  L7_1.autoTime = L8_1
  L8_1 = L4_1.AutoTimeEndMethod
  L7_1.autoTimeEndMethod = L8_1

  function L8_1()
    local L0_2, L1_2, L2_2
    L0_2 = _UPVALUE0_
    if L0_2 then
      L0_2 = _UPVALUE0_
      L0_2()
    end
    L0_2 = A0_1
    L1_2 = L0_2
    L0_2 = L0_2.CloseGuideHDPopTipsUI
    L2_2 = _UPVALUE2_
    L0_2(L1_2, L2_2)
  end

  L7_1.callbackOnEnd = L8_1
  L8_1 = _UPVALUE3_.GetRealPopWindowAudio
  L9_1 = L4_1
  L8_1 = L8_1(L9_1)
  L7_1.audio = L8_1
  L8_1 = _UPVALUE3_.CommonOpenCacheGuideUI
  L9_1 = UIName2ID
  L9_1 = L9_1.GuideHDPopTipsUI
  L10_1 = A1_1
  L11_1 = L7_1
  L8_1(L9_1, L10_1, L11_1)
end

-- Original source =?, lines 1229-1235.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:CloseGuideHDPopTipsUI]
GuideModule.CloseGuideHDPopTipsUI = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = IsHD
  L2_1 = L2_1()
  if not L2_1 then
    return
  end
  L2_1 = _UPVALUE1_
  L3_1 = "CloseGuideHDPopTipsUI"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE2_.CommonCloseCacheGuideUI
  L3_1 = UIName2ID
  L3_1 = L3_1.GuideHDPopTipsUI
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 1243-1260.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:SetGuideHDPopTipsUIComplete]
GuideModule.SetGuideHDPopTipsUIComplete = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L4_1 = _ENV
  L5_1 = "SetGuideHDPopTipsUIComplete"
  L6_1 = A1_1
  L7_1 = A2_1
  L4_1(L5_1, L6_1, L7_1)
  L4_1 = _UPVALUE1_.Module
  L4_1 = L4_1.Guide
  L4_1 = L4_1.Field
  L4_1 = L4_1.curUseUIDict
  L5_1 = _UPVALUE1_.UIName2ID
  L5_1 = L5_1.GuideHDPopTipsUI
  L4_1 = L4_1[L5_1]
  if not L4_1 then
    return
  end
  if A1_1 and 0 < A1_1 then
    L5_1 = L4_1[A1_1]
    if L5_1 then
      function L6_1()
        local L0_2, L1_2, L2_2
        
        L0_2 = A0_1
        L1_2 = L0_2
        L0_2 = L0_2.CloseGuideHDPopTipsUI
        L2_2 = _UPVALUE1_
        L0_2(L1_2, L2_2)
        L0_2 = _UPVALUE2_
        if L0_2 then
          L0_2 = _UPVALUE2_
          L0_2()
        end
      end
      
      L8_1 = L5_1
      L7_1 = L5_1.PlayComplete
      L9_1 = L6_1
      L7_1(L8_1, L9_1)
    end
  end
end

-- Original source =?, lines 1268-1307.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OpenGuideHDPopFunctionDescUI]
GuideModule.OpenGuideHDPopFunctionDescUI = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L4_1 = A0_1
  L3_1 = A0_1.CloseGuideHDPopFunctionDescUI
  L5_1 = A1_1
  L3_1(L4_1, L5_1)
  L3_1 = _ENV
  L4_1 = "OpenGuideHDPopFunctionDescUI"
  L5_1 = A1_1
  L3_1(L4_1, L5_1)
  L3_1 = _UPVALUE1_.TableGuidePopFunctionDescConfig
  L3_1 = L3_1[A1_1]
  if not L3_1 then
    L4_1 = _UPVALUE2_
    L5_1 = "OpenGuideHDPopFunctionDescUI id invalid"
    L6_1 = A1_1
    L4_1(L5_1, L6_1)
    return
  end
  L4_1 = {}
  L5_1 = L3_1.Title
  L4_1.title = L5_1
  L5_1 = L3_1.bUseBtnGotoSummary
  L4_1.bUseBtnGotoSummary = L5_1
  L5_1 = L3_1.Position
  if not L5_1 then
    L5_1 = 0
  end
  L4_1.position = L5_1
  L5_1 = L3_1.bUseBtnSkipGuide
  L4_1.bUseBtnSkipGuide = L5_1
  L5_1 = L3_1.bNotMask
  L4_1.bNotMask = L5_1
  L5_1 = L3_1.ShowType
  L4_1.showType = L5_1
  L5_1 = L3_1.AutoTime
  L4_1.autoTime = L5_1
  L5_1 = L3_1.AutoTimeEndMethod
  L4_1.autoTimeEndMethod = L5_1
  L5_1 = L3_1.Audio
  L4_1.tipsAudio = L5_1
  L5_1 = L3_1.DescInfo
  L4_1.descInfo = L5_1
  L5_1 = _UPVALUE3_.IsHD
  L5_1 = L5_1()
  if L5_1 then
    L5_1 = L3_1.DescInfoForHDWithGamepad
    L4_1.DescInfoForHDWithGamepad = L5_1
    L5_1 = L3_1.AudioForHDWithGamepad
    L4_1.AudioForHDWithGamepad = L5_1
  end

  function L5_1()
    local L0_2, L1_2, L2_2, L3_2
    L0_2 = A0_1
    L1_2 = L0_2
    L0_2 = L0_2.CloseGuideHDPopFunctionDescUI
    L2_2 = _UPVALUE1_
    L0_2(L1_2, L2_2)
    L0_2 = _UPVALUE2_
    if L0_2 then
      L0_2 = _UPVALUE2_
      L0_2()
    end
    L0_2 = _UPVALUE3_.import
    L1_2 = "GuideUtils"
    L0_2 = L0_2(L1_2)
    L1_2 = L0_2.BoardcastOnPopFunctionClosed
    L2_2 = _UPVALUE3_.GetWorld
    L2_2 = L2_2()
    L3_2 = _UPVALUE1_
    L1_2(L2_2, L3_2)
  end

  L4_1.callbackOnEnd = L5_1
  L5_1 = _UPVALUE4_.CommonOpenCacheGuideUI
  L6_1 = _UPVALUE3_.UIName2ID
  L6_1 = L6_1.GuideHDCommonDescUI
  L7_1 = A1_1
  L8_1 = L4_1
  L5_1(L6_1, L7_1, L8_1)
end

-- Original source =?, lines 1309-1312.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:CloseGuideHDPopFunctionDescUI]
GuideModule.CloseGuideHDPopFunctionDescUI = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = "CloseGuideHDPopFunctionDescUI"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_.CommonCloseCacheGuideUI
  L3_1 = _UPVALUE2_.UIName2ID
  L3_1 = L3_1.GuideHDCommonDescUI
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 1322-1429.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OpenGuideHDClickUI].<upvalue:orig>
GuideModule.OpenGuideHDClickUI = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1
  L4_1 = A0_1
  L3_1 = A0_1.CloseGuideHDClickUI
  L5_1 = A1_1
  L3_1(L4_1, L5_1)
  L3_1 = _ENV
  L4_1 = "OpenGuideHDClickUI"
  L5_1 = A1_1
  L3_1(L4_1, L5_1)
  L3_1 = _UPVALUE1_.TableGuideClickConfig
  L3_1 = L3_1[A1_1]
  L4_1 = _UPVALUE2_.Facade
  L4_1 = L4_1.TableManager
  L5_1 = L4_1
  L4_1 = L4_1.GetTable
  L6_1 = "LuaAsset/StackBgAssetConfig"
  L7_1 = false
  L4_1 = L4_1(L5_1, L6_1, L7_1)
  L5_1 = {}
  L6_1 = _UPVALUE3_.GetRealClickTipsText
  L7_1 = L3_1
  L6_1 = L6_1(L7_1)
  L5_1.tipsText = L6_1
  L6_1 = L3_1.Options
  L5_1.options = L6_1
  L6_1 = _UPVALUE3_.GetRealClickTipsAudio
  L7_1 = L3_1
  L6_1 = L6_1(L7_1)
  L5_1.tipsAudio = L6_1
  L6_1 = L3_1.ExLoopAnimType
  L5_1.exLoopAnimType = L6_1
  L6_1 = {}
  L5_1.clipDataList = L6_1
  L5_1.clickID = A1_1
  L6_1 = L3_1.TipsPosType
  L5_1.tipsPosType = L6_1
  L6_1 = L3_1.bAutoHideOnPopUIChange
  L5_1.bAutoHideOnPopUIChange = L6_1
  L6_1 = _UPVALUE2_.ipairs
  L7_1 = L3_1.UIWidgetId
  L6_1, L7_1, L8_1 = L6_1(L7_1)
  for L9_1, L10_1 in L6_1, L7_1, L8_1 do
    L11_1 = _UPVALUE1_.TableGuideWidgetConfig
    L11_1 = L11_1[L10_1]
    if not L11_1 then
      L12_1 = _UPVALUE4_
      L13_1 = "OpenGuideHDClickUI no widgetConfig"
      L14_1 = L10_1
      L15_1 = _UPVALUE1_.TableGuideWidgetConfig
      L15_1 = #L15_1
      L12_1(L13_1, L14_1, L15_1)
      return
    end
    L12_1 = _UPVALUE3_.GetWidgetByConfig
    L13_1 = L11_1
    L12_1, L13_1, L14_1 = L12_1(L13_1)
    if L12_1 or L14_1 then
      function L15_1(A0_2)
        local L1_2, L2_2, L3_2, L4_2
        
        L1_2 = {}
        L1_2.targetWidget = A0_2
        L2_2 = _UPVALUE0_.EMaskTexturePath
        L3_2 = _UPVALUE1_.MaskImageType
        L4_2 = _UPVALUE2_
        L3_2 = L3_2[L4_2]
        L2_2 = L2_2[L3_2]
        if not L2_2 then
          L2_2 = _UPVALUE0_.DefaultMaskTexturePath
        end
        L1_2.maskImg = L2_2
        L2_2 = _UPVALUE1_.UIOffset
        L1_2.uiOffset = L2_2
        L2_2 = _UPVALUE1_.TriangleUIOffset
        L1_2.triangleUIOffset = L2_2
        L2_2 = _UPVALUE1_.TriangleScale
        L1_2.triangleScale = L2_2
        L2_2 = _UPVALUE1_.UIType
        L3_2 = _UPVALUE2_
        L2_2 = L2_2[L3_2]
        if L2_2 ~= 0 then
          L2_2 = _UPVALUE1_.UIType
          L3_2 = _UPVALUE2_
          L2_2 = L2_2[L3_2]
          if L2_2 then
            goto lbl_31
          end
        end
        L2_2 = _UPVALUE1_.MaskImageType
        L3_2 = _UPVALUE2_
        L2_2 = L2_2[L3_2]
        ::lbl_31::
        L1_2.uiType = L2_2
        L2_2 = _UPVALUE3_.table
        L2_2 = L2_2.insert
        L3_2 = _UPVALUE4_.clipDataList
        L4_2 = L1_2
        L2_2(L3_2, L4_2)
      end
      
      if L14_1 then
        L16_1 = _UPVALUE2_.pairs
        L17_1 = L14_1
        L16_1, L17_1, L18_1 = L16_1(L17_1)
        for L19_1, L20_1 in L16_1, L17_1, L18_1 do
          L21_1 = L15_1
          L22_1 = L20_1
          L21_1(L22_1)
        end
      else
        L16_1 = L15_1
        L17_1 = L12_1
        L16_1(L17_1)
      end
      if L13_1 then
        L16_1 = L13_1.UISettings
        if L16_1 then
          L16_1 = L13_1.UISettings
          L16_1 = L16_1.UILayer
          L17_1 = _UPVALUE2_.EUILayer
          L17_1 = L17_1.Stack
          if L16_1 == L17_1 then
            L16_1 = L13_1.UISettings
            L16_1 = L16_1.BPKey
            if L16_1 and L4_1 then
              L17_1 = L4_1[L16_1]
              if L17_1 then
                L17_1 = L4_1[L16_1]
                L18_1 = L17_1.BackgroundType
                L19_1 = _UPVALUE5_.Image
                if L18_1 == L19_1 then
                  L18_1 = L17_1.DisplayAssetPath
                  if L18_1 then
                    L18_1 = L17_1.DisplayAssetPath
                    L5_1.maskBg = L18_1
                  end
                end
              end
            end
          end
        end
      end
    else
      L15_1 = _UPVALUE2_.logbox
      L16_1 = "this step guide target widget is nil,"
      L17_1 = A1_1
      L18_1 = L11_1.BpPath
      L19_1 = L11_1.WidgetName
      L20_1 = L11_1.UIName
      L15_1(L16_1, L17_1, L18_1, L19_1, L20_1)
    end
  end
  L6_1 = {}
  L5_1.clipDataListOnlyDisplay = L6_1
  L6_1 = L5_1.clipDataList
  L6_1 = #L6_1
  L7_1 = _UPVALUE2_.ipairs
  L8_1 = L3_1.UIWidgetIdOnlyDisplay
  L7_1, L8_1, L9_1 = L7_1(L8_1)
  for L10_1, L11_1 in L7_1, L8_1, L9_1 do
    L12_1 = L10_1 + L6_1
    L13_1 = _UPVALUE1_.TableGuideWidgetConfig
    L13_1 = L13_1[L11_1]
    L14_1 = _UPVALUE3_.GetWidgetByConfig
    L15_1 = L13_1
    L14_1, L15_1, L16_1 = L14_1(L15_1)
    if L14_1 or L16_1 then
      function L17_1(A0_2)
        local L1_2, L2_2, L3_2, L4_2
        
        L1_2 = {}
        L1_2.targetWidget = A0_2
        L2_2 = _UPVALUE0_.EMaskTexturePath
        L3_2 = _UPVALUE1_.MaskImageType
        L4_2 = _UPVALUE2_
        L3_2 = L3_2[L4_2]
        L2_2 = L2_2[L3_2]
        if not L2_2 then
          L2_2 = _UPVALUE0_.DefaultMaskTexturePath
        end
        L1_2.maskImg = L2_2
        L2_2 = _UPVALUE1_.UIOffset
        L1_2.uiOffset = L2_2
        L2_2 = _UPVALUE1_.TriangleUIOffset
        L1_2.triangleUIOffset = L2_2
        L2_2 = _UPVALUE1_.TriangleScale
        L1_2.triangleScale = L2_2
        L2_2 = _UPVALUE1_.UIType
        L3_2 = _UPVALUE2_
        L2_2 = L2_2[L3_2]
        if L2_2 ~= 0 then
          L2_2 = _UPVALUE1_.UIType
          L3_2 = _UPVALUE2_
          L2_2 = L2_2[L3_2]
          if L2_2 then
            goto lbl_31
          end
        end
        L2_2 = _UPVALUE1_.MaskImageType
        L3_2 = _UPVALUE2_
        L2_2 = L2_2[L3_2]
        ::lbl_31::
        L1_2.uiType = L2_2
        L2_2 = _UPVALUE3_.table
        L2_2 = L2_2.insert
        L3_2 = _UPVALUE4_.clipDataListOnlyDisplay
        L4_2 = L1_2
        L2_2(L3_2, L4_2)
      end
      
      if L16_1 then
        L18_1 = _UPVALUE2_.pairs
        L19_1 = L16_1
        L18_1, L19_1, L20_1 = L18_1(L19_1)
        for L21_1, L22_1 in L18_1, L19_1, L20_1 do
          L23_1 = L17_1
          L24_1 = L22_1
          L23_1(L24_1)
        end
      else
        L18_1 = L17_1
        L19_1 = L14_1
        L18_1(L19_1)
      end
    else
      L17_1 = _UPVALUE2_.logbox
      L18_1 = "this step guide target widget is nil,"
      L19_1 = A1_1
      L20_1 = L13_1.BpPath
      L21_1 = L13_1.WidgetName
      L22_1 = L13_1.UIName
      L17_1(L18_1, L19_1, L20_1, L21_1, L22_1)
    end
  end
  L7_1 = L3_1.MaskBgImage
  if L7_1 then
    L7_1 = _UPVALUE2_.FLuaHelper
    L7_1 = L7_1.SoftObjectPtrToString
    L8_1 = L3_1.MaskBgImage
    L7_1 = L7_1(L8_1)
    L5_1.maskBg = L7_1
  end
  L7_1 = L5_1.maskBg
  if L7_1 then
    L7_1 = L5_1.maskBg
    if L7_1 ~= "" then
      L7_1 = L3_1.IsNotMaskTopBar
      L5_1.bNotMaskTopBar = L7_1
    end
  end

  function L7_1()
    local L0_2, L1_2, L2_2
    L0_2 = A0_1
    L1_2 = L0_2
    L0_2 = L0_2.CloseGuideHDPopFunctionDescUI
    L2_2 = _UPVALUE1_
    L0_2(L1_2, L2_2)
  end

  L5_1.callbackOnEnd = L7_1
  L7_1 = _UPVALUE3_.CommonOpenCacheGuideUI
  L8_1 = _UPVALUE2_.UIName2ID
  L8_1 = L8_1.GuideHDClickUI
  L9_1 = A1_1
  L10_1 = L5_1
  L7_1(L8_1, L9_1, L10_1)
end

-- Original source =?, lines 1431-1434.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:CloseGuideHDClickUI]
GuideModule.CloseGuideHDClickUI = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = "CloseGuideHDClickUI"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_.CommonCloseCacheGuideUI
  L3_1 = _UPVALUE2_.UIName2ID
  L3_1 = L3_1.GuideHDClickUI
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 1436-1511.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OpenGuideHDWeakClickUI].<upvalue:orig>
GuideModule.OpenGuideHDWeakClickUI = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
  L4_1 = A0_1
  L3_1 = A0_1.CloseGuideHDWeakClickUI
  L5_1 = A1_1
  L3_1(L4_1, L5_1)
  L3_1 = _ENV
  L4_1 = "OpenGuideHDWeakClickUI"
  L5_1 = A1_1
  L3_1(L4_1, L5_1)
  L3_1 = _UPVALUE1_.TableGuideClickConfig
  L3_1 = L3_1[A1_1]
  L4_1 = {}
  L5_1 = {}
  L4_1.clipDataList = L5_1
  L5_1 = _UPVALUE2_.GetRealClickTipsAudio
  L6_1 = L3_1
  L5_1 = L5_1(L6_1)
  L4_1.tipsAudio = L5_1
  L5_1 = _UPVALUE2_.GetRealClickTipsText
  L6_1 = L3_1
  L5_1 = L5_1(L6_1)
  L4_1.tipsText = L5_1
  L5_1 = L3_1.Options
  L4_1.options = L5_1
  L4_1.clickID = A1_1
  L5_1 = _UPVALUE3_.ipairs
  L6_1 = L3_1.UIWidgetId
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L10_1 = _UPVALUE1_.TableGuideWidgetConfig
    L10_1 = L10_1[L9_1]
    L11_1 = _UPVALUE2_.GetWidgetByConfig
    L12_1 = L10_1
    L11_1, L12_1, L13_1 = L11_1(L12_1)
    if L11_1 or L13_1 then
      function L14_1(A0_2)
        local L1_2, L2_2, L3_2, L4_2
        
        L1_2 = {}
        L1_2.targetWidget = A0_2
        L2_2 = _UPVALUE0_.UIOffset
        L1_2.uiOffset = L2_2
        L2_2 = _UPVALUE0_.TriangleUIOffset
        L1_2.triangleUIOffset = L2_2
        L2_2 = _UPVALUE0_.TriangleScale
        L1_2.triangleScale = L2_2
        L2_2 = _UPVALUE0_.UIType
        L3_2 = _UPVALUE1_
        L2_2 = L2_2[L3_2]
        if L2_2 ~= 0 then
          L2_2 = _UPVALUE0_.UIType
          L3_2 = _UPVALUE1_
          L2_2 = L2_2[L3_2]
          if L2_2 then
            goto lbl_22
          end
        end
        L2_2 = _UPVALUE0_.MaskImageType
        L3_2 = _UPVALUE1_
        L2_2 = L2_2[L3_2]
        ::lbl_22::
        L1_2.uiType = L2_2
        L2_2 = _UPVALUE2_.table
        L2_2 = L2_2.insert
        L3_2 = _UPVALUE3_.clipDataList
        L4_2 = L1_2
        L2_2(L3_2, L4_2)
      end
      
      if L13_1 then
        L15_1 = _UPVALUE3_.pairs
        L16_1 = L13_1
        L15_1, L16_1, L17_1 = L15_1(L16_1)
        for L18_1, L19_1 in L15_1, L16_1, L17_1 do
          L20_1 = L14_1
          L21_1 = L19_1
          L20_1(L21_1)
        end
      else
        L15_1 = L14_1
        L16_1 = L11_1
        L15_1(L16_1)
      end
    else
      L14_1 = _UPVALUE4_
      L15_1 = "this step guide target widget is nil,"
      L16_1 = A1_1
      L17_1 = L10_1.BpPath
      L18_1 = L10_1.WidgetName
      L19_1 = L10_1.UIName
      L14_1(L15_1, L16_1, L17_1, L18_1, L19_1)
    end
  end
  L5_1 = L4_1.clipDataList
  L5_1 = #L5_1
  if L5_1 == 0 then
    L5_1 = _UPVALUE4_
    L6_1 = "showData.clipDataList num is 0"
    L7_1 = A1_1
    L5_1(L6_1, L7_1)
    return
  end
  L5_1 = L3_1.UIWidgetIdForCalSizeAndPos
  if 0 < L5_1 then
    L5_1 = _UPVALUE1_.TableGuideWidgetConfig
    L6_1 = L3_1.UIWidgetIdForCalSizeAndPos
    L5_1 = L5_1[L6_1]
    L6_1 = _UPVALUE2_.GetWidgetByConfig
    L7_1 = L5_1
    L6_1, L7_1, L8_1 = L6_1(L7_1)
    if L6_1 then
      L9_1 = {}
      L9_1.targetWidget = L6_1
      L10_1 = L3_1.UIOffset
      L9_1.uiOffset = L10_1
      L10_1 = L3_1.TriangleUIOffset
      L9_1.triangleUIOffset = L10_1
      L10_1 = L3_1.TriangleScale
      L9_1.triangleScale = L10_1
      L10_1 = L3_1.UIType
      L10_1 = L10_1[1]
      if L10_1 ~= 0 then
        L10_1 = L3_1.UIType
        L10_1 = L10_1[1]
        if L10_1 then
          goto lbl_102
        end
      end
      L10_1 = L3_1.MaskImageType
      L10_1 = L10_1[1]
      ::lbl_102::
      L9_1.uiType = L10_1
      L4_1.uiForCalSizeAndPosData = L9_1
    else
      L9_1 = _UPVALUE5_
      L10_1 = "this step widget ForCalSizeAndPos is nil,"
      L11_1 = L3_1.UIWidgetIdForCalSizeAndPos
      L12_1 = L5_1.BpPath
      L13_1 = L5_1.WidgetName
      L14_1 = L5_1.UIName
      L9_1(L10_1, L11_1, L12_1, L13_1, L14_1)
    end
  end

  function L5_1()
    local L0_2, L1_2, L2_2
    L0_2 = A0_1
    L1_2 = L0_2
    L0_2 = L0_2.CloseGuideHDPopFunctionDescUI
    L2_2 = _UPVALUE1_
    L0_2(L1_2, L2_2)
  end

  L4_1.callbackOnEnd = L5_1
  L5_1 = _UPVALUE2_.CommonOpenCacheGuideUI
  L6_1 = _UPVALUE3_.UIName2ID
  L6_1 = L6_1.GuideHDWeakClickUI
  L7_1 = A1_1
  L8_1 = L4_1
  L5_1(L6_1, L7_1, L8_1)
end

-- Original source =?, lines 1513-1516.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:CloseGuideHDWeakClickUI]
GuideModule.CloseGuideHDWeakClickUI = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = "CloseGuideHDWeakClickUI"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_.CommonCloseCacheGuideUI
  L3_1 = _UPVALUE2_.UIName2ID
  L3_1 = L3_1.GuideHDWeakClickUI
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 1526-1529.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OpenGuideHDPopTipsUIAndClickUI]
GuideModule.OpenGuideHDPopTipsUIAndClickUI = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1
  L4_1 = A0_1
  L3_1 = A0_1.OpenGuideHDPopTipsUI
  L5_1 = A1_1
  L6_1 = true
  L3_1(L4_1, L5_1, L6_1)
  L4_1 = A0_1
  L3_1 = A0_1.OpenGuideHDWeakClickUI
  L5_1 = A2_1
  L6_1 = A1_1
  L3_1(L4_1, L5_1, L6_1)
end

-- Original source =?, lines 1531-1534.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:CloseGuideHDPopTipsUIAndClickUI]
GuideModule.CloseGuideHDPopTipsUIAndClickUI = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1
  L3_1 = CommonCloseCacheGuideUI
  L4_1 = _UPVALUE1_.UIName2ID
  L4_1 = L4_1.GuideHDPopTipsUI
  L5_1 = A1_1
  L3_1(L4_1, L5_1)
  L3_1 = CommonCloseCacheGuideUI
  L4_1 = _UPVALUE1_.UIName2ID
  L4_1 = L4_1.GuideHDWeakClickUI
  L5_1 = A2_1
  L3_1(L4_1, L5_1)
end

-- Original source =?, lines 1544-1566.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OpenGuideHDPopFunctionDescAndWeakClickUI]
GuideModule.OpenGuideHDPopFunctionDescAndWeakClickUI = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L3_1 = TableGuidePopFunctionDescConfig
  L3_1 = L3_1[A1_1]
  if not L3_1 then
    L4_1 = _UPVALUE1_
    L5_1 = "OpenGuideHDPopFunctionDescAndWeakClickUI id invalid"
    L6_1 = A1_1
    L4_1(L5_1, L6_1)
    return
  end
  L4_1 = L3_1.ClickConfigId
  L4_1 = L4_1[1]

  function L5_1()
    local L0_2, L1_2, L2_2, L3_2
    L0_2 = _UPVALUE0_.Module
    L0_2 = L0_2.Guide
    L1_2 = L0_2
    L0_2 = L0_2.CloseGuideHDWeakClickUI
    L2_2 = _UPVALUE1_
    L0_2(L1_2, L2_2)
    L0_2 = _UPVALUE0_.import
    L1_2 = "GuideUtils"
    L0_2 = L0_2(L1_2)
    L1_2 = L0_2.BoardcastOnGuideClickUIClosed
    L2_2 = _UPVALUE0_.GetWorld
    L2_2 = L2_2()
    L3_2 = _UPVALUE1_
    L1_2(L2_2, L3_2)
    L1_2 = _UPVALUE2_
    if L1_2 then
      L1_2 = _UPVALUE2_
      L1_2()
    end
    L1_2 = EGuideEvent
    L1_2 = L1_2.evtCloseHDPopFunctionDescAndWeakClick
    L2_2 = L1_2
    L1_2 = L1_2.Invoke
    L1_2(L2_2)
  end

  L7_1 = A0_1
  L6_1 = A0_1.OpenGuideHDPopFunctionDescUI
  L8_1 = A1_1
  L9_1 = L5_1
  L6_1(L7_1, L8_1, L9_1)
  L7_1 = A0_1
  L6_1 = A0_1.OpenGuideHDWeakClickUI
  L8_1 = L4_1
  L9_1 = A1_1
  L6_1(L7_1, L8_1, L9_1)
end

-- Original source =?, lines 1570-1578.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:ResetWeakClickForGuideHDPopFunctionDesc]
GuideModule.ResetWeakClickForGuideHDPopFunctionDesc = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = TableGuidePopFunctionDescConfig
  L2_1 = L2_1[A1_1]
  if not L2_1 then
    L3_1 = _UPVALUE1_
    L4_1 = "OpenGuideHDPopFunctionDescAndWeakClickUI id invalid"
    L5_1 = A1_1
    L3_1(L4_1, L5_1)
    return
  end
  L3_1 = L2_1.ClickConfigId
  L3_1 = L3_1[1]
  L5_1 = A0_1
  L4_1 = A0_1.OpenGuideHDWeakClickUI
  L6_1 = L3_1
  L7_1 = A1_1
  L4_1(L5_1, L6_1, L7_1)
end

-- Original source =?, lines 1581-1591.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:CloseGuideHDPopFunctionDescAndWeakClickUI]
GuideModule.CloseGuideHDPopFunctionDescAndWeakClickUI = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = TableGuidePopFunctionDescConfig
  L2_1 = L2_1[A1_1]
  if not L2_1 then
    L3_1 = _UPVALUE1_
    L4_1 = "CloseGuideHDPopFunctionDescAndWeakClickUI id invalid"
    L5_1 = A1_1
    L3_1(L4_1, L5_1)
    return
  end
  L3_1 = L2_1.ClickConfigId
  L3_1 = L3_1[1]
  L4_1 = _UPVALUE2_
  L5_1 = "CloseGuideHDPopFunctionDescAndWeakClickUI"
  L6_1 = A1_1
  L7_1 = L3_1
  L4_1(L5_1, L6_1, L7_1)
  L4_1 = _UPVALUE3_.CommonCloseCacheGuideUI
  L5_1 = _UPVALUE4_.UIName2ID
  L5_1 = L5_1.GuideHDCommonDescUI
  L6_1 = A1_1
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE3_.CommonCloseCacheGuideUI
  L5_1 = _UPVALUE4_.UIName2ID
  L5_1 = L5_1.GuideHDWeakClickUI
  L6_1 = L3_1
  L4_1(L5_1, L6_1)
end

-- Original source =?, lines 1593-1602.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:SetPopFunctionDescAndWeakClickUIValidState]
GuideModule.SetPopFunctionDescAndWeakClickUIValidState = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L3_1 = TableGuidePopFunctionDescConfig
  L3_1 = L3_1[A1_1]
  if not L3_1 then
    L4_1 = _UPVALUE1_
    L5_1 = "SetPopFunctionDescAndWeakClickUIValidState id invalid"
    L6_1 = A1_1
    L4_1(L5_1, L6_1)
    return
  end
  L4_1 = L3_1.ClickConfigId
  L4_1 = L4_1[1]
  L5_1 = _UPVALUE2_.CommonSetGuideUIValidState
  L6_1 = _UPVALUE3_.UIName2ID
  L6_1 = L6_1.GuideHDCommonDescUI
  L7_1 = A1_1
  L8_1 = A2_1
  L5_1(L6_1, L7_1, L8_1)
  L5_1 = _UPVALUE2_.CommonSetGuideUIValidState
  L6_1 = _UPVALUE3_.UIName2ID
  L6_1 = L6_1.GuideHDWeakClickUI
  L7_1 = L4_1
  L8_1 = A2_1
  L5_1(L6_1, L7_1, L8_1)
end

-- Original source =?, lines 1610-1625.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OpenGuideHDPopFunctionDescAndClickUI]
GuideModule.OpenGuideHDPopFunctionDescAndClickUI = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L3_1 = TableGuidePopFunctionDescConfig
  L3_1 = L3_1[A1_1]
  if not L3_1 then
    L4_1 = _UPVALUE1_
    L5_1 = "OpenGuideHDPopFunctionDescAndClickUI id invalid"
    L6_1 = A1_1
    L4_1(L5_1, L6_1)
    return
  end
  L4_1 = L3_1.ClickConfigId
  L4_1 = L4_1[1]

  function L5_1()
    local L0_2, L1_2, L2_2
    L0_2 = _UPVALUE0_.Module
    L0_2 = L0_2.Guide
    L1_2 = L0_2
    L0_2 = L0_2.CloseGuideHDClickUI
    L2_2 = _UPVALUE1_
    L0_2(L1_2, L2_2)
    L0_2 = _UPVALUE2_
    if L0_2 then
      L0_2 = _UPVALUE2_
      L0_2()
    end
  end

  L7_1 = A0_1
  L6_1 = A0_1.OpenGuideHDPopFunctionDescUI
  L8_1 = A1_1
  L9_1 = L5_1
  L6_1(L7_1, L8_1, L9_1)
  L7_1 = A0_1
  L6_1 = A0_1.OpenGuideHDClickUI
  L8_1 = L4_1
  L9_1 = A1_1
  L6_1(L7_1, L8_1, L9_1)
end

-- Original source =?, lines 1627-1637.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:CloseGuideHDPopFunctionDescAndClickUI]
GuideModule.CloseGuideHDPopFunctionDescAndClickUI = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = TableGuidePopFunctionDescConfig
  L2_1 = L2_1[A1_1]
  if not L2_1 then
    L3_1 = _UPVALUE1_
    L4_1 = "CloseGuideHDPopFunctionDescAndClickUI id invalid"
    L5_1 = A1_1
    L3_1(L4_1, L5_1)
    return
  end
  L3_1 = L2_1.ClickConfigId
  L3_1 = L3_1[1]
  L4_1 = _UPVALUE2_
  L5_1 = "CloseGuideHDPopFunctionDescAndClickUI"
  L6_1 = A1_1
  L7_1 = L3_1
  L4_1(L5_1, L6_1, L7_1)
  L4_1 = _UPVALUE3_.CommonCloseCacheGuideUI
  L5_1 = _UPVALUE4_.UIName2ID
  L5_1 = L5_1.GuideHDCommonDescUI
  L6_1 = A1_1
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE3_.CommonCloseCacheGuideUI
  L5_1 = _UPVALUE4_.UIName2ID
  L5_1 = L5_1.GuideHDClickUI
  L6_1 = L3_1
  L4_1(L5_1, L6_1)
end

-- Original source =?, lines 1639-1648.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:SetPopFunctionDescAndClickUIValidState]
GuideModule.SetPopFunctionDescAndClickUIValidState = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L3_1 = TableGuidePopFunctionDescConfig
  L3_1 = L3_1[A1_1]
  if not L3_1 then
    L4_1 = _UPVALUE1_
    L5_1 = "SetPopFunctionDescAndClickUIValidState id invalid"
    L6_1 = A1_1
    L4_1(L5_1, L6_1)
    return
  end
  L4_1 = L3_1.ClickConfigId
  L4_1 = L4_1[1]
  L5_1 = _UPVALUE2_.CommonSetGuideUIValidState
  L6_1 = _UPVALUE3_.UIName2ID
  L6_1 = L6_1.GuideHDCommonDescUI
  L7_1 = A1_1
  L8_1 = A2_1
  L5_1(L6_1, L7_1, L8_1)
  L5_1 = _UPVALUE2_.CommonSetGuideUIValidState
  L6_1 = _UPVALUE3_.UIName2ID
  L6_1 = L6_1.GuideHDClickUI
  L7_1 = L4_1
  L8_1 = A2_1
  L5_1(L6_1, L7_1, L8_1)
end

-- Original source =?, lines 1653-1662.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OpenGuideHDPopFunctionDescAndWeakClickUIOld]
GuideModule.OpenGuideHDPopFunctionDescAndWeakClickUIOld = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1

  function L3_1()
    local L0_2, L1_2, L2_2, L3_2
    L0_2 = Module
    L0_2 = L0_2.Guide
    L1_2 = L0_2
    L0_2 = L0_2.CloseGuideHDWeakClickUI
    L2_2 = _UPVALUE1_
    L0_2(L1_2, L2_2)
    L0_2 = import
    L1_2 = "GuideUtils"
    L0_2 = L0_2(L1_2)
    L1_2 = L0_2.BoardcastOnGuideClickUIClosed
    L2_2 = GetWorld
    L2_2 = L2_2()
    L3_2 = _UPVALUE1_
    L1_2(L2_2, L3_2)
  end

  L5_1 = A0_1
  L4_1 = A0_1.OpenGuideHDPopFunctionDescUI
  L6_1 = A1_1
  L7_1 = L3_1
  L4_1(L5_1, L6_1, L7_1)
  L5_1 = A0_1
  L4_1 = A0_1.OpenGuideHDWeakClickUI
  L6_1 = A2_1
  L4_1(L5_1, L6_1)
end

-- Original source =?, lines 1664-1668.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:CloseGuideHDPopFunctionDescAndWeakClickUIOld]
GuideModule.CloseGuideHDPopFunctionDescAndWeakClickUIOld = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1
  L3_1 = _ENV
  L4_1 = "CloseGuideHDPopFunctionDescAndWeakClickUI"
  L5_1 = A1_1
  L6_1 = A2_1
  L3_1(L4_1, L5_1, L6_1)
  L3_1 = _UPVALUE1_.CommonCloseCacheGuideUI
  L4_1 = _UPVALUE2_.UIName2ID
  L4_1 = L4_1.GuideHDCommonDescUI
  L5_1 = A1_1
  L3_1(L4_1, L5_1)
  L3_1 = _UPVALUE1_.CommonCloseCacheGuideUI
  L4_1 = _UPVALUE2_.UIName2ID
  L4_1 = L4_1.GuideHDWeakClickUI
  L5_1 = A2_1
  L3_1(L4_1, L5_1)
end

-- Original source =?, lines 1670-1679.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OpenGuideHDPopFunctionDescAndClickUIOld]
GuideModule.OpenGuideHDPopFunctionDescAndClickUIOld = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1

  function L3_1()
    local L0_2, L1_2, L2_2, L3_2
    L0_2 = Module
    L0_2 = L0_2.Guide
    L1_2 = L0_2
    L0_2 = L0_2.CloseGuideHDClickUI
    L2_2 = _UPVALUE1_
    L0_2(L1_2, L2_2)
    L0_2 = import
    L1_2 = "GuideUtils"
    L0_2 = L0_2(L1_2)
    L1_2 = L0_2.BoardcastOnGuideClickUIClosed
    L2_2 = GetWorld
    L2_2 = L2_2()
    L3_2 = _UPVALUE1_
    L1_2(L2_2, L3_2)
  end

  L5_1 = A0_1
  L4_1 = A0_1.OpenGuideHDPopFunctionDescUI
  L6_1 = A1_1
  L7_1 = L3_1
  L4_1(L5_1, L6_1, L7_1)
  L5_1 = A0_1
  L4_1 = A0_1.OpenGuideHDClickUI
  L6_1 = A2_1
  L4_1(L5_1, L6_1)
end

-- Original source =?, lines 1681-1685.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:CloseGuideHDPopFunctionDescAndClickUIOld]
GuideModule.CloseGuideHDPopFunctionDescAndClickUIOld = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1
  L3_1 = _ENV
  L4_1 = "CloseGuideHDPopFunctionDescAndClickUI"
  L5_1 = A1_1
  L6_1 = A2_1
  L3_1(L4_1, L5_1, L6_1)
  L3_1 = _UPVALUE1_.CommonCloseCacheGuideUI
  L4_1 = _UPVALUE2_.UIName2ID
  L4_1 = L4_1.GuideHDCommonDescUI
  L5_1 = A1_1
  L3_1(L4_1, L5_1)
  L3_1 = _UPVALUE1_.CommonCloseCacheGuideUI
  L4_1 = _UPVALUE2_.UIName2ID
  L4_1 = L4_1.GuideHDClickUI
  L5_1 = A2_1
  L3_1(L4_1, L5_1)
end

-- Original source =?, lines 1691-1693.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:SetGuideInputGate]
GuideModule.SetGuideInputGate = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1
  L3_1 = SetGuideInputGate
  L4_1 = A1_1
  L5_1 = A2_1
  L3_1(L4_1, L5_1)
end

-- Original source =?, lines 1695-1697.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:SetEnableWantInputMode]
GuideModule.SetEnableWantInputMode = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = SetEnableWantInputMode
  L3_1 = A1_1
  L2_1(L3_1)
end

-- Original source =?, lines 1699-1701.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:WantInputMode_UIOnly]
GuideModule.WantInputMode_UIOnly = function(A0_1, A1_1, A2_1, A3_1, A4_1)
  local L5_1, L6_1, L7_1, L8_1, L9_1
  L5_1 = WantInputMode_UIOnly
  L6_1 = A1_1
  L7_1 = A2_1
  L8_1 = A3_1
  L9_1 = A4_1
  L5_1(L6_1, L7_1, L8_1, L9_1)
end

-- Original source =?, lines 1703-1705.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:WantInputMode_GameOnly]
GuideModule.WantInputMode_GameOnly = function(A0_1, A1_1, A2_1, A3_1, A4_1)
  local L5_1, L6_1, L7_1, L8_1, L9_1
  L5_1 = WantInputMode_GameOnly
  L6_1 = A1_1
  L7_1 = A2_1
  L8_1 = A3_1
  L9_1 = A4_1
  L5_1(L6_1, L7_1, L8_1, L9_1)
end

-- Original source =?, lines 1708-1710.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:SendGuideSpecLog]
GuideModule.SendGuideSpecLog = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1
  L3_1 = DoSendGuideSpecLog
  L4_1 = A1_1
  L5_1 = A2_1
  L3_1(L4_1, L5_1)
end

-- Original source =?, lines 1712-1714.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:GetGuideUIState]
GuideModule.GetGuideUIState = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = A0_1.Field
  L3_1 = L2_1
  L2_1 = L2_1.GetGuideUIState
  L4_1 = A1_1
  return L2_1(L3_1, L4_1)
end

-- Original source =?, lines 1716-1724.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:GetBoolMpGuideIsFinished]
GuideModule.GetBoolMpGuideIsFinished = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = FlagEnableGuide
  if not L1_1 then
    L1_1 = _UPVALUE1_
    L2_1 = "GuideModule:GetBoolMpGuideIsFinished FlagEnableGuide == false"
    L1_1(L2_1)
    L1_1 = true
    return L1_1
  end
  L1_1 = _UPVALUE2_.Server
  L1_1 = L1_1.TipsRecordServer
  L2_1 = L1_1
  L1_1 = L1_1.GetBoolean
  L3_1 = _UPVALUE2_.Server
  L3_1 = L3_1.TipsRecordServer
  L3_1 = L3_1.keys
  L3_1 = L3_1.MpGuideIsFinished
  return L1_1(L2_1, L3_1)
end

-- Original source =?, lines 1726-1729.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:SetBoolMpGuideIsFinished]
GuideModule.SetBoolMpGuideIsFinished = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = Server
  L2_1 = L2_1.TipsRecordServer
  L3_1 = L2_1
  L2_1 = L2_1.SetBoolean
  L4_1 = Server
  L4_1 = L4_1.TipsRecordServer
  L4_1 = L4_1.keys
  L4_1 = L4_1.MpGuideIsFinished
  L5_1 = A1_1
  L2_1(L3_1, L4_1, L5_1)
end

-- Original source =?, lines 1731-1739.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:GetNumberMpGuideIsFinished]
GuideModule.GetNumberMpGuideIsFinished = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = FlagEnableGuide
  if not L1_1 then
    L1_1 = _UPVALUE1_
    L2_1 = "GuideModule:GetNumberMpGuideIsFinished FlagEnableGuide == false"
    L1_1(L2_1)
    L1_1 = 255
    return L1_1
  end
  L1_1 = _UPVALUE2_.Server
  L1_1 = L1_1.TipsRecordServer
  L2_1 = L1_1
  L1_1 = L1_1.GetNumber
  L3_1 = _UPVALUE2_.Server
  L3_1 = L3_1.TipsRecordServer
  L3_1 = L3_1.keys
  L3_1 = L3_1.NewMpGuideIsFinished
  return L1_1(L2_1, L3_1)
end

-- Original source =?, lines 1741-1744.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:SetNumberMpGuideIsFinished]
GuideModule.SetNumberMpGuideIsFinished = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = Server
  L2_1 = L2_1.TipsRecordServer
  L3_1 = L2_1
  L2_1 = L2_1.SetNumber
  L4_1 = Server
  L4_1 = L4_1.TipsRecordServer
  L4_1 = L4_1.keys
  L4_1 = L4_1.NewMpGuideIsFinished
  L5_1 = A1_1
  L2_1(L3_1, L4_1, L5_1)
end

-- Original source =?, lines 1747-1751.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:GetMpMatchCount]
GuideModule.GetMpMatchCount = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = Server
  L2_1 = L2_1.GuideServer
  L3_1 = L2_1
  L2_1 = L2_1.GetMatchCount
  L4_1 = MatchGameRule
  L4_1 = L4_1.TDMClassGameRule
  L5_1 = A1_1
  return L2_1(L3_1, L4_1, L5_1)
end

-- Original source =?, lines 1754-1761.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:SetLootingAiIndex]
GuideModule.SetLootingAiIndex = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = "SetLootingAiIndex"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L2_1 = A0_1.Field
  L2_1.lootingAiIndexInGame = A1_1
  if 0 < A1_1 then
    L2_1 = A0_1.Config
    L2_1 = L2_1.EGuideEvent
    L2_1 = L2_1.evtLootingAiTagChanged
    L3_1 = L2_1
    L2_1 = L2_1.Invoke
    L2_1(L3_1)
  end
end

-- Original source =?, lines 1768-1780.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:DebugState]
GuideModule.DebugState = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = _ENV
  L2_1 = "---------------[GuideModule:DebugState]----------------"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.IsGuiding
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = _UPVALUE2_.Module
    L1_1 = L1_1.Guide
    L1_1 = L1_1.Field
    L2_1 = L1_1
    L1_1 = L1_1.GetCurGuideId
    L1_1 = L1_1(L2_1)
    L2_1 = _UPVALUE2_.Module
    L2_1 = L2_1.Guide
    L2_1 = L2_1.Field
    L3_1 = L2_1
    L2_1 = L2_1.GetGuideCfg
    L4_1 = _UPVALUE2_.Module
    L4_1 = L4_1.Guide
    L4_1 = L4_1.Field
    L5_1 = L4_1
    L4_1 = L4_1.GetCurGuideId
    L4_1, L5_1 = L4_1(L5_1)
    L2_1 = L2_1(L3_1, L4_1, L5_1)
    L3_1 = _ENV
    L4_1 = "curGuideId: "
    L5_1 = L1_1
    L3_1(L4_1, L5_1)
  else
    L1_1 = _ENV
    L2_1 = "Not in any gudie"
    L1_1(L2_1)
  end
  L1_1 = _ENV
  L2_1 = "----------------------------------------------------------"
  L1_1(L2_1)
end

-- Original source =?, lines 1782-1788.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:SetStageFinCount]
GuideModule.SetStageFinCount = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1
  L3_1 = Server
  L3_1 = L3_1.TipsRecordServer
  L4_1 = L3_1
  L3_1 = L3_1.GetMap
  L5_1 = Server
  L5_1 = L5_1.TipsRecordServer
  L5_1 = L5_1.keys
  L5_1 = L5_1.GuideStageFinished
  L3_1 = L3_1(L4_1, L5_1)
  L4_1 = tostring
  L5_1 = A1_1
  L4_1 = L4_1(L5_1)
  A1_1 = L4_1
  L4_1 = tonumber
  L5_1 = A2_1
  L4_1 = L4_1(L5_1)
  A2_1 = L4_1
  L3_1[A1_1] = A2_1
  L4_1 = Server
  L4_1 = L4_1.TipsRecordServer
  L5_1 = L4_1
  L4_1 = L4_1.SetMap
  L6_1 = Server
  L6_1 = L6_1.TipsRecordServer
  L6_1 = L6_1.keys
  L6_1 = L6_1.GuideStageFinished
  L7_1 = L3_1
  L4_1(L5_1, L6_1, L7_1)
end

-- Original source =?, lines 1792-1804.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:ResetStageFinCount]
GuideModule.ResetStageFinCount = function(A0_1, ...)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = {}
  L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1 = ...
  L1_1[1] = L2_1
  L1_1[2] = L3_1
  L1_1[3] = L4_1
  L1_1[4] = L5_1
  L1_1[5] = L6_1
  L1_1[6] = L7_1
  L1_1[7] = L8_1
  L1_1[8] = L9_1
  L2_1 = Server
  L2_1 = L2_1.TipsRecordServer
  L3_1 = L2_1
  L2_1 = L2_1.GetMap
  L4_1 = Server
  L4_1 = L4_1.TipsRecordServer
  L4_1 = L4_1.keys
  L4_1 = L4_1.GuideStageFinished
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = ipairs
  L4_1 = L1_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = type
    L9_1 = L7_1
    L8_1 = L8_1(L9_1)
    if L8_1 == "number" then
      L8_1 = tostring
      L9_1 = L7_1
      L8_1 = L8_1(L9_1)
      L7_1 = L8_1
    end
    L2_1[L7_1] = 0
  end
  L3_1 = Server
  L3_1 = L3_1.TipsRecordServer
  L4_1 = L3_1
  L3_1 = L3_1.SetMap
  L5_1 = Server
  L5_1 = L5_1.TipsRecordServer
  L5_1 = L5_1.keys
  L5_1 = L5_1.GuideStageFinished
  L6_1 = L2_1
  L3_1(L4_1, L5_1, L6_1)
end

-- Original source =?, lines 1808-1818.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:ResetStageKeyStep]
GuideModule.ResetStageKeyStep = function(A0_1, ...)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = {}
  L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1 = ...
  L1_1[1] = L2_1
  L1_1[2] = L3_1
  L1_1[3] = L4_1
  L1_1[4] = L5_1
  L1_1[5] = L6_1
  L1_1[6] = L7_1
  L1_1[7] = L8_1
  L1_1[8] = L9_1
  L2_1 = Server
  L2_1 = L2_1.TipsRecordServer
  L3_1 = L2_1
  L2_1 = L2_1.GetMap
  L4_1 = _UPVALUE1_._GetStageStepKey
  L4_1, L5_1, L6_1, L7_1, L8_1, L9_1 = L4_1()
  L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1)
  L3_1 = ipairs
  L4_1 = L1_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = type
    L9_1 = L7_1
    L8_1 = L8_1(L9_1)
    if L8_1 == "number" then
      L8_1 = tostring
      L9_1 = L7_1
      L8_1 = L8_1(L9_1)
      L7_1 = L8_1
    end
    L2_1[L7_1] = nil
  end
  L3_1 = Server
  L3_1 = L3_1.TipsRecordServer
  L4_1 = L3_1
  L3_1 = L3_1.SetMap
  L5_1 = _UPVALUE1_._GetStageStepKey
  L5_1 = L5_1()
  L6_1 = L2_1
  L3_1(L4_1, L5_1, L6_1)
end

-- Original source =?, lines 1820-1830.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:ResetStageDayPlayInfo]
GuideModule.ResetStageDayPlayInfo = function(A0_1, ...)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = {}
  L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1 = ...
  L1_1[1] = L2_1
  L1_1[2] = L3_1
  L1_1[3] = L4_1
  L1_1[4] = L5_1
  L1_1[5] = L6_1
  L1_1[6] = L7_1
  L1_1[7] = L8_1
  L1_1[8] = L9_1
  L2_1 = Server
  L2_1 = L2_1.TipsRecordServer
  L3_1 = L2_1
  L2_1 = L2_1.GetMap
  L4_1 = Server
  L4_1 = L4_1.TipsRecordServer
  L4_1 = L4_1.keys
  L4_1 = L4_1.GuideStageDayPlayed
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = ipairs
  L4_1 = L1_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = type
    L9_1 = L7_1
    L8_1 = L8_1(L9_1)
    if L8_1 == "number" then
      L8_1 = tostring
      L9_1 = L7_1
      L8_1 = L8_1(L9_1)
      L7_1 = L8_1
    end
    L2_1[L7_1] = nil
  end
  L3_1 = Server
  L3_1 = L3_1.TipsRecordServer
  L4_1 = L3_1
  L3_1 = L3_1.SetMap
  L5_1 = Server
  L5_1 = L5_1.TipsRecordServer
  L5_1 = L5_1.keys
  L5_1 = L5_1.GuideStageDayPlayed
  L6_1 = L2_1
  L3_1(L4_1, L5_1, L6_1)
end

-- Original source =?, lines 1832-1836.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:ResetStage]
GuideModule.ResetStage = function(A0_1, ...)
  local L1_1, L2_1, L3_1
  L2_1 = A0_1
  L1_1 = A0_1.ResetStageFinCount
  L3_1 = ...
  L1_1(L2_1, L3_1)
  L2_1 = A0_1
  L1_1 = A0_1.ResetStageKeyStep
  L3_1 = ...
  L1_1(L2_1, L3_1)
  L2_1 = A0_1
  L1_1 = A0_1.ResetStageDayPlayInfo
  L3_1 = ...
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 1839-1844.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:ExecCustomDataFunc]
GuideModule.ExecCustomDataFunc = function(A0_1, ...)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L1_1 = select
  L2_1 = 1
  L3_1, L4_1, L5_1, L6_1, L7_1, L8_1 = ...
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1)
  L2_1 = require
  L3_1 = "DFM.Business.Module.GuideModule.Data.GuideDataCustom"
  L2_1 = L2_1(L3_1)
  L4_1 = L2_1
  L3_1 = L2_1.NewIns
  L3_1 = L3_1(L4_1)
  L4_1 = L3_1[L1_1]
  L5_1 = L3_1
  L6_1 = select
  L7_1 = 2
  L8_1 = ...
  L6_1, L7_1, L8_1 = L6_1(L7_1, L8_1)
  L4_1(L5_1, L6_1, L7_1, L8_1)
end

-- Original source =?, lines 1846-1851.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:DevDelayFunc]
GuideModule.DevDelayFunc = function(A0_1, A1_1, ...)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = {}
  L3_1, L4_1, L5_1 = ...
  L2_1[1] = L3_1
  L2_1[2] = L4_1
  L2_1[3] = L5_1
  L3_1 = Timer
  L3_1 = L3_1.DelayCall
  L4_1 = A1_1

  function L5_1()
    local L0_2, L1_2, L2_2, L3_2
    L0_2 = A0_1
    L1_2 = L0_2
    L0_2 = L0_2.ExecCustomDataFunc
    L2_2 = table
    L2_2 = L2_2.unpack
    L3_2 = _UPVALUE2_
    L2_2, L3_2 = L2_2(L3_2)
    L0_2(L1_2, L2_2, L3_2)
  end

  L3_1(L4_1, L5_1)
end

-- Original source =?, lines 1853-1855.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:DevReInitCfgTable]
GuideModule.DevReInitCfgTable = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1.Field
  L2_1 = L1_1
  L1_1 = L1_1._InitCfgTable
  L1_1(L2_1)
end

-- Original source =?, lines 1857-1859.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:DevBindSlotItemAddedEvt]
GuideModule.DevBindSlotItemAddedEvt = function(A0_1)
  local L1_1
  L1_1 = BindSlotItemAddedEvt
  L1_1()
end

-- Original source =?, lines 1868-1870.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:SetIsEvacuateTeachingPlaying]
GuideModule.SetIsEvacuateTeachingPlaying = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = Module
  L2_1 = L2_1.Guide
  L2_1 = L2_1.Field
  L3_1 = L2_1
  L2_1 = L2_1.SetIsEvacuateTeachingPlaying
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 1872-1874.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:GetIsEvacuateTeachingPlaying]
GuideModule.GetIsEvacuateTeachingPlaying = function(A0_1)
  local L1_1, L2_1
  L1_1 = Module
  L1_1 = L1_1.Guide
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetIsEvacuateTeachingPlaying
  return L1_1(L2_1)
end

-- Original source =?, lines 1883-1899.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:PlayEvacuateTeaching]
GuideModule.PlayEvacuateTeaching = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1
  L3_1 = _ENV
  L4_1 = "GuideModule:PlayEvacuateTeaching"
  L5_1 = A1_1
  L3_1(L4_1, L5_1)
  L3_1 = A0_1.Field
  L4_1 = L3_1
  L3_1 = L3_1.GetIsEvacuateTeachingPlaying
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L3_1 = false
    return L3_1
  end
  if not A1_1 then
    A1_1 = 1
  end
  L3_1 = A0_1.Field
  L4_1 = L3_1
  L3_1 = L3_1.SetIsEvacuateTeachingPlaying
  L5_1 = true
  L3_1(L4_1, L5_1)
  L3_1 = _UPVALUE1_.TryPlaySettlementVideoGuide
  L4_1 = A1_1
  L5_1 = A2_1
  L3_1 = L3_1(L4_1, L5_1)
  if not L3_1 then
    L4_1 = _UPVALUE2_
    L5_1 = "GuideModule:PlayEvacuateTeaching fail"
    L4_1(L5_1)
    L4_1 = A0_1.Field
    L5_1 = L4_1
    L4_1 = L4_1.SetIsEvacuateTeachingPlaying
    L6_1 = false
    L4_1(L5_1, L6_1)
  end
  return L3_1
end

-- Original source =?, lines 1904-1911.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OnPlayEvacuateTeachingFinish]
GuideModule.OnPlayEvacuateTeachingFinish = function(A0_1, A1_1, A2_1, A3_1, A4_1)
  local L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L5_1 = Module
  L5_1 = L5_1.Guide
  L6_1 = L5_1
  L5_1 = L5_1.SetIsEvacuateTeachingPlaying
  L7_1 = false
  L5_1(L6_1, L7_1)
  L5_1 = IsHD
  L5_1 = L5_1()
  if L5_1 then
    L5_1 = _UPVALUE1_.IsGamepad
    L5_1 = L5_1()
    if L5_1 then
      goto lbl_15
    end
  end
  L5_1 = false
  ::lbl_15::
  L6_1 = _UPVALUE2_
  L7_1 = "GuideModule:OnPlayEvacuateTeachingFinish"
  L8_1 = A1_1
  L9_1 = A2_1
  L10_1 = A3_1
  L11_1 = A4_1
  L12_1 = L5_1
  L6_1(L7_1, L8_1, L9_1, L10_1, L11_1, L12_1)
  L6_1 = LogAnalysisTool
  L6_1 = L6_1.DoSendSettlementGuideVideoClientReportLog
  L7_1 = A1_1
  L8_1 = A2_1
  L9_1 = math
  L9_1 = L9_1.floor
  L10_1 = A3_1
  L9_1 = L9_1(L10_1)
  if A4_1 then
    L10_1 = 1
    if L10_1 then
      goto lbl_37
    end
  end
  L10_1 = 0
  ::lbl_37::
  L11_1 = L5_1
  L6_1(L7_1, L8_1, L9_1, L10_1, L11_1)
end

-- Original source =?, lines 1920-1924.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:SetClientSkipGuide]
GuideModule.SetClientSkipGuide = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1
  if not A2_1 then
    A2_1 = true
  end
  L3_1 = _ENV
  L4_1 = "SetClientSkipGuide"
  L5_1 = A1_1
  L6_1 = A2_1
  L3_1(L4_1, L5_1, L6_1)
  L3_1 = A0_1.Field
  L3_1 = L3_1.ClientSkipGuides
  L4_1 = L3_1
  L3_1 = L3_1.Set
  L5_1 = A1_1
  L6_1 = A2_1
  L3_1(L4_1, L5_1, L6_1)
end

-- Original source =?, lines 1928-1930.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:IsGuideEnable]
GuideModule.IsGuideEnable = function(A0_1)
  local L1_1
  L1_1 = FlagEnableGuide
  if L1_1 then
    L1_1 = _UPVALUE1_.Server
    L1_1 = L1_1.GuideServer
    L1_1 = L1_1.FlagEnableGuide
    if L1_1 then
      L1_1 = _UPVALUE1_.Server
      L1_1 = L1_1.GuideServer
      L1_1 = L1_1.bNeedSkipAll
      L1_1 = not L1_1
    end
  end
  return L1_1
end

-- Original source =?, lines 1933-1939.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:IsEvacuationPointGuideEnable]
GuideModule.IsEvacuationPointGuideEnable = function(A0_1)
  local L1_1, L2_1
  L2_1 = A0_1
  L1_1 = A0_1.IsGuideEnable
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L1_1 = false
    return L1_1
  end
  L1_1 = true
  return L1_1
end

-- Original source =?, lines 1944-1962.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:IsNeedHeroSkillAgainstEntry]
GuideModule.IsNeedHeroSkillAgainstEntry = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = IsInSpectating
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = _UPVALUE1_
    L2_1 = "GuideModule:IsNeedHeroSkillAgainstEntry false, is in spectating"
    L1_1(L2_1)
    L1_1 = false
    return L1_1
  end
  L1_1 = _UPVALUE2_.NeedSkillAgainstGuide
  L1_1 = L1_1()
  if not L1_1 then
    L1_1 = false
    return L1_1
  end
  L1_1 = GetFirstAvailableSkillAgainstEntry
  L1_1 = L1_1()
  L2_1 = _UPVALUE1_
  L3_1 = "GuideModule:IsNeedHeroSkillAgainstEntry"
  L4_1 = L1_1 or L4_1
  if L1_1 then
    L4_1 = L1_1.name
  end
  L2_1(L3_1, L4_1)
  L2_1 = L1_1 ~= nil
  return L2_1
end

-- Original source =?, lines 1965-1974.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:SendMsg]
GuideModule.SendMsg = function(A0_1, A1_1, ...)
  local L2_1, L3_1, L4_1
  if not A0_1 then
    L2_1 = _ENV
    L3_1 = "GuideModule:SendMsg self is nil"
    L2_1(L3_1)
    return
  end
  L2_1 = A0_1.Config
  L2_1 = L2_1.FlagEnableGuide
  if L2_1 then
    L2_1 = _UPVALUE1_.OnGuideMsg
    L3_1 = A1_1
    L4_1 = ...
    return L2_1(L3_1, L4_1)
  end
end

-- Original source =?, lines 1978-2028.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:BeginReflowNewPlayerMatch]
GuideModule.BeginReflowNewPlayerMatch = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L1_1 = A0_1.Config
  L1_1 = L1_1.FlagEnableGuide
  if not L1_1 then
    return
  end
  L1_1 = Server
  L1_1 = L1_1.GuideServer
  L2_1 = L1_1
  L1_1 = L1_1.BeginReflowNewPlayerSession
  L3_1 = "GuideModule:BeginReflowNewPlayerMatch"
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = import
  L3_1 = "EGPLoadingDestination"
  L2_1 = L2_1(L3_1)
  L3_1 = LuaGlobalEvents
  L3_1 = L3_1.evtStartPreshowLoadingView
  L4_1 = L3_1
  L3_1 = L3_1.Invoke
  L5_1 = L2_1.EGPLD_MainHall
  L3_1(L4_1, L5_1)
  L3_1 = A0_1.Field
  L4_1 = L3_1
  L3_1 = L3_1.StartFakeLoadingTimer
  L5_1 = 8
  L3_1(L4_1, L5_1)
  L3_1 = A0_1.Field
  L4_1 = L3_1
  L3_1 = L3_1.SetReflowNewPlayerLoadingViewControl
  L5_1 = true
  L6_1 = "BeginReflowNewPlayerMatch"
  L3_1(L4_1, L5_1, L6_1)
  L3_1 = _UPVALUE1_
  L4_1 = "BeginReflowNewPlayerMatch  loading view newPlayer"
  L5_1 = A0_1.Field
  L5_1 = L5_1.bControlNewPlayerLoadingView
  L6_1 = "reflow"
  L7_1 = A0_1.Field
  L7_1 = L7_1.bControlReflowLoadingView
  L3_1(L4_1, L5_1, L6_1, L7_1)
  L3_1 = UE
  L3_1 = L3_1.DFMIrisEnterSubsystem
  L4_1 = L3_1
  L3_1 = L3_1.Get
  L5_1 = GetWorld
  L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1 = L5_1()
  L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1)
  L5_1 = L3_1
  L4_1 = L3_1.EnableNewSeamlessTravel
  L4_1 = L4_1(L5_1)
  if not L4_1 then
    L5_1 = _UPVALUE2_.WarmUpNewPlayerLevelFirstSequence
    L5_1()
  end
  L5_1 = Server
  L5_1 = L5_1.GameModeServer
  L6_1 = Server
  L6_1 = L6_1.GameModeServer
  L7_1 = L6_1
  L6_1 = L6_1.GenMatchModeByWorldEntrancCfg
  L8_1 = 2
  L9_1 = MatchSubMode
  L9_1 = L9_1.SOLPMC
  L6_1, L7_1 = L6_1(L7_1, L8_1, L9_1)
  L9_1 = L5_1
  L8_1 = L5_1.SetMatchID
  L10_1 = 0
  L8_1(L9_1, L10_1)
  L9_1 = L5_1
  L8_1 = L5_1.SetMatchMode
  L10_1 = L7_1
  L8_1(L9_1, L10_1)
  L9_1 = L5_1
  L8_1 = L5_1.SetMatchModes
  L10_1 = {}
  L11_1 = L7_1
  L10_1[1] = L11_1
  L8_1(L9_1, L10_1)
  L8_1 = Module
  L8_1 = L8_1.ArmedForce
  L9_1 = L8_1
  L8_1 = L8_1.MarkOutfitFlowFlag
  L8_1(L9_1)
  L8_1 = UE
  L8_1 = L8_1.PlayerFrontEndMatchInfo
  L8_1 = L8_1()
  L9_1 = Server
  L9_1 = L9_1.MatchServer
  L10_1 = L9_1
  L9_1 = L9_1.SeamlessGuide
  L11_1 = L8_1
  L9_1(L10_1, L11_1)
  L9_1 = Server
  L9_1 = L9_1.GuideServer
  L10_1 = L9_1
  L9_1 = L9_1.BeginReflowNewPlayerMatch

  function L11_1(A0_2)
    local L1_2, L2_2, L3_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = Module
      L1_2 = L1_2.Guide
      L2_2 = L1_2
      L1_2 = L1_2.ResetNewPlayerMatchGuideVariables
      L3_2 = false
      L1_2(L2_2, L3_2)
    else
      L1_2 = Module
      L1_2 = L1_2.PlayerReturn
      L2_2 = L1_2
      L1_2 = L1_2.FetchRestartNewPlayerMatchServerFlag
      L1_2(L2_2)
      L1_2 = _UPVALUE1_.StopReflowNewPlayerLoadingViewControl
      L2_2 = "OnBeginReflowNewPlayerMatch Failed"
      L1_2(L2_2)
    end
    L1_2 = Server
    L1_2 = L1_2.GameModeServer
    L2_2 = L1_2
    L1_2 = L1_2.ResetMatchMode
    L1_2(L2_2)
    L1_2 = Module
    L1_2 = L1_2.ArmedForce
    L2_2 = L1_2
    L1_2 = L1_2.ClearOutfitFlowFlag
    L1_2(L2_2)
  end

  L12_1 = L1_1
  L9_1(L10_1, L11_1, L12_1)
end

-- Original source =?, lines 2033-2037.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:RequestRetryReflowNewPlayerMatch]
GuideModule.RequestRetryReflowNewPlayerMatch = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = FlagEnableGuide
  if not L2_1 then
    return
  end
  L2_1 = _UPVALUE1_
  L3_1 = "RequestRetryReflowNewPlayerMatch, reason="
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE2_.Server
  L2_1 = L2_1.GuideServer
  L3_1 = L2_1
  L2_1 = L2_1.SetRetryReflowNewPlayerMatch
  L4_1 = true
  L5_1 = A1_1 or L5_1
  if not A1_1 then
    L5_1 = "RequestRetryReflowNewPlayerMatch"
  end
  L2_1(L3_1, L4_1, L5_1)
end

-- Original source =?, lines 2039-2041.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:RequestGiveupReflowNewPlayerMatch]
GuideModule.RequestGiveupReflowNewPlayerMatch = function(A0_1)
  local L1_1, L2_1
  L1_1 = Server
  L1_1 = L1_1.GuideServer
  L2_1 = L1_1
  L1_1 = L1_1.GiveupReflowNewPlayerMatch
  L1_1(L2_1)
end

return GuideModule
