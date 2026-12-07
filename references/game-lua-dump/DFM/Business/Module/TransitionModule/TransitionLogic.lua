-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.TransitionModule.TransitionLogic
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TransitionLogic = {}

-- Original source =?, lines 5-7.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.TransitionLogic][string:_OnGameModeUpdated].<upvalue:(*no name)>
TransitionLogic.OnGameModeUpdated = function(...)
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "[TransitionLogic]"
  L2_1 = ...
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 57-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.TransitionLogic][string:AddListeners]
TransitionLogic.AddListeners = function()
  local L0_1, L1_1, L2_1
  L0_1 = Server
  L0_1 = L0_1.MatchServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtMatchInfoUpdate
  L1_1 = L0_1
  L0_1 = L0_1.AddListener
  L2_1 = _UPVALUE1_._OnMatchModeUpdated
  L0_1(L1_1, L2_1)
  L0_1 = Server
  L0_1 = L0_1.MatchServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtMatchIdUpdate
  L1_1 = L0_1
  L0_1 = L0_1.AddListener
  L2_1 = _UPVALUE1_._OnMatchModeUpdated
  L0_1(L1_1, L2_1)
  L0_1 = Server
  L0_1 = L0_1.MatchServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtMatchCampUpdate
  L1_1 = L0_1
  L0_1 = L0_1.AddListener
  L2_1 = _UPVALUE1_._OnMatchCampUpdated
  L0_1(L1_1, L2_1)
  L0_1 = Server
  L0_1 = L0_1.MatchServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtUpdateIsReconnect
  L1_1 = L0_1
  L0_1 = L0_1.AddListener
  L2_1 = _UPVALUE1_._OnUpdateIsReconnect
  L0_1(L1_1, L2_1)
  L0_1 = Server
  L0_1 = L0_1.MatchServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtUpdateMPLayoutId
  L1_1 = L0_1
  L0_1 = L0_1.AddListener
  L2_1 = _UPVALUE1_._OnUpdateMPLayoutId
  L0_1(L1_1, L2_1)
  L0_1 = Server
  L0_1 = L0_1.SettlementServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtSettlementPreStart
  L1_1 = L0_1
  L0_1 = L0_1.AddListener
  L2_1 = _UPVALUE1_.ReportGameNumByType
  L0_1(L1_1, L2_1)
  L0_1 = LuaGlobalEvents
  L0_1 = L0_1.evtStartPreshowLoadingView
  L1_1 = L0_1
  L0_1 = L0_1.AddListener
  L2_1 = _UPVALUE1_._PreShowLoadingView
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE2_
  L1_1 = L0_1
  L0_1 = L0_1.EnableNewDFLoading
  L0_1 = L0_1(L1_1)
  if L0_1 then
    L0_1 = _UPVALUE3_.OnEnterTargetLevel
    L1_1 = L0_1
    L0_1 = L0_1.Add
    L2_1 = _UPVALUE1_._OnEnterTargetLevel
    L0_1(L1_1, L2_1)
    L0_1 = _UPVALUE3_.OnGPGameLoadingEnd
    L1_1 = L0_1
    L0_1 = L0_1.Add
    L2_1 = _UPVALUE1_._OnGameLoadingEnd
    L0_1(L1_1, L2_1)
    L0_1 = _UPVALUE3_.OnGPLoadingViewVisible
    L1_1 = L0_1
    L0_1 = L0_1.Add
    L2_1 = _UPVALUE1_._OnGPLoadingViewVisible
    L0_1(L1_1, L2_1)
    L0_1 = _UPVALUE3_.OnGPLoadingViewClosed
    L1_1 = L0_1
    L0_1 = L0_1.Add
    L2_1 = _UPVALUE1_._OnLoadingViewClosed
    L0_1(L1_1, L2_1)
    L0_1 = _UPVALUE3_.OnGPGameLoadingFlowEnd
    L1_1 = L0_1
    L0_1 = L0_1.Add
    L2_1 = _UPVALUE1_._OnGPGameLoadingFinished
    L0_1(L1_1, L2_1)
    L0_1 = _UPVALUE3_.OnGPGameLoadingStart
    L1_1 = L0_1
    L0_1 = L0_1.Add
    L2_1 = _UPVALUE1_._OnGPGameLoadingStart
    L0_1(L1_1, L2_1)
    L0_1 = _UPVALUE3_.OnNeedCheckMapReleaseMemory
    L1_1 = L0_1
    L0_1 = L0_1.Add
    L2_1 = _UPVALUE1_._OnNeedCheckMapReleaseMemory
    L0_1(L1_1, L2_1)
  else
    L0_1 = _UPVALUE2_.OnEnterTargetLevel
    L1_1 = L0_1
    L0_1 = L0_1.Add
    L2_1 = _UPVALUE1_._OnEnterTargetLevel
    L0_1(L1_1, L2_1)
    L0_1 = _UPVALUE2_.OnGameLoadingEnd
    L1_1 = L0_1
    L0_1 = L0_1.Add
    L2_1 = _UPVALUE1_._OnGameLoadingEnd
    L0_1(L1_1, L2_1)
    L0_1 = _UPVALUE2_.OnLoadingViewVisible
    L1_1 = L0_1
    L0_1 = L0_1.Add
    L2_1 = _UPVALUE1_._OnLoadingViewVisible
    L0_1(L1_1, L2_1)
    L0_1 = _UPVALUE2_.OnLoadingViewClosed
    L1_1 = L0_1
    L0_1 = L0_1.Add
    L2_1 = _UPVALUE1_._OnLoadingViewClosed
    L0_1(L1_1, L2_1)
  end
  L0_1 = _UPVALUE4_.OnIrisEnterStageChange
  L1_1 = L0_1
  L0_1 = L0_1.Add
  L2_1 = _UPVALUE1_._OnIrisEnterStageChange
  L0_1(L1_1, L2_1)
  L0_1 = Server
  L0_1 = L0_1.ArmedForceServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtAssemblyCardDisplayOnShow
  L1_1 = L0_1
  L0_1 = L0_1.AddListener
  L2_1 = _UPVALUE1_._OnShowSquadPickWidget
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 129-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.TransitionLogic][string:_OnShowSquadPickWidget]
TransitionLogic.OnShowSquadPickWidget = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = _ENV
  L1_1 = "TransitionLogic._OnShowSquadPickWidget, Switch PerfGear Mode!"
  L0_1(L1_1)

  function L0_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2
    L0_2 = _ENV
    L1_2 = "DelayCall Set PerfGear Mode!"
    L0_2(L1_2)
    L0_2 = _UPVALUE1_
    L1_2 = L0_2
    L0_2 = L0_2.IsPendingLoadMP
    L0_2 = L0_2(L1_2)
    if not L0_2 then
      L0_2 = _UPVALUE2_.Module
      L0_2 = L0_2.LobbyDisplay
      L1_2 = L0_2
      L0_2 = L0_2.RestoreLobbyDisplayMSAA
      L0_2(L1_2)
      L0_2 = _UPVALUE3_.GetPerfGearInst
      L0_2 = L0_2()
      if L0_2 then
        L1_2 = _ENV
        L2_2 = "OnShowSquadPickWidget Set PerfGearMode: InGame"
        L1_2(L2_2)
        L2_2 = L0_2
        L1_2 = L0_2.SetCurMode
        L3_2 = "InGame"
        L1_2(L2_2, L3_2)
        L1_2 = _UPVALUE2_.IsHD
        L1_2 = L1_2()
        if L1_2 then
          L1_2 = _UPVALUE4_
          L2_2 = L1_2
          L1_2 = L1_2.GetLoadingContext
          L1_2 = L1_2(L2_2)
          L1_2 = L1_2.LoadingMapName
          L3_2 = L0_2
          L2_2 = L0_2.SetCurMapName
          L4_2 = L1_2
          L2_2(L3_2, L4_2)
        end
        L2_2 = L0_2
        L1_2 = L0_2.Apply
        L3_2 = false
        L4_2 = false
        L5_2 = false
        L1_2(L2_2, L3_2, L4_2, L5_2)
      end
    end
  end

  L1_1 = _UPVALUE1_
  if L1_1 then
    L1_1 = _UPVALUE1_.IsEnableSwitchPerfDuringSquareShow
    if L1_1 then
      L1_1 = _UPVALUE1_
      L2_1 = L1_1
      L1_1 = L1_1.IsEnableSwitchPerfDuringSquareShow
      L1_1 = L1_1(L2_1)
      if L1_1 then
        L1_1 = _UPVALUE2_.Server
        L1_1 = L1_1.MatchServer
        L2_1 = L1_1
        L1_1 = L1_1.IsSeamlessTravelEnabled
        L1_1 = L1_1(L2_1)
        if L1_1 then
          L1_1 = _UPVALUE2_.Timer
          L1_1 = L1_1.DelayCall
          L2_1 = 0.5
          L3_1 = L0_1
          L1_1(L2_1, L3_1)
        end
      end
    end
  end
end

-- Original source =?, lines 164-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.TransitionLogic][string:RemoveListeners]
TransitionLogic.RemoveListeners = function()
  local L0_1, L1_1, L2_1
  L0_1 = Server
  L0_1 = L0_1.MatchServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtMatchInfoUpdate
  L1_1 = L0_1
  L0_1 = L0_1.RemoveListener
  L2_1 = _UPVALUE1_._OnMatchModeUpdated
  L0_1(L1_1, L2_1)
  L0_1 = Server
  L0_1 = L0_1.MatchServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtMatchIdUpdate
  L1_1 = L0_1
  L0_1 = L0_1.RemoveListener
  L2_1 = _UPVALUE1_._OnMatchModeUpdated
  L0_1(L1_1, L2_1)
  L0_1 = Server
  L0_1 = L0_1.MatchServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtMatchCampUpdate
  L1_1 = L0_1
  L0_1 = L0_1.RemoveListener
  L2_1 = _UPVALUE1_._OnMatchCampUpdated
  L0_1(L1_1, L2_1)
  L0_1 = Server
  L0_1 = L0_1.MatchServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtUpdateIsReconnect
  L1_1 = L0_1
  L0_1 = L0_1.RemoveListener
  L2_1 = _UPVALUE1_._OnUpdateIsReconnect
  L0_1(L1_1, L2_1)
  L0_1 = Server
  L0_1 = L0_1.SettlementServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtSettlementPreStart
  L1_1 = L0_1
  L0_1 = L0_1.RemoveListener
  L2_1 = _UPVALUE1_.ReportGameNumByType
  L0_1(L1_1, L2_1)
  L0_1 = LuaGlobalEvents
  L0_1 = L0_1.evtStartPreshowLoadingView
  L1_1 = L0_1
  L0_1 = L0_1.RemoveListener
  L2_1 = _UPVALUE1_._PreShowLoadingView
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE2_
  L1_1 = L0_1
  L0_1 = L0_1.EnableNewDFLoading
  L0_1 = L0_1(L1_1)
  if L0_1 then
    L0_1 = _UPVALUE3_.OnEnterTargetLevel
    L1_1 = L0_1
    L0_1 = L0_1.Remove
    L2_1 = _UPVALUE1_._OnEnterTargetLevel
    L0_1(L1_1, L2_1)
    L0_1 = _UPVALUE3_.OnGPGameLoadingEnd
    L1_1 = L0_1
    L0_1 = L0_1.Remove
    L2_1 = _UPVALUE1_._OnGameLoadingEnd
    L0_1(L1_1, L2_1)
    L0_1 = _UPVALUE3_.OnGPLoadingViewVisible
    L1_1 = L0_1
    L0_1 = L0_1.Remove
    L2_1 = _UPVALUE1_._OnGPLoadingViewVisible
    L0_1(L1_1, L2_1)
    L0_1 = _UPVALUE3_.OnGPLoadingViewClosed
    L1_1 = L0_1
    L0_1 = L0_1.Remove
    L2_1 = _UPVALUE1_._OnLoadingViewClosed
    L0_1(L1_1, L2_1)
    L0_1 = _UPVALUE3_.OnGPGameLoadingFlowEnd
    L1_1 = L0_1
    L0_1 = L0_1.Remove
    L2_1 = _UPVALUE1_._OnGPGameLoadingFinished
    L0_1(L1_1, L2_1)
    L0_1 = _UPVALUE3_.OnGPGameLoadingStart
    L1_1 = L0_1
    L0_1 = L0_1.Remove
    L2_1 = _UPVALUE1_._OnGPGameLoadingStart
    L0_1(L1_1, L2_1)
  else
    L0_1 = _UPVALUE2_.OnEnterTargetLevel
    L1_1 = L0_1
    L0_1 = L0_1.Remove
    L2_1 = _UPVALUE1_._OnEnterTargetLevel
    L0_1(L1_1, L2_1)
    L0_1 = _UPVALUE2_.OnGameLoadingEnd
    L1_1 = L0_1
    L0_1 = L0_1.Remove
    L2_1 = _UPVALUE1_._OnGameLoadingEnd
    L0_1(L1_1, L2_1)
    L0_1 = _UPVALUE2_.OnLoadingViewVisible
    L1_1 = L0_1
    L0_1 = L0_1.Remove
    L2_1 = _UPVALUE1_._OnLoadingViewVisible
    L0_1(L1_1, L2_1)
    L0_1 = _UPVALUE2_.OnLoadingViewClosed
    L1_1 = L0_1
    L0_1 = L0_1.Remove
    L2_1 = _UPVALUE1_._OnLoadingViewClosed
    L0_1(L1_1, L2_1)
  end
  L0_1 = _UPVALUE4_.OnIrisEnterStageChange
  L1_1 = L0_1
  L0_1 = L0_1.Remove
  L2_1 = _UPVALUE1_._OnIrisEnterStageChange
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE5_.Get
  L1_1 = GetWorld
  L1_1, L2_1 = L1_1()
  L0_1 = L0_1(L1_1, L2_1)
  L0_1 = L0_1.OnSeamlessEnterMapOpen
  L1_1 = L0_1
  L0_1 = L0_1.Remove
  L2_1 = _UPVALUE1_._OnSeamlessEnterMapOpen
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE5_.Get
  L1_1 = GetWorld
  L1_1, L2_1 = L1_1()
  L0_1 = L0_1(L1_1, L2_1)
  L0_1 = L0_1.OnSeamlessEnterMapClose
  L1_1 = L0_1
  L0_1 = L0_1.Remove
  L2_1 = _UPVALUE1_._OnSeamlessEnterMapClose
  L0_1(L1_1, L2_1)
  L0_1 = Server
  L0_1 = L0_1.ArmedForceServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtAssemblyCardDisplayOnShow
  L1_1 = L0_1
  L0_1 = L0_1.RemoveListener
  L2_1 = _UPVALUE1_._OnShowSquadPickWidget
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 338-348.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.TransitionLogic][string:SwitchFpsOp]
TransitionLogic.SwitchFpsOp = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = _ENV
  L2_1 = "TransitionLogic.SwitchFpsOp, bIsLowToHigh"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.GetPerfGearInst
  L1_1 = L1_1()
  if L1_1 then
    if A0_1 then
      L3_1 = L1_1
      L2_1 = L1_1.ChangeFpsOp
      L4_1 = _UPVALUE2_.EUI
      L5_1 = _UPVALUE3_.ELowToHigh
      L2_1(L3_1, L4_1, L5_1)
    else
      L3_1 = L1_1
      L2_1 = L1_1.ChangeFpsOp
      L4_1 = _UPVALUE2_.EUI
      L5_1 = _UPVALUE3_.EHighToLow
      L2_1(L3_1, L4_1, L5_1)
    end
  end
end

-- Original source =?, lines 350-363.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.TransitionLogic][string:ReportGameNumByType]
TransitionLogic.ReportGameNumByType = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = {}
  L2_1 = ESettlementNtf
  L2_1 = L2_1.SNTF_SOL
  L3_1 = _UPVALUE1_.ReportSOLGameNum
  L1_1[L2_1] = L3_1
  L2_1 = ESettlementNtf
  L2_1 = L2_1.SNTF_TDM
  L3_1 = _UPVALUE1_.ReportMPGameNum
  L1_1[L2_1] = L3_1
  L2_1 = ESettlementNtf
  L2_1 = L2_1.SNTF_RAID
  L3_1 = _UPVALUE1_.ReportSOLGameNum
  L1_1[L2_1] = L3_1
  L2_1 = ESettlementNtf
  L2_1 = L2_1.SNTF_Arena
  L3_1 = _UPVALUE1_.ReportArenaGameNum
  L1_1[L2_1] = L3_1
  L2_1 = ESettlementNtf
  L2_1 = L2_1.SNTF_SOLChallenge
  L3_1 = _UPVALUE1_.ReportSOLGameNum
  L1_1[L2_1] = L3_1
  L2_1 = L1_1[A0_1]
  if L2_1 then
    L3_1 = L2_1
    L3_1()
  end
end

-- Original source =?, lines 366-369.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.TransitionLogic][string:ReportSOLGameNum]
TransitionLogic.ReportSOLGameNum = function()
  local L0_1, L1_1, L2_1
  L0_1 = Server
  L0_1 = L0_1.TipsRecordServer
  L0_1 = L0_1.keys
  L0_1 = L0_1.SOLGameNum
  L1_1 = _UPVALUE1_._ReportGameNum
  L2_1 = L0_1
  L1_1(L2_1)
end

-- Original source =?, lines 371-374.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.TransitionLogic][string:ReportMPGameNum]
TransitionLogic.ReportMPGameNum = function()
  local L0_1, L1_1, L2_1
  L0_1 = Server
  L0_1 = L0_1.TipsRecordServer
  L0_1 = L0_1.keys
  L0_1 = L0_1.MPGameNum
  L1_1 = _UPVALUE1_._ReportGameNum
  L2_1 = L0_1
  L1_1(L2_1)
end

-- Original source =?, lines 376-379.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.TransitionLogic][string:ReportArenaGameNum]
TransitionLogic.ReportArenaGameNum = function()
  local L0_1, L1_1, L2_1
  L0_1 = Server
  L0_1 = L0_1.TipsRecordServer
  L0_1 = L0_1.keys
  L0_1 = L0_1.ArenaGameNum
  L1_1 = _UPVALUE1_._ReportGameNum
  L2_1 = L0_1
  L1_1(L2_1)
end

-- Original source =?, lines 381-385.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.TransitionLogic][string:_ReportGameNum]
TransitionLogic.ReportGameNum = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = Server
  L1_1 = L1_1.TipsRecordServer
  L2_1 = L1_1
  L1_1 = L1_1.GetNumber
  L3_1 = A0_1
  L1_1 = L1_1(L2_1, L3_1)
  if not L1_1 then
    L1_1 = 0
  end
  L1_1 = L1_1 + 1
  L2_1 = Server
  L2_1 = L2_1.TipsRecordServer
  L3_1 = L2_1
  L2_1 = L2_1.SetNumber
  L4_1 = A0_1
  L5_1 = L1_1
  L2_1(L3_1, L4_1, L5_1)
end

-- Original source =?, lines 387-401.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.TransitionLogic][string:_OnMatchModeUpdated]
TransitionLogic.OnMatchModeUpdated = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = _ENV
  L2_1 = "Match Id Updated"
  L3_1 = A0_1.match_mode_id
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_._InitDataWrapper
  L1_1()
  L1_1 = _UPVALUE2_
  if L1_1 then
    L1_1 = A0_1.match_mode_id
    if not L1_1 then
      L1_1 = 0
    end
    _UPVALUE3_ = L1_1
    L2_1 = _UPVALUE3_
    L3_1 = _UPVALUE4_.Server
    L3_1 = L3_1.GuideServer
    L3_1 = L3_1.NewPlayerGuideMatchModeId
    if L2_1 == L3_1 then
      L2_1 = _UPVALUE1_._SetShouldShowGuideInfo
      L3_1 = true
      L2_1(L3_1)
    else
      L2_1 = _UPVALUE1_._SetShouldShowGuideInfo
      L3_1 = false
      L2_1(L3_1)
    end
    L2_1 = _UPVALUE2_
    L3_1 = L2_1
    L2_1 = L2_1.UpdateMatchID
    L4_1 = L1_1
    L2_1(L3_1, L4_1)
  end
end

-- Original source =?, lines 403-418.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.TransitionLogic][string:_OnGameModeUpdated]
TransitionLogic.OnGameModeUpdated__L403_418 = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1
  L3_1 = _ENV
  L4_1 = "Match Id Updated"
  L5_1 = A0_1.match_mode_id
  L3_1(L4_1, L5_1)
  L3_1 = _UPVALUE1_._InitDataWrapper
  L3_1()
  L3_1 = _UPVALUE2_
  if L3_1 then
    L3_1 = A0_1.match_mode_id
    if not L3_1 then
      L3_1 = 0
    end
    _UPVALUE3_ = L3_1
    L4_1 = _UPVALUE3_
    L5_1 = _UPVALUE4_.Server
    L5_1 = L5_1.GuideServer
    L5_1 = L5_1.NewPlayerGuideMatchModeId
    if L4_1 == L5_1 then
      L4_1 = _UPVALUE1_._SetShouldShowGuideInfo
      L5_1 = true
      L4_1(L5_1)
    else
      L4_1 = _UPVALUE1_._SetShouldShowGuideInfo
      L5_1 = false
      L4_1(L5_1)
    end
    L4_1 = _UPVALUE2_
    L5_1 = L4_1
    L4_1 = L4_1.UpdateMatchID
    L6_1 = L3_1
    L4_1(L5_1, L6_1)
  end
end

-- Original source =?, lines 420-427.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.TransitionLogic][string:UpdatePlayerLevel]
TransitionLogic.UpdatePlayerLevel = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = Server
  L0_1 = L0_1.RoleInfoServer
  L0_1 = L0_1.accountLevel
  if not L0_1 then
    L0_1 = 0
  end
  L1_1 = _UPVALUE1_._InitDataWrapper
  L1_1()
  L1_1 = _UPVALUE2_
  if L1_1 then
    L1_1 = _UPVALUE2_
    L2_1 = L1_1
    L1_1 = L1_1.UpdatePlayerLevel
    L3_1 = L0_1
    L1_1(L2_1, L3_1)
  end
end

-- Original source =?, lines 429-436.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.TransitionLogic][string:UpdateGameNum]
TransitionLogic.UpdateGameNum = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
  L0_1 = Server
  L0_1 = L0_1.TipsRecordServer
  L1_1 = L0_1
  L0_1 = L0_1.GetNumber
  L2_1 = Server
  L2_1 = L2_1.TipsRecordServer
  L2_1 = L2_1.keys
  L2_1 = L2_1.SOLGameNum
  L0_1 = L0_1(L1_1, L2_1)
  if not L0_1 then
    L0_1 = 0
  end
  L1_1 = Server
  L1_1 = L1_1.TipsRecordServer
  L2_1 = L1_1
  L1_1 = L1_1.GetNumber
  L3_1 = Server
  L3_1 = L3_1.TipsRecordServer
  L3_1 = L3_1.keys
  L3_1 = L3_1.MPGameNum
  L1_1 = L1_1(L2_1, L3_1)
  if not L1_1 then
    L1_1 = 0
  end
  L2_1 = _UPVALUE1_._InitDataWrapper
  L2_1()
  L2_1 = _UPVALUE2_
  if L2_1 then
    L2_1 = _UPVALUE2_.UpdatePlayerGameNum
    if L2_1 then
      L2_1 = _UPVALUE2_
      L3_1 = L2_1
      L2_1 = L2_1.UpdatePlayerGameNum
      L4_1 = L0_1
      L5_1 = L1_1
      L2_1(L3_1, L4_1, L5_1)
    end
  end
end

-- Original source =?, lines 438-445.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.TransitionLogic][string:UpdatePreMapId]
TransitionLogic.UpdatePreMapId = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = _ENV
  if not L0_1 then
    return
  end
  L0_1 = _ENV
  L1_1 = L0_1
  L0_1 = L0_1.GetCurMapId
  L0_1 = L0_1(L1_1)
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.UpdatePreMapId
  L3_1 = L0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 447-463.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.TransitionLogic][string:ReleaseAllStringTables]
TransitionLogic.ReleaseAllStringTables = function()
  local L0_1, L1_1
  L0_1 = IsHD
  L0_1 = L0_1()
  if L0_1 then
    return
  end
  L0_1 = _UPVALUE1_
  if not L0_1 then
    return
  end
  L0_1 = _UPVALUE1_
  L1_1 = L0_1
  L0_1 = L0_1.EnableReleaseStringTable
  L0_1 = L0_1(L1_1)
  if not L0_1 then
    return
  end
  L0_1 = _UPVALUE1_
  L1_1 = L0_1
  L0_1 = L0_1.UnloadAllStringTables
  L0_1(L1_1)
end

-- Original source =?, lines 532-541.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.TransitionLogic][string:_UpdateDastination_Internal]
TransitionLogic.UpdateDastination_Internal = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _InitDataWrapper
  L1_1()
  L1_1 = _UPVALUE1_
  L2_1 = "TransitionLogic._UpdateDastination_Internal"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE2_
  if L1_1 then
    L1_1 = _UPVALUE2_
    L2_1 = L1_1
    L1_1 = L1_1.UpdateLoadingDestination
    L3_1 = A0_1
    L1_1(L2_1, L3_1)
  end
  L1_1 = _SetLoadingInputGate
  L2_1 = true
  L1_1(L2_1)
end

-- Original source =?, lines 543-554.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.TransitionLogic][string:_InitDataWrapper]
TransitionLogic.InitDataWrapper = function()
  local L0_1, L1_1
  L0_1 = _ENV
  if L0_1 == nil then
    L0_1 = _UPVALUE1_
    L1_1 = "[TransitionLogic] Get GameLoadingManager Failed!"
    L0_1(L1_1)
    return
  end
  L0_1 = _ENV
  L1_1 = L0_1
  L0_1 = L0_1.EnableNewDFLoading
  L0_1 = L0_1(L1_1)
  if L0_1 then
    L0_1 = _UPVALUE3_
    L1_1 = L0_1
    L0_1 = L0_1.GetLoadingContext
    L0_1 = L0_1(L1_1)
    _UPVALUE2_ = L0_1
  else
    L0_1 = _ENV
    L1_1 = L0_1
    L0_1 = L0_1.GetLoadingSubDataWrapper
    L0_1 = L0_1(L1_1)
    _UPVALUE2_ = L0_1
  end
end

-- Original source =?, lines 558-564.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.TransitionLogic][string:_OnMatchCampUpdated]
TransitionLogic.OnMatchCampUpdated = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _InitDataWrapper
  L1_1()
  L1_1 = _UPVALUE1_
  if L1_1 then
    L1_1 = _UPVALUE1_.UpdateCampType
    if L1_1 then
      L1_1 = _UPVALUE1_
      L2_1 = L1_1
      L1_1 = L1_1.UpdateCampType
      L3_1 = A0_1
      L1_1(L2_1, L3_1)
    end
  end
end

-- Original source =?, lines 566-578.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.TransitionLogic][string:_OnUpdateIsReconnect]
TransitionLogic.OnUpdateIsReconnect = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = _ENV
  L2_1 = "TransitionLogic._OnUpdateIsReconnect()"
  L3_1 = _UPVALUE1_.tostring
  L4_1 = A0_1
  L3_1, L4_1 = L3_1(L4_1)
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE2_
  if L1_1 then
    L1_1 = _UPVALUE2_
    L2_1 = L1_1
    L1_1 = L1_1.SetIsReconnect
    L3_1 = A0_1
    L1_1(L2_1, L3_1)
  end
  L1_1 = _UPVALUE2_
  if L1_1 then
    L1_1 = _UPVALUE2_
    L2_1 = L1_1
    L1_1 = L1_1.EnableNewDFLoading
    L1_1 = L1_1(L2_1)
    if L1_1 then
      L1_1 = _UPVALUE3_._InitDataWrapper
      L1_1()
      L1_1 = _UPVALUE4_
      if L1_1 then
        L1_1 = _UPVALUE4_.UpdateIsReconnect
        if L1_1 then
          L1_1 = _UPVALUE4_
          L2_1 = L1_1
          L1_1 = L1_1.UpdateIsReconnect
          L3_1 = A0_1
          L1_1(L2_1, L3_1)
        end
      end
    end
  end
end

-- Original source =?, lines 582-594.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.TransitionLogic][string:_PreShowLoadingView]
TransitionLogic.PreShowLoadingView = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = _ENV
  L2_1 = "TransitionLogic._PreShowLoadingView()"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  if A0_1 then
    L1_1 = _UPVALUE1_._UpdateDastination_Internal
    L2_1 = A0_1
    L1_1(L2_1)
  end
  L1_1 = _UPVALUE1_._SetShouldShowGuideInfo
  L2_1 = false
  L1_1(L2_1)
  L1_1 = _UPVALUE2_.import
  L2_1 = "DFMGameLoadingManager"
  L1_1 = L1_1(L2_1)
  L2_1 = L1_1.GetGameLoadingManager
  L3_1 = _UPVALUE2_.GetWorld
  L3_1, L4_1 = L3_1()
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = L2_1
  L2_1 = L2_1.StartPreShowLoadingView
  L4_1 = ""
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_._SetLoadingInputGate
  L3_1 = true
  L2_1(L3_1)
end

-- Original source =?, lines 596-602.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.TransitionLogic][string:_SetLoadingInputGate]
TransitionLogic.SetLoadingInputGate = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = _ENV
  L2_1 = "TransitionLogic._SetLoadingInputGate"
  L3_1 = _UPVALUE1_.tostring
  L4_1 = A0_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.DFHD_LUA
  if L1_1 == 1 then
    L1_1 = _UPVALUE1_.Facade
    L1_1 = L1_1.UIManager
    L2_1 = L1_1
    L1_1 = L1_1.GetInputMonitor
    L1_1 = L1_1(L2_1)
    L3_1 = L1_1
    L2_1 = L1_1.SetActionsPriorityGate
    L4_1 = _UPVALUE1_.EDisplayInputActionPriority
    L4_1 = L4_1.UI_Loading
    L5_1 = A0_1
    L2_1(L3_1, L4_1, L5_1)
  end
end

-- Original source =?, lines 604-611.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.TransitionLogic][string:_SetShouldShowGuideInfo]
TransitionLogic.SetShouldShowGuideInfo = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = _ENV
  L2_1 = "TransitionLogic._SetShouldShowGuideInfo"
  L3_1 = _UPVALUE1_.tostring
  L4_1 = A0_1
  L3_1, L4_1 = L3_1(L4_1)
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE2_._InitDataWrapper
  L1_1()
  L1_1 = _UPVALUE3_
  if L1_1 then
    L1_1 = _UPVALUE3_.UpdateShouldShowGuideInfo
    if L1_1 then
      L1_1 = _UPVALUE3_
      L2_1 = L1_1
      L1_1 = L1_1.UpdateShouldShowGuideInfo
      L3_1 = A0_1
      L1_1(L2_1, L3_1)
    end
  end
end

-- Original source =?, lines 626-634.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.TransitionLogic][string:_OnLoadingViewVisible]
TransitionLogic.OnLoadingViewVisible = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
  L0_1 = _ENV
  L1_1 = "TransitionLogic._OnLoadingViewVisible"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.IsHD
  L0_1 = L0_1()
  if L0_1 then
    L0_1 = _UPVALUE1_.Facade
    L0_1 = L0_1.UIManager
    L1_1 = L0_1
    L0_1 = L0_1.SetEnableWorldRendering
    L2_1 = false
    L0_1(L1_1, L2_1)
  end
  L0_1 = _UPVALUE1_.Facade
  L0_1 = L0_1.UIManager
  L1_1 = L0_1
  L0_1 = L0_1.CommitTransition
  L2_1 = false
  L3_1 = nil
  L4_1 = nil
  L5_1 = _UPVALUE1_.ETransitionChangeReason
  L5_1 = L5_1.FrameRoot
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
end

-- Original source =?, lines 652-665.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.TransitionLogic][string:_SwitchBinkInGame]
TransitionLogic.SwitchBinkInGame = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = _ENV
  L2_1 = "TransitionLogic._SwitchBinkInGame"
  L3_1 = _UPVALUE1_.tostring
  L4_1 = A0_1
  L3_1, L4_1 = L3_1(L4_1)
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE2_
  if L1_1 then
    L1_1 = _UPVALUE2_.GetBinkMediaManager
    if L1_1 then
      goto lbl_14
    end
  end
  do return end
  ::lbl_14::
  L1_1 = _UPVALUE2_.GetBinkMediaManager
  L2_1 = _UPVALUE1_.GetGameInstance
  L2_1, L3_1, L4_1 = L2_1()
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  _UPVALUE1_.BinkMediaManager = L1_1
  L1_1 = _UPVALUE1_.BinkMediaManager
  if not L1_1 then
    L1_1 = _UPVALUE3_
    L2_1 = "TransitionLogic._SwitchBinkInGame Get BinkMediaManager Failed!"
    L1_1(L2_1)
    return
  end
  L1_1 = _UPVALUE1_.BinkMediaManager
  L2_1 = L1_1
  L1_1 = L1_1.BinkSetInGame
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 678-694.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.TransitionLogic][string:_OnOpenMultiCultureFont]
TransitionLogic.OnOpenMultiCultureFont = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = _ENV
  L2_1 = "TransitionLogic._OnOpenCultureFont:"
  L3_1 = A0_1
  L2_1 = L2_1 .. L3_1
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.IsHD
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = _UPVALUE2_.Get
    L1_1 = L1_1()
    L1_1 = L1_1.ConsoleVariablesHD
    if L1_1 then
      goto lbl_18
    end
  end
  L1_1 = _UPVALUE2_.Get
  L1_1 = L1_1()
  L1_1 = L1_1.ConsoleVariables
  ::lbl_18::
  if L1_1 then
    L2_1 = L1_1[4]
    if L2_1 ~= nil then
      L2_1 = _ENV
      L3_1 = "TransitionLogic._OnOpenCultureFont cmd:"
      L4_1 = L1_1[4]
      L3_1 = L3_1 .. L4_1
      L2_1(L3_1)
      L2_1 = _UPVALUE1_.string
      L2_1 = L2_1.split
      L3_1 = L1_1[4]
      L4_1 = "="
      L2_1 = L2_1(L3_1, L4_1)
      if L2_1 then
        L3_1 = #L2_1
        if 1 < L3_1 then
          L3_1 = _ENV
          L4_1 = "TransitionLogic._OnOpenCultureFont cmd value:"
          L5_1 = L2_1[2]
          L4_1 = L4_1 .. L5_1
          L3_1(L4_1)
          L3_1 = _UPVALUE1_.UKismetSystemLibrary
          L3_1 = L3_1.ExecuteConsoleCommand
          L4_1 = _UPVALUE1_.GetGameInstance
          L4_1 = L4_1()
          L5_1 = "r.Font.EnableCultureFontMap "
          L6_1 = L2_1[2]
          L5_1 = L5_1 .. L6_1
          L6_1 = nil
          L3_1(L4_1, L5_1, L6_1)
        end
      end
    end
  end
end

-- Original source =?, lines 696-703.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.TransitionLogic][string:_OnUpdateMPLayoutId]
TransitionLogic.OnUpdateMPLayoutId = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "TransitionLogic._OnUpdateMPLayoutId:"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_._InitDataWrapper
  L1_1()
  L1_1 = _UPVALUE2_
  if L1_1 then
    L1_1 = _UPVALUE2_.UpdateMPLayoutId
    if L1_1 then
      L1_1 = _UPVALUE2_
      L2_1 = L1_1
      L1_1 = L1_1.UpdateMPLayoutId
      L3_1 = A0_1
      L1_1(L2_1, L3_1)
    end
  end
end

-- Original source =?, lines 705-720.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.TransitionLogic][string:UpdateBinkLevel]
TransitionLogic.UpdateBinkLevel = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = PLATFORM_ANDROID
  if L0_1 then
    L0_1 = _UPVALUE1_.GetDeviceLevelByQcc
    L1_1 = "level6"
    L0_1 = L0_1(L1_1)
    L1_1 = _UPVALUE2_
    L2_1 = "[aidenliao] UpdateBinkLevel Android GetDeviceLevelByQcc level6: "
    L3_1 = L0_1
    L1_1(L2_1, L3_1)
    if L0_1 == 0 then
      L1_1 = _UPVALUE1_.GetDeviceLevelByQcc
      L2_1 = "level6_regex"
      L1_1 = L1_1(L2_1)
      L0_1 = L1_1
      L1_1 = _UPVALUE2_
      L2_1 = "[aidenliao] UpdateBinkLevel Android GetDeviceLevelByQc level6_regex: "
      L3_1 = L0_1
      L1_1(L2_1, L3_1)
    end
    if L0_1 == 0 then
      L1_1 = _UPVALUE3_
      L2_1 = "[aidenliao] UpdateBinkLevel Android DeviceLevel == 0, close All Bink"
      L1_1(L2_1)
      L1_1 = UKismetSystemLibrary
      L1_1 = L1_1.ExecuteConsoleCommand
      L2_1 = GetGameInstance
      L2_1 = L2_1()
      L3_1 = "r.BinkMediaPlayerEnable 0"
      L4_1 = nil
      L1_1(L2_1, L3_1, L4_1)
    end
  end
end

return TransitionLogic
