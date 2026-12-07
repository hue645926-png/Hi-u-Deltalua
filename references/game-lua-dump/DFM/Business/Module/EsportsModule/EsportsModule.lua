-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.EsportsModule.EsportsModule
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local EsportsModule = {}

-- Original source =?, lines 19-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.EsportsModule][string:OnInitModule].<upvalue:(*no name)>
EsportsModule.OnInitModule = function(...)
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "[EsportsModule] "
  L2_1 = ...
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 27-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.EsportsModule][string:Ctor]
EsportsModule.Ctor = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = "Ctor"
  L1_1(L2_1)
  A0_1._isBGMPlaying = false
end

-- Original source =?, lines 37-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.EsportsModule][string:OnInitModule]
EsportsModule.OnInitModule__L37_48 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = _ENV
  L2_1 = "OnInitModule"
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.UIManager
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtStackUIChanged
  L4_1 = A0_1._OnStackUIChanged
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ProtoManager
  L2_1 = L1_1
  L1_1 = L1_1.AddNtfListener
  L3_1 = "CSDirectPurchaseShippingNtf"
  L4_1 = A0_1._OnPurchaseShippingNtf
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.IsHD
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = _UPVALUE1_.Module
    L1_1 = L1_1.GCloudSDK
    L1_1 = L1_1.Config
    L1_1 = L1_1.Events
    L1_1 = L1_1.evtOnSDKWebBrowserClose
    L2_1 = L1_1
    L1_1 = L1_1.AddListener
    L3_1 = A0_1._OnBrowserClosed
    L4_1 = A0_1
    L1_1(L2_1, L3_1, L4_1)
  end
end

-- Original source =?, lines 53-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.EsportsModule][string:OnLoadModule]
EsportsModule.OnLoadModule = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "OnLoadModule"
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1._RefreshBGMState
  L3_1 = "OnLoadModule"
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 61-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.EsportsModule][string:OnUnloadModule]
EsportsModule.OnUnloadModule = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "OnUnloadModule"
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1.StopBGM
  L3_1 = "OnUnloadModule"
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 68-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.EsportsModule][string:OnDestroyModule]
EsportsModule.OnDestroyModule = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = _ENV
  L2_1 = "OnDestroyModule"
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1.CloseMainPanel
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1.StopBGM
  L3_1 = "OnDestroyModule"
  L1_1(L2_1, L3_1)
  L2_1 = A0_1
  L1_1 = A0_1.RemoveAllLuaEvent
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ProtoManager
  L2_1 = L1_1
  L1_1 = L1_1.RemoveAllNtfListenerByCaller
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.IsHD
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = _UPVALUE1_.Module
    L1_1 = L1_1.GCloudSDK
    L1_1 = L1_1.Config
    L1_1 = L1_1.Events
    L1_1 = L1_1.evtOnSDKWebBrowserClose
    L2_1 = L1_1
    L1_1 = L1_1.RemoveListener
    L3_1 = A0_1._OnBrowserClosed
    L4_1 = A0_1
    L1_1(L2_1, L3_1, L4_1)
  end
end

-- Original source =?, lines 81-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.EsportsModule][string:OnGameFlowChangeLeave]
EsportsModule.OnGameFlowChangeLeave = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = "OnGameFlowChangeLeave - gameFlowType: "
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.GameFlowManager
  L3_1 = L2_1
  L2_1 = L2_1.CheckIsInFrontEnd
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
  end
end

-- Original source =?, lines 89-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.EsportsModule][string:OnGameFlowChangeEnter]
EsportsModule.OnGameFlowChangeEnter = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = "OnGameFlowChangeEnter - gameFlowType: "
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.GameFlowManager
  L3_1 = L2_1
  L2_1 = L2_1.CheckIsInFrontEnd
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
  end
end

-- Original source =?, lines 102-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.EsportsModule][string:OnLoadingLogin2Frontend]
EsportsModule.OnLoadingLogin2Frontend = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = "OnLoadingLogin2Frontend - gameFlowType: "
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_.OnLoadingLogin2FrontendProcess
  L3_1 = A1_1
  L2_1(L3_1)
end

-- Original source =?, lines 108-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.EsportsModule][string:OnLoadingGame2Frontend]
EsportsModule.OnLoadingGame2Frontend = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = "OnLoadingGame2Frontend - gameFlowType: "
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_.OnLoadingGame2FrontendProcess
  L3_1 = A1_1
  L2_1(L3_1)
end

-- Original source =?, lines 114-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.EsportsModule][string:OnLoadingFrontend2Game]
EsportsModule.OnLoadingFrontend2Game = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = "OnLoadingFrontend2Game - gameFlowType: "
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_.OnLoadingFrontend2GameProcess
  L3_1 = A1_1
  L2_1(L3_1)
end

-- Original source =?, lines 123-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.EsportsModule][string:ShowEsportsUI]
EsportsModule.ShowEsportsUI = function(A0_1, ...)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = _ENV
  L2_1 = "ShowEsportsUI"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.EsportsServer
  L2_1 = L1_1
  L1_1 = L1_1.GetCurrTournamentID
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L2_1 = _UPVALUE1_.Server
    L2_1 = L2_1.EsportsServer
    L3_1 = L2_1
    L2_1 = L2_1.MarkLobbyEntryEntered
    L4_1 = L1_1
    L2_1(L3_1, L4_1)
  end
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.EsportsServer
  L3_1 = L2_1
  L2_1 = L2_1.IsBaseRewardClaimed
  L4_1 = _UPVALUE1_.Server
  L4_1 = L4_1.EsportsServer
  L5_1 = L4_1
  L4_1 = L4_1.GetCurrTournamentID
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1)
  if L2_1 then
    L2_1 = _UPVALUE1_.Facade
    L2_1 = L2_1.UIManager
    L3_1 = L2_1
    L2_1 = L2_1.AsyncShowUI
    L4_1 = _UPVALUE1_.UIName2ID
    L4_1 = L4_1.EsportsMainPanel
    L5_1 = nil
    L6_1 = nil
    L2_1(L3_1, L4_1, L5_1, L6_1)
    return
  end
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.UIManager
  L3_1 = L2_1
  L2_1 = L2_1.AsyncShowUI
  L4_1 = _UPVALUE1_.UIName2ID
  L4_1 = L4_1.EsportsWelcome
  L5_1 = nil
  L6_1 = nil
  L2_1(L3_1, L4_1, L5_1, L6_1)
end

-- Original source =?, lines 141-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.EsportsModule][string:ShowMainPanel]
EsportsModule.ShowMainPanel = function(A0_1, ...)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = "ShowMainPanel"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.ShowMainPanelProcess
  L2_1 = ...
  return L1_1(L2_1)
end

-- Original source =?, lines 146-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.EsportsModule][string:CloseMainPanel]
EsportsModule.CloseMainPanel = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = "CloseMainPanel"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.CloseMainPanelProcess
  return L1_1()
end

-- Original source =?, lines 151-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.EsportsModule][string:DoBuyMallGifts]
EsportsModule.DoBuyMallGifts = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1
  L3_1 = DoBuyMallGifts
  L4_1 = A1_1
  L5_1 = A2_1
  return L3_1(L4_1, L5_1)
end

-- Original source =?, lines 156-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.EsportsModule][string:OpenReelBettingPurchasePanel]
EsportsModule.OpenReelBettingPurchasePanel = function(A0_1, ...)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L1_1 = Facade
  L1_1 = L1_1.UIManager
  L2_1 = L1_1
  L1_1 = L1_1.GetCurrentStackUIId
  L1_1 = L1_1(L2_1)
  L2_1 = UIName2ID
  L2_1 = L2_1.EsportsReelBettingPurchasePanel
  L2_1 = L1_1 == L2_1
  if L2_1 then
    L3_1 = _UPVALUE1_
    L4_1 = "OpenReelBettingPurchasePanel isSetTopUI"
    L3_1(L4_1)
    return
  end
  L3_1 = Facade
  L3_1 = L3_1.UIManager
  L4_1 = L3_1
  L3_1 = L3_1.AsyncShowUI
  L5_1 = UIName2ID
  L5_1 = L5_1.EsportsReelBettingPurchasePanel
  L6_1 = A0_1
  L7_1 = nil
  L8_1 = ...
  return L3_1(L4_1, L5_1, L6_1, L7_1, L8_1)
end

-- Original source =?, lines 168-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.EsportsModule][string:OpenReelBettingWatchingPanel]
EsportsModule.OpenReelBettingWatchingPanel = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = Facade
  L2_1 = L2_1.UIManager
  L3_1 = L2_1
  L2_1 = L2_1.AsyncShowUI
  L4_1 = UIName2ID
  L4_1 = L4_1.EsportReelBettingWatchingPanel
  L5_1 = A0_1
  L6_1 = nil
  L7_1 = A1_1
  return L2_1(L3_1, L4_1, L5_1, L6_1, L7_1)
end

-- Original source =?, lines 173-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.EsportsModule][string:OpenReelBettingGuessMainPanel]
EsportsModule.OpenReelBettingGuessMainPanel = function(A0_1, ...)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = Facade
  L1_1 = L1_1.UIManager
  L2_1 = L1_1
  L1_1 = L1_1.GetCurrentStackUIId
  L1_1 = L1_1(L2_1)
  L2_1 = _UPVALUE1_
  L3_1 = "OpenReelBettingGuessMainPanel - topUINavId: "
  L4_1 = L1_1
  L2_1(L3_1, L4_1)
  L2_1 = UIName2ID
  L2_1 = L2_1.EsportsGuessMain
  if L1_1 == L2_1 then
    L2_1 = _UPVALUE1_
    L3_1 = "OpenReelBettingGuessMainPanel - skip, EsportsGuessMain is already on top"
    L2_1(L3_1)
    return
  end
  L2_1 = Facade
  L2_1 = L2_1.UIManager
  L3_1 = L2_1
  L2_1 = L2_1.AsyncShowUI
  L4_1 = UIName2ID
  L4_1 = L4_1.EsportsGuessMain
  L5_1 = A0_1
  L6_1 = nil
  L7_1 = ...
  return L2_1(L3_1, L4_1, L5_1, L6_1, L7_1)
end

-- Original source =?, lines 188-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.EsportsModule][string:OpenReelBettingTeamInfo]
EsportsModule.OpenReelBettingTeamInfo = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L2_1 = Facade
  L2_1 = L2_1.UIManager
  L3_1 = L2_1
  L2_1 = L2_1.GetCurrentStackUIId
  L2_1 = L2_1(L3_1)
  L3_1 = UIName2ID
  L3_1 = L3_1.EsportsReelBettingTeamInfo
  L3_1 = L2_1 == L3_1
  if L3_1 then
    L4_1 = _UPVALUE1_
    L5_1 = "OpenReelBettingTeamInfo isSetTopUI"
    L4_1(L5_1)
    return
  end
  L4_1 = Facade
  L4_1 = L4_1.UIManager
  L5_1 = L4_1
  L4_1 = L4_1.AsyncShowUI
  L6_1 = UIName2ID
  L6_1 = L6_1.EsportsReelBettingTeamInfo
  L7_1 = A0_1
  L8_1 = nil
  L9_1 = A1_1
  return L4_1(L5_1, L6_1, L7_1, L8_1, L9_1)
end

-- Original source =?, lines 202-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.EsportsModule][string:OpenReelBettingTeamRecentSchedulePop]
EsportsModule.OpenReelBettingTeamRecentSchedulePop = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L3_1 = {}
  L3_1.teamID = A1_1
  L4_1 = A0_1 or L4_1
  if not A0_1 then
    L4_1 = {}
  end
  L3_1.scheduleList = L4_1
  L4_1 = Facade
  L4_1 = L4_1.UIManager
  L5_1 = L4_1
  L4_1 = L4_1.AsyncShowUI
  L6_1 = UIName2ID
  L6_1 = L6_1.EsportsReelBettingTeamRecentSchedulePop
  L7_1 = A2_1
  L8_1 = nil
  L9_1 = L3_1
  return L4_1(L5_1, L6_1, L7_1, L8_1, L9_1)
end

-- Original source =?, lines 221-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.EsportsModule][string:OpenReelBettingCardDetail]
EsportsModule.OpenReelBettingCardDetail = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = ShowCardDetailPop
  L3_1 = A0_1
  return L2_1(L3_1)
end

-- Original source =?, lines 227-229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.EsportsModule][string:OpenSupportPop]
EsportsModule.OpenSupportPop = function(A0_1)
  local L1_1, L2_1
  L1_1 = ShowSupportPopProcess
  L2_1 = A0_1
  return L1_1(L2_1)
end

-- Original source =?, lines 231-237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.EsportsModule][string:_IsEsportsStackUI]
EsportsModule.IsEsportsStackUI = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = A1_1 or nil
  if A1_1 then
    L2_1 = UITable
    L2_1 = L2_1[A1_1]
  end
  L3_1 = L2_1 or L3_1
  if L2_1 then
    L3_1 = L2_1.UILayer
    L4_1 = EUILayer
    L4_1 = L4_1.Stack
    L3_1 = L2_1.LuaPath
    if L3_1 then
      L3_1 = string
      L3_1 = L3_1.starts_with
      L4_1 = L2_1.LuaPath
      L5_1 = _UPVALUE1_
      L3_1 = L3_1 == L4_1 and L3_1
    end
  end
  return L3_1
end

-- Original source =?, lines 239-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.EsportsModule][string:_OnStackUIChanged]
EsportsModule.OnStackUIChanged = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1
  L4_1 = A0_1
  L3_1 = A0_1._RefreshBGMState
  L5_1 = "StackUIChanged"
  L6_1 = A1_1
  L7_1 = A2_1
  L3_1(L4_1, L5_1, L6_1, L7_1)
end

-- Original source =?, lines 243-286.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.EsportsModule][string:_RefreshBGMState]
EsportsModule.RefreshBGMState = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1
  L4_1 = A0_1.bLoad
  if not L4_1 then
    L5_1 = A0_1
    L4_1 = A0_1.StopBGM
    L6_1 = A1_1
    L7_1 = A2_1
    L8_1 = A3_1
    L4_1(L5_1, L6_1, L7_1, L8_1)
    return
  end
  L4_1 = Facade
  L4_1 = L4_1.UIManager
  L5_1 = L4_1
  L4_1 = L4_1.GetStackUICount
  L4_1 = L4_1(L5_1)
  L5_1 = Facade
  L5_1 = L5_1.UIManager
  L6_1 = L5_1
  L5_1 = L5_1.GetCurrentStackUIId
  L5_1 = L5_1(L6_1)
  L6_1 = nil
  L7_1 = nil
  L8_1 = L4_1
  L9_1 = 1
  L10_1 = -1
  for L11_1 = L8_1, L9_1, L10_1 do
    L12_1 = Facade
    L12_1 = L12_1.UIManager
    L13_1 = L12_1
    L12_1 = L12_1.GetStackUIInsByIndex
    L14_1 = L11_1
    L12_1 = L12_1(L13_1, L14_1)
    if L12_1 then
      L14_1 = A0_1
      L13_1 = A0_1._IsEsportsStackUI
      L15_1 = L12_1.UINavID
      L13_1 = L13_1(L14_1, L15_1)
      if L13_1 then
        L6_1 = L12_1.UINavID
        L7_1 = L11_1
        break
      end
    end
  end
  L8_1 = A0_1._isBGMPlaying
  if L6_1 then
    L10_1 = A0_1
    L9_1 = A0_1.PlayBGM
    L11_1 = A1_1
    L12_1 = L6_1
    L13_1 = A3_1
    L9_1(L10_1, L11_1, L12_1, L13_1)
  else
    L10_1 = A0_1
    L9_1 = A0_1.StopBGM
    L11_1 = A1_1
    L12_1 = A2_1
    L13_1 = A3_1
    L9_1(L10_1, L11_1, L12_1, L13_1)
  end
  L10_1 = A0_1
  L9_1 = A0_1._IsEsportsStackUI
  L11_1 = A2_1
  L9_1 = L9_1(L10_1, L11_1)
  if L9_1 or L8_1 or L6_1 then
    L9_1 = A2_1 or L9_1
    if A2_1 then
      L9_1 = UITable
      L9_1 = L9_1[A2_1]
    end
    L10_1 = L5_1 or L10_1
    if L5_1 then
      L10_1 = UITable
      L10_1 = L10_1[L5_1]
    end
    L11_1 = L6_1 or L11_1
    if L6_1 then
      L11_1 = UITable
      L11_1 = L11_1[L6_1]
    end
    L12_1 = _UPVALUE1_
    L13_1 = "RefreshBGMState - reason: "
    L14_1 = A1_1
    L15_1 = ", action: "
    L16_1 = _UPVALUE2_[A3_1]
    if not L16_1 then
      L16_1 = A3_1
    end
    L17_1 = ", operationUINavId: "
    L18_1 = A2_1
    L19_1 = ", operationLuaPath: "
    L20_1 = L9_1 or L20_1
    if L9_1 then
      L20_1 = L9_1.LuaPath
    end
    L21_1 = ", topUINavId: "
    L22_1 = L5_1
    L23_1 = ", topLuaPath: "
    L24_1 = L10_1 or L24_1
    if L10_1 then
      L24_1 = L10_1.LuaPath
    end
    L25_1 = ", stackUICount: "
    L26_1 = L4_1
    L27_1 = ", esportsUINavId: "
    L28_1 = L6_1
    L29_1 = ", esportsLuaPath: "
    L30_1 = L11_1 or L30_1
    if L11_1 then
      L30_1 = L11_1.LuaPath
    end
    L31_1 = ", esportsUIIndex: "
    L32_1 = L7_1
    L33_1 = ", wasBGMPlaying: "
    L34_1 = L8_1
    L35_1 = ", isBGMPlaying: "
    L36_1 = A0_1._isBGMPlaying
    L12_1(L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1)
  end
end

-- Original source =?, lines 288-301.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.EsportsModule][string:PlayBGM]
EsportsModule.PlayBGM = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L4_1 = A0_1._isBGMPlaying
  if L4_1 then
    return
  end
  A0_1._isBGMPlaying = true
  L4_1 = A2_1 or L4_1
  if A2_1 then
    L4_1 = UITable
    L4_1 = L4_1[A2_1]
  end
  L5_1 = _UPVALUE1_
  L6_1 = "PlayBGM - reason: "
  L7_1 = A1_1
  L8_1 = ", action: "
  L9_1 = _UPVALUE2_[A3_1]
  if not L9_1 then
    L9_1 = A3_1
  end
  L10_1 = ", uiNavId: "
  L11_1 = A2_1
  L12_1 = ", uiLuaPath: "
  L13_1 = L4_1 or L13_1
  if L4_1 then
    L13_1 = L4_1.LuaPath
  end
  L14_1 = ", soundEvent: "
  L15_1 = A0_1.Config
  L15_1 = L15_1.Sounds
  L15_1 = L15_1.EsportsBGMStart
  L5_1(L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1)
  L5_1 = Facade
  L5_1 = L5_1.SoundManager
  L6_1 = L5_1
  L5_1 = L5_1.PlayOutgameMusicByName
  L7_1 = A0_1.Config
  L7_1 = L7_1.Sounds
  L7_1 = L7_1.EsportsBGMStart
  L5_1(L6_1, L7_1)
end

-- Original source =?, lines 303-316.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.EsportsModule][string:StopBGM]
EsportsModule.StopBGM = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L4_1 = A0_1._isBGMPlaying
  if not L4_1 then
    return
  end
  A0_1._isBGMPlaying = false
  L4_1 = A2_1 or L4_1
  if A2_1 then
    L4_1 = UITable
    L4_1 = L4_1[A2_1]
  end
  L5_1 = _UPVALUE1_
  L6_1 = "StopBGM - reason: "
  L7_1 = A1_1
  L8_1 = ", action: "
  L9_1 = _UPVALUE2_[A3_1]
  if not L9_1 then
    L9_1 = A3_1
  end
  L10_1 = ", uiNavId: "
  L11_1 = A2_1
  L12_1 = ", uiLuaPath: "
  L13_1 = L4_1 or L13_1
  if L4_1 then
    L13_1 = L4_1.LuaPath
  end
  L14_1 = ", soundEvent: "
  L15_1 = A0_1.Config
  L15_1 = L15_1.Sounds
  L15_1 = L15_1.EsportsBGMStop
  L5_1(L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1)
  L5_1 = Facade
  L5_1 = L5_1.SoundManager
  L6_1 = L5_1
  L5_1 = L5_1.PlayOutgameMusicByName
  L7_1 = A0_1.Config
  L7_1 = L7_1.Sounds
  L7_1 = L7_1.EsportsBGMStop
  L5_1(L6_1, L7_1)
end

-- Original source =?, lines 319-337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.EsportsModule][string:_OnPurchaseShippingNtf]
EsportsModule.OnPurchaseShippingNtf = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = _ENV
  L3_1 = "_OnPurchaseShippingNtf"
  L2_1(L3_1)
  L2_1 = A0_1.Field
  L3_1 = L2_1
  L2_1 = L2_1.GetIsHandlePurchaseLogic
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    L2_1 = _ENV
    L3_1 = "_OnPurchaseShippingNtf, but purchase logic is not enabled, ignore"
    L2_1(L3_1)
    return
  end
  if A1_1 == nil then
    L2_1 = _ENV
    L3_1 = "_OnPurchaseShippingNtf, but res == nil"
    L2_1(L3_1)
    return
  end
  L2_1 = _UPVALUE1_.Module
  L2_1 = L2_1.Reward
  L3_1 = L2_1
  L2_1 = L2_1.EnableNTFCall
  L4_1 = "Hero"
  L5_1 = false
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = A1_1.data_change
  L3_1 = _UPVALUE2_.HandleDataChange
  L4_1 = L2_1
  L5_1 = true
  L3_1(L4_1, L5_1)
  L3_1 = _UPVALUE1_.Server
  L3_1 = L3_1.StoreServer
  L4_1 = L3_1
  L3_1 = L3_1.SendShopGetBuyRecordReq
  L3_1(L4_1)
end

-- Original source =?, lines 339-365.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.EsportsModule][string:_OnBrowserClosed]
EsportsModule.OnBrowserClosed = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  L1_1 = _ENV
  L2_1 = "OnBrowserClosed"
  L1_1(L2_1)
  L1_1 = A0_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetIsHandlePurchaseLogic
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L1_1 = _ENV
    L2_1 = "_OnBrowserClosed, but purchase logic is not enabled, ignore"
    L1_1(L2_1)
    return
  end
  L1_1 = 2
  L2_1 = 1
  L3_1 = 0.5
  L4_1 = A0_1.Field
  L5_1 = L4_1
  L4_1 = L4_1.GetNeedRewardPanelItemList
  L4_1 = L4_1(L5_1)
  L5_1 = _UPVALUE1_.EnableCGMediaPlay
  L5_1 = L5_1()
  if L4_1 ~= nil then
    L6_1 = #L4_1
    if 1 < L6_1 then
      if L5_1 then
        L6_1 = _UPVALUE2_.Facade
        L6_1 = L6_1.UIManager
        L7_1 = L6_1
        L6_1 = L6_1.AsyncShowUI
        L8_1 = _UPVALUE2_.UIName2ID
        L8_1 = L8_1.CommonVideoChangeView
        L9_1 = nil
        L10_1 = nil
        L11_1 = "MallGainBundle"
        L12_1 = L1_1
        L13_1 = L2_1
        L6_1(L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1)
      end
      L6_1 = _UPVALUE2_.Timer
      L6_1 = L6_1.DelayCall
      L7_1 = 1.8
      
      function L8_1()
        local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
        L0_2 = _UPVALUE0_.Module
        L0_2 = L0_2.Reward
        L1_2 = L0_2
        L0_2 = L0_2.OpenRewardPanel
        L2_2 = _UPVALUE0_.Module
        L2_2 = L2_2.Store
        L2_2 = L2_2.Config
        L2_2 = L2_2.Loc
        L2_2 = L2_2.GetItemWindow
        L3_2 = nil
        L4_2 = _UPVALUE1_
        L5_2 = nil
        L6_2 = false
        L7_2 = false
        L8_2 = true
        L0_2(L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
      end
      
      L6_1(L7_1, L8_1)
    else
      L6_1 = _UPVALUE2_.Module
      L6_1 = L6_1.Reward
      L7_1 = L6_1
      L6_1 = L6_1.OpenRewardPanel
      L8_1 = _UPVALUE2_.Module
      L8_1 = L8_1.Store
      L8_1 = L8_1.Config
      L8_1 = L8_1.Loc
      L8_1 = L8_1.GetItemWindow
      L9_1 = nil
      L10_1 = L4_1
      L11_1 = nil
      L12_1 = false
      L13_1 = false
      L14_1 = true
      L6_1(L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1)
    end
    A0_1.bNeedShowRewardPanel = false
    L6_1 = A0_1.Field
    L7_1 = L6_1
    L6_1 = L6_1.SetNeedRewardPanelItemList
    L8_1 = nil
    L6_1(L7_1, L8_1)
  end
end

return EsportsModule
