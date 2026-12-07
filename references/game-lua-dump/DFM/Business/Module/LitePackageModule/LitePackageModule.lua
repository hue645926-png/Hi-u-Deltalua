-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LitePackageModule.LitePackageModule
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LitePackageModule = {}

-- Original source =?, lines 68-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:Ctor]
LitePackageModule.Ctor = function(A0_1)
  local L1_1
end

-- Original source =?, lines 76-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:OnInitModule]
LitePackageModule.OnInitModule = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.Init
  L1_1(L2_1)
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.ResetEvent
  L1_1(L2_1)
end

-- Original source =?, lines 98-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:OnDestroyModule]
LitePackageModule.OnDestroyModule = function(A0_1)
  local L1_1, L2_1
  L2_1 = A0_1
  L1_1 = A0_1.CloseMainPanel
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1.RemoveAllLuaEvent
  L1_1(L2_1)
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.RemoveEvent
  L1_1(L2_1)
end

-- Original source =?, lines 107-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:OnGameFlowChangeLeave]
LitePackageModule.OnGameFlowChangeLeave = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = Facade
  L2_1 = L2_1.GameFlowManager
  L3_1 = L2_1
  L2_1 = L2_1.CheckIsInFrontEnd
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
  end
  L2_1 = _UPVALUE1_
  L3_1 = L2_1
  L2_1 = L2_1.IsOpenMountMapLazy
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L2_1 = EGameFlowStageType
    L2_1 = L2_1.GameToLobby
    if A1_1 ~= L2_1 then
      L2_1 = EGameFlowStageType
      L2_1 = L2_1.GameToSafeHouse
      if A1_1 ~= L2_1 then
        L2_1 = EGameFlowStageType
        L2_1 = L2_1.LobbyToLogin
        if A1_1 ~= L2_1 then
          L2_1 = EGameFlowStageType
          L2_1 = L2_1.GameToLobbySOLChallenge
          if A1_1 ~= L2_1 then
            goto lbl_35
          end
        end
      end
    end
    L2_1 = _UPVALUE2_
    L3_1 = L2_1
    L2_1 = L2_1.UnMountMapPaks
    L2_1(L3_1)
    L2_1 = _UPVALUE3_
    L3_1 = "[LitePackageModule] LiteDownloadManager:UnMountMapPaks"
    L2_1(L3_1)
  end
  ::lbl_35::
end

-- Original source =?, lines 127-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:OnGameFlowChangeEnter]
LitePackageModule.OnGameFlowChangeEnter = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = EGameFlowStageType
  L2_1 = L2_1.ModeHall
  if A1_1 ~= L2_1 then
    L2_1 = Facade
    L2_1 = L2_1.GameFlowManager
    L3_1 = L2_1
    L2_1 = L2_1.CheckMainFlowSOL
    L4_1 = A1_1
    L2_1 = L2_1(L3_1, L4_1)
    if not L2_1 then
      L2_1 = EGameFlowStageType
      L2_1 = L2_1.Lobby
      if A1_1 ~= L2_1 then
        goto lbl_25
      end
    end
  end
  L2_1 = _UPVALUE1_
  L3_1 = L2_1
  L2_1 = L2_1.Init
  L2_1(L3_1)
  L2_1 = _UPVALUE1_
  L3_1 = L2_1
  L2_1 = L2_1.StartCheckModuleInfosAsync
  L2_1(L3_1)
  L2_1 = _UPVALUE2_
  L3_1 = "[LitePackageModule] OnGameFlowChangeEnter puffer check init."
  L2_1(L3_1)
  ::lbl_25::
  L2_1 = Facade
  L2_1 = L2_1.GameFlowManager
  L3_1 = L2_1
  L2_1 = L2_1.CheckIsInFrontEnd
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
  end
end

-- Original source =?, lines 148-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:OnLoadingGame2Frontend]
LitePackageModule.OnLoadingGame2Frontend = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = DFHD_LUA
  if L2_1 == 1 then
    return
  end
  L2_1 = _UPVALUE1_
  if L2_1 then
    L2_1 = _UPVALUE2_
    L3_1 = L2_1
    L2_1 = L2_1.CreateMgrTimer
    L2_1(L3_1)
    L2_1 = _UPVALUE2_
    L3_1 = L2_1
    L2_1 = L2_1.InitPufferDownloader
    L2_1(L3_1)
  else
    L2_1 = _UPVALUE2_
    L3_1 = L2_1
    L2_1 = L2_1.CreateMgrTimer
    L2_1(L3_1)
  end
  L2_1 = _UPVALUE3_
  L3_1 = "[LitePackageModule] OnLoadingGame2Frontend puffer CreateMgrTimer and InitPufferDownloader"
  L2_1(L3_1)
end

-- Original source =?, lines 163-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:OnLoadingFrontend2Game]
LitePackageModule.OnLoadingFrontend2Game = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = DFHD_LUA
  if L2_1 == 1 then
    return
  end
  L2_1 = _UPVALUE1_
  if L2_1 then
    L2_1 = _UPVALUE2_
    L3_1 = L2_1
    L2_1 = L2_1.ClearMgrTimer
    L2_1(L3_1)
    L2_1 = _UPVALUE2_
    L3_1 = L2_1
    L2_1 = L2_1.ReleasePufferDownloader
    L2_1(L3_1)
  else
    L2_1 = _UPVALUE2_
    L3_1 = L2_1
    L2_1 = L2_1.ClearMgrTimer
    L2_1(L3_1)
  end
  L2_1 = _UPVALUE3_
  L3_1 = "[LitePackageModule] OnLoadingFrontend2Game puffer ClearMgrTimer and ReleasePufferDownloader"
  L2_1(L3_1)
end

-- Original source =?, lines 180-182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:ShowMainPanel]
LitePackageModule.ShowMainPanel = function(A0_1, ...)
  local L1_1, L2_1
  L1_1 = ShowMainPanelProcess
  L2_1 = ...
  return L1_1(L2_1)
end

-- Original source =?, lines 184-186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:CloseMainPanel]
LitePackageModule.CloseMainPanel = function(A0_1)
  local L1_1
  L1_1 = CloseMainPanelProcess
  return L1_1()
end

-- Original source =?, lines 188-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:DoSomeThing]
LitePackageModule.DoSomeThing = function(A0_1, ...)
  local L1_1, L2_1
  L1_1 = DoSomeThingProcess
  L2_1 = ...
  return L1_1(L2_1)
end

-- Original source =?, lines 192-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:StartDLCProcess]
LitePackageModule.StartDLCProcess = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L1_1 = DFHD_LUA
  if L1_1 == 1 then
    L2_1 = A0_1
    L1_1 = A0_1.FinishPufferUpdateStep
    L3_1 = true
    L1_1(L2_1, L3_1)
    L1_1 = _UPVALUE1_
    L2_1 = "[LitePackageModule] DFHD_LUA FinishPufferUpdateStep."
    L1_1(L2_1)
  else
    A0_1.fakeNowSize = 0
    L1_1 = _UPVALUE2_.GetAppVersion
    L1_1 = L1_1()
    L2_1 = Facade
    L2_1 = L2_1.ConfigManager
    L3_1 = L2_1
    L2_1 = L2_1.SetString
    L4_1 = "LastFinishedPreDownload"
    L5_1 = L1_1
    L2_1(L3_1, L4_1, L5_1)
    L3_1 = A0_1
    L2_1 = A0_1.AddLuaEvent
    L4_1 = Module
    L4_1 = L4_1.LitePackage
    L4_1 = L4_1.Config
    L4_1 = L4_1.evtDownloadManagerNtfModuleCheckResult
    L5_1 = A0_1.DownloadManagerNtfModuleCheckResult
    L6_1 = A0_1
    L2_1(L3_1, L4_1, L5_1, L6_1)
    L3_1 = A0_1
    L2_1 = A0_1.AddLuaEvent
    L4_1 = Module
    L4_1 = L4_1.LitePackage
    L4_1 = L4_1.Config
    L4_1 = L4_1.evtDownloadManagerNtfModuleDownloadProgress
    L5_1 = A0_1.OnModuleDownloadProgress
    L6_1 = A0_1
    L2_1(L3_1, L4_1, L5_1, L6_1)
    L3_1 = A0_1
    L2_1 = A0_1.AddLuaEvent
    L4_1 = Module
    L4_1 = L4_1.LitePackage
    L4_1 = L4_1.Config
    L4_1 = L4_1.evtDownloadManagerNtfModuleDownloadResult
    L5_1 = A0_1.ModuleDownloadResult
    L6_1 = A0_1
    L2_1(L3_1, L4_1, L5_1, L6_1)
    L3_1 = A0_1
    L2_1 = A0_1.AddLuaEvent
    L4_1 = Module
    L4_1 = L4_1.LitePackage
    L4_1 = L4_1.Config
    L4_1 = L4_1.evtPopSelectPopClose
    L5_1 = A0_1.OnPopSelectPopClose
    L6_1 = A0_1
    L2_1(L3_1, L4_1, L5_1, L6_1)
    L3_1 = A0_1
    L2_1 = A0_1.AddLuaEvent
    L4_1 = Module
    L4_1 = L4_1.LitePackage
    L4_1 = L4_1.Config
    L4_1 = L4_1.evtOnBeforeLoginPakCombined
    L5_1 = A0_1.NewOnBeforeLoginPakCombined
    L6_1 = A0_1
    L2_1(L3_1, L4_1, L5_1, L6_1)
    L2_1 = _UPVALUE3_
    L3_1 = L2_1
    L2_1 = L2_1.IsSupportLitePackage
    L2_1 = L2_1(L3_1)
    L3_1 = _UPVALUE3_
    L4_1 = L3_1
    L3_1 = L3_1.IsSimulateLitePack
    L3_1 = L3_1(L4_1)
    L4_1 = _UPVALUE3_
    L5_1 = L4_1
    L4_1 = L4_1.GMSwicthEditorLitePackage
    L6_1 = L3_1
    L4_1(L5_1, L6_1)
    L4_1 = _UPVALUE3_
    L5_1 = L4_1
    L4_1 = L4_1.GMEnableEditorDownload
    L6_1 = L3_1
    L4_1(L5_1, L6_1)
    if L2_1 or L3_1 then
      L4_1 = _UPVALUE3_
      L5_1 = L4_1
      L4_1 = L4_1.IsPufferInitSucceed
      L4_1 = L4_1(L5_1)
      if L4_1 == false then
        L4_1 = _UPVALUE1_
        L5_1 = "[LitePackageModule] StartDLCProcess bSimulateLitePack IsPufferInitSucceed() == false. try InitPufferDownloader"
        L4_1(L5_1)
        L4_1 = _UPVALUE3_
        L5_1 = L4_1
        L4_1 = L4_1.InitPufferDownloader
        L4_1(L5_1)
      end
      L4_1 = _UPVALUE3_
      L5_1 = L4_1
      L4_1 = L4_1.GetLaunchFixPak
      L4_1 = L4_1(L5_1)
      if L4_1 == true then
        L6_1 = A0_1
        L5_1 = A0_1.UpdateLoadingTips
        L7_1 = Module
        L7_1 = L7_1.LitePackage
        L7_1 = L7_1.Config
        L7_1 = L7_1.Loc
        L7_1 = L7_1.BeforeLogin_Check_DLC_AND_RES_NEED_FIX
        L5_1(L6_1, L7_1)
      else
        L6_1 = A0_1
        L5_1 = A0_1.UpdateLoadingTips
        L7_1 = Module
        L7_1 = L7_1.LitePackage
        L7_1 = L7_1.Config
        L7_1 = L7_1.Loc
        L7_1 = L7_1.BeforeLogin_Check_DLC
        L5_1(L6_1, L7_1)
      end
      L6_1 = A0_1
      L5_1 = A0_1.UpdatePercentFloat
      L7_1 = 0
      L5_1(L6_1, L7_1)
      L5_1 = _UPVALUE4_.GetMapleIns
      L6_1 = GetGameInstance
      L6_1, L7_1, L8_1, L9_1, L10_1 = L6_1()
      L5_1 = L5_1(L6_1, L7_1, L8_1, L9_1, L10_1)
      if L5_1 then
        L7_1 = L5_1
        L6_1 = L5_1.IsMapleInited
        L6_1 = L6_1(L7_1)
        if L6_1 then
          L7_1 = L5_1
          L6_1 = L5_1.GetCustomData
          L8_1 = "PufferMaxSpeed"
          L6_1 = L6_1(L7_1, L8_1)
          if L6_1 ~= "" then
            L7_1 = _UPVALUE1_
            L8_1 = "[LitePackageModule] GetCustomData PufferMaxSpeed:"
            L9_1 = L6_1
            L8_1 = L8_1 .. L9_1
            L7_1(L8_1)
            L7_1 = tonumber
            L8_1 = L6_1
            L7_1 = L7_1(L8_1)
            L8_1 = _UPVALUE3_
            L9_1 = L8_1
            L8_1 = L8_1.ResetMapleMaxSpeed
            L10_1 = L7_1
            L8_1(L9_1, L10_1)
          end
        end
      end
      L6_1 = _UPVALUE3_
      L7_1 = L6_1
      L6_1 = L6_1.CheckAndSetWholePackageStatesByFileNames
      L6_1(L7_1)
      L7_1 = A0_1
      L6_1 = A0_1.UpdatePufferConfig
      L6_1(L7_1)
    else
      L4_1 = _UPVALUE1_
      L5_1 = "[LitePackageModule] bSupportLitePack or bSimulateLitePack = false FinishPufferUpdateStep."
      L4_1(L5_1)
      L5_1 = A0_1
      L4_1 = A0_1.FinishPufferUpdateStep
      L6_1 = true
      L4_1(L5_1, L6_1)
    end
  end
end

-- Original source =?, lines 254-263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:CheckAndSetCombinePakNames]
LitePackageModule.CheckAndSetCombinePakNames = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = A0_1.combinedPakNames
  L1_1 = #L1_1
  if 0 < L1_1 then
    L1_1 = _ENV
    L2_1 = "[LitePackageModule] BeginCombinePaks SetCombinePakNames num:"
    L3_1 = _UPVALUE1_.tostring
    L4_1 = A0_1.combinedPakNames
    L4_1 = #L4_1
    L3_1 = L3_1(L4_1)
    L2_1 = L2_1 .. L3_1
    L1_1(L2_1)
    L1_1 = _UPVALUE2_
    L2_1 = L1_1
    L1_1 = L1_1.SetCombinePakNames
    L3_1 = A0_1.combinedPakNames
    L1_1(L2_1, L3_1)
    L1_1 = _UPVALUE2_
    L2_1 = L1_1
    L1_1 = L1_1.SetNextLoginToSetCombinedPaks
    L3_1 = A0_1.combinedPakNames
    L1_1(L2_1, L3_1)
  end
end

-- Original source =?, lines 265-294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:UpdateBeforeLoginDLC]
LitePackageModule.UpdateBeforeLoginDLC = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = false
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.IsMobileFullPackage
  L2_1 = L2_1(L3_1)
  L3_1 = _ENV
  L4_1 = L3_1
  L3_1 = L3_1.IsSimulateLitePack
  L3_1 = L3_1(L4_1)
  L4_1 = _ENV
  L5_1 = L4_1
  L4_1 = L4_1.IsSimulateLitePackDownloadBeforeLogin
  L4_1 = L4_1(L5_1)
  L5_1 = _UPVALUE1_.GetLauncherParamsByKey
  L6_1 = "skipPuffer"
  L5_1 = L5_1(L6_1)
  if L5_1 == "yes" then
    L1_1 = true
    L6_1 = _UPVALUE2_
    L7_1 = "[LitePackageModule] blauncherSkip."
    L6_1(L7_1)
  end
  L6_1 = L1_1 or L6_1
  L6_1 = L2_1 or L6_1
  L6_1 = L3_1 or L6_1
  L6_1 = not L1_1 and not L2_1 and L3_1 and L4_1 == false
  if L6_1 then
    L7_1 = _UPVALUE2_
    L8_1 = "[LitePackageModule] UpdateBeforeLoginDLC FinishPufferUpdateStep."
    L7_1(L8_1)
    L8_1 = A0_1
    L7_1 = A0_1.FinishPufferUpdateStep
    L9_1 = true
    L7_1(L8_1, L9_1)
  else
    L7_1 = _UPVALUE2_
    L8_1 = "[LitePackageModule] UpdateBeforeLoginDLC DoDownloadBeforeLogin."
    L7_1(L8_1)
    L7_1 = _ENV
    L8_1 = L7_1
    L7_1 = L7_1.SetReportServerFlag
    L9_1 = true
    L7_1(L8_1, L9_1)
    L8_1 = A0_1
    L7_1 = A0_1.DoDownloadBeforeLogin
    L7_1(L8_1)
  end
end

-- Original source =?, lines 296-322.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:ShowBeforeLoginDownloadPop]
LitePackageModule.ShowBeforeLoginDownloadPop = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L4_1 = IsInReview
  L4_1 = L4_1()

  function L5_1()
    local L0_2, L1_2
    L0_2 = A0_1
    L1_2 = L0_2
    L0_2 = L0_2._afterCheckAndNeedDownload
    L0_2(L1_2)
    L0_2 = _UPVALUE1_
    L1_2 = "[LitePackageModule] ShowBeforeLoginDownloadPop _afterCheckAndNeedDownload."
    L0_2(L1_2)
  end

  function L6_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2
    L0_2 = _UPVALUE0_
    L1_2 = "[LitePackageModule] ShowBeforeLoginDownloadPop QuitGame."
    L0_2(L1_2)
    L0_2 = _UPVALUE1_.PLATFORM_IOS
    if L0_2 then
      L0_2 = _UPVALUE2_
      if L0_2 then
        L0_2 = _UPVALUE3_.ExecuteConsoleCommand
        L1_2 = _UPVALUE1_.GetGameInstance
        L1_2 = L1_2()
        L2_2 = "GPAudio.GMTestCrash"
        L0_2(L1_2, L2_2)
      end
    else
      L0_2 = _UPVALUE3_.QuitGame
      L1_2 = _UPVALUE1_.GetGameInstance
      L1_2 = L1_2()
      L2_2 = nil
      L3_2 = _UPVALUE4_.Quit
      L4_2 = false
      L0_2(L1_2, L2_2, L3_2, L4_2)
    end
  end

  L7_1 = false
  L8_1 = _UPVALUE2_.PLATFORM_IOS
  if L8_1 and L4_1 == false then
    L7_1 = true
  end
  L8_1 = _UPVALUE2_.Module
  L8_1 = L8_1.GCloudSDK
  L9_1 = L8_1
  L8_1 = L8_1.ShowCommonTip
  L10_1 = A1_1
  L11_1 = A2_1
  L12_1 = A3_1
  L13_1 = L7_1
  L14_1 = L5_1
  L15_1 = L6_1
  L8_1(L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1)
end

-- Original source =?, lines 324-374.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:ShowUpdatePanel]
LitePackageModule.ShowUpdatePanel = function(A0_1, ...)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = GetAppVersion
  L1_1 = L1_1()
  A0_1.nowVersion = L1_1
  L1_1 = _UPVALUE1_.string
  L1_1 = L1_1.format
  L2_1 = "HasBeenFinishedPakCombine_%s"
  L3_1 = A0_1.nowVersion
  L1_1 = L1_1(L2_1, L3_1)
  A0_1.versionCombineKey = L1_1
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ConfigManager
  L2_1 = L1_1
  L1_1 = L1_1.GetString
  L3_1 = "LastAppVersionForPuffer"
  L4_1 = "nil"
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  if L1_1 == "nil" then
    L2_1 = _UPVALUE1_.VersionUtil
    L2_1 = L2_1.IsRelease
    L2_1 = L2_1()
    A0_1.bIsRelease = L2_1
    L2_1 = IsShipping
    L2_1 = L2_1()
    L3_1 = A0_1.bIsRelease
    if L3_1 then
      L3_1 = _UPVALUE1_.BUILD_REGION_CN_EXPER
      if L3_1 then
        A0_1.localVersion = "2.201.11234.0"
      else
        L3_1 = _UPVALUE1_.IsBuildRegionCN
        L3_1 = L3_1()
        if L3_1 then
          A0_1.localVersion = "1.201.37112.0"
        else
          L3_1 = _UPVALUE1_.IsBuildRegionGlobal
          L3_1 = L3_1()
          if L3_1 then
            A0_1.localVersion = "1.202.37112.0"
          else
            A0_1.localVersion = "1.203.37112.0"
          end
        end
      end
    else
      L3_1 = _UPVALUE1_.IsBuildRegionCN
      L3_1 = L3_1()
      if L3_1 then
        A0_1.localVersion = "0.201.10900.0"
      else
        L3_1 = _UPVALUE1_.IsBuildRegionGlobal
        L3_1 = L3_1()
        if L3_1 then
          A0_1.localVersion = "0.202.10900.0"
        else
          A0_1.localVersion = "0.203.10900.0"
        end
      end
    end
  else
    A0_1.localVersion = L1_1
  end
  L2_1 = _UPVALUE1_.IsInEditor
  L2_1 = L2_1()
  if L2_1 then
    A0_1.localVersion = "0.201.1032.0"
    A0_1.nowVersion = "0.201.12758.0"
  end
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ConfigManager
  L3_1 = L2_1
  L2_1 = L2_1.SetString
  L4_1 = A0_1.versionCombineKey
  L5_1 = _UPVALUE2_
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE3_
  L3_1 = L2_1
  L2_1 = L2_1.CheckAndSetCombinedPaksToPuffer
  L2_1(L3_1)
  L3_1 = A0_1
  L2_1 = A0_1.GetModeRecommendation
  L2_1(L3_1)
  L3_1 = A0_1
  L2_1 = A0_1.StartDLCProcess
  L2_1(L3_1)
end

-- Original source =?, lines 376-401.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:CheckAndFixPaksAllDeep]
LitePackageModule.CheckAndFixPaksAllDeep = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
  L1_1 = _ENV
  L2_1 = "[LiteDownloadManager] CheckAndFixPaksAllDeep AsyncCalculateFileXxHash64."
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.import
  L2_1 = "FlibPakHelper"
  L1_1 = L1_1(L2_1)
  L2_1 = _UPVALUE1_.import
  L3_1 = "HashCalculator"
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE2_.IsShipping
  L3_1 = L3_1()
  L4_1 = _UPVALUE3_
  L5_1 = L4_1
  L4_1 = L4_1.GetSavedPath
  L6_1 = L3_1
  L7_1 = "Puffer"
  L4_1 = L4_1(L5_1, L6_1, L7_1)
  L5_1 = L1_1.ScanPakFilesByPath
  L6_1 = L4_1
  L5_1 = L5_1(L6_1)
  L6_1 = _UPVALUE1_.Module
  L6_1 = L6_1.LitePackage
  L6_1 = L6_1.Config
  L6_1 = L6_1.Loc
  L6_1 = L6_1.LITE_PAK_FIX_DEEP_CHECK_MD5
  L8_1 = A0_1
  L7_1 = A0_1.UpdateLoadingTips
  L9_1 = L6_1
  L7_1(L8_1, L9_1)
  L7_1 = {}
  A0_1.deepFixCheckMD5Paks = L7_1
  if L5_1 ~= nil then
    L7_1 = #L5_1
    A0_1.deepFixCheckAllPaksCount = L7_1
  end
  L7_1 = _UPVALUE1_.pairs
  L8_1 = L5_1
  L7_1, L8_1, L9_1 = L7_1(L8_1)
  for L10_1, L11_1 in L7_1, L8_1, L9_1 do
    if L11_1 then
      L12_1 = _UPVALUE1_.table
      L12_1 = L12_1.insert
      L13_1 = A0_1.deepFixCheckMD5Paks
      L14_1 = L11_1
      L12_1(L13_1, L14_1)
      L12_1 = L2_1.AsyncCalculateFileXxHash64
      L13_1 = L11_1
      L14_1 = _UPVALUE1_.slua
      L14_1 = L14_1.createDelegate
      L15_1 = _UPVALUE1_.CreateCPlusCallBack
      L16_1 = A0_1.OnAsyncCalculateFileMD5
      L17_1 = A0_1
      L15_1, L16_1, L17_1 = L15_1(L16_1, L17_1)
      L14_1, L15_1, L16_1, L17_1 = L14_1(L15_1, L16_1, L17_1)
      L12_1(L13_1, L14_1, L15_1, L16_1, L17_1)
      L12_1 = _ENV
      L13_1 = "[LiteDownloadManager] CheckAndFixPaksAllDeep AsyncCalculateFileXxHash64 file:"
      L14_1 = L11_1
      L13_1 = L13_1 .. L14_1
      L12_1(L13_1)
    end
  end
  L7_1 = _UPVALUE4_
  L8_1 = L7_1
  L7_1 = L7_1.SetAllPakFixDeep
  L9_1 = false
  L7_1(L8_1, L9_1)
end

-- Original source =?, lines 403-439.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:OnAsyncCalculateFileMD5]
LitePackageModule.OnAsyncCalculateFileMD5 = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L4_1 = A0_1.deepFixCheckMD5Paks
  if L4_1 ~= nil then
    L4_1 = table
    L4_1 = L4_1.removebyvalue
    L5_1 = A0_1.deepFixCheckMD5Paks
    L6_1 = A2_1
    L7_1 = true
    L4_1(L5_1, L6_1, L7_1)
  end
  if A3_1 ~= nil then
    L5_1 = A2_1
    L4_1 = A2_1.match
    L6_1 = "([^/\\]+)$"
    L4_1 = L4_1(L5_1, L6_1)
    L5_1 = require
    L6_1 = "DFM.Business.Module.LitePackageModule.Logic.LiteDownloadManager"
    L5_1 = L5_1(L6_1)
    L7_1 = L5_1
    L6_1 = L5_1.GetPakFileCorrectlyMD5
    L8_1 = L4_1
    L6_1 = L6_1(L7_1, L8_1)
    L7_1 = string
    L7_1 = L7_1.format
    L8_1 = "[LiteDownloadQuest] OnAsyncCalculateFileMD5 GetPakFileCorrectlyMD5 pakName:%s, md5:%s, correctlyMD5:%s"
    L9_1 = L4_1
    L10_1 = A3_1
    L11_1 = L6_1
    L7_1 = L7_1(L8_1, L9_1, L10_1, L11_1)
    L8_1 = _UPVALUE1_
    L9_1 = L7_1
    L8_1(L9_1)
    if L6_1 ~= nil and L6_1 ~= A3_1 then
      L8_1 = A0_1.FixDeepPakNames
      if L8_1 == nil then
        L8_1 = {}
        A0_1.FixDeepPakNames = L8_1
      end
      L8_1 = table
      L8_1 = L8_1.insert
      L9_1 = A0_1.FixDeepPakNames
      L10_1 = L4_1
      L8_1(L9_1, L10_1)
      L9_1 = L5_1
      L8_1 = L5_1.DeleteFileByPakName
      L10_1 = L4_1
      L8_1(L9_1, L10_1)
      L8_1 = _UPVALUE1_
      L9_1 = "[LiteDownloadQuest] OnAsyncCalculateFileMD5 FixDeepPakNames add pakName:"
      L10_1 = L4_1
      L9_1 = L9_1 .. L10_1
      L8_1(L9_1)
    end
  end
  L4_1 = A0_1.deepFixCheckAllPaksCount
  if L4_1 ~= nil then
    L4_1 = A0_1.deepFixCheckMD5Paks
    if L4_1 ~= nil then
      L4_1 = Module
      L4_1 = L4_1.LitePackage
      L4_1 = L4_1.Config
      L4_1 = L4_1.Loc
      L4_1 = L4_1.LITE_PAK_FIX_DEEP_CHECK_MD5
      L5_1 = A0_1.deepFixCheckMD5Paks
      L5_1 = #L5_1
      L6_1 = L4_1
      L7_1 = string
      L7_1 = L7_1.format
      L8_1 = "[%s/%s]"
      L9_1 = A0_1.deepFixCheckAllPaksCount
      L9_1 = L9_1 - L5_1
      L10_1 = A0_1.deepFixCheckAllPaksCount
      L7_1 = L7_1(L8_1, L9_1, L10_1)
      L4_1 = L6_1 .. L7_1
      L7_1 = A0_1
      L6_1 = A0_1.UpdateLoadingTips
      L8_1 = L4_1
      L6_1(L7_1, L8_1)
    end
  end
  L4_1 = A0_1.deepFixCheckMD5Paks
  if L4_1 ~= nil then
    L4_1 = A0_1.deepFixCheckMD5Paks
    L4_1 = #L4_1
    if not (L4_1 <= 0) then
      goto lbl_90
    end
  end
  L4_1 = _UPVALUE2_
  L5_1 = L4_1
  L4_1 = L4_1.SetLaunchFixPakFinished
  L4_1(L5_1)
  L5_1 = A0_1
  L4_1 = A0_1.CheckAndFixPaks
  L4_1(L5_1)
  ::lbl_90::
end

-- Original source =?, lines 441-484.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:CheckAndFixPaks]
LitePackageModule.CheckAndFixPaks = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.GetNeedFixPaks
  L1_1 = L1_1(L2_1)
  L2_1 = {}
  A0_1.needFixPakName = L2_1
  L2_1 = _UPVALUE1_.pairs
  L3_1 = L1_1
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    if L6_1 then
      L7_1 = _UPVALUE2_.Ext_FileExists
      L8_1 = L6_1
      L7_1 = L7_1(L8_1)
      L8_1 = _UPVALUE1_.string
      L8_1 = L8_1.match
      L9_1 = L6_1
      L10_1 = "([^/]+)$"
      L8_1 = L8_1(L9_1, L10_1)
      L9_1 = _ENV
      L10_1 = L9_1
      L9_1 = L9_1.GetPakFileCorrectlyMD5ToPuffer
      L11_1 = L8_1
      L9_1 = L9_1(L10_1, L11_1)
      L10_1 = _UPVALUE2_.CalcFileMD5
      L11_1 = L6_1
      L10_1 = L10_1(L11_1)
      L11_1 = _UPVALUE1_.string
      L11_1 = L11_1.format
      L12_1 = "[LitePackageModule] CheckAndFixPaks pakFileName:%s, correctlyMD5:%s, localMD5:%s"
      L13_1 = L8_1
      L14_1 = L9_1
      L15_1 = L10_1
      L11_1 = L11_1(L12_1, L13_1, L14_1, L15_1)
      L12_1 = _UPVALUE3_
      L13_1 = L11_1
      L12_1(L13_1)
      if L9_1 == "" or L9_1 == nil or L10_1 == "" or L10_1 == nil or L9_1 == L10_1 then
        L12_1 = _ENV
        L13_1 = L12_1
        L12_1 = L12_1.GetDebugPakFix
        L12_1 = L12_1(L13_1)
        if not L12_1 then
          goto lbl_61
        end
      end
      L12_1 = _UPVALUE1_.table
      L12_1 = L12_1.insert
      L13_1 = A0_1.needFixPakName
      L14_1 = L8_1
      L12_1(L13_1, L14_1)
      L12_1 = _ENV
      L13_1 = L12_1
      L12_1 = L12_1.DeleteFileByPakName
      L14_1 = L8_1
      L12_1(L13_1, L14_1)
    end
    ::lbl_61::
  end
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.SetNeedFixPakFinished
  L2_1(L3_1)
  L2_1 = _UPVALUE3_
  L3_1 = "[LitePackageModule] CheckAndFixPaks need fix pakname count:"
  L4_1 = A0_1.needFixPakName
  L4_1 = #L4_1
  L3_1 = L3_1 .. L4_1
  L2_1(L3_1)
  L2_1 = A0_1.FixDeepPakNames
  if L2_1 ~= nil then
    L2_1 = A0_1.FixDeepPakNames
    L2_1 = #L2_1
    if 0 < L2_1 then
      L2_1 = _UPVALUE1_.ipairs
      L3_1 = A0_1.FixDeepPakNames
      L2_1, L3_1, L4_1 = L2_1(L3_1)
      for L5_1, L6_1 in L2_1, L3_1, L4_1 do
        L7_1 = _UPVALUE1_.table
        L7_1 = L7_1.insert
        L8_1 = A0_1.needFixPakName
        L9_1 = L6_1
        L7_1(L8_1, L9_1)
        A0_1.bDeepFix = true
        L7_1 = _UPVALUE3_
        L8_1 = "[LitePackageModule] CheckAndFixPaks need fix add fixdeep pakName:"
        L9_1 = L6_1
        L8_1 = L8_1 .. L9_1
        L7_1(L8_1)
      end
    end
  end
  L2_1 = A0_1.needFixPakName
  L2_1 = #L2_1
  if 0 < L2_1 then
    A0_1.pakResFixModuleName = "RuntimePakFixed"
    L2_1 = _ENV
    L3_1 = L2_1
    L2_1 = L2_1.RegisterRuntimeMultiModule
    L4_1 = A0_1.pakResFixModuleName
    L5_1 = A0_1.needFixPakName
    L6_1 = true
    L2_1(L3_1, L4_1, L5_1, L6_1)
    L2_1 = A0_1.pakResFixModuleName
    A0_1.nowdownloadModule = L2_1
    L2_1 = _ENV
    L3_1 = L2_1
    L2_1 = L2_1.DownloadForceByModuleName
    L4_1 = A0_1.pakResFixModuleName
    L5_1 = true
    L2_1(L3_1, L4_1, L5_1)
  else
    L3_1 = A0_1
    L2_1 = A0_1.CheckAndStartPakRecombine
    L2_1(L3_1)
  end
end

-- Original source =?, lines 493-542.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:NewCheckAndStartPakRecombineAfterPop]
LitePackageModule.NewCheckAndStartPakRecombineAfterPop = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  L2_1 = A0_1
  L1_1 = A0_1.RegisterRuntimeDownloadModule
  L1_1 = L1_1(L2_1)
  L2_1 = Facade
  L2_1 = L2_1.ConfigManager
  L3_1 = L2_1
  L2_1 = L2_1.GetString
  L4_1 = A0_1.versionCombineKey
  L5_1 = _UPVALUE1_
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  L3_1 = false
  L4_1 = false
  L5_1 = _UPVALUE1_
  if L2_1 == L5_1 then
    L5_1 = ""
    L6_1 = ""
    L7_1 = A0_1.localVersion
    L8_1 = A0_1.nowVersion
    if L7_1 ~= "" then
      L9_1 = _UPVALUE2_
      L10_1 = "[LitePackageModule] NewCheckAndStartPakRecombineAfterPop nowVersion:"
      L11_1 = tostring
      L12_1 = L8_1
      L11_1 = L11_1(L12_1)
      L10_1 = L10_1 .. L11_1
      L9_1(L10_1)
      if L7_1 ~= L8_1 then
        L9_1 = _UPVALUE3_
        L10_1 = L9_1
        L9_1 = L9_1.GetCombinePatchMainfestFileName
        L9_1 = L9_1(L10_1)
        L5_1 = L9_1
        L9_1 = _UPVALUE3_
        L10_1 = L9_1
        L9_1 = L9_1.GetCombineCachedMainfestFileName
        L9_1 = L9_1(L10_1)
        L6_1 = L9_1
        L9_1 = Facade
        L9_1 = L9_1.ConfigManager
        L10_1 = L9_1
        L9_1 = L9_1.SetString
        L11_1 = A0_1.versionCombineKey
        L12_1 = _UPVALUE4_
        L9_1(L10_1, L11_1, L12_1)
        L2_1 = _UPVALUE4_
      else
        L9_1 = Facade
        L9_1 = L9_1.ConfigManager
        L10_1 = L9_1
        L9_1 = L9_1.SetString
        L11_1 = A0_1.versionCombineKey
        L12_1 = _UPVALUE5_
        L9_1(L10_1, L11_1, L12_1)
        L2_1 = _UPVALUE5_
      end
    else
      L9_1 = Facade
      L9_1 = L9_1.ConfigManager
      L10_1 = L9_1
      L9_1 = L9_1.SetString
      L11_1 = A0_1.versionCombineKey
      L12_1 = _UPVALUE5_
      L9_1(L10_1, L11_1, L12_1)
      L2_1 = _UPVALUE5_
    end
    if L5_1 ~= "" then
      L9_1 = _UPVALUE6_.IsShipping
      L9_1 = L9_1()
      L10_1 = _UPVALUE7_
      L11_1 = L10_1
      L10_1 = L10_1.GetSavedPath
      L12_1 = L9_1
      L13_1 = "Puffer"
      L10_1 = L10_1(L11_1, L12_1, L13_1)
      L11_1 = L10_1
      L12_1 = "/"
      L13_1 = L5_1
      L11_1 = L11_1 .. L12_1 .. L13_1
      L12_1 = _UPVALUE8_.Ext_FileExists
      L13_1 = L11_1
      L12_1 = L12_1(L13_1)
      L3_1 = L12_1
      L12_1 = L10_1
      L13_1 = "/"
      L14_1 = L6_1
      L12_1 = L12_1 .. L13_1 .. L14_1
      L13_1 = _UPVALUE8_.Ext_FileExists
      L14_1 = L12_1
      L13_1 = L13_1(L14_1)
      L4_1 = L13_1
    end
  end
  L5_1 = _UPVALUE5_
  if L2_1 ~= L5_1 then
    L5_1 = _UPVALUE1_
    if L2_1 ~= L5_1 then
      goto lbl_94
    end
  end
  L6_1 = A0_1
  L5_1 = A0_1.UpdateBeforeLoginDLC
  L5_1(L6_1)
  goto lbl_105
  ::lbl_94::
  if L3_1 and L4_1 then
    L6_1 = A0_1
    L5_1 = A0_1.StartBeforeLoginPakCached
    L5_1(L6_1)
    L6_1 = A0_1
    L5_1 = A0_1.NewUpdatePakRecombinePaks
    L5_1(L6_1)
  else
    L6_1 = A0_1
    L5_1 = A0_1.UpdateBeforeLoginDLC
    L5_1(L6_1)
  end
  ::lbl_105::
end

-- Original source =?, lines 544-548.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:GetPakIndexByPakName]
LitePackageModule.GetPakIndexByPakName = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.GetToCombinePakIndexByPakName
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  return L2_1
end

-- Original source =?, lines 550-723.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:NewUpdatePakRecombinePaks]
LitePackageModule.NewUpdatePakRecombinePaks = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1
  A0_1.NewFakeProgressBase = 0
  L1_1 = _ENV
  L2_1 = "[LitePackageModule] NewUpdatePakRecombinePaks."
  L1_1(L2_1)
  L1_1 = _UPVALUE1_
  L2_1 = L1_1
  L1_1 = L1_1.GetPakNamesByModuleName
  L3_1 = A0_1.ModuleKey
  L4_1 = true
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1.dictNowVersionBeforeLoginPaks = L1_1
  L1_1 = A0_1.dictNowVersionBeforeLoginPaks
  if L1_1 ~= nil then
    L1_1 = A0_1.dictNowVersionBeforeLoginPaks
    L1_1 = #L1_1
    if not (L1_1 <= 0) then
      goto lbl_22
    end
  end
  L1_1 = _UPVALUE2_
  L2_1 = "[LitePackageModule] NewUpdatePakRecombinePaks. self.dictNowVersionBeforeLoginPaks == 0"
  L1_1(L2_1)
  do return end
  ::lbl_22::
  L1_1 = {}
  A0_1.NewBeforeLoginExistPaks = L1_1
  L1_1 = {}
  A0_1.NewCombinePakWithPatchPakPathAsyncQueue = L1_1
  L1_1 = _UPVALUE3_.IsShipping
  L1_1 = L1_1()
  L2_1 = _UPVALUE4_
  L3_1 = L2_1
  L2_1 = L2_1.GetSavedPath
  L4_1 = L1_1
  L5_1 = "Puffer"
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  L3_1 = {}
  L4_1 = _UPVALUE1_
  L5_1 = L4_1
  L4_1 = L4_1.GetLastVersionAllPaks
  L4_1 = L4_1(L5_1)
  A0_1.dictLastVersionAllPaks = L4_1
  L4_1 = {}
  A0_1.quickOldPakIndexAndPakName = L4_1
  L4_1 = _UPVALUE5_.pairs
  L5_1 = A0_1.dictLastVersionAllPaks
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L10_1 = A0_1
    L9_1 = A0_1.GetPakIndexByPakName
    L11_1 = L8_1
    L9_1 = L9_1(L10_1, L11_1)
    L10_1 = A0_1.quickOldPakIndexAndPakName
    L10_1[L9_1] = L8_1
  end
  L4_1 = A0_1.dictNowVersionBeforeLoginPaks
  if L4_1 ~= nil then
    L4_1 = A0_1.dictNowVersionBeforeLoginPaks
    L4_1 = #L4_1
    if 0 < L4_1 then
      L4_1 = _UPVALUE5_.ipairs
      L5_1 = A0_1.dictNowVersionBeforeLoginPaks
      L4_1, L5_1, L6_1 = L4_1(L5_1)
      for L7_1, L8_1 in L4_1, L5_1, L6_1 do
        L10_1 = A0_1
        L9_1 = A0_1.GetPakIndexByPakName
        L11_1 = L8_1
        L9_1 = L9_1(L10_1, L11_1)
        L10_1 = _UPVALUE5_.pairs
        L11_1 = A0_1.dictLastVersionAllPaks
        L10_1, L11_1, L12_1 = L10_1(L11_1)
        for L13_1, L14_1 in L10_1, L11_1, L12_1 do
          L16_1 = A0_1
          L15_1 = A0_1.GetPakIndexByPakName
          L17_1 = L14_1
          L15_1 = L15_1(L16_1, L17_1)
          if L9_1 == L15_1 then
            L16_1 = L2_1
            L17_1 = "/"
            L18_1 = L14_1
            L16_1 = L16_1 .. L17_1 .. L18_1
            L17_1 = _UPVALUE6_.Ext_FileExists
            L18_1 = L16_1
            L17_1 = L17_1(L18_1)
            if L17_1 then
              L18_1 = _UPVALUE1_
              L19_1 = L18_1
              L18_1 = L18_1.GetPakCombinedCount
              L20_1 = L14_1
              L18_1 = L18_1(L19_1, L20_1)
              L19_1 = L2_1
              L20_1 = "/"
              L21_1 = L8_1
              L19_1 = L19_1 .. L20_1 .. L21_1
              L20_1 = _UPVALUE6_.Ext_FileExists
              L21_1 = L19_1
              L20_1 = L20_1(L21_1)
              if L18_1 < 2 and L20_1 == false then
                L21_1 = L3_1[L14_1]
                if L21_1 ~= true then
                  L21_1 = _UPVALUE5_.table
                  L21_1 = L21_1.insert
                  L22_1 = A0_1.NewBeforeLoginExistPaks
                  L23_1 = L14_1
                  L21_1(L22_1, L23_1)
                  L3_1[L14_1] = true
                  L21_1 = _ENV
                  L22_1 = "[LitePackageModule] NewUpdatePakRecombinePaks exists old pakname:"
                  L23_1 = L14_1
                  L22_1 = L22_1 .. L23_1
                  L21_1(L22_1)
                end
                break
              end
              if L8_1 ~= L14_1 then
                L21_1 = _UPVALUE1_
                L22_1 = L21_1
                L21_1 = L21_1.DeleteFileByPakName
                L23_1 = L14_1
                L21_1(L22_1, L23_1)
                L21_1 = _ENV
                L22_1 = "[LitePackageModule] NewUpdatePakRecombinePaks exists old pakname but counter > 1:"
                L23_1 = L14_1
                L24_1 = " bNewExist:"
                L25_1 = _UPVALUE5_.tostring
                L26_1 = L20_1
                L25_1 = L25_1(L26_1)
                L22_1 = L22_1 .. L23_1 .. L24_1 .. L25_1
                L21_1(L22_1)
                break
              end
              L21_1 = _ENV
              L22_1 = "[LitePackageModule] NewUpdatePakRecombinePaks exists old pakname equal newpakname:"
              L23_1 = L14_1
              L22_1 = L22_1 .. L23_1
              L21_1(L22_1)
            end
            break
          end
        end
      end
    end
  end
  L5_1 = A0_1
  L4_1 = A0_1.GetSpecialPakIndexLoginCombine
  L4_1 = L4_1(L5_1)
  if L4_1 ~= nil then
    L5_1 = #L4_1
    if 0 < L5_1 then
      L5_1 = _UPVALUE5_.pairs
      L6_1 = L4_1
      L5_1, L6_1, L7_1 = L5_1(L6_1)
      for L8_1, L9_1 in L5_1, L6_1, L7_1 do
        L10_1 = A0_1.quickOldPakIndexAndPakName
        L10_1 = L10_1[L9_1]
        if L10_1 ~= nil then
          L11_1 = L2_1
          L12_1 = "/"
          L13_1 = L10_1
          L11_1 = L11_1 .. L12_1 .. L13_1
          L12_1 = _UPVALUE6_.Ext_FileExists
          L13_1 = L11_1
          L12_1 = L12_1(L13_1)
          if L12_1 then
            L13_1 = L3_1[L10_1]
            if L13_1 ~= true then
              L13_1 = _UPVALUE5_.table
              L13_1 = L13_1.insert
              L14_1 = A0_1.NewBeforeLoginExistPaks
              L15_1 = L10_1
              L13_1(L14_1, L15_1)
              L3_1[L10_1] = true
              L13_1 = _UPVALUE2_
              L14_1 = "[LitePackageModule] NewUpdatePakRecombinePaks Set Special Pak, exists old pakname:"
              L15_1 = L10_1
              L14_1 = L14_1 .. L15_1
              L13_1(L14_1)
            end
          end
        end
      end
    end
  end
  L5_1 = _UPVALUE1_
  L6_1 = L5_1
  L5_1 = L5_1.GetAllCombineMainfestPaks
  L5_1 = L5_1(L6_1)
  A0_1.dickCombineMainfestPaks = L5_1
  L5_1 = {}
  A0_1.quickPatchMainfestPak = L5_1
  L5_1 = A0_1.dickCombineMainfestPaks
  if L5_1 ~= nil then
    L5_1 = A0_1.dickCombineMainfestPaks
    L5_1 = #L5_1
    if 0 < L5_1 then
      L5_1 = _UPVALUE5_.ipairs
      L6_1 = A0_1.dickCombineMainfestPaks
      L5_1, L6_1, L7_1 = L5_1(L6_1)
      for L8_1, L9_1 in L5_1, L6_1, L7_1 do
        L11_1 = A0_1
        L10_1 = A0_1.GetPakIndexByPakName
        L12_1 = L9_1
        L10_1 = L10_1(L11_1, L12_1)
        L11_1 = A0_1.quickPatchMainfestPak
        L11_1[L10_1] = L9_1
        L11_1 = _UPVALUE2_
        L12_1 = "[LitePackageModule] NewUpdatePakRecombinePaks add to quickPatchMainfestPak pakName:"
        L13_1 = L9_1
        L12_1 = L12_1 .. L13_1
        L11_1(L12_1)
      end
    end
  end
  L5_1 = _UPVALUE1_
  L6_1 = L5_1
  L5_1 = L5_1.GetAllCombineCachedMainfestPaks
  L5_1 = L5_1(L6_1)
  A0_1.allCachedMainfestPaks = L5_1
  L5_1 = {}
  A0_1.quickCachedMainfestPak = L5_1
  L5_1 = A0_1.allCachedMainfestPaks
  if L5_1 ~= nil then
    L5_1 = A0_1.allCachedMainfestPaks
    L5_1 = #L5_1
    if 0 < L5_1 then
      L5_1 = _UPVALUE5_.ipairs
      L6_1 = A0_1.allCachedMainfestPaks
      L5_1, L6_1, L7_1 = L5_1(L6_1)
      for L8_1, L9_1 in L5_1, L6_1, L7_1 do
        L11_1 = A0_1
        L10_1 = A0_1.GetPakIndexByPakName
        L12_1 = L9_1
        L10_1 = L10_1(L11_1, L12_1)
        L11_1 = A0_1.quickCachedMainfestPak
        L11_1[L10_1] = L9_1
        L11_1 = _UPVALUE2_
        L12_1 = "[LitePackageModule] NewUpdatePakRecombinePaks add to quickCachedMainfestPak pakName:"
        L13_1 = L9_1
        L12_1 = L12_1 .. L13_1
        L11_1(L12_1)
      end
    end
  end
  L5_1 = _UPVALUE3_.IsShipping
  L5_1 = L5_1()
  L6_1 = _UPVALUE4_
  L7_1 = L6_1
  L6_1 = L6_1.GetSavedPath
  L8_1 = L5_1
  L9_1 = "Puffer"
  L6_1 = L6_1(L7_1, L8_1, L9_1)
  L7_1 = A0_1.DictCouldBeCachedPakIndexs
  if L7_1 == nil then
    L7_1 = {}
    A0_1.DictCouldBeCachedPakIndexs = L7_1
  end
  L7_1 = {}
  A0_1.NewDownloadPaksCollection = L7_1
  L7_1 = {}
  A0_1.NewDownlaodPakIndexs = L7_1
  L7_1 = _UPVALUE5_.pairs
  L8_1 = A0_1.NewBeforeLoginExistPaks
  L7_1, L8_1, L9_1 = L7_1(L8_1)
  for L10_1, L11_1 in L7_1, L8_1, L9_1 do
    L13_1 = A0_1
    L12_1 = A0_1.GetPakIndexByPakName
    L14_1 = L11_1
    L12_1 = L12_1(L13_1, L14_1)
    L13_1 = A0_1.quickPatchMainfestPak
    L13_1 = L13_1[L12_1]
    L14_1 = A0_1.quickCachedMainfestPak
    L14_1 = L14_1[L12_1]
    if L13_1 == nil and L14_1 == nil then
      L15_1 = _UPVALUE2_
      L16_1 = "[LitePackageModule] UpdatePakRecombinePaks has no patch and cached pak, pakName:"
      L17_1 = L11_1
      L16_1 = L16_1 .. L17_1
      L15_1(L16_1)
      L15_1 = _UPVALUE5_.table
      L15_1 = L15_1.insert
      L16_1 = A0_1.NewDownloadPaksCollection
      L17_1 = L11_1
      L15_1(L16_1, L17_1)
    elseif L13_1 == nil and L14_1 ~= nil then
      L15_1 = L6_1
      L16_1 = "/"
      L17_1 = A0_1.combinePath
      L18_1 = "/cached/"
      L19_1 = L14_1
      L15_1 = L15_1 .. L16_1 .. L17_1 .. L18_1 .. L19_1
      L16_1 = _UPVALUE6_.Ext_FileExists
      L17_1 = L15_1
      L16_1 = L16_1(L17_1)
      if L16_1 == false then
        L17_1 = A0_1.DictCouldBeCachedPakIndexs
        L17_1 = L17_1[L12_1]
        if L17_1 == true then
          L18_1 = _ENV
          L19_1 = "[LitePackageModule] UpdatePakRecombinePaks has only cached pak, already in local. pakName:"
          L20_1 = L11_1
          L19_1 = L19_1 .. L20_1
          L18_1(L19_1)
        else
          L18_1 = _UPVALUE5_.table
          L18_1 = L18_1.insert
          L19_1 = A0_1.NewDownloadPaksCollection
          L20_1 = L14_1
          L18_1(L19_1, L20_1)
          L18_1 = _UPVALUE2_
          L19_1 = "[LitePackageModule] UpdatePakRecombinePaks has only cached pak, pakName:"
          L20_1 = L11_1
          L19_1 = L19_1 .. L20_1
          L18_1(L19_1)
        end
      else
        L17_1 = _UPVALUE2_
        L18_1 = "[LitePackageModule] UpdatePakRecombinePaks has only cached pak, and cached pak bCachedExists, pakName:"
        L19_1 = L11_1
        L18_1 = L18_1 .. L19_1
        L17_1(L18_1)
      end
      L17_1 = A0_1.NewDownlaodPakIndexs
      L17_1[L12_1] = true
    elseif L13_1 ~= nil and L14_1 == nil then
      L15_1 = L6_1
      L16_1 = "/"
      L17_1 = A0_1.combinePath
      L18_1 = "/patch/"
      L19_1 = L13_1
      L15_1 = L15_1 .. L16_1 .. L17_1 .. L18_1 .. L19_1
      L16_1 = _UPVALUE6_.Ext_FileExists
      L17_1 = L15_1
      L16_1 = L16_1(L17_1)
      if L16_1 == false then
        L17_1 = _UPVALUE5_.table
        L17_1 = L17_1.insert
        L18_1 = A0_1.NewDownloadPaksCollection
        L19_1 = L13_1
        L17_1(L18_1, L19_1)
        L17_1 = _UPVALUE2_
        L18_1 = "[LitePackageModule] UpdatePakRecombinePaks has only patch pak, pakName:, pakName:"
        L19_1 = L11_1
        L18_1 = L18_1 .. L19_1
        L17_1(L18_1)
      else
        L17_1 = _UPVALUE2_
        L18_1 = "[LitePackageModule] UpdatePakRecombinePaks has only patch pak, and patch pak bPatchExists, pakName:"
        L19_1 = L11_1
        L18_1 = L18_1 .. L19_1
        L17_1(L18_1)
      end
      L17_1 = A0_1.NewDownlaodPakIndexs
      L17_1[L12_1] = true
    else
      L15_1 = _UPVALUE2_
      L16_1 = "[LitePackageModule] UpdatePakRecombinePaks has patch and cached pak, pakName:"
      L17_1 = L11_1
      L16_1 = L16_1 .. L17_1
      L15_1(L16_1)
      L15_1 = _UPVALUE5_.table
      L15_1 = L15_1.insert
      L16_1 = A0_1.NewDownloadPaksCollection
      L17_1 = L13_1
      L15_1(L16_1, L17_1)
      L15_1 = L6_1
      L16_1 = "/"
      L17_1 = A0_1.combinePath
      L18_1 = "/patch/"
      L19_1 = L13_1
      L15_1 = L15_1 .. L16_1 .. L17_1 .. L18_1 .. L19_1
      L16_1 = _UPVALUE6_.Ext_FileExists
      L17_1 = L15_1
      L16_1 = L16_1(L17_1)
      if L16_1 == false then
        L17_1 = _UPVALUE5_.table
        L17_1 = L17_1.insert
        L18_1 = A0_1.NewDownloadPaksCollection
        L19_1 = L13_1
        L17_1(L18_1, L19_1)
        L17_1 = _UPVALUE2_
        L18_1 = "[LitePackageModule] UpdatePakRecombinePaks add patch pak:"
        L19_1 = L13_1
        L18_1 = L18_1 .. L19_1
        L17_1(L18_1)
      end
      L17_1 = L6_1
      L18_1 = "/"
      L19_1 = A0_1.combinePath
      L20_1 = "/cached/"
      L21_1 = L14_1
      L17_1 = L17_1 .. L18_1 .. L19_1 .. L20_1 .. L21_1
      L18_1 = _UPVALUE6_.Ext_FileExists
      L19_1 = L17_1
      L18_1 = L18_1(L19_1)
      if L18_1 == false then
        L19_1 = A0_1.DictCouldBeCachedPakIndexs
        L19_1 = L19_1[L12_1]
        if L19_1 == true then
          L20_1 = _ENV
          L21_1 = "[LitePackageModule] UpdatePakRecombinePaks has patch and cached pak, already in local. pakName:"
          L22_1 = L11_1
          L21_1 = L21_1 .. L22_1
          L20_1(L21_1)
        else
          L20_1 = _UPVALUE5_.table
          L20_1 = L20_1.insert
          L21_1 = A0_1.NewDownloadPaksCollection
          L22_1 = L14_1
          L20_1(L21_1, L22_1)
          L20_1 = _UPVALUE2_
          L21_1 = "[LitePackageModule] UpdatePakRecombinePaks has patch and cached pak:"
          L22_1 = L11_1
          L21_1 = L21_1 .. L22_1
          L20_1(L21_1)
        end
      end
      L19_1 = A0_1.NewDownlaodPakIndexs
      L19_1[L12_1] = true
    end
  end
  L8_1 = A0_1
  L7_1 = A0_1.NewCheckSpaceAndNetState
  L7_1(L8_1)
end

-- Original source =?, lines 725-743.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:NewGetBefoLoginNeedUpdateSize]
LitePackageModule.NewGetBefoLoginNeedUpdateSize = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L1_1 = 1
  L2_1 = 0
  L3_1 = 0
  L4_1 = pairs
  L5_1 = A0_1.NewDownloadPaksCollection
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = _UPVALUE1_
    L10_1 = L9_1
    L9_1 = L9_1.GetPufferFileStateAndSize
    L11_1 = L8_1
    L9_1, L10_1, L11_1 = L9_1(L10_1, L11_1)
    L2_1 = L2_1 + L11_1
    L3_1 = L3_1 + L10_1
  end
  A0_1.NewBeginUpdateTotalSize = L2_1
  L1_1 = L2_1 - L3_1
  if L1_1 <= 0 then
    L1_1 = 1
  end
  return L1_1
end

-- Original source =?, lines 745-839.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:NewCheckSpaceAndNetState]
LitePackageModule.NewCheckSpaceAndNetState = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.GetNetworkState
  L1_1 = L1_1(L2_1)
  L2_1 = false
  L4_1 = A0_1
  L3_1 = A0_1.NewGetCurrentDownloadBeginTotalSize
  L3_1 = L3_1(L4_1)
  L5_1 = A0_1
  L4_1 = A0_1.NewGetCurrentDownloadedNowSize
  L4_1 = L4_1(L5_1)
  if L3_1 <= L4_1 then
    L4_1 = L3_1 - 1000
  end
  L6_1 = A0_1
  L5_1 = A0_1.NewGetBefoLoginNeedUpdateSize
  L5_1 = L5_1(L6_1)
  L6_1 = _UPVALUE1_
  L6_1 = L5_1 / L6_1
  L7_1 = ""
  L8_1 = _UPVALUE2_.Module
  L8_1 = L8_1.LitePackage
  L8_1 = L8_1.Config
  L8_1 = L8_1.Loc
  L8_1 = L8_1.BeforeLogin_Download_Update_Confirm
  L9_1 = _UPVALUE2_.Module
  L9_1 = L9_1.LitePackage
  L9_1 = L9_1.Config
  L9_1 = L9_1.Loc
  L9_1 = L9_1.BeforeLogin_Download_Failed_QuitGame
  L11_1 = A0_1
  L10_1 = A0_1.CheckUpdateSpaceEnough
  L12_1 = 0
  L10_1 = L10_1(L11_1, L12_1)
  if L10_1 == false then
    A0_1.spaceGBNotEough = true
    L2_1 = true
    L11_1 = _UPVALUE2_.Module
    L11_1 = L11_1.LitePackage
    L11_1 = L11_1.Config
    L11_1 = L11_1.Loc
    L7_1 = L11_1.LITE_DOWNLOAD_CHECK_SPACE_NOT_ENOUGH
    L11_1 = _UPVALUE2_.Module
    L11_1 = L11_1.LitePackage
    L11_1 = L11_1.Config
    L11_1 = L11_1.Loc
    L8_1 = L11_1.LITE_SELECT_POP_OK
  else
    A0_1.spaceGBNotEough = false
  end
  if L1_1 == 2 or L2_1 == true then
    L11_1 = A0_1.spaceGBNotEough
    if L11_1 ~= true then
      L11_1 = _UPVALUE3_
      if L6_1 > L11_1 then
        L2_1 = true
        L11_1 = _UPVALUE2_.string
        L11_1 = L11_1.format
        L12_1 = _UPVALUE2_.Module
        L12_1 = L12_1.LitePackage
        L12_1 = L12_1.Config
        L12_1 = L12_1.Loc
        L12_1 = L12_1.BeforeLogin_Download_Update_Not_Wifi
        L13_1 = _UPVALUE2_.tostring
        L14_1 = L6_1
        L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1 = L13_1(L14_1)
        L11_1 = L11_1(L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1)
        L7_1 = L11_1
      end
    end
    if L2_1 then
      L11_1 = _UPVALUE4_.IsInReview
      L11_1 = L11_1()
      
      function L12_1()
        local L0_2, L1_2, L2_2, L3_2, L4_2
        L0_2 = A0_1.spaceGBNotEough
        if L0_2 ~= true then
          A0_1.hasBeenPopNetTips = true
          L0_2 = A0_1.NewBeforeLoginExistPaks
          L0_2 = #L0_2
          if L0_2 <= 0 then
            L0_2 = A0_1
            L1_2 = L0_2
            L0_2 = L0_2.UpdateBeforeLoginDLC
            L0_2(L1_2)
          else
            L0_2 = A0_1
            L1_2 = L0_2
            L0_2 = L0_2.NewDownloadAndCombinePak
            L0_2(L1_2)
          end
          L0_2 = _UPVALUE1_
          L1_2 = "[LitePackageModule] NewCheckSpaceAndNetState beigin DownloadAndCombinePak."
          L0_2(L1_2)
        else
          L0_2 = _UPVALUE2_.PLATFORM_IOS
          if L0_2 then
            L0_2 = _UPVALUE3_
            if L0_2 then
              L0_2 = _UPVALUE4_.ExecuteConsoleCommand
              L1_2 = _UPVALUE2_.GetGameInstance
              L1_2 = L1_2()
              L2_2 = "GPAudio.GMTestCrash"
              L0_2(L1_2, L2_2)
            end
          else
            L0_2 = _UPVALUE4_.QuitGame
            L1_2 = _UPVALUE2_.GetGameInstance
            L1_2 = L1_2()
            L2_2 = nil
            L3_2 = _UPVALUE5_.Quit
            L4_2 = false
            L0_2(L1_2, L2_2, L3_2, L4_2)
          end
          L0_2 = _UPVALUE1_
          L1_2 = "[LitePackageModule] NewCheckSpaceAndNetState space not enough."
          L0_2(L1_2)
        end
      end
      
      function L13_1()
        local L0_2, L1_2, L2_2, L3_2, L4_2
        L0_2 = _UPVALUE0_
        L1_2 = "[LitePackageModule] NewCheckSpaceAndNetState QuitGame."
        L0_2(L1_2)
        L0_2 = _UPVALUE1_.PLATFORM_IOS
        if L0_2 then
          L0_2 = _UPVALUE2_
          if L0_2 then
            L0_2 = _UPVALUE3_.ExecuteConsoleCommand
            L1_2 = _UPVALUE1_.GetGameInstance
            L1_2 = L1_2()
            L2_2 = "GPAudio.GMTestCrash"
            L0_2(L1_2, L2_2)
          end
        else
          L0_2 = _UPVALUE3_.QuitGame
          L1_2 = _UPVALUE1_.GetGameInstance
          L1_2 = L1_2()
          L2_2 = nil
          L3_2 = _UPVALUE4_.Quit
          L4_2 = false
          L0_2(L1_2, L2_2, L3_2, L4_2)
        end
      end
      
      L14_1 = false
      L15_1 = _UPVALUE2_.PLATFORM_IOS
      if L15_1 then
        if L11_1 == false then
          L14_1 = true
        end
      else
        L15_1 = A0_1.spaceGBNotEough
        if L15_1 == true then
          L14_1 = true
        end
      end
      L15_1 = _UPVALUE2_.Module
      L15_1 = L15_1.GCloudSDK
      L16_1 = L15_1
      L15_1 = L15_1.ShowCommonTip
      L17_1 = L7_1
      L18_1 = L8_1
      L19_1 = L9_1
      L20_1 = L14_1
      L21_1 = L12_1
      L22_1 = L13_1
      L23_1 = nil
      L24_1 = false
      L15_1(L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1)
    else
      L11_1 = A0_1.NewBeforeLoginExistPaks
      L11_1 = #L11_1
      if L11_1 <= 0 then
        L12_1 = A0_1
        L11_1 = A0_1.UpdateBeforeLoginDLC
        L11_1(L12_1)
      else
        L12_1 = A0_1
        L11_1 = A0_1.NewDownloadAndCombinePak
        L11_1(L12_1)
      end
    end
  else
    L11_1 = A0_1.NewBeforeLoginExistPaks
    L11_1 = #L11_1
    if L11_1 <= 0 then
      L12_1 = A0_1
      L11_1 = A0_1.UpdateBeforeLoginDLC
      L11_1(L12_1)
    else
      L12_1 = A0_1
      L11_1 = A0_1.NewDownloadAndCombinePak
      L11_1(L12_1)
    end
  end
end

-- Original source =?, lines 841-935.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:NewDownloadAndCombinePak]
LitePackageModule.NewDownloadAndCombinePak = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
  L1_1 = A0_1.NewDownloadPaksCollection
  if L1_1 ~= nil then
    L1_1 = A0_1.NewDownloadPaksCollection
    L1_1 = #L1_1
    if 0 < L1_1 then
      L1_1 = {}
      L2_1 = pairs
      L3_1 = A0_1.NewDownloadPaksCollection
      L2_1, L3_1, L4_1 = L2_1(L3_1)
      for L5_1, L6_1 in L2_1, L3_1, L4_1 do
        L7_1 = string
        L7_1 = L7_1.find
        L8_1 = L6_1
        L9_1 = "patch"
        L7_1 = L7_1(L8_1, L9_1)
        if L7_1 then
          L7_1 = A0_1.combinePath
          L8_1 = "/patch/"
          L9_1 = L6_1
          L7_1 = L7_1 .. L8_1 .. L9_1
          L8_1 = table
          L8_1 = L8_1.insert
          L9_1 = L1_1
          L10_1 = L7_1
          L8_1(L9_1, L10_1)
        else
          L7_1 = string
          L7_1 = L7_1.find
          L8_1 = L6_1
          L9_1 = "cached"
          L7_1 = L7_1(L8_1, L9_1)
          if L7_1 then
            L7_1 = A0_1.combinePath
            L8_1 = "/cached/"
            L9_1 = L6_1
            L7_1 = L7_1 .. L8_1 .. L9_1
            L8_1 = table
            L8_1 = L8_1.insert
            L9_1 = L1_1
            L10_1 = L7_1
            L8_1(L9_1, L10_1)
          else
            L7_1 = table
            L7_1 = L7_1.insert
            L8_1 = L1_1
            L9_1 = L6_1
            L7_1(L8_1, L9_1)
          end
        end
      end
      L2_1 = _UPVALUE1_.IsShipping
      L2_1 = L2_1()
      L3_1 = _UPVALUE2_
      L4_1 = L3_1
      L3_1 = L3_1.GetSavedPath
      L5_1 = L2_1
      L6_1 = "Puffer"
      L3_1 = L3_1(L4_1, L5_1, L6_1)
      L4_1 = A0_1.dictNowVersionBeforeLoginPaks
      if L4_1 ~= nil then
        L4_1 = A0_1.dictNowVersionBeforeLoginPaks
        L4_1 = #L4_1
        if 0 < L4_1 then
          L4_1 = ipairs
          L5_1 = A0_1.dictNowVersionBeforeLoginPaks
          L4_1, L5_1, L6_1 = L4_1(L5_1)
          for L7_1, L8_1 in L4_1, L5_1, L6_1 do
            L9_1 = L3_1
            L10_1 = "/"
            L11_1 = L8_1
            L9_1 = L9_1 .. L10_1 .. L11_1
            L10_1 = _UPVALUE3_.Ext_FileExists
            L11_1 = L9_1
            L10_1 = L10_1(L11_1)
            if L10_1 == false then
              L12_1 = A0_1
              L11_1 = A0_1.GetPakIndexByPakName
              L13_1 = L8_1
              L11_1 = L11_1(L12_1, L13_1)
              L12_1 = A0_1.NewDownlaodPakIndexs
              L12_1 = L12_1[L11_1]
              if L12_1 ~= true then
                L12_1 = A0_1.DictCouldBeCachedPakIndexs
                L12_1 = L12_1[L11_1]
                if L12_1 ~= true then
                  L13_1 = _UPVALUE4_
                  L14_1 = "[LitePackageModule] NewDownloadAndCombinePak add now version pak:"
                  L15_1 = L8_1
                  L14_1 = L14_1 .. L15_1
                  L13_1(L14_1)
                  L13_1 = table
                  L13_1 = L13_1.insert
                  L14_1 = L1_1
                  L15_1 = L8_1
                  L13_1(L14_1, L15_1)
                else
                  L13_1 = _UPVALUE4_
                  L14_1 = "[LitePackageModule] NewDownloadAndCombinePak cachedPakName in self.DictCouldBeCachedPakIndexs, ignore newpakname:"
                  L15_1 = L8_1
                  L14_1 = L14_1 .. L15_1
                  L13_1(L14_1)
                  L13_1 = A0_1.quickPatchMainfestPak
                  L13_1 = L13_1[L11_1]
                  if L13_1 ~= nil then
                    L14_1 = A0_1.combinePath
                    L15_1 = "/patch/"
                    L16_1 = L13_1
                    L14_1 = L14_1 .. L15_1 .. L16_1
                    L15_1 = table
                    L15_1 = L15_1.insert
                    L16_1 = L1_1
                    L17_1 = L14_1
                    L15_1(L16_1, L17_1)
                    L15_1 = _UPVALUE4_
                    L16_1 = "[LitePackageModule] NewDownloadAndCombinePak cachedPakName in self.DictCouldBeCachedPakIndexs, add patch pakname:"
                    L17_1 = L13_1
                    L16_1 = L16_1 .. L17_1
                    L15_1(L16_1)
                  end
                end
              end
            end
          end
        end
      end
      L4_1 = A0_1.DictCouldBeCachedPakIndexs
      if L4_1 == nil then
        L4_1 = {}
        A0_1.DictCouldBeCachedPakIndexs = L4_1
      end
      L5_1 = A0_1
      L4_1 = A0_1.GetSpecialPakIndex
      L4_1 = L4_1(L5_1)
      L5_1 = #L4_1
      if 0 < L5_1 then
        L5_1 = ipairs
        L6_1 = L4_1
        L5_1, L6_1, L7_1 = L5_1(L6_1)
        for L8_1, L9_1 in L5_1, L6_1, L7_1 do
          L10_1 = A0_1.quickPatchMainfestPak
          L10_1 = L10_1[L9_1]
          L11_1 = A0_1.quickCachedMainfestPak
          L11_1 = L11_1[L9_1]
          if L10_1 ~= nil then
            L12_1 = A0_1.combinePath
            L13_1 = "/patch/"
            L14_1 = L10_1
            L12_1 = L12_1 .. L13_1 .. L14_1
            L13_1 = table
            L13_1 = L13_1.insert
            L14_1 = L1_1
            L15_1 = L12_1
            L13_1(L14_1, L15_1)
            L13_1 = _UPVALUE4_
            L14_1 = "[LitePackageModule] NewDownloadAndCombinePak add specialPakIndex patch.pak, patchPakName "
            L15_1 = L10_1
            L14_1 = L14_1 .. L15_1
            L13_1(L14_1)
          end
          if L11_1 ~= nil then
            L12_1 = A0_1.DictCouldBeCachedPakIndexs
            L12_1 = L12_1[L9_1]
            if L12_1 ~= true then
              L13_1 = A0_1.combinePath
              L14_1 = "/cached/"
              L15_1 = L11_1
              L13_1 = L13_1 .. L14_1 .. L15_1
              L14_1 = table
              L14_1 = L14_1.insert
              L15_1 = L1_1
              L16_1 = L13_1
              L14_1(L15_1, L16_1)
              L14_1 = _UPVALUE4_
              L15_1 = "[LitePackageModule] NewDownloadAndCombinePak add specialPakIndex move.pak, cachedPakName "
              L16_1 = L11_1
              L15_1 = L15_1 .. L16_1
              L14_1(L15_1)
            else
              L13_1 = _UPVALUE4_
              L14_1 = "[LitePackageModule] NewDownloadAndCombinePak cachedPakName in self.DictCouldBeCachedPakIndexs"
              L15_1 = L11_1
              L14_1 = L14_1 .. L15_1
              L13_1(L14_1)
            end
          end
        end
      end
      A0_1.NewUpdateCombinePakKey = "RuntimeUpdateCombinePakKeyNew"
      L5_1 = _UPVALUE5_
      L6_1 = L5_1
      L5_1 = L5_1.RegisterRuntimeMultiModule
      L7_1 = A0_1.NewUpdateCombinePakKey
      L8_1 = L1_1
      L9_1 = true
      L5_1(L6_1, L7_1, L8_1, L9_1)
      L5_1 = _UPVALUE6_
      L6_1 = "[LitePackageModule] NewDownloadAndCombinePak DownloadByModuleName: NewUpdateCombinePakKey"
      L5_1(L6_1)
      L5_1 = A0_1.NewUpdateCombinePakKey
      A0_1.nowdownloadModule = L5_1
      L5_1 = _UPVALUE5_
      L6_1 = L5_1
      L5_1 = L5_1.DownloadByModuleName
      L7_1 = A0_1.NewUpdateCombinePakKey
      L8_1 = false
      L5_1(L6_1, L7_1, L8_1)
      L5_1 = _UPVALUE5_
      L6_1 = L5_1
      L5_1 = L5_1.SetBGDEnabled
      L7_1 = true
      L5_1(L6_1, L7_1)
      L5_1 = string
      L5_1 = L5_1.format
      L6_1 = "%s"
      L7_1 = Module
      L7_1 = L7_1.LitePackage
      L7_1 = L7_1.Config
      L7_1 = L7_1.Loc
      L7_1 = L7_1.LITE_PAK_TIPS_TITLE
      L5_1 = L5_1(L6_1, L7_1)
      L6_1 = _UPVALUE5_
      L7_1 = L6_1
      L6_1 = L6_1.SetNotificationTitle
      L8_1 = L5_1
      L6_1(L7_1, L8_1)
      L6_1 = string
      L6_1 = L6_1.format
      L7_1 = "%s"
      L8_1 = Module
      L8_1 = L8_1.LitePackage
      L8_1 = L8_1.Config
      L8_1 = L8_1.Loc
      L8_1 = L8_1.LITE_PAK_NOW_DOWNLOAD_REAADY
      L6_1 = L6_1(L7_1, L8_1)
      L7_1 = _UPVALUE5_
      L8_1 = L7_1
      L7_1 = L7_1.SetModuleDownloadedToTips
      L9_1 = A0_1.NewUpdateCombinePakKey
      L10_1 = L6_1
      L7_1(L8_1, L9_1, L10_1)
  end
  else
    A0_1.AsyncBefologinDownloadFinished = true
    L2_1 = A0_1
    L1_1 = A0_1.CheckToBeginAllPakCombine
    L1_1(L2_1)
  end
end

-- Original source =?, lines 937-981.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:GetSpecialPakIndex]
LitePackageModule.GetSpecialPakIndex = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L1_1 = {}
  L2_1 = _ENV
  if L2_1 == false then
    L2_1 = _UPVALUE1_
    L3_1 = "[LitePackageModule] GetSpecialPakIndex bUseSpecialPakIndex == false"
    L2_1(L3_1)
    return L1_1
  end
  L2_1 = _UPVALUE2_.IsBuildRegionCN
  L2_1 = L2_1()
  if L2_1 then
    L2_1 = _UPVALUE1_
    L3_1 = "[LitePackageModule] GetSpecialPakIndex IsBuildRegionCN"
    L2_1(L3_1)
  else
    L2_1 = _UPVALUE2_.IsBuildRegionGlobal
    L2_1 = L2_1()
    if L2_1 then
      L2_1 = _UPVALUE1_
      L3_1 = "[LitePackageModule] GetSpecialPakIndex IsBuildRegionGlobal"
      L2_1(L3_1)
      L2_1 = "pakchunk243"
      L3_1 = _UPVALUE3_
      L4_1 = L3_1
      L3_1 = L3_1.GetAllPakNames
      L3_1 = L3_1(L4_1)
      L4_1 = _UPVALUE2_.pairs
      L5_1 = L3_1
      L4_1, L5_1, L6_1 = L4_1(L5_1)
      for L7_1, L8_1 in L4_1, L5_1, L6_1 do
        L10_1 = A0_1
        L9_1 = A0_1.GetPakIndexByPakName
        L11_1 = L8_1
        L9_1 = L9_1(L10_1, L11_1)
        if L9_1 ~= nil then
          L10_1 = _UPVALUE2_.string
          L10_1 = L10_1.find
          L11_1 = L9_1
          L12_1 = L2_1
          L10_1 = L10_1(L11_1, L12_1)
          if L10_1 then
            L10_1 = _UPVALUE2_.string
            L10_1 = L10_1.find
            L11_1 = L9_1
            L12_1 = "optional"
            L10_1 = L10_1(L11_1, L12_1)
            if L10_1 == nil then
              L10_1 = _UPVALUE2_.table
              L10_1 = L10_1.insert
              L11_1 = L1_1
              L12_1 = L9_1
              L10_1(L11_1, L12_1)
              L10_1 = _UPVALUE1_
              L11_1 = "[LitePackageModule] GetSpecialPakIndex add pakindex: "
              L12_1 = L9_1
              L11_1 = L11_1 .. L12_1
              L10_1(L11_1)
            end
          end
        end
      end
    else
      L2_1 = _UPVALUE2_.IsBuildRegionGA
      L2_1 = L2_1()
      if L2_1 then
        L2_1 = _UPVALUE1_
        L3_1 = "[LitePackageModule] GetSpecialPakIndex IsBuildRegionGA"
        L2_1(L3_1)
        L2_1 = "pakchunk43"
        L3_1 = _UPVALUE3_
        L4_1 = L3_1
        L3_1 = L3_1.GetAllPakNames
        L3_1 = L3_1(L4_1)
        L4_1 = _UPVALUE2_.pairs
        L5_1 = L3_1
        L4_1, L5_1, L6_1 = L4_1(L5_1)
        for L7_1, L8_1 in L4_1, L5_1, L6_1 do
          L10_1 = A0_1
          L9_1 = A0_1.GetPakIndexByPakName
          L11_1 = L8_1
          L9_1 = L9_1(L10_1, L11_1)
          if L9_1 ~= nil then
            L10_1 = _UPVALUE2_.string
            L10_1 = L10_1.find
            L11_1 = L9_1
            L12_1 = L2_1
            L10_1 = L10_1(L11_1, L12_1)
            if L10_1 then
              L10_1 = _UPVALUE2_.string
              L10_1 = L10_1.find
              L11_1 = L9_1
              L12_1 = "optional"
              L10_1 = L10_1(L11_1, L12_1)
              if L10_1 == nil then
                L10_1 = _UPVALUE2_.table
                L10_1 = L10_1.insert
                L11_1 = L1_1
                L12_1 = L9_1
                L10_1(L11_1, L12_1)
                L10_1 = _UPVALUE1_
                L11_1 = "[LitePackageModule] GetSpecialPakIndex add pakindex: "
                L12_1 = L9_1
                L11_1 = L11_1 .. L12_1
                L10_1(L11_1)
              end
            end
          end
        end
        L2_1 = "pakchunk243"
        L4_1 = _UPVALUE2_.pairs
        L5_1 = L3_1
        L4_1, L5_1, L6_1 = L4_1(L5_1)
        for L7_1, L8_1 in L4_1, L5_1, L6_1 do
          L10_1 = A0_1
          L9_1 = A0_1.GetPakIndexByPakName
          L11_1 = L8_1
          L9_1 = L9_1(L10_1, L11_1)
          if L9_1 ~= nil then
            L10_1 = _UPVALUE2_.string
            L10_1 = L10_1.find
            L11_1 = L9_1
            L12_1 = L2_1
            L10_1 = L10_1(L11_1, L12_1)
            if L10_1 then
              L10_1 = _UPVALUE2_.string
              L10_1 = L10_1.find
              L11_1 = L9_1
              L12_1 = "optional"
              L10_1 = L10_1(L11_1, L12_1)
              if L10_1 == nil then
                L10_1 = _UPVALUE2_.table
                L10_1 = L10_1.insert
                L11_1 = L1_1
                L12_1 = L9_1
                L10_1(L11_1, L12_1)
                L10_1 = _UPVALUE1_
                L11_1 = "[LitePackageModule] GetSpecialPakIndex add pakindex: "
                L12_1 = L9_1
                L11_1 = L11_1 .. L12_1
                L10_1(L11_1)
              end
            end
          end
        end
      end
    end
  end
  return L1_1
end

-- Original source =?, lines 983-1018.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:CheckToBeginAllPakCombine]
LitePackageModule.CheckToBeginAllPakCombine = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = A0_1.AsyncBefologinCachedFinished
  if L2_1 ~= true then
    L2_1 = _ENV
    L3_1 = "[LitePackageModule] CheckToBeginAllPakCombine self.AsyncBefologinCachedFinished == false"
    L2_1(L3_1)
    return
  end
  L2_1 = A0_1.AsyncBefologinDownloadFinished
  if L2_1 ~= true then
    L2_1 = _ENV
    L3_1 = "[LitePackageModule] CheckToBeginAllPakCombine self.AsyncBefologinDownloadFinished == false"
    L2_1(L3_1)
    return
  end
  if A1_1 == nil then
    A1_1 = false
  end
  if A1_1 == false then
    L3_1 = A0_1
    L2_1 = A0_1.CheckAllBefologinCachExists
    L2_1 = L2_1(L3_1)
    if L2_1 ~= nil then
      L3_1 = #L2_1
      if not (L3_1 <= 0) then
        goto lbl_33
      end
    end
    L3_1 = _UPVALUE1_
    L4_1 = "[LitePackageModule] CheckToBeginAllPakCombine needToDownloadCachPaks all cach exists."
    L3_1(L4_1)
    L4_1 = A0_1
    L3_1 = A0_1.BeginAllPakCombine
    L3_1(L4_1)
    goto lbl_59
    ::lbl_33::
    L3_1 = _ENV
    L4_1 = "[LitePackageModule] CheckToBeginAllPakCombine needToDownloadCachPaks need download cach."
    L3_1(L4_1)
    A0_1.DownloadCachPakKey = "RuntimeUpdateCombinePakKeyCachNew"
    L3_1 = _UPVALUE2_
    L4_1 = L3_1
    L3_1 = L3_1.RegisterRuntimeMultiModule
    L5_1 = A0_1.DownloadCachPakKey
    L6_1 = L2_1
    L7_1 = true
    L3_1(L4_1, L5_1, L6_1, L7_1)
    L3_1 = _UPVALUE1_
    L4_1 = "[LitePackageModule] CheckToBeginAllPakCombine DownloadByModuleName: DownloadCachPakKey"
    L3_1(L4_1)
    L3_1 = A0_1.DownloadCachPakKey
    A0_1.nowdownloadModule = L3_1
    L3_1 = _UPVALUE2_
    L4_1 = L3_1
    L3_1 = L3_1.DownloadByModuleName
    L5_1 = A0_1.DownloadCachPakKey
    L6_1 = false
    L3_1(L4_1, L5_1, L6_1)
  else
    L2_1 = _UPVALUE1_
    L3_1 = "[LitePackageModule] CheckToBeginAllPakCombine bSkipCheckCach BeginAllPakCombine."
    L2_1(L3_1)
    L3_1 = A0_1
    L2_1 = A0_1.BeginAllPakCombine
    L2_1(L3_1)
  end
  ::lbl_59::
end

-- Original source =?, lines 1021-1055.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:CheckAllBefologinCachExists]
LitePackageModule.CheckAllBefologinCachExists = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
  L1_1 = {}
  L2_1 = A0_1.NewBeforeLoginExistPaks
  if L2_1 ~= nil then
    L2_1 = A0_1.NewBeforeLoginExistPaks
    L2_1 = #L2_1
    if 0 < L2_1 then
      L2_1 = IsShipping
      L2_1 = L2_1()
      L3_1 = _UPVALUE1_
      L4_1 = L3_1
      L3_1 = L3_1.GetSavedPath
      L5_1 = L2_1
      L6_1 = "Puffer"
      L3_1 = L3_1(L4_1, L5_1, L6_1)
      L4_1 = _UPVALUE2_.pairs
      L5_1 = A0_1.NewBeforeLoginExistPaks
      L4_1, L5_1, L6_1 = L4_1(L5_1)
      for L7_1, L8_1 in L4_1, L5_1, L6_1 do
        L10_1 = A0_1
        L9_1 = A0_1.GetPakIndexByPakName
        L11_1 = L8_1
        L9_1 = L9_1(L10_1, L11_1)
        L10_1 = ""
        L11_1 = A0_1.quickCachedMainfestPak
        L11_1 = L11_1[L9_1]
        if L11_1 ~= nil then
          L10_1 = L11_1
        end
        L12_1 = _UPVALUE2_.string
        L12_1 = L12_1.format
        L13_1 = "[LitePackageModule] CheckAllBefologinCachExists cachedPakName:%s"
        L14_1 = L10_1
        L12_1 = L12_1(L13_1, L14_1)
        L13_1 = _UPVALUE3_
        L14_1 = L12_1
        L13_1(L14_1)
        L13_1 = ""
        if L10_1 ~= "" then
          L14_1 = L3_1
          L15_1 = "/"
          L16_1 = A0_1.combinePath
          L17_1 = "/cached/"
          L18_1 = L10_1
          L13_1 = L14_1 .. L15_1 .. L16_1 .. L17_1 .. L18_1
          L14_1 = _UPVALUE4_.Ext_FileExists
          L15_1 = L13_1
          L14_1 = L14_1(L15_1)
          L15_1 = _UPVALUE3_
          L16_1 = "[LitePackageModule] CheckAllBefologinCachExists bCachedExists:"
          L17_1 = _UPVALUE2_.tostring
          L18_1 = L14_1
          L17_1 = L17_1(L18_1)
          L16_1 = L16_1 .. L17_1
          L15_1(L16_1)
          if L10_1 ~= "" and L14_1 == false then
            L15_1 = A0_1.combinePath
            L16_1 = "/cached/"
            L17_1 = L10_1
            L15_1 = L15_1 .. L16_1 .. L17_1
            L16_1 = _UPVALUE2_.table
            L16_1 = L16_1.insert
            L17_1 = L1_1
            L18_1 = L15_1
            L16_1(L17_1, L18_1)
            L16_1 = _UPVALUE5_
            L17_1 = "[LitePackageModule] CheckAllBefologinCachExists add cachedPakName:"
            L18_1 = L15_1
            L17_1 = L17_1 .. L18_1
            L16_1(L17_1)
          end
        end
      end
    end
  end
  return L1_1
end

-- Original source =?, lines 1057-1220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:CheckAndCombineSpecialPaks]
LitePackageModule.CheckAndCombineSpecialPaks = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1
  L3_1 = IsShipping
  L3_1 = L3_1()
  L4_1 = _UPVALUE1_
  L5_1 = L4_1
  L4_1 = L4_1.GetSavedPath
  L6_1 = L3_1
  L7_1 = "Puffer"
  L4_1 = L4_1(L5_1, L6_1, L7_1)
  L5_1 = A0_1.quickOldPakIndexAndPakName
  L5_1 = L5_1[A1_1]
  if L5_1 == nil then
    L6_1 = _UPVALUE2_
    L7_1 = "[LitePackageModule] CheckAndCombineSpecialPaks [has no old] check pakindex:"
    L8_1 = A1_1
    L7_1 = L7_1 .. L8_1
    L6_1(L7_1)
    L6_1 = A0_1.quickPatchMainfestPak
    L6_1 = L6_1[A1_1]
    L7_1 = A0_1.quickCachedMainfestPak
    L7_1 = L7_1[A1_1]
    if L6_1 ~= nil and L7_1 ~= nil then
      L8_1 = _UPVALUE2_
      L9_1 = "[LitePackageModule] CheckAndCombineSpecialPaks [has no old] add patch+move.pak, patchPakName and cachedPakName:"
      L10_1 = L6_1
      L11_1 = ", "
      L12_1 = L7_1
      L9_1 = L9_1 .. L10_1 .. L11_1 .. L12_1
      L8_1(L9_1)
      L8_1 = L4_1
      L9_1 = "/"
      L10_1 = A0_1.combinePath
      L11_1 = "/patch/"
      L12_1 = L6_1
      L8_1 = L8_1 .. L9_1 .. L10_1 .. L11_1 .. L12_1
      L9_1 = L4_1
      L10_1 = "/"
      L11_1 = A0_1.combinePath
      L12_1 = "/cached/"
      L13_1 = L7_1
      L9_1 = L9_1 .. L10_1 .. L11_1 .. L12_1 .. L13_1
      L10_1 = _UPVALUE2_
      L11_1 = "[LitePackageModule] CheckAndCombineSpecialPaks [has no old] add patch+move.pak, patchPakFullPath and cachedPakFullPath:"
      L12_1 = L8_1
      L13_1 = ", "
      L14_1 = L9_1
      L11_1 = L11_1 .. L12_1 .. L13_1 .. L14_1
      L10_1(L11_1)
      L10_1 = _UPVALUE3_.Ext_FileExists
      L11_1 = L8_1
      L10_1 = L10_1(L11_1)
      L11_1 = _UPVALUE3_.Ext_FileExists
      L12_1 = L9_1
      L11_1 = L11_1(L12_1)
      L12_1 = _UPVALUE4_
      L13_1 = "[LitePackageModule] CheckAndCombineSpecialPaks [has no old] add patch+move.pak bPatchExists:"
      L14_1 = _UPVALUE5_.tostring
      L15_1 = L10_1
      L14_1 = L14_1(L15_1)
      L13_1 = L13_1 .. L14_1
      L12_1(L13_1)
      L12_1 = _UPVALUE4_
      L13_1 = "[LitePackageModule] CheckAndCombineSpecialPaks [has no old] add patch+move.pak bCachedExists:"
      L14_1 = _UPVALUE5_.tostring
      L15_1 = L11_1
      L14_1 = L14_1(L15_1)
      L13_1 = L13_1 .. L14_1
      L12_1(L13_1)
      if L10_1 == true and L11_1 == true then
        L12_1 = A2_1[A1_1]
        L13_1 = L4_1
        L14_1 = "/"
        L15_1 = L12_1
        L13_1 = L13_1 .. L14_1 .. L15_1
        L14_1 = _UPVALUE4_
        L15_1 = "[LitePackageModule] CheckAndCombineSpecialPaks [has no old] add patch+move.pak outPakPath:"
        L16_1 = L13_1
        L15_1 = L15_1 .. L16_1
        L14_1(L15_1)
        L14_1 = {}
        L15_1 = _UPVALUE5_.table
        L15_1 = L15_1.insert
        L16_1 = L14_1
        L17_1 = ""
        L15_1(L16_1, L17_1)
        L15_1 = _UPVALUE5_.table
        L15_1 = L15_1.insert
        L16_1 = L14_1
        L17_1 = L8_1
        L15_1(L16_1, L17_1)
        L15_1 = _UPVALUE5_.table
        L15_1 = L15_1.insert
        L16_1 = L14_1
        L17_1 = L9_1
        L15_1(L16_1, L17_1)
        L15_1 = _UPVALUE5_.table
        L15_1 = L15_1.insert
        L16_1 = L14_1
        L17_1 = L13_1
        L15_1(L16_1, L17_1)
        L15_1 = _UPVALUE5_.table
        L15_1 = L15_1.insert
        L16_1 = L14_1
        L17_1 = ""
        L15_1(L16_1, L17_1)
        L15_1 = _UPVALUE5_.table
        L15_1 = L15_1.insert
        L16_1 = L14_1
        L17_1 = L6_1
        L15_1(L16_1, L17_1)
        L15_1 = _UPVALUE5_.table
        L15_1 = L15_1.insert
        L16_1 = L14_1
        L17_1 = L7_1
        L15_1(L16_1, L17_1)
        L15_1 = _UPVALUE5_.table
        L15_1 = L15_1.insert
        L16_1 = L14_1
        L17_1 = L12_1
        L15_1(L16_1, L17_1)
        L15_1 = _UPVALUE5_.table
        L15_1 = L15_1.insert
        L16_1 = A0_1.CombineQuestInfosNew
        L17_1 = L14_1
        L15_1(L16_1, L17_1)
        L15_1 = _UPVALUE5_.table
        L15_1 = L15_1.insert
        L16_1 = A0_1.NeedWaitCombinePakResult
        L17_1 = L12_1
        L15_1(L16_1, L17_1)
      end
    elseif L6_1 ~= nil and L7_1 == nil then
      L8_1 = L4_1
      L9_1 = "/"
      L10_1 = A0_1.combinePath
      L11_1 = "/patch/"
      L12_1 = L6_1
      L8_1 = L8_1 .. L9_1 .. L10_1 .. L11_1 .. L12_1
      L9_1 = _UPVALUE3_.Ext_FileExists
      L10_1 = L8_1
      L9_1 = L9_1(L10_1)
      if L9_1 then
        L10_1 = _UPVALUE6_
        L11_1 = L10_1
        L10_1 = L10_1.CheckCachedSuccess
        L12_1 = L6_1
        L10_1 = L10_1(L11_1, L12_1)
        L11_1 = A0_1.combinePath
        L12_1 = "/patch/"
        L13_1 = L6_1
        L11_1 = L11_1 .. L12_1 .. L13_1
        L12_1 = _UPVALUE6_
        L13_1 = L12_1
        L12_1 = L12_1.GetPufferFileStateAndSize
        L14_1 = L11_1
        L12_1, L13_1, L14_1 = L12_1(L13_1, L14_1)
        if L10_1 or L12_1 == true then
          L15_1 = _UPVALUE2_
          L16_1 = "[LitePackageModule] CheckAndCombineSpecialPaks [has no old] cached == new, bInProcessSuccess or fileState patchPakName:"
          L17_1 = _UPVALUE5_.tostring
          L18_1 = L6_1
          L17_1 = L17_1(L18_1)
          L16_1 = L16_1 .. L17_1
          L15_1(L16_1)
          L15_1 = _UPVALUE6_
          L16_1 = L15_1
          L15_1 = L15_1.GetNowVersionPakNameByPakIndex
          L17_1 = A1_1
          L15_1 = L15_1(L16_1, L17_1)
          L16_1 = L4_1
          L17_1 = "/"
          L18_1 = L15_1
          L16_1 = L16_1 .. L17_1 .. L18_1
          L17_1 = _UPVALUE6_
          L18_1 = L17_1
          L17_1 = L17_1.CombineSingleFile
          L19_1 = L8_1
          L20_1 = L16_1
          L17_1 = L17_1(L18_1, L19_1, L20_1)
          if L17_1 == true then
            L18_1 = _UPVALUE2_
            L19_1 = "[LitePackageModule] CheckAndCombineSpecialPaks CombineSingleFile success:"
            L20_1 = _UPVALUE5_.tostring
            L21_1 = L15_1
            L20_1 = L20_1(L21_1)
            L19_1 = L19_1 .. L20_1
            L18_1(L19_1)
            L18_1 = _UPVALUE6_
            L19_1 = L18_1
            L18_1 = L18_1.AddPakToCombined
            L20_1 = L15_1
            L18_1(L19_1, L20_1)
            L18_1 = _UPVALUE6_
            L19_1 = L18_1
            L18_1 = L18_1.FlushPakCombined
            L18_1(L19_1)
          else
            L18_1 = _UPVALUE3_.Ext_FileExists
            L19_1 = L8_1
            L18_1 = L18_1(L19_1)
            if L18_1 then
              L19_1 = _UPVALUE6_
              L20_1 = L19_1
              L19_1 = L19_1.DeleteFileByPakName
              L21_1 = L11_1
              L19_1(L20_1, L21_1)
            end
          end
        else
          L15_1 = _UPVALUE2_
          L16_1 = "[LitePackageModule] CheckAndCombineSpecialPaks [has no old] patch == new , bInProcessSuccess or fileState all false patchPakName:"
          L17_1 = _UPVALUE5_.tostring
          L18_1 = L6_1
          L17_1 = L17_1(L18_1)
          L16_1 = L16_1 .. L17_1
          L15_1(L16_1)
        end
      end
    elseif L6_1 == nil and L7_1 ~= nil then
      L8_1 = L4_1
      L9_1 = "/"
      L10_1 = A0_1.combinePath
      L11_1 = "/cached/"
      L12_1 = L7_1
      L8_1 = L8_1 .. L9_1 .. L10_1 .. L11_1 .. L12_1
      L9_1 = _UPVALUE3_.Ext_FileExists
      L10_1 = L8_1
      L9_1 = L9_1(L10_1)
      if L9_1 then
        L10_1 = _UPVALUE6_
        L11_1 = L10_1
        L10_1 = L10_1.CheckCachedSuccess
        L12_1 = L7_1
        L10_1 = L10_1(L11_1, L12_1)
        L11_1 = A0_1.combinePath
        L12_1 = "/cached/"
        L13_1 = L7_1
        L11_1 = L11_1 .. L12_1 .. L13_1
        L12_1 = _UPVALUE6_
        L13_1 = L12_1
        L12_1 = L12_1.GetPufferFileStateAndSize
        L14_1 = L11_1
        L12_1, L13_1, L14_1 = L12_1(L13_1, L14_1)
        if L10_1 or L12_1 == true then
          L15_1 = _UPVALUE2_
          L16_1 = "[LitePackageModule] CheckAndCombineSpecialPaks [has no old] cached == new, bInProcessSuccess or fileState cachedPakName:"
          L17_1 = _UPVALUE5_.tostring
          L18_1 = L7_1
          L17_1 = L17_1(L18_1)
          L16_1 = L16_1 .. L17_1
          L15_1(L16_1)
          L15_1 = _UPVALUE6_
          L16_1 = L15_1
          L15_1 = L15_1.GetNowVersionPakNameByPakIndex
          L17_1 = A1_1
          L15_1 = L15_1(L16_1, L17_1)
          L16_1 = L4_1
          L17_1 = "/"
          L18_1 = L15_1
          L16_1 = L16_1 .. L17_1 .. L18_1
          L17_1 = _UPVALUE6_
          L18_1 = L17_1
          L17_1 = L17_1.CombineSingleFile
          L19_1 = L8_1
          L20_1 = L16_1
          L17_1 = L17_1(L18_1, L19_1, L20_1)
          if L17_1 == true then
            L18_1 = _UPVALUE2_
            L19_1 = "[LitePackageModule] CheckAndCombineSpecialPaks CombineSingleFile success:"
            L20_1 = _UPVALUE5_.tostring
            L21_1 = L15_1
            L20_1 = L20_1(L21_1)
            L19_1 = L19_1 .. L20_1
            L18_1(L19_1)
            L18_1 = _UPVALUE6_
            L19_1 = L18_1
            L18_1 = L18_1.AddPakToCombined
            L20_1 = L15_1
            L18_1(L19_1, L20_1)
            L18_1 = _UPVALUE6_
            L19_1 = L18_1
            L18_1 = L18_1.FlushPakCombined
            L18_1(L19_1)
          else
            L18_1 = _UPVALUE3_.Ext_FileExists
            L19_1 = L8_1
            L18_1 = L18_1(L19_1)
            if L18_1 then
              L19_1 = _UPVALUE6_
              L20_1 = L19_1
              L19_1 = L19_1.DeleteFileByPakName
              L21_1 = L11_1
              L19_1(L20_1, L21_1)
            end
          end
        else
          L15_1 = _UPVALUE2_
          L16_1 = "[LitePackageModule] CheckAndCombineSpecialPaks [has no old] cached == new , bInProcessSuccess or fileState all false cachedPakName:"
          L17_1 = _UPVALUE5_.tostring
          L18_1 = L7_1
          L17_1 = L17_1(L18_1)
          L16_1 = L16_1 .. L17_1
          L15_1(L16_1)
        end
      end
    end
  else
    L6_1 = ""
    L7_1 = ""
    L8_1 = A0_1.quickPatchMainfestPak
    L8_1 = L8_1[A1_1]
    if L8_1 ~= nil then
      L6_1 = L8_1
    end
    L9_1 = A0_1.quickCachedMainfestPak
    L9_1 = L9_1[A1_1]
    if L9_1 ~= nil then
      L7_1 = L9_1
    end
    L10_1 = _UPVALUE5_.string
    L10_1 = L10_1.format
    L11_1 = "[LitePackageModule] CheckAndCombineSpecialPaks [has old] patchPakName:%s cachedPakName:%s"
    L12_1 = L6_1
    L13_1 = L7_1
    L10_1 = L10_1(L11_1, L12_1, L13_1)
    L11_1 = _UPVALUE2_
    L12_1 = L10_1
    L11_1(L12_1)
    L11_1 = L4_1
    L12_1 = "/"
    L13_1 = L5_1
    L11_1 = L11_1 .. L12_1 .. L13_1
    L12_1 = ""
    L13_1 = ""
    if L6_1 ~= "" then
      L14_1 = L4_1
      L15_1 = "/"
      L16_1 = A0_1.combinePath
      L17_1 = "/patch/"
      L18_1 = L6_1
      L12_1 = L14_1 .. L15_1 .. L16_1 .. L17_1 .. L18_1
    end
    if L7_1 ~= "" then
      L14_1 = L4_1
      L15_1 = "/"
      L16_1 = A0_1.combinePath
      L17_1 = "/cached/"
      L18_1 = L7_1
      L13_1 = L14_1 .. L15_1 .. L16_1 .. L17_1 .. L18_1
    end
    L14_1 = _UPVALUE3_.Ext_FileExists
    L15_1 = L11_1
    L14_1 = L14_1(L15_1)
    L15_1 = _UPVALUE3_.Ext_FileExists
    L16_1 = L12_1
    L15_1 = L15_1(L16_1)
    L16_1 = _UPVALUE3_.Ext_FileExists
    L17_1 = L13_1
    L16_1 = L16_1(L17_1)
    L17_1 = _UPVALUE4_
    L18_1 = "[LitePackageModule] CheckAndCombineSpecialPaks [has old] bOldExists:"
    L19_1 = _UPVALUE5_.tostring
    L20_1 = L14_1
    L19_1 = L19_1(L20_1)
    L18_1 = L18_1 .. L19_1
    L17_1(L18_1)
    L17_1 = _UPVALUE4_
    L18_1 = "[LitePackageModule] CheckAndCombineSpecialPaks [has old] bPatchExists:"
    L19_1 = _UPVALUE5_.tostring
    L20_1 = L15_1
    L19_1 = L19_1(L20_1)
    L18_1 = L18_1 .. L19_1
    L17_1(L18_1)
    L17_1 = _UPVALUE4_
    L18_1 = "[LitePackageModule] CheckAndCombineSpecialPaks [has old] bCachedExists:"
    L19_1 = _UPVALUE5_.tostring
    L20_1 = L16_1
    L19_1 = L19_1(L20_1)
    L18_1 = L18_1 .. L19_1
    L17_1(L18_1)
    L17_1 = L15_1 or L17_1
    L17_1 = L12_1 ~= "" and L15_1 or L12_1 == ""
    L18_1 = L16_1 or L18_1
    L18_1 = L13_1 ~= "" and L16_1 or L13_1 == ""
    if L12_1 == "" and L13_1 == "" then
      L17_1 = false
      L18_1 = false
      L19_1 = _UPVALUE2_
      L20_1 = "[LitePackageModule] CheckAndCombineSpecialPaks [has old] patchPakFullPath and cachedPakFullPath all nil , patchCloudBeUse and cachedCloudBeUse all false"
      L19_1(L20_1)
    end
    if L14_1 == true and L17_1 and L18_1 then
      L19_1 = A2_1[A1_1]
      L20_1 = L4_1
      L21_1 = "/"
      L22_1 = L19_1
      L20_1 = L20_1 .. L21_1 .. L22_1
      L21_1 = _UPVALUE4_
      L22_1 = "[LitePackageModule] CheckAndCombineSpecialPaks [has old] outPakPath:"
      L23_1 = L20_1
      L22_1 = L22_1 .. L23_1
      L21_1(L22_1)
      L21_1 = {}
      L22_1 = _UPVALUE5_.table
      L22_1 = L22_1.insert
      L23_1 = L21_1
      L24_1 = L11_1
      L22_1(L23_1, L24_1)
      L22_1 = _UPVALUE5_.table
      L22_1 = L22_1.insert
      L23_1 = L21_1
      L24_1 = L12_1
      L22_1(L23_1, L24_1)
      L22_1 = _UPVALUE5_.table
      L22_1 = L22_1.insert
      L23_1 = L21_1
      L24_1 = L13_1
      L22_1(L23_1, L24_1)
      L22_1 = _UPVALUE5_.table
      L22_1 = L22_1.insert
      L23_1 = L21_1
      L24_1 = L20_1
      L22_1(L23_1, L24_1)
      L22_1 = _UPVALUE5_.table
      L22_1 = L22_1.insert
      L23_1 = L21_1
      L24_1 = L5_1
      L22_1(L23_1, L24_1)
      L22_1 = _UPVALUE5_.table
      L22_1 = L22_1.insert
      L23_1 = L21_1
      L24_1 = L6_1
      L22_1(L23_1, L24_1)
      L22_1 = _UPVALUE5_.table
      L22_1 = L22_1.insert
      L23_1 = L21_1
      L24_1 = L7_1
      L22_1(L23_1, L24_1)
      L22_1 = _UPVALUE5_.table
      L22_1 = L22_1.insert
      L23_1 = L21_1
      L24_1 = L19_1
      L22_1(L23_1, L24_1)
      L22_1 = _UPVALUE5_.table
      L22_1 = L22_1.insert
      L23_1 = A0_1.CombineQuestInfosNew
      L24_1 = L21_1
      L22_1(L23_1, L24_1)
      L22_1 = _UPVALUE5_.table
      L22_1 = L22_1.insert
      L23_1 = A0_1.NeedWaitCombinePakResult
      L24_1 = L5_1
      L22_1(L23_1, L24_1)
    end
  end
end

-- Original source =?, lines 1222-1501.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:BeginAllPakCombine]
LitePackageModule.BeginAllPakCombine = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1
  L1_1 = _ENV
  L2_1 = "[LitePackageModule] BeginAllPakCombine"
  L1_1(L2_1)
  L1_1 = false
  L2_1 = _UPVALUE1_.IsShipping
  L2_1 = L2_1()
  L3_1 = _UPVALUE2_
  L4_1 = L3_1
  L3_1 = L3_1.GetSavedPath
  L5_1 = L2_1
  L6_1 = "Puffer"
  L3_1 = L3_1(L4_1, L5_1, L6_1)
  L4_1 = _UPVALUE3_
  L5_1 = L4_1
  L4_1 = L4_1.GetAllPakNames
  L4_1 = L4_1(L5_1)
  L5_1 = {}
  L6_1 = _UPVALUE4_.pairs
  L7_1 = L4_1
  L6_1, L7_1, L8_1 = L6_1(L7_1)
  for L9_1, L10_1 in L6_1, L7_1, L8_1 do
    L11_1 = _UPVALUE4_.string
    L11_1 = L11_1.find
    L12_1 = L10_1
    L13_1 = "%.pak$"
    L11_1 = L11_1(L12_1, L13_1)
    if L11_1 then
      L12_1 = A0_1
      L11_1 = A0_1.GetPakIndexByPakName
      L13_1 = L10_1
      L11_1 = L11_1(L12_1, L13_1)
      L5_1[L11_1] = L10_1
    end
  end
  L6_1 = {}
  A0_1.CombineQuestInfosNew = L6_1
  L6_1 = {}
  A0_1.NeedWaitCombinePakResult = L6_1
  L6_1 = A0_1.dictNowVersionBeforeLoginPaks
  if L6_1 ~= nil then
    L6_1 = A0_1.dictNowVersionBeforeLoginPaks
    L6_1 = #L6_1
    if 0 < L6_1 then
      L6_1 = _UPVALUE4_.ipairs
      L7_1 = A0_1.dictNowVersionBeforeLoginPaks
      L6_1, L7_1, L8_1 = L6_1(L7_1)
      for L9_1, L10_1 in L6_1, L7_1, L8_1 do
        L11_1 = _UPVALUE4_.string
        L11_1 = L11_1.find
        L12_1 = L10_1
        L13_1 = "%.pak$"
        L11_1 = L11_1(L12_1, L13_1)
        if L11_1 then
          L12_1 = A0_1
          L11_1 = A0_1.GetPakIndexByPakName
          L13_1 = L10_1
          L11_1 = L11_1(L12_1, L13_1)
          L12_1 = A0_1.quickOldPakIndexAndPakName
          L12_1 = L12_1[L11_1]
          if L12_1 == nil then
            L13_1 = _ENV
            L14_1 = "[LitePackageModule] BeginAllPakCombine [no old check] check pakindex:"
            L15_1 = L11_1
            L16_1 = ", newVersionPakName:"
            L17_1 = L10_1
            L14_1 = L14_1 .. L15_1 .. L16_1 .. L17_1
            L13_1(L14_1)
            L13_1 = A0_1.quickPatchMainfestPak
            L13_1 = L13_1[L11_1]
            L14_1 = A0_1.quickCachedMainfestPak
            L14_1 = L14_1[L11_1]
            if L13_1 ~= nil and L14_1 ~= nil then
              L15_1 = _ENV
              L16_1 = "[LitePackageModule] BeginAllPakCombine [no old check] add patch+move.pak, patchPakName and cachedPakName:"
              L17_1 = L13_1
              L18_1 = ", "
              L19_1 = L14_1
              L16_1 = L16_1 .. L17_1 .. L18_1 .. L19_1
              L15_1(L16_1)
              L15_1 = L3_1
              L16_1 = "/"
              L17_1 = A0_1.combinePath
              L18_1 = "/patch/"
              L19_1 = L13_1
              L15_1 = L15_1 .. L16_1 .. L17_1 .. L18_1 .. L19_1
              L16_1 = L3_1
              L17_1 = "/"
              L18_1 = A0_1.combinePath
              L19_1 = "/cached/"
              L20_1 = L14_1
              L16_1 = L16_1 .. L17_1 .. L18_1 .. L19_1 .. L20_1
              L17_1 = _ENV
              L18_1 = "[LitePackageModule] BeginAllPakCombine [no old check] add patch+move.pak, patchPakFullPath and cachedPakFullPath:"
              L19_1 = L15_1
              L20_1 = ", "
              L21_1 = L16_1
              L18_1 = L18_1 .. L19_1 .. L20_1 .. L21_1
              L17_1(L18_1)
              L17_1 = _UPVALUE5_.Ext_FileExists
              L18_1 = L15_1
              L17_1 = L17_1(L18_1)
              L18_1 = _UPVALUE5_.Ext_FileExists
              L19_1 = L16_1
              L18_1 = L18_1(L19_1)
              L19_1 = _UPVALUE6_
              L20_1 = "[LitePackageModule] BeginAllPakCombine [no old check] add patch+move.pak bPatchExists:"
              L21_1 = _UPVALUE4_.tostring
              L22_1 = L17_1
              L21_1 = L21_1(L22_1)
              L20_1 = L20_1 .. L21_1
              L19_1(L20_1)
              L19_1 = _UPVALUE6_
              L20_1 = "[LitePackageModule] BeginAllPakCombine [no old check] add patch+move.pak bCachedExists:"
              L21_1 = _UPVALUE4_.tostring
              L22_1 = L18_1
              L21_1 = L21_1(L22_1)
              L20_1 = L20_1 .. L21_1
              L19_1(L20_1)
              if L17_1 == true and L18_1 == true then
                L19_1 = L5_1[L11_1]
                L20_1 = L3_1
                L21_1 = "/"
                L22_1 = L19_1
                L20_1 = L20_1 .. L21_1 .. L22_1
                L21_1 = _UPVALUE6_
                L22_1 = "[LitePackageModule] BeginAllPakCombine [no old check] add patch+move.pak outPakPath:"
                L23_1 = L20_1
                L22_1 = L22_1 .. L23_1
                L21_1(L22_1)
                L21_1 = {}
                L22_1 = _UPVALUE4_.table
                L22_1 = L22_1.insert
                L23_1 = L21_1
                L24_1 = ""
                L22_1(L23_1, L24_1)
                L22_1 = _UPVALUE4_.table
                L22_1 = L22_1.insert
                L23_1 = L21_1
                L24_1 = L15_1
                L22_1(L23_1, L24_1)
                L22_1 = _UPVALUE4_.table
                L22_1 = L22_1.insert
                L23_1 = L21_1
                L24_1 = L16_1
                L22_1(L23_1, L24_1)
                L22_1 = _UPVALUE4_.table
                L22_1 = L22_1.insert
                L23_1 = L21_1
                L24_1 = L20_1
                L22_1(L23_1, L24_1)
                L22_1 = _UPVALUE4_.table
                L22_1 = L22_1.insert
                L23_1 = L21_1
                L24_1 = ""
                L22_1(L23_1, L24_1)
                L22_1 = _UPVALUE4_.table
                L22_1 = L22_1.insert
                L23_1 = L21_1
                L24_1 = L13_1
                L22_1(L23_1, L24_1)
                L22_1 = _UPVALUE4_.table
                L22_1 = L22_1.insert
                L23_1 = L21_1
                L24_1 = L14_1
                L22_1(L23_1, L24_1)
                L22_1 = _UPVALUE4_.table
                L22_1 = L22_1.insert
                L23_1 = L21_1
                L24_1 = L19_1
                L22_1(L23_1, L24_1)
                L22_1 = _UPVALUE4_.table
                L22_1 = L22_1.insert
                L23_1 = A0_1.CombineQuestInfosNew
                L24_1 = L21_1
                L22_1(L23_1, L24_1)
                L22_1 = _UPVALUE4_.table
                L22_1 = L22_1.insert
                L23_1 = A0_1.NeedWaitCombinePakResult
                L24_1 = L19_1
                L22_1(L23_1, L24_1)
              end
            elseif L13_1 ~= nil and L14_1 == nil then
              L15_1 = L3_1
              L16_1 = "/"
              L17_1 = A0_1.combinePath
              L18_1 = "/patch/"
              L19_1 = L13_1
              L15_1 = L15_1 .. L16_1 .. L17_1 .. L18_1 .. L19_1
              L16_1 = _UPVALUE5_.Ext_FileExists
              L17_1 = L15_1
              L16_1 = L16_1(L17_1)
              if L16_1 then
                L17_1 = _UPVALUE3_
                L18_1 = L17_1
                L17_1 = L17_1.CheckCachedSuccess
                L19_1 = L13_1
                L17_1 = L17_1(L18_1, L19_1)
                L18_1 = A0_1.combinePath
                L19_1 = "/patch/"
                L20_1 = L13_1
                L18_1 = L18_1 .. L19_1 .. L20_1
                L19_1 = _UPVALUE3_
                L20_1 = L19_1
                L19_1 = L19_1.GetPufferFileStateAndSize
                L21_1 = L18_1
                L19_1, L20_1, L21_1 = L19_1(L20_1, L21_1)
                if L17_1 or L19_1 == true then
                  L22_1 = _ENV
                  L23_1 = "[LitePackageModule] BeginAllPakCombine [has no old] cached == new, bInProcessSuccess or fileState patchPakName:"
                  L24_1 = _UPVALUE4_.tostring
                  L25_1 = L13_1
                  L24_1 = L24_1(L25_1)
                  L23_1 = L23_1 .. L24_1
                  L22_1(L23_1)
                  L22_1 = _UPVALUE3_
                  L23_1 = L22_1
                  L22_1 = L22_1.GetNowVersionPakNameByPakIndex
                  L24_1 = L11_1
                  L22_1 = L22_1(L23_1, L24_1)
                  L23_1 = L3_1
                  L24_1 = "/"
                  L25_1 = L22_1
                  L23_1 = L23_1 .. L24_1 .. L25_1
                  L24_1 = _UPVALUE3_
                  L25_1 = L24_1
                  L24_1 = L24_1.CombineSingleFile
                  L26_1 = L15_1
                  L27_1 = L23_1
                  L24_1 = L24_1(L25_1, L26_1, L27_1)
                  if L24_1 == true then
                    L25_1 = _ENV
                    L26_1 = "[LitePackageModule] BeginAllPakCombine CombineSingleFile success:"
                    L27_1 = _UPVALUE4_.tostring
                    L28_1 = L22_1
                    L27_1 = L27_1(L28_1)
                    L26_1 = L26_1 .. L27_1
                    L25_1(L26_1)
                    L25_1 = _UPVALUE3_
                    L26_1 = L25_1
                    L25_1 = L25_1.AddPakToCombined
                    L27_1 = L22_1
                    L25_1(L26_1, L27_1)
                    L25_1 = _UPVALUE3_
                    L26_1 = L25_1
                    L25_1 = L25_1.FlushPakCombined
                    L25_1(L26_1)
                  else
                    L25_1 = _UPVALUE5_.Ext_FileExists
                    L26_1 = L15_1
                    L25_1 = L25_1(L26_1)
                    if L25_1 then
                      L26_1 = _UPVALUE3_
                      L27_1 = L26_1
                      L26_1 = L26_1.DeleteFileByPakName
                      L28_1 = L18_1
                      L26_1(L27_1, L28_1)
                    end
                  end
                else
                  L22_1 = _ENV
                  L23_1 = "[LitePackageModule] BeginAllPakCombine [has no old] patch == new , bInProcessSuccess or fileState all false patchPakName:"
                  L24_1 = _UPVALUE4_.tostring
                  L25_1 = L13_1
                  L24_1 = L24_1(L25_1)
                  L23_1 = L23_1 .. L24_1
                  L22_1(L23_1)
                end
              end
            elseif L13_1 == nil and L14_1 ~= nil then
              L15_1 = L3_1
              L16_1 = "/"
              L17_1 = A0_1.combinePath
              L18_1 = "/cached/"
              L19_1 = L14_1
              L15_1 = L15_1 .. L16_1 .. L17_1 .. L18_1 .. L19_1
              L16_1 = _UPVALUE5_.Ext_FileExists
              L17_1 = L15_1
              L16_1 = L16_1(L17_1)
              if L16_1 then
                L17_1 = _UPVALUE3_
                L18_1 = L17_1
                L17_1 = L17_1.CheckCachedSuccess
                L19_1 = L14_1
                L17_1 = L17_1(L18_1, L19_1)
                L18_1 = A0_1.combinePath
                L19_1 = "/cached/"
                L20_1 = L14_1
                L18_1 = L18_1 .. L19_1 .. L20_1
                L19_1 = _UPVALUE3_
                L20_1 = L19_1
                L19_1 = L19_1.GetPufferFileStateAndSize
                L21_1 = L18_1
                L19_1, L20_1, L21_1 = L19_1(L20_1, L21_1)
                if L17_1 or L19_1 == true then
                  L22_1 = _ENV
                  L23_1 = "[LitePackageModule] BeginAllPakCombine [has no old] cached == new, bInProcessSuccess or fileState cachedPakName:"
                  L24_1 = _UPVALUE4_.tostring
                  L25_1 = L14_1
                  L24_1 = L24_1(L25_1)
                  L23_1 = L23_1 .. L24_1
                  L22_1(L23_1)
                  L22_1 = _UPVALUE3_
                  L23_1 = L22_1
                  L22_1 = L22_1.GetNowVersionPakNameByPakIndex
                  L24_1 = L11_1
                  L22_1 = L22_1(L23_1, L24_1)
                  L23_1 = L3_1
                  L24_1 = "/"
                  L25_1 = L22_1
                  L23_1 = L23_1 .. L24_1 .. L25_1
                  L24_1 = _UPVALUE3_
                  L25_1 = L24_1
                  L24_1 = L24_1.CombineSingleFile
                  L26_1 = L15_1
                  L27_1 = L23_1
                  L24_1 = L24_1(L25_1, L26_1, L27_1)
                  if L24_1 == true then
                    L25_1 = _ENV
                    L26_1 = "[LitePackageModule] BeginAllPakCombine CombineSingleFile success:"
                    L27_1 = _UPVALUE4_.tostring
                    L28_1 = L22_1
                    L27_1 = L27_1(L28_1)
                    L26_1 = L26_1 .. L27_1
                    L25_1(L26_1)
                    L25_1 = _UPVALUE3_
                    L26_1 = L25_1
                    L25_1 = L25_1.AddPakToCombined
                    L27_1 = L22_1
                    L25_1(L26_1, L27_1)
                    L25_1 = _UPVALUE3_
                    L26_1 = L25_1
                    L25_1 = L25_1.FlushPakCombined
                    L25_1(L26_1)
                  else
                    L25_1 = _UPVALUE5_.Ext_FileExists
                    L26_1 = L15_1
                    L25_1 = L25_1(L26_1)
                    if L25_1 then
                      L26_1 = _UPVALUE3_
                      L27_1 = L26_1
                      L26_1 = L26_1.DeleteFileByPakName
                      L28_1 = L18_1
                      L26_1(L27_1, L28_1)
                    end
                  end
                else
                  L22_1 = _ENV
                  L23_1 = "[LitePackageModule] BeginAllPakCombine [has no old] cached == new , bInProcessSuccess or fileState all false cachedPakName:"
                  L24_1 = _UPVALUE4_.tostring
                  L25_1 = L14_1
                  L24_1 = L24_1(L25_1)
                  L23_1 = L23_1 .. L24_1
                  L22_1(L23_1)
                end
              end
            end
          end
        end
      end
    end
  end
  L6_1 = A0_1.NewBeforeLoginExistPaks
  if L6_1 ~= nil then
    L6_1 = A0_1.NewBeforeLoginExistPaks
    L6_1 = #L6_1
    if 0 < L6_1 then
      L6_1 = _UPVALUE4_.pairs
      L7_1 = A0_1.NewBeforeLoginExistPaks
      L6_1, L7_1, L8_1 = L6_1(L7_1)
      for L9_1, L10_1 in L6_1, L7_1, L8_1 do
        L12_1 = A0_1
        L11_1 = A0_1.GetPakIndexByPakName
        L13_1 = L10_1
        L11_1 = L11_1(L12_1, L13_1)
        L12_1 = ""
        L13_1 = ""
        L14_1 = A0_1.quickPatchMainfestPak
        L14_1 = L14_1[L11_1]
        if L14_1 ~= nil then
          L12_1 = L14_1
        end
        L15_1 = A0_1.quickCachedMainfestPak
        L15_1 = L15_1[L11_1]
        if L15_1 ~= nil then
          L13_1 = L15_1
        end
        L16_1 = _UPVALUE4_.string
        L16_1 = L16_1.format
        L17_1 = "[LitePackageModule] BeginAllPakCombine patchPakName:%s cachedPakName:%s"
        L18_1 = L12_1
        L19_1 = L13_1
        L16_1 = L16_1(L17_1, L18_1, L19_1)
        L17_1 = _ENV
        L18_1 = L16_1
        L17_1(L18_1)
        L17_1 = L3_1
        L18_1 = "/"
        L19_1 = L10_1
        L17_1 = L17_1 .. L18_1 .. L19_1
        L18_1 = ""
        L19_1 = ""
        if L12_1 ~= "" then
          L20_1 = L3_1
          L21_1 = "/"
          L22_1 = A0_1.combinePath
          L23_1 = "/patch/"
          L24_1 = L12_1
          L18_1 = L20_1 .. L21_1 .. L22_1 .. L23_1 .. L24_1
        end
        if L13_1 ~= "" then
          L20_1 = L3_1
          L21_1 = "/"
          L22_1 = A0_1.combinePath
          L23_1 = "/cached/"
          L24_1 = L13_1
          L19_1 = L20_1 .. L21_1 .. L22_1 .. L23_1 .. L24_1
        end
        L20_1 = _UPVALUE5_.Ext_FileExists
        L21_1 = L17_1
        L20_1 = L20_1(L21_1)
        L21_1 = _UPVALUE5_.Ext_FileExists
        L22_1 = L18_1
        L21_1 = L21_1(L22_1)
        L22_1 = _UPVALUE5_.Ext_FileExists
        L23_1 = L19_1
        L22_1 = L22_1(L23_1)
        L23_1 = _UPVALUE6_
        L24_1 = "[LitePackageModule] BeginAllPakCombine bOldExists:"
        L25_1 = _UPVALUE4_.tostring
        L26_1 = L20_1
        L25_1 = L25_1(L26_1)
        L24_1 = L24_1 .. L25_1
        L23_1(L24_1)
        L23_1 = _UPVALUE6_
        L24_1 = "[LitePackageModule] BeginAllPakCombine bPatchExists:"
        L25_1 = _UPVALUE4_.tostring
        L26_1 = L21_1
        L25_1 = L25_1(L26_1)
        L24_1 = L24_1 .. L25_1
        L23_1(L24_1)
        L23_1 = _UPVALUE6_
        L24_1 = "[LitePackageModule] BeginAllPakCombine bCachedExists:"
        L25_1 = _UPVALUE4_.tostring
        L26_1 = L22_1
        L25_1 = L25_1(L26_1)
        L24_1 = L24_1 .. L25_1
        L23_1(L24_1)
        L23_1 = L21_1 or L23_1
        L23_1 = L18_1 ~= "" and L21_1 or L18_1 == ""
        L24_1 = L22_1 or L24_1
        L24_1 = L19_1 ~= "" and L22_1 or L19_1 == ""
        if L18_1 == "" and L19_1 == "" then
          L23_1 = false
          L24_1 = false
          L25_1 = _ENV
          L26_1 = "[LitePackageModule] BeginAllPakCombine patchPakFullPath and cachedPakFullPath all nil , patchCloudBeUse and cachedCloudBeUse all false"
          L25_1(L26_1)
        end
        if L20_1 == true and L23_1 and L24_1 then
          L25_1 = L5_1[L11_1]
          L26_1 = L3_1
          L27_1 = "/"
          L28_1 = L25_1
          L26_1 = L26_1 .. L27_1 .. L28_1
          L27_1 = _UPVALUE6_
          L28_1 = "[LitePackageModule] BeginAllPakCombine outPakPath:"
          L29_1 = L26_1
          L28_1 = L28_1 .. L29_1
          L27_1(L28_1)
          L27_1 = {}
          L28_1 = _UPVALUE4_.table
          L28_1 = L28_1.insert
          L29_1 = L27_1
          L30_1 = L17_1
          L28_1(L29_1, L30_1)
          L28_1 = _UPVALUE4_.table
          L28_1 = L28_1.insert
          L29_1 = L27_1
          L30_1 = L18_1
          L28_1(L29_1, L30_1)
          L28_1 = _UPVALUE4_.table
          L28_1 = L28_1.insert
          L29_1 = L27_1
          L30_1 = L19_1
          L28_1(L29_1, L30_1)
          L28_1 = _UPVALUE4_.table
          L28_1 = L28_1.insert
          L29_1 = L27_1
          L30_1 = L26_1
          L28_1(L29_1, L30_1)
          L28_1 = _UPVALUE4_.table
          L28_1 = L28_1.insert
          L29_1 = L27_1
          L30_1 = L10_1
          L28_1(L29_1, L30_1)
          L28_1 = _UPVALUE4_.table
          L28_1 = L28_1.insert
          L29_1 = L27_1
          L30_1 = L12_1
          L28_1(L29_1, L30_1)
          L28_1 = _UPVALUE4_.table
          L28_1 = L28_1.insert
          L29_1 = L27_1
          L30_1 = L13_1
          L28_1(L29_1, L30_1)
          L28_1 = _UPVALUE4_.table
          L28_1 = L28_1.insert
          L29_1 = L27_1
          L30_1 = L25_1
          L28_1(L29_1, L30_1)
          L28_1 = _UPVALUE4_.table
          L28_1 = L28_1.insert
          L29_1 = A0_1.CombineQuestInfosNew
          L30_1 = L27_1
          L28_1(L29_1, L30_1)
          L28_1 = _UPVALUE4_.table
          L28_1 = L28_1.insert
          L29_1 = A0_1.NeedWaitCombinePakResult
          L30_1 = L10_1
          L28_1(L29_1, L30_1)
        end
      end
      L7_1 = A0_1
      L6_1 = A0_1.GetSpecialPakIndex
      L6_1 = L6_1(L7_1)
      L7_1 = #L6_1
      if 0 < L7_1 then
        L7_1 = _UPVALUE4_.ipairs
        L8_1 = L6_1
        L7_1, L8_1, L9_1 = L7_1(L8_1)
        for L10_1, L11_1 in L7_1, L8_1, L9_1 do
          L13_1 = A0_1
          L12_1 = A0_1.CheckAndCombineSpecialPaks
          L14_1 = L11_1
          L15_1 = L5_1
          L12_1(L13_1, L14_1, L15_1)
        end
      end
      L7_1 = _UPVALUE7_
      L8_1 = _UPVALUE3_
      L9_1 = L8_1
      L8_1 = L8_1.GetNumWorkerThreads
      L8_1 = L8_1(L9_1)
      L9_1 = _ENV
      L10_1 = "[LitePackageModule] BeginAllPakCombine workerThreads:"
      L11_1 = _UPVALUE4_.tostring
      L12_1 = L8_1
      L11_1 = L11_1(L12_1)
      L10_1 = L10_1 .. L11_1
      L9_1(L10_1)
      L9_1 = _UPVALUE7_
      if L8_1 < L9_1 then
        L7_1 = L8_1
      end
      L9_1 = 0
      L10_1 = _UPVALUE8_.Get
      L11_1 = _UPVALUE4_.GetWorld
      L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1 = L11_1()
      L10_1(L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1)
      L10_1 = _UPVALUE4_.PLATFORM_IOS
      if L10_1 then
        L10_1 = _UPVALUE8_.GetDeviceLevelByQcc
        L11_1 = "level6"
        L10_1 = L10_1(L11_1)
        L9_1 = L10_1
      else
        L10_1 = _UPVALUE4_.PLATFORM_ANDROID
        if L10_1 then
          L10_1 = _UPVALUE8_.GetDeviceLevelByQcc
          L11_1 = "level6"
          L10_1 = L10_1(L11_1)
          L9_1 = L10_1
          if L9_1 == 0 then
            L10_1 = _UPVALUE8_.GetDeviceLevelByQcc
            L11_1 = "level6_regex"
            L10_1 = L10_1(L11_1)
            L9_1 = L10_1
            L10_1 = _ENV
            L11_1 = "[LiteDownloadManager] GetLitePackCustomModuleByTriggleModule APMLevel level6_regex:"
            L12_1 = L9_1
            L10_1(L11_1, L12_1)
          end
        else
          L9_1 = 4
        end
      end
      L10_1 = _UPVALUE9_
      if L9_1 < L10_1 then
        L7_1 = 1
        L10_1 = _ENV
        L11_1 = "[LitePackageModule] BeginAllPakCombine APMLevel < PKA_NEW_COMBINE_DEVICE_LEVEL useWorkthreads set 1"
        L10_1(L11_1)
      end
      if L7_1 <= 0 then
        L7_1 = 1
      end
      L10_1 = _ENV
      L11_1 = "[LitePackageModule] BeginAllPakCombine useWorkthreads:"
      L12_1 = _UPVALUE4_.tostring
      L13_1 = L7_1
      L12_1 = L12_1(L13_1)
      L11_1 = L11_1 .. L12_1
      L10_1(L11_1)
      L10_1 = _UPVALUE3_
      L11_1 = L10_1
      L10_1 = L10_1.SetAsyncMergeTaskMaxNum
      L12_1 = L7_1
      L10_1(L11_1, L12_1)
      L10_1 = A0_1.CombineQuestInfosNew
      L10_1 = #L10_1
      if 0 < L10_1 then
        L10_1 = _UPVALUE4_.string
        L10_1 = L10_1.format
        L11_1 = "%s"
        L12_1 = _UPVALUE4_.Module
        L12_1 = L12_1.LitePackage
        L12_1 = L12_1.Config
        L12_1 = L12_1.Loc
        L12_1 = L12_1.LITE_PAK_NOW_COMBINE_REAADY
        L10_1 = L10_1(L11_1, L12_1)
        L11_1 = _UPVALUE3_
        L12_1 = L11_1
        L11_1 = L11_1.SetModuleDownloadedToTips
        L13_1 = "BeforeLoginCombine"
        L14_1 = L10_1
        L11_1(L12_1, L13_1, L14_1)
        L11_1 = _UPVALUE4_.ipairs
        L12_1 = A0_1.CombineQuestInfosNew
        L11_1, L12_1, L13_1 = L11_1(L12_1)
        for L14_1, L15_1 in L11_1, L12_1, L13_1 do
          if L15_1 ~= nil then
            L16_1 = #L15_1
            if 8 <= L16_1 then
              L16_1 = _UPVALUE3_
              L17_1 = L16_1
              L16_1 = L16_1.GetLastVersionPakCorrectlyMD5
              L18_1 = L15_1[5]
              L16_1 = L16_1(L17_1, L18_1)
              L17_1 = _UPVALUE3_
              L18_1 = L17_1
              L17_1 = L17_1.GetPathPakCorrectlyMD5
              L19_1 = L15_1[6]
              L17_1 = L17_1(L18_1, L19_1)
              L18_1 = _UPVALUE3_
              L19_1 = L18_1
              L18_1 = L18_1.GetCachedPakCorrectlyMD5
              L20_1 = L15_1[7]
              L18_1 = L18_1(L19_1, L20_1)
              L19_1 = _UPVALUE3_
              L20_1 = L19_1
              L19_1 = L19_1.GetPakFileCorrectlyMD5
              L21_1 = L15_1[8]
              L19_1 = L19_1(L20_1, L21_1)
              L20_1 = false
              if L16_1 == nil or L17_1 == nil or L18_1 == nil or L19_1 == nil then
                L20_1 = true
                if L16_1 == nil then
                  L16_1 = ""
                end
                if L17_1 == nil then
                  L17_1 = ""
                end
                if L18_1 == nil then
                  L18_1 = ""
                end
                if L19_1 == nil then
                  L19_1 = ""
                end
              end
              L1_1 = true
              L21_1 = _UPVALUE4_.string
              L21_1 = L21_1.format
              L22_1 = "%s,%s,%s,%s,%s,%s,%s,%s"
              L23_1 = L15_1[1]
              L24_1 = L16_1
              L25_1 = L15_1[2]
              L26_1 = L17_1
              L27_1 = L15_1[3]
              L28_1 = L18_1
              L29_1 = L15_1[4]
              L30_1 = L19_1
              L21_1 = L21_1(L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1)
              L22_1 = _UPVALUE3_
              L23_1 = L22_1
              L22_1 = L22_1.AddCombineInfoToQueue
              L24_1 = L21_1
              L22_1(L23_1, L24_1)
              L22_1 = _ENV
              L23_1 = "[LitePackageModule] BeginAllPakCombine AddCombineInfoToQueue info:"
              L24_1 = _UPVALUE4_.tostring
              L25_1 = L21_1
              L24_1 = L24_1(L25_1)
              L23_1 = L23_1 .. L24_1
              L22_1(L23_1)
            end
          end
        end
      end
    end
  end
  if L1_1 == false then
    L7_1 = A0_1
    L6_1 = A0_1.UpdateBeforeLoginDLC
    L6_1(L7_1)
  else
    L6_1 = _UPVALUE4_.string
    L6_1 = L6_1.format
    L7_1 = "%s......"
    L8_1 = _UPVALUE4_.Module
    L8_1 = L8_1.LitePackage
    L8_1 = L8_1.Config
    L8_1 = L8_1.Loc
    L8_1 = L8_1.LITE_PAK_NOW_PROCESS_RESOURCE
    L6_1 = L6_1(L7_1, L8_1)
    L7_1 = _UPVALUE3_
    L8_1 = L7_1
    L7_1 = L7_1.SetCurQuestTitle
    L9_1 = L6_1
    L7_1(L8_1, L9_1)
    L7_1 = _UPVALUE3_
    L8_1 = L7_1
    L7_1 = L7_1.SetLoginCombineFlag
    L9_1 = 1
    L7_1(L8_1, L9_1)
    L7_1 = _ENV
    L8_1 = "[LitePackageModule] BeginAllPakCombine SetLoginCombineFlag 1"
    L7_1(L8_1)
  end
end

-- Original source =?, lines 1503-1621.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:NewOnBeforeLoginPakCombined]
LitePackageModule.NewOnBeforeLoginPakCombined = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1, A6_1)
  local L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1
  L7_1 = string
  L7_1 = L7_1.format
  L8_1 = "[LitePackageModule] NewOnBeforeLoginPakCombined OnCombineResult ErrCode:%s, OutputPakFile:%s, OutputPakFileMD5:%s"
  L9_1 = tostring
  L10_1 = A1_1
  L9_1 = L9_1(L10_1)
  L10_1 = A5_1
  L11_1 = A6_1
  L7_1 = L7_1(L8_1, L9_1, L10_1, L11_1)
  L8_1 = _UPVALUE1_
  L9_1 = L7_1
  L8_1(L9_1)
  L8_1 = string
  L8_1 = L8_1.match
  L9_1 = A5_1
  L10_1 = "([^/]+)$"
  L8_1 = L8_1(L9_1, L10_1)
  L9_1 = string
  L9_1 = L9_1.match
  L10_1 = A2_1
  L11_1 = "([^/]+)$"
  L9_1 = L9_1(L10_1, L11_1)
  if L9_1 ~= nil then
    L10_1 = _UPVALUE2_
    L11_1 = L10_1
    L10_1 = L10_1.DeleteFileByPakName
    L12_1 = L9_1
    L10_1(L11_1, L12_1)
    L10_1 = _UPVALUE3_
    L11_1 = "[LitePackageModule] NewOnBeforeLoginPakCombined srcPakName: "
    L12_1 = L9_1
    L11_1 = L11_1 .. L12_1
    L10_1(L11_1)
  end
  if A1_1 == 0 then
    L10_1 = _UPVALUE2_
    L11_1 = L10_1
    L10_1 = L10_1.GetPakFileCorrectlyMD5
    L12_1 = L8_1
    L10_1 = L10_1(L11_1, L12_1)
    if L10_1 == A6_1 then
      L11_1 = _UPVALUE2_
      L12_1 = L11_1
      L11_1 = L11_1.AddPakToCombined
      L13_1 = L8_1
      L11_1(L12_1, L13_1)
      L11_1 = _UPVALUE2_
      L12_1 = L11_1
      L11_1 = L11_1.FlushPakCombined
      L11_1(L12_1)
    end
    L11_1 = string
    L11_1 = L11_1.format
    L12_1 = "[LitePackageModule] CheckCombinePakWithPatchPakQuest correctlyMD5:%s, OutputPakFileMD5:%s"
    L13_1 = L10_1
    L14_1 = A6_1
    L11_1 = L11_1(L12_1, L13_1, L14_1)
    L12_1 = _UPVALUE1_
    L13_1 = L11_1
    L12_1(L13_1)
  end
  if L8_1 ~= nil then
    L10_1 = ""
    L11_1 = os
    L11_1 = L11_1.time
    L11_1 = L11_1()
    if L11_1 ~= nil then
      L12_1 = tostring
      L13_1 = L11_1
      L12_1 = L12_1(L13_1)
      L10_1 = L12_1
    end
    L13_1 = A0_1
    L12_1 = A0_1.GetPakIndexByPakName
    L14_1 = L8_1
    L12_1 = L12_1(L13_1, L14_1)
    L14_1 = A0_1
    L13_1 = A0_1.GetSpecialPakIndexLoginCombine
    L13_1 = L13_1(L14_1)
    L14_1 = false
    if L13_1 ~= nil then
      L15_1 = #L13_1
      if 0 < L15_1 then
        L15_1 = pairs
        L16_1 = L13_1
        L15_1, L16_1, L17_1 = L15_1(L16_1)
        for L18_1, L19_1 in L15_1, L16_1, L17_1 do
          if L19_1 == L12_1 then
            L14_1 = true
          end
        end
      end
    end
    if L14_1 == false then
      L15_1 = _UPVALUE2_
      L16_1 = L15_1
      L15_1 = L15_1.ReportPakMergeEvent
      L17_1 = 0
      L18_1 = A1_1
      L19_1 = L8_1
      L20_1 = A6_1
      L21_1 = L10_1
      L22_1 = L10_1
      L23_1 = "0"
      L15_1(L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1)
      L15_1 = _UPVALUE3_
      L16_1 = "[LitePackageModule] CheckCombinePakWithPatchPakQuest report event."
      L15_1(L16_1)
    elseif A1_1 ~= -7 then
      L15_1 = _UPVALUE2_
      L16_1 = L15_1
      L15_1 = L15_1.ReportPakMergeEvent
      L17_1 = 0
      L18_1 = A1_1
      L19_1 = L8_1
      L20_1 = A6_1
      L21_1 = L10_1
      L22_1 = L10_1
      L23_1 = "0"
      L15_1(L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1)
      L15_1 = _UPVALUE3_
      L16_1 = "[LitePackageModule] CheckCombinePakWithPatchPakQuest report event. bInSpecial"
      L15_1(L16_1)
    end
  end
  if A3_1 ~= nil then
    L10_1 = string
    L10_1 = L10_1.match
    L11_1 = A3_1
    L12_1 = "([^/]+)$"
    L10_1 = L10_1(L11_1, L12_1)
    if L10_1 ~= nil then
      L11_1 = A0_1.combinePath
      L12_1 = "/patch/"
      L13_1 = L10_1
      L11_1 = L11_1 .. L12_1 .. L13_1
      L12_1 = _UPVALUE2_
      L13_1 = L12_1
      L12_1 = L12_1.DeleteFileByPakName
      L14_1 = L11_1
      L12_1(L13_1, L14_1)
    end
    L11_1 = _UPVALUE3_
    L12_1 = "[LitePackageModule] NewOnBeforeLoginPakCombined PatchPakFile: "
    L13_1 = A3_1
    L12_1 = L12_1 .. L13_1
    L11_1(L12_1)
  end
  if A4_1 ~= nil then
    L10_1 = string
    L10_1 = L10_1.match
    L11_1 = A4_1
    L12_1 = "([^/]+)$"
    L10_1 = L10_1(L11_1, L12_1)
    if L10_1 ~= nil then
      L11_1 = A0_1.combinePath
      L12_1 = "/cached/"
      L13_1 = L10_1
      L11_1 = L11_1 .. L12_1 .. L13_1
      L12_1 = _UPVALUE2_
      L13_1 = L12_1
      L12_1 = L12_1.DeleteFileByPakName
      L14_1 = L11_1
      L12_1(L13_1, L14_1)
    end
    L11_1 = _UPVALUE3_
    L12_1 = "[LitePackageModule] NewOnBeforeLoginPakCombined CachedPakFile: "
    L13_1 = A4_1
    L12_1 = L12_1 .. L13_1
    L11_1(L12_1)
  end
  L10_1 = -1
  L11_1 = 1
  L12_1 = A0_1.NeedWaitCombinePakResult
  L12_1 = #L12_1
  L13_1 = 1
  for L14_1 = L11_1, L12_1, L13_1 do
    L15_1 = A0_1.NeedWaitCombinePakResult
    L15_1 = L15_1[L14_1]
    if L15_1 == L9_1 or L15_1 == L8_1 then
      L10_1 = L14_1
    end
  end
  if 0 < L10_1 then
    L11_1 = table
    L11_1 = L11_1.remove
    L12_1 = A0_1.NeedWaitCombinePakResult
    L13_1 = L10_1
    L11_1(L12_1, L13_1)
  end
  L11_1 = A0_1.NeedWaitCombinePakResult
  L11_1 = #L11_1
  L12_1 = A0_1.CombineQuestInfosNew
  L12_1 = #L12_1
  L13_1 = string
  L13_1 = L13_1.format
  L14_1 = "%s（%s/%s）"
  L15_1 = Module
  L15_1 = L15_1.LitePackage
  L15_1 = L15_1.Config
  L15_1 = L15_1.Loc
  L15_1 = L15_1.LITE_PAK_BACKGROUND_COMBINE_TIPS
  L16_1 = L12_1 - L11_1
  L17_1 = L12_1
  L13_1 = L13_1(L14_1, L15_1, L16_1, L17_1)
  L15_1 = A0_1
  L14_1 = A0_1.UpdateLoadingTips
  L16_1 = L13_1
  L14_1(L15_1, L16_1)
  L14_1 = math
  L14_1 = L14_1.floor
  L15_1 = L12_1 - L11_1
  L15_1 = L15_1 / L12_1
  L15_1 = L15_1 * 1000
  L14_1 = L14_1(L15_1)
  L14_1 = L14_1 / 10
  L15_1 = A0_1.NewFakeProgressBase
  if 0 < L15_1 then
    L15_1 = A0_1.NewFakeProgressBase
    L16_1 = L14_1 * 0.1
    L15_1 = L15_1 + L16_1
    L17_1 = A0_1
    L16_1 = A0_1.GetFakeProgress
    L18_1 = L15_1
    L16_1 = L16_1(L17_1, L18_1)
    if 100 <= L16_1 then
      L16_1 = 99.9
    end
    L18_1 = A0_1
    L17_1 = A0_1.UpdatePercentFloat
    L19_1 = L16_1
    L17_1(L18_1, L19_1)
  else
    L16_1 = A0_1
    L15_1 = A0_1.UpdatePercentFloat
    L17_1 = L14_1
    L15_1(L16_1, L17_1)
  end
  if L11_1 <= 0 then
    L15_1 = _UPVALUE3_
    L16_1 = "[LitePackageModule] NewOnBeforeLoginPakCombined all pak combined. do UpdateBeforeLoginDLC"
    L15_1(L16_1)
    L16_1 = A0_1
    L15_1 = A0_1.UpdateBeforeLoginDLC
    L15_1(L16_1)
    L15_1 = A0_1.dlcPakWorker
    if L15_1 ~= nil then
      L15_1 = _UPVALUE3_
      L16_1 = "[LitePackageModule] NewOnBeforeLoginPakCombined dlc pakcached quest running now, to stop"
      L15_1(L16_1)
      L15_1 = A0_1.dlcPakWorker
      L16_1 = L15_1
      L15_1 = L15_1.CancelAsyncTask
      L15_1(L16_1)
      L15_1 = string
      L15_1 = L15_1.format
      L16_1 = "HASBEEN_DO_DLC_PAK_CHECKED_%s"
      L17_1 = A0_1.nowVersion
      L15_1 = L15_1(L16_1, L17_1)
      L16_1 = Facade
      L16_1 = L16_1.ConfigManager
      L17_1 = L16_1
      L16_1 = L16_1.SetBoolean
      L18_1 = L15_1
      L19_1 = true
      L16_1(L17_1, L18_1, L19_1)
      L16_1 = string
      L16_1 = L16_1.format
      L17_1 = "DLC_PAK_PREPROCESS_COUNT_%s"
      L18_1 = A0_1.nowVersion
      L16_1 = L16_1(L17_1, L18_1)
      L17_1 = Facade
      L17_1 = L17_1.ConfigManager
      L18_1 = L17_1
      L17_1 = L17_1.SetNumber
      L19_1 = L16_1
      L20_1 = _UPVALUE4_
      L17_1(L18_1, L19_1, L20_1)
    else
      L15_1 = _UPVALUE3_
      L16_1 = "[LitePackageModule] NewOnBeforeLoginPakCombined no dlc pakcached quest running now."
      L15_1(L16_1)
    end
    L15_1 = string
    L15_1 = L15_1.format
    L16_1 = "HASBEEN_DO_PAKCACHED_PROCESS_FINISHED_COMBINE_%s"
    L17_1 = A0_1.nowVersion
    L15_1 = L15_1(L16_1, L17_1)
    L16_1 = Facade
    L16_1 = L16_1.ConfigManager
    L17_1 = L16_1
    L16_1 = L16_1.SetBoolean
    L18_1 = L15_1
    L19_1 = true
    L16_1(L17_1, L18_1, L19_1)
  end
end

-- Original source =?, lines 1623-1682.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:CheckAndStartPakRecombineAfterPop]
LitePackageModule.CheckAndStartPakRecombineAfterPop = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  L1_1 = _ENV
  if L1_1 then
    A0_1.cachNewCombeTotalSize = 0
    A0_1.cachNewCombeNowSize = 0
    L2_1 = A0_1
    L1_1 = A0_1.NewCheckAndStartPakRecombineAfterPop
    L1_1(L2_1)
    return
  end
  L2_1 = A0_1
  L1_1 = A0_1.RegisterRuntimeDownloadModule
  L1_1 = L1_1(L2_1)
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ConfigManager
  L3_1 = L2_1
  L2_1 = L2_1.GetString
  L4_1 = A0_1.versionCombineKey
  L5_1 = _UPVALUE2_
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  L3_1 = false
  L4_1 = false
  L5_1 = _UPVALUE2_
  if L2_1 == L5_1 then
    L5_1 = ""
    L6_1 = ""
    L7_1 = A0_1.localVersion
    L8_1 = A0_1.nowVersion
    if L7_1 ~= "" then
      L9_1 = _UPVALUE3_
      L10_1 = "[LitePackageModule] UpdatePakRecombineConfig nowVersion:"
      L11_1 = _UPVALUE1_.tostring
      L12_1 = L8_1
      L11_1 = L11_1(L12_1)
      L10_1 = L10_1 .. L11_1
      L9_1(L10_1)
      if L7_1 ~= L8_1 then
        L9_1 = _UPVALUE4_
        L10_1 = L9_1
        L9_1 = L9_1.GetCombinePatchMainfestFileName
        L9_1 = L9_1(L10_1)
        L5_1 = L9_1
        L9_1 = _UPVALUE4_
        L10_1 = L9_1
        L9_1 = L9_1.GetCombineCachedMainfestFileName
        L9_1 = L9_1(L10_1)
        L6_1 = L9_1
        L9_1 = _UPVALUE1_.Facade
        L9_1 = L9_1.ConfigManager
        L10_1 = L9_1
        L9_1 = L9_1.SetString
        L11_1 = A0_1.versionCombineKey
        L12_1 = _UPVALUE5_
        L9_1(L10_1, L11_1, L12_1)
        L2_1 = _UPVALUE5_
      else
        L9_1 = _UPVALUE1_.Facade
        L9_1 = L9_1.ConfigManager
        L10_1 = L9_1
        L9_1 = L9_1.SetString
        L11_1 = A0_1.versionCombineKey
        L12_1 = _UPVALUE6_
        L9_1(L10_1, L11_1, L12_1)
        L2_1 = _UPVALUE6_
      end
    else
      L9_1 = _UPVALUE1_.Facade
      L9_1 = L9_1.ConfigManager
      L10_1 = L9_1
      L9_1 = L9_1.SetString
      L11_1 = A0_1.versionCombineKey
      L12_1 = _UPVALUE6_
      L9_1(L10_1, L11_1, L12_1)
      L2_1 = _UPVALUE6_
    end
    if L5_1 ~= "" then
      L9_1 = _UPVALUE7_.IsShipping
      L9_1 = L9_1()
      L10_1 = _UPVALUE8_
      L11_1 = L10_1
      L10_1 = L10_1.GetSavedPath
      L12_1 = L9_1
      L13_1 = "Puffer"
      L10_1 = L10_1(L11_1, L12_1, L13_1)
      L11_1 = L10_1
      L12_1 = "/"
      L13_1 = L5_1
      L11_1 = L11_1 .. L12_1 .. L13_1
      L12_1 = _UPVALUE9_.Ext_FileExists
      L13_1 = L11_1
      L12_1 = L12_1(L13_1)
      L3_1 = L12_1
      L12_1 = L10_1
      L13_1 = "/"
      L14_1 = L6_1
      L12_1 = L12_1 .. L13_1 .. L14_1
      L13_1 = _UPVALUE9_.Ext_FileExists
      L14_1 = L12_1
      L13_1 = L13_1(L14_1)
      L4_1 = L13_1
    end
  end
  L5_1 = _UPVALUE6_
  if L2_1 ~= L5_1 then
    L5_1 = _UPVALUE2_
    if L2_1 ~= L5_1 then
      goto lbl_104
    end
  end
  L6_1 = A0_1
  L5_1 = A0_1.CheckAndInitPakCombined
  L5_1(L6_1)
  L6_1 = A0_1
  L5_1 = A0_1.UpdateBeforeLoginDLC
  L5_1(L6_1)
  goto lbl_113
  ::lbl_104::
  if L3_1 and L4_1 then
    L6_1 = A0_1
    L5_1 = A0_1.UpdatePakRecombinePaks
    L5_1(L6_1)
  else
    L6_1 = A0_1
    L5_1 = A0_1.UpdateBeforeLoginDLC
    L5_1(L6_1)
  end
  ::lbl_113::
end

-- Original source =?, lines 1684-1695.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:CheckAndStartPakRecombine]
LitePackageModule.CheckAndStartPakRecombine = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L2_1 = A0_1
  L1_1 = A0_1.CalcCouldBeCachedPaks
  L1_1(L2_1)
  L1_1 = _ENV
  L2_1 = "[LitePackageModule] CheckAndStartPakRecombine hasPakCached == true, bUseLoginBackGroudCombine:"
  L3_1 = _UPVALUE1_.tostring
  L4_1 = _UPVALUE2_
  L3_1 = L3_1(L4_1)
  L2_1 = L2_1 .. L3_1
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1.ShowPopSelectGameModePop
  L1_1(L2_1)
end

-- Original source =?, lines 1697-1776.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:CalcCouldBeCachedPaks]
LitePackageModule.CalcCouldBeCachedPaks = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1
  L1_1 = string
  L1_1 = L1_1.format
  L2_1 = "HASBEEN_DO_PAKCACHED_PROCESS_FINISHED_COMBINE_%s"
  L3_1 = A0_1.nowVersion
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = Facade
  L2_1 = L2_1.ConfigManager
  L3_1 = L2_1
  L2_1 = L2_1.GetBoolean
  L4_1 = L1_1
  L5_1 = false
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  if L2_1 == false then
    L3_1 = os
    L3_1 = L3_1.time
    L3_1 = L3_1()
    A0_1.pakcachedtime = L3_1
    L3_1 = _UPVALUE1_
    L4_1 = L3_1
    L3_1 = L3_1.GetPufferSavedPath
    L3_1 = L3_1(L4_1)
    L4_1 = _UPVALUE1_
    L5_1 = L4_1
    L4_1 = L4_1.GetCombineCachedPath
    L4_1 = L4_1(L5_1)
    L5_1 = L3_1
    L6_1 = "/"
    L7_1 = L4_1
    L5_1 = L5_1 .. L6_1 .. L7_1
    L6_1 = _UPVALUE1_
    L7_1 = L6_1
    L6_1 = L6_1.GetCombineCachFileName
    L6_1 = L6_1(L7_1)
    L7_1 = L3_1
    L8_1 = "/"
    L9_1 = L6_1
    L7_1 = L7_1 .. L8_1 .. L9_1
    L8_1 = _UPVALUE2_
    L9_1 = "[LitePackageModule] CalcCouldBeCachedPaks cahedJsonDir:"
    L10_1 = tostring
    L11_1 = L7_1
    L10_1 = L10_1(L11_1)
    L9_1 = L9_1 .. L10_1
    L8_1(L9_1)
    L8_1 = {}
    L9_1 = 0
    L10_1 = IsBuildRegionCN
    L10_1 = L10_1()
    if L10_1 then
      L9_1 = 0
    end
    L11_1 = A0_1
    L10_1 = A0_1.GetSpecialPakIndex
    L10_1 = L10_1(L11_1)
    if L10_1 ~= nil then
      L11_1 = #L10_1
      if 0 < L11_1 then
        L11_1 = ""
        L12_1 = ipairs
        L13_1 = L10_1
        L12_1, L13_1, L14_1 = L12_1(L13_1)
        for L15_1, L16_1 in L12_1, L13_1, L14_1 do
          if L11_1 == "" then
            L17_1 = tostring
            L18_1 = L16_1
            L17_1 = L17_1(L18_1)
            L11_1 = L17_1
          else
            L17_1 = L11_1
            L18_1 = ";"
            L19_1 = tostring
            L20_1 = L16_1
            L19_1 = L19_1(L20_1)
            L11_1 = L17_1 .. L18_1 .. L19_1
          end
        end
        L12_1 = _UPVALUE2_
        L13_1 = "[LitePackageModule] CalcCouldBeCachedPaks specialIndexs to cvarStr:"
        L14_1 = L11_1
        L13_1 = L13_1 .. L14_1
        L12_1(L13_1)
        if L11_1 ~= "" then
          L12_1 = _UPVALUE3_.ExecuteConsoleCommand
          L13_1 = GetGameInstance
          L13_1 = L13_1()
          L14_1 = "PakWorker.SkipFilterCheckChunkIds "
          L15_1 = L11_1
          L14_1 = L14_1 .. L15_1
          L12_1(L13_1, L14_1)
        end
      end
    end
    L11_1 = _UPVALUE1_
    L12_1 = L11_1
    L11_1 = L11_1.GetPreprocessPaksWorkload
    L13_1 = L3_1
    L14_1 = L5_1
    L15_1 = L7_1
    L16_1 = L9_1
    L17_1 = 63
    L18_1 = L8_1
    L11_1, L12_1 = L11_1(L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1)
    L13_1 = {}
    A0_1.DictCouldBeCachedPakIndexs = L13_1
    if 0 < L11_1 and L12_1 ~= nil then
      L13_1 = _UPVALUE4_
      L14_1 = "[LitePackageModule] CalcCouldBeCachedPaks couldBeCachedPaks errorCode:"
      L15_1 = tostring
      L16_1 = L11_1
      L15_1 = L15_1(L16_1)
      L14_1 = L14_1 .. L15_1
      L13_1(L14_1)
      L13_1 = L12_1
      L14_1 = type
      L15_1 = L12_1
      L14_1 = L14_1(L15_1)
      if L14_1 == "userdata" then
        L14_1 = type
        L15_1 = L12_1.TableExtend
        L14_1 = L14_1(L15_1)
        if L14_1 == "function" then
          L15_1 = L12_1
          L14_1 = L12_1.TableExtend
          L14_1 = L14_1(L15_1)
          L13_1 = L14_1
        end
      end
      L14_1 = 0
      L15_1 = ipairs
      L16_1 = L13_1
      L15_1, L16_1, L17_1 = L15_1(L16_1)
      for L18_1, L19_1 in L15_1, L16_1, L17_1 do
        L14_1 = L14_1 + 1
        if L19_1 then
          L20_1 = L19_1.ChunkId
          if L20_1 then
            goto lbl_138
          end
        end
        L20_1 = ""
        ::lbl_138::
        if L19_1 then
          L21_1 = L19_1.ChunkType
          if L21_1 then
            goto lbl_144
          end
        end
        L21_1 = -1
        ::lbl_144::
        L22_1 = _UPVALUE4_
        L23_1 = string
        L23_1 = L23_1.format
        L24_1 = "[LitePackageModule] CalcCouldBeCachedPaks [%d] ChunkId:%s, ChunkType:%s"
        L25_1 = L18_1
        L26_1 = tostring
        L27_1 = L20_1
        L26_1 = L26_1(L27_1)
        L27_1 = tostring
        L28_1 = L21_1
        L27_1, L28_1 = L27_1(L28_1)
        L23_1, L24_1, L25_1, L26_1, L27_1, L28_1 = L23_1(L24_1, L25_1, L26_1, L27_1, L28_1)
        L22_1(L23_1, L24_1, L25_1, L26_1, L27_1, L28_1)
        if L19_1 then
          L22_1 = L19_1.Sources
          if L22_1 ~= nil then
            L22_1 = L19_1.Sources
            L23_1 = type
            L24_1 = L22_1
            L23_1 = L23_1(L24_1)
            if L23_1 == "userdata" then
              L23_1 = type
              L24_1 = L22_1.TableExtend
              L23_1 = L23_1(L24_1)
              if L23_1 == "function" then
                L24_1 = L22_1
                L23_1 = L22_1.TableExtend
                L23_1 = L23_1(L24_1)
                L22_1 = L23_1
              end
            end
          end
        end
        if L20_1 ~= nil and L20_1 ~= "" then
          L22_1 = A0_1.DictCouldBeCachedPakIndexs
          L22_1[L20_1] = true
        end
      end
      L15_1 = _UPVALUE4_
      L16_1 = "[LitePackageModule] CalcCouldBeCachedPaks total count:"
      L17_1 = tostring
      L18_1 = L14_1
      L17_1 = L17_1(L18_1)
      L16_1 = L16_1 .. L17_1
      L15_1(L16_1)
    else
      L13_1 = _UPVALUE2_
      L14_1 = "[LitePackageModule] CalcCouldBeCachedPaks failed, errorCode:"
      L15_1 = tostring
      L16_1 = L11_1
      L15_1 = L15_1(L16_1)
      L14_1 = L14_1 .. L15_1
      L13_1(L14_1)
    end
  end
end

-- Original source =?, lines 1778-1807.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:BeforeCheckAndStartPakRecombinePakCached]
LitePackageModule.BeforeCheckAndStartPakRecombinePakCached = function(A0_1)
  local L1_1
  L1_1 = true
  return L1_1
end

-- Original source =?, lines 1809-1836.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:GetPakPreProcessImaxcurrency]
LitePackageModule.GetPakPreProcessImaxcurrency = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = 0
  L2_1 = Get
  L3_1 = _UPVALUE1_.GetWorld
  L3_1, L4_1 = L3_1()
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_.PLATFORM_IOS
  if L2_1 then
    L2_1 = GetDeviceLevelByQcc
    L3_1 = "level6"
    L2_1 = L2_1(L3_1)
    L1_1 = L2_1
  else
    L2_1 = _UPVALUE1_.PLATFORM_ANDROID
    if L2_1 then
      L2_1 = GetDeviceLevelByQcc
      L3_1 = "level6"
      L2_1 = L2_1(L3_1)
      L1_1 = L2_1
      if L1_1 == 0 then
        L2_1 = GetDeviceLevelByQcc
        L3_1 = "level6_regex"
        L2_1 = L2_1(L3_1)
        L1_1 = L2_1
        L2_1 = _UPVALUE2_
        L3_1 = "[LiteDownloadManager] GetLitePackCustomModuleByTriggleModule APMLevel level6_regex:"
        L4_1 = L1_1
        L2_1(L3_1, L4_1)
      end
    else
      L1_1 = 4
    end
  end
  L2_1 = 0
  L3_1 = _UPVALUE3_
  if L1_1 <= L3_1 then
    L2_1 = 1
    L3_1 = _UPVALUE2_
    L4_1 = "[LitePackageModule] GetPakPreProcessImaxcurrency APMLevel < PAK_PREPROCESS_InMaxConcurrency_DEVICE_LEVEL imaxcurrency set 1"
    L3_1(L4_1)
  end
  L3_1 = _UPVALUE1_.PLATFORM_IOS
  if L3_1 then
    L2_1 = 2
    L3_1 = _UPVALUE2_
    L4_1 = "[LitePackageModule] GetPakPreProcessImaxcurrency PLATFORM_IOS imaxcurrency set 1"
    L3_1(L4_1)
  end
  return L2_1
end

-- Original source =?, lines 1838-1880.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:StartBeforeLoginPakCached]
LitePackageModule.StartBeforeLoginPakCached = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
  L1_1 = string
  L1_1 = L1_1.format
  L2_1 = "HASBEEN_DO_PAKCACHED_PROCESS_%s"
  L3_1 = A0_1.nowVersion
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = Facade
  L2_1 = L2_1.ConfigManager
  L3_1 = L2_1
  L2_1 = L2_1.GetBoolean
  L4_1 = L1_1
  L5_1 = false
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  if L2_1 == false then
    L3_1 = os
    L3_1 = L3_1.time
    L3_1 = L3_1()
    A0_1.pakcachedtime = L3_1
    L3_1 = _UPVALUE1_
    L4_1 = L3_1
    L3_1 = L3_1.GetPufferSavedPath
    L3_1 = L3_1(L4_1)
    L4_1 = _UPVALUE1_
    L5_1 = L4_1
    L4_1 = L4_1.GetCombineCachedPath
    L4_1 = L4_1(L5_1)
    L5_1 = L3_1
    L6_1 = "/"
    L7_1 = L4_1
    L5_1 = L5_1 .. L6_1 .. L7_1
    L6_1 = _UPVALUE1_
    L7_1 = L6_1
    L6_1 = L6_1.GetCombineCachFileName
    L6_1 = L6_1(L7_1)
    L7_1 = L3_1
    L8_1 = "/"
    L9_1 = L6_1
    L7_1 = L7_1 .. L8_1 .. L9_1
    L8_1 = _UPVALUE2_
    L9_1 = "[LitePackageModule] BeforeCheckAndStartPakRecombinePakCached cahedJsonDir:"
    L10_1 = tostring
    L11_1 = L7_1
    L10_1 = L10_1(L11_1)
    L9_1 = L9_1 .. L10_1
    L8_1(L9_1)
    L9_1 = A0_1
    L8_1 = A0_1.GetPakPreProcessImaxcurrency
    L8_1 = L8_1(L9_1)
    L9_1 = 0
    L10_1 = IsBuildRegionCN
    L10_1 = L10_1()
    if L10_1 then
      L9_1 = 0
    end
    L10_1 = _UPVALUE1_
    L11_1 = L10_1
    L10_1 = L10_1.PreprocessPaksCachedAsync
    L12_1 = L3_1
    L13_1 = L5_1
    L14_1 = L7_1
    L15_1 = L9_1
    L16_1 = 63
    L17_1 = L8_1
    L10_1 = L10_1(L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1)
    if L10_1 ~= nil then
      L11_1 = L10_1.OnPreprocessProgress
      L12_1 = L11_1
      L11_1 = L11_1.Add
      L13_1 = A0_1.OnBeforeloginPakCachProcess
      L14_1 = A0_1
      L11_1(L12_1, L13_1, L14_1)
      L11_1 = L10_1.OnPreprocessComplete
      L12_1 = L11_1
      L11_1 = L11_1.Add
      L13_1 = A0_1.OnBeforeloginPakCachResult
      L14_1 = A0_1
      L11_1(L12_1, L13_1, L14_1)
    else
      L11_1 = Facade
      L11_1 = L11_1.ConfigManager
      L12_1 = L11_1
      L11_1 = L11_1.SetBoolean
      L13_1 = L1_1
      L14_1 = true
      L11_1(L12_1, L13_1, L14_1)
      A0_1.AsyncBefologinCachedFinished = true
    end
  else
    A0_1.AsyncBefologinCachedFinished = true
  end
  L3_1 = A0_1.AsyncBefologinCachedFinished
  if L3_1 == true then
    L3_1 = _UPVALUE2_
    L4_1 = "[LitePackageModule] BeforeCheckAndStartPakRecombinePakCached has been finished BeforeloginPakCach."
    L3_1(L4_1)
    L4_1 = A0_1
    L3_1 = A0_1.CheckToBeginAllPakCombine
    L3_1(L4_1)
  end
end

-- Original source =?, lines 1882-1909.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:OnBeforeloginPakCachProcess]
LitePackageModule.OnBeforeloginPakCachProcess = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1, A6_1)
  local L7_1, L8_1, L9_1, L10_1, L11_1
  L7_1 = string
  L7_1 = L7_1.format
  L8_1 = "[LitePackageModule] OnBeforeloginPakCachProcess ErrCode:%s OutputDir:%s"
  L9_1 = tostring
  L10_1 = A1_1
  L9_1 = L9_1(L10_1)
  L10_1 = A5_1
  L7_1 = L7_1(L8_1, L9_1, L10_1)
  L8_1 = _UPVALUE1_
  L9_1 = L7_1
  L8_1(L9_1)
  if A1_1 == 0 then
    L8_1 = string
    L8_1 = L8_1.match
    L9_1 = A5_1
    L10_1 = "([^/]+)$"
    L8_1 = L8_1(L9_1, L10_1)
    L9_1 = _UPVALUE1_
    L10_1 = "[LitePackageModule] OnBeforeloginPakCachProcess cachedPakName:"
    L11_1 = L8_1
    L10_1 = L10_1 .. L11_1
    L9_1(L10_1)
    if L8_1 ~= nil then
      L9_1 = _UPVALUE2_
      L10_1 = L9_1
      L9_1 = L9_1.AddCachedSuccessPak
      L11_1 = L8_1
      L9_1(L10_1, L11_1)
    end
  end
end

-- Original source =?, lines 1911-1926.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:OnBeforeloginPakCachResult]
LitePackageModule.OnBeforeloginPakCachResult = function(A0_1, A1_1, A2_1, A3_1, A4_1)
  local L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L5_1 = string
  L5_1 = L5_1.format
  L6_1 = "[LitePackageModule] OnBeforeloginPakCachResult ErrCode:%s OutputDir:%s"
  L7_1 = tostring
  L8_1 = A1_1
  L7_1 = L7_1(L8_1)
  L8_1 = A3_1
  L5_1 = L5_1(L6_1, L7_1, L8_1)
  L6_1 = _UPVALUE1_
  L7_1 = L5_1
  L6_1(L7_1)
  L6_1 = os
  L6_1 = L6_1.time
  L6_1 = L6_1()
  L7_1 = os
  L7_1 = L7_1.difftime
  L8_1 = L6_1
  L9_1 = A0_1.pakcachedtime
  L7_1 = L7_1(L8_1, L9_1)
  L8_1 = _UPVALUE1_
  L9_1 = "[LitePackageModule] OnBeforeloginPakCachResult! diffSeconds:"
  L10_1 = tostring
  L11_1 = L7_1
  L10_1 = L10_1(L11_1)
  L9_1 = L9_1 .. L10_1
  L8_1(L9_1)
  L8_1 = string
  L8_1 = L8_1.format
  L9_1 = "HASBEEN_DO_PAKCACHED_PROCESS_%s"
  L10_1 = A0_1.nowVersion
  L8_1 = L8_1(L9_1, L10_1)
  L9_1 = Facade
  L9_1 = L9_1.ConfigManager
  L10_1 = L9_1
  L9_1 = L9_1.SetBoolean
  L11_1 = L8_1
  L12_1 = true
  L9_1(L10_1, L11_1, L12_1)
  A0_1.AsyncBefologinCachedFinished = true
  L10_1 = A0_1
  L9_1 = A0_1.CheckToBeginAllPakCombine
  L9_1(L10_1)
  L10_1 = A0_1
  L9_1 = A0_1.StartDLCPakCacehed
  L9_1(L10_1)
end

-- Original source =?, lines 1928-1959.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:StartDLCPakCacehed]
LitePackageModule.StartDLCPakCacehed = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
  L1_1 = string
  L1_1 = L1_1.format
  L2_1 = "HASBEEN_DO_DLC_PAK_CHECKED_%s"
  L3_1 = A0_1.nowVersion
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = Facade
  L2_1 = L2_1.ConfigManager
  L3_1 = L2_1
  L2_1 = L2_1.GetBoolean
  L4_1 = L1_1
  L5_1 = false
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  L3_1 = string
  L3_1 = L3_1.format
  L4_1 = "DLC_PAK_PREPROCESS_COUNT_%s"
  L5_1 = A0_1.nowVersion
  L3_1 = L3_1(L4_1, L5_1)
  L4_1 = Facade
  L4_1 = L4_1.ConfigManager
  L5_1 = L4_1
  L4_1 = L4_1.GetNumber
  L6_1 = L3_1
  L7_1 = 0
  L4_1 = L4_1(L5_1, L6_1, L7_1)
  if L2_1 ~= false then
    L5_1 = _UPVALUE1_
    if not (L4_1 < L5_1) then
      goto lbl_94
    end
  end
  L4_1 = L4_1 + 1
  L5_1 = Facade
  L5_1 = L5_1.ConfigManager
  L6_1 = L5_1
  L5_1 = L5_1.SetNumber
  L7_1 = L3_1
  L8_1 = L4_1
  L5_1(L6_1, L7_1, L8_1)
  L5_1 = os
  L5_1 = L5_1.time
  L5_1 = L5_1()
  A0_1.dlcPakcachedtime = L5_1
  L5_1 = _UPVALUE2_
  L6_1 = L5_1
  L5_1 = L5_1.GetPufferSavedPath
  L5_1 = L5_1(L6_1)
  L6_1 = _UPVALUE2_
  L7_1 = L6_1
  L6_1 = L6_1.GetCombineCachedPath
  L6_1 = L6_1(L7_1)
  L7_1 = L5_1
  L8_1 = "/"
  L9_1 = L6_1
  L7_1 = L7_1 .. L8_1 .. L9_1
  L8_1 = _UPVALUE2_
  L9_1 = L8_1
  L8_1 = L8_1.GetCombineCachFileName
  L8_1 = L8_1(L9_1)
  L9_1 = L5_1
  L10_1 = "/"
  L11_1 = L8_1
  L9_1 = L9_1 .. L10_1 .. L11_1
  L10_1 = _UPVALUE3_
  L11_1 = "[LitePackageModule] StartDLCPakCacehed cahedJsonDir:"
  L12_1 = tostring
  L13_1 = L9_1
  L12_1 = L12_1(L13_1)
  L11_1 = L11_1 .. L12_1
  L10_1(L11_1)
  L11_1 = A0_1
  L10_1 = A0_1.GetPakPreProcessImaxcurrency
  L10_1 = L10_1(L11_1)
  L11_1 = _UPVALUE2_
  L12_1 = L11_1
  L11_1 = L11_1.PreprocessPaksCachedAsync
  L13_1 = L5_1
  L14_1 = L7_1
  L15_1 = L9_1
  L16_1 = 0
  L17_1 = 192
  L18_1 = L10_1
  L11_1 = L11_1(L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1)
  A0_1.dlcPakWorker = L11_1
  L11_1 = A0_1.dlcPakWorker
  if L11_1 ~= nil then
    L11_1 = A0_1.dlcPakWorker
    L11_1 = L11_1.OnPreprocessProgress
    L12_1 = L11_1
    L11_1 = L11_1.Add
    L13_1 = A0_1.OnDLCPakCachPreprocessProcess
    L14_1 = A0_1
    L11_1(L12_1, L13_1, L14_1)
    L11_1 = A0_1.dlcPakWorker
    L11_1 = L11_1.OnPreprocessComplete
    L12_1 = L11_1
    L11_1 = L11_1.Add
    L13_1 = A0_1.OnDLCPakCachPreprocessResult
    L14_1 = A0_1
    L11_1(L12_1, L13_1, L14_1)
  else
    L11_1 = _UPVALUE3_
    L12_1 = "[LitePackageModule] StartDLCPakCacehed self.dlcPakWorker == nil"
    L11_1(L12_1)
  end
  ::lbl_94::
end

-- Original source =?, lines 1961-1972.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:OnDLCPakCachPreprocessProcess]
LitePackageModule.OnDLCPakCachPreprocessProcess = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1, A6_1)
  local L7_1, L8_1, L9_1, L10_1, L11_1
  L7_1 = string
  L7_1 = L7_1.format
  L8_1 = "[LitePackageModule] OnDLCPakCachPreprocessProcess ErrCode:%s OutputDir:%s"
  L9_1 = tostring
  L10_1 = A1_1
  L9_1 = L9_1(L10_1)
  L10_1 = A5_1
  L7_1 = L7_1(L8_1, L9_1, L10_1)
  L8_1 = _UPVALUE1_
  L9_1 = L7_1
  L8_1(L9_1)
  if A1_1 == 0 then
    L8_1 = string
    L8_1 = L8_1.match
    L9_1 = A5_1
    L10_1 = "([^/]+)$"
    L8_1 = L8_1(L9_1, L10_1)
    L9_1 = _UPVALUE1_
    L10_1 = "[LitePackageModule] OnDLCPakCachPreprocessProcess cachedPakName:"
    L11_1 = L8_1
    L10_1 = L10_1 .. L11_1
    L9_1(L10_1)
    if L8_1 ~= nil then
      L9_1 = _UPVALUE2_
      L10_1 = L9_1
      L9_1 = L9_1.AddCachedSuccessPak
      L11_1 = L8_1
      L9_1(L10_1, L11_1)
    end
  end
end

-- Original source =?, lines 1974-1987.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:OnDLCPakCachPreprocessResult]
LitePackageModule.OnDLCPakCachPreprocessResult = function(A0_1, A1_1, A2_1, A3_1, A4_1)
  local L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L5_1 = string
  L5_1 = L5_1.format
  L6_1 = "[LitePackageModule] OnDLCPakCachPreprocessResult ErrCode:%s OutputDir:%s"
  L7_1 = tostring
  L8_1 = A1_1
  L7_1 = L7_1(L8_1)
  L8_1 = A3_1
  L5_1 = L5_1(L6_1, L7_1, L8_1)
  L6_1 = _UPVALUE1_
  L7_1 = L5_1
  L6_1(L7_1)
  L6_1 = os
  L6_1 = L6_1.time
  L6_1 = L6_1()
  L7_1 = os
  L7_1 = L7_1.difftime
  L8_1 = L6_1
  L9_1 = A0_1.dlcPakcachedtime
  L7_1 = L7_1(L8_1, L9_1)
  L8_1 = _UPVALUE1_
  L9_1 = "[LitePackageModule] OnDLCPakCachPreprocessResult! diffSeconds:"
  L10_1 = tostring
  L11_1 = L7_1
  L10_1 = L10_1(L11_1)
  L9_1 = L9_1 .. L10_1
  L8_1(L9_1)
  L8_1 = string
  L8_1 = L8_1.format
  L9_1 = "HASBEEN_DO_DLC_PAK_CHECKED_%s"
  L10_1 = A0_1.nowVersion
  L8_1 = L8_1(L9_1, L10_1)
  L9_1 = Facade
  L9_1 = L9_1.ConfigManager
  L10_1 = L9_1
  L9_1 = L9_1.SetBoolean
  L11_1 = L8_1
  L12_1 = true
  L9_1(L10_1, L11_1, L12_1)
  L9_1 = string
  L9_1 = L9_1.format
  L10_1 = "DLC_PAK_PREPROCESS_COUNT_%s"
  L11_1 = A0_1.nowVersion
  L9_1 = L9_1(L10_1, L11_1)
  L10_1 = Facade
  L10_1 = L10_1.ConfigManager
  L11_1 = L10_1
  L10_1 = L10_1.SetNumber
  L12_1 = L9_1
  L13_1 = _UPVALUE2_
  L10_1(L11_1, L12_1, L13_1)
  A0_1.dlcPakWorker = nil
end

-- Original source =?, lines 1989-2025.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:CheckAndDeletePreProcesDLCPak]
LitePackageModule.CheckAndDeletePreProcesDLCPak = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
  L1_1 = PLATFORM_IOS
  if L1_1 then
    L1_1 = _UPVALUE1_
    L2_1 = "[LitePackageModule] CheckAndDeletePreProcesDLCPak IOS"
    L1_1(L2_1)
    L1_1 = string
    L1_1 = L1_1.format
    L2_1 = "HASBEEN_CHECK_AND_DELETE_PRECACHEDPAK_%s"
    L3_1 = A0_1.nowVersion
    L1_1 = L1_1(L2_1, L3_1)
    L2_1 = Facade
    L2_1 = L2_1.ConfigManager
    L3_1 = L2_1
    L2_1 = L2_1.GetBoolean
    L4_1 = L1_1
    L5_1 = false
    L2_1 = L2_1(L3_1, L4_1, L5_1)
    if L2_1 == true then
      L3_1 = _UPVALUE1_
      L4_1 = "[LitePackageModule] CheckAndDeletePreProcesDLCPak IOS has been process, return"
      L3_1(L4_1)
      return
    end
    L3_1 = Facade
    L3_1 = L3_1.ConfigManager
    L4_1 = L3_1
    L3_1 = L3_1.SetBoolean
    L5_1 = L1_1
    L6_1 = true
    L3_1(L4_1, L5_1, L6_1)
    L3_1 = import
    L4_1 = "FlibPakHelper"
    L3_1 = L3_1(L4_1)
    L4_1 = _UPVALUE2_
    L5_1 = L4_1
    L4_1 = L4_1.GetPufferSavedPath
    L4_1 = L4_1(L5_1)
    L5_1 = _UPVALUE2_
    L6_1 = L5_1
    L5_1 = L5_1.GetCombineCachedPath
    L5_1 = L5_1(L6_1)
    L6_1 = L4_1
    L7_1 = "/"
    L8_1 = L5_1
    L6_1 = L6_1 .. L7_1 .. L8_1
    L7_1 = _UPVALUE1_
    L8_1 = "[LitePackageModule] CheckAndDeletePreProcesDLCPak cachedPath:"
    L9_1 = tostring
    L10_1 = L6_1
    L9_1 = L9_1(L10_1)
    L8_1 = L8_1 .. L9_1
    L7_1(L8_1)
    L7_1 = L3_1.ScanPakFilesByPath
    L8_1 = L6_1
    L7_1 = L7_1(L8_1)
    L8_1 = pairs
    L9_1 = L7_1
    L8_1, L9_1, L10_1 = L8_1(L9_1)
    for L11_1, L12_1 in L8_1, L9_1, L10_1 do
      if L12_1 then
        L13_1 = _UPVALUE1_
        L14_1 = "[LitePackageModule] CheckAndDeletePreProcesDLCPak needCheckPakFilePath:"
        L15_1 = L12_1
        L14_1 = L14_1 .. L15_1
        L13_1(L14_1)
        L13_1 = string
        L13_1 = L13_1.match
        L14_1 = L12_1
        L15_1 = "([^/]+)$"
        L13_1 = L13_1(L14_1, L15_1)
        L14_1 = _UPVALUE2_
        L15_1 = L14_1
        L14_1 = L14_1.GetCachedSuccessPak
        L16_1 = L13_1
        L14_1 = L14_1(L15_1, L16_1)
        if L14_1 == false then
          L15_1 = L5_1
          L16_1 = "/"
          L17_1 = L13_1
          L15_1 = L15_1 .. L16_1 .. L17_1
          L16_1 = _UPVALUE2_
          L17_1 = L16_1
          L16_1 = L16_1.DeleteFileByPakName
          L18_1 = L15_1
          L16_1(L17_1, L18_1)
          L16_1 = _UPVALUE1_
          L17_1 = "[LitePackageModule] CheckAndDeletePreProcesDLCPak now need delete deletePakPath:"
          L18_1 = L15_1
          L17_1 = L17_1 .. L18_1
          L16_1(L17_1)
        else
          L15_1 = _UPVALUE1_
          L16_1 = "[LitePackageModule] CheckAndDeletePreProcesDLCPak cached pak is cachedSuccess pakName:"
          L17_1 = L13_1
          L16_1 = L16_1 .. L17_1
          L15_1(L16_1)
        end
      end
    end
  end
end

-- Original source =?, lines 2027-2073.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:ShowPopSelectGameModePop]
LitePackageModule.ShowPopSelectGameModePop = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L1_1 = string
  L1_1 = L1_1.format
  L2_1 = "HASBEEN_POP_TO_SELECT_DOWNLOAD_GAME_MODE_%s"
  L3_1 = A0_1.nowVersion
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = Facade
  L2_1 = L2_1.ConfigManager
  L3_1 = L2_1
  L2_1 = L2_1.GetBoolean
  L4_1 = L1_1
  L5_1 = false
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  if L2_1 == false then
    L3_1 = Facade
    L3_1 = L3_1.ConfigManager
    L4_1 = L3_1
    L3_1 = L3_1.SetBoolean
    L5_1 = L1_1
    L6_1 = true
    L3_1(L4_1, L5_1, L6_1)
    L3_1 = false
    L4_1 = REGION_OVERSEAS
    if L4_1 then
      L3_1 = true
      L5_1 = A0_1
      L4_1 = A0_1.GetModeRecommendation
      L4_1 = L4_1(L5_1)
      if L4_1 == "SOL" then
        L5_1 = Facade
        L5_1 = L5_1.ConfigManager
        L6_1 = L5_1
        L5_1 = L5_1.SetString
        L7_1 = "DOWNLOAD_BEFORELOGIN_GAME_MODE"
        L8_1 = "SOL"
        L5_1(L6_1, L7_1, L8_1)
        L5_1 = Facade
        L5_1 = L5_1.ConfigManager
        L6_1 = L5_1
        L5_1 = L5_1.SetString
        L7_1 = "GAME_MODE_SELECT_RESULT_STYLE"
        L8_1 = "1,3"
        L5_1(L6_1, L7_1, L8_1)
      else
        L5_1 = Facade
        L5_1 = L5_1.ConfigManager
        L6_1 = L5_1
        L5_1 = L5_1.SetString
        L7_1 = "DOWNLOAD_BEFORELOGIN_GAME_MODE"
        L8_1 = "MP"
        L5_1(L6_1, L7_1, L8_1)
        L5_1 = Facade
        L5_1 = L5_1.ConfigManager
        L6_1 = L5_1
        L5_1 = L5_1.SetString
        L7_1 = "GAME_MODE_SELECT_RESULT_STYLE"
        L8_1 = "2,3"
        L5_1(L6_1, L7_1, L8_1)
      end
    else
      L4_1 = Facade
      L4_1 = L4_1.ConfigManager
      L5_1 = L4_1
      L4_1 = L4_1.SetString
      L6_1 = "DOWNLOAD_BEFORELOGIN_GAME_MODE"
      L7_1 = "SOL"
      L4_1(L5_1, L6_1, L7_1)
    end
    L4_1 = _UPVALUE1_
    L5_1 = "[LitePackageModule] CheckAndStartPakRecombine bNeedShowPop:"
    L6_1 = tostring
    L7_1 = L3_1
    L6_1 = L6_1(L7_1)
    L5_1 = L5_1 .. L6_1
    L4_1(L5_1)
    L4_1 = _UPVALUE2_.IsInReview
    L4_1 = L4_1()
    if L4_1 then
      L3_1 = false
    end
    if L3_1 then
      L5_1 = Facade
      L5_1 = L5_1.ConfigManager
      L6_1 = L5_1
      L5_1 = L5_1.SetString
      L7_1 = "GAME_MODE_SELECT_RESULT_STYLE"
      L8_1 = "1,3"
      L5_1(L6_1, L7_1, L8_1)
      L5_1 = Facade
      L5_1 = L5_1.UIManager
      L6_1 = L5_1
      L5_1 = L5_1.AsyncShowUI
      L7_1 = UIName2ID
      L7_1 = L7_1.LiteSelectDownloadPop
      L8_1 = A0_1.OnLiteSelectDownloadPopFinished
      L9_1 = A0_1
      L10_1 = _UPVALUE3_
      L11_1 = _UPVALUE4_
      L5_1(L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
    else
      L5_1 = _UPVALUE5_
      L6_1 = L5_1
      L5_1 = L5_1.ReportDownloadSelectEvent
      L7_1 = 1
      L8_1 = 1
      L9_1 = 1
      L11_1 = A0_1
      L10_1 = A0_1.GetReportDownloadSelectInfo
      L10_1, L11_1 = L10_1(L11_1)
      L5_1(L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
      L5_1 = Facade
      L5_1 = L5_1.ConfigManager
      L6_1 = L5_1
      L5_1 = L5_1.SetString
      L7_1 = "GAME_MODE_SELECT_RESULT_STYLE"
      L8_1 = "1,1"
      L5_1(L6_1, L7_1, L8_1)
      L6_1 = A0_1
      L5_1 = A0_1.CheckAndStartPakRecombineAfterPop
      L5_1(L6_1)
    end
  else
    L4_1 = A0_1
    L3_1 = A0_1.CheckAndStartPakRecombineAfterPop
    L3_1(L4_1)
  end
end

-- Original source =?, lines 2075-2085.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:CheckXIDShowPop]
LitePackageModule.CheckXIDShowPop = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L3_1 = A1_1
  L2_1 = A1_1.sub
  L4_1 = -1
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = {}
  L3_1["1"] = true
  L3_1["3"] = true
  L3_1["5"] = true
  L3_1["7"] = true
  L3_1["9"] = true
  L3_1.b = true
  L3_1.d = true
  L3_1.f = true
  L4_1 = string
  L4_1 = L4_1.lower
  L5_1 = L2_1
  L4_1 = L4_1(L5_1)
  L2_1 = L4_1
  L4_1 = L3_1[L2_1]
  if L4_1 then
    L4_1 = true
    return L4_1
  else
    L4_1 = false
    return L4_1
  end
end

-- Original source =?, lines 2087-2089.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:OnPopSelectPopClose]
LitePackageModule.OnPopSelectPopClose = function(A0_1)
  local L1_1, L2_1
  L2_1 = A0_1
  L1_1 = A0_1.CheckAndStartPakRecombineAfterPop
  L1_1(L2_1)
end

-- Original source =?, lines 2091-2093.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:OnLiteSelectDownloadPopFinished]
LitePackageModule.OnLiteSelectDownloadPopFinished = function(A0_1, ...)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = "[LitePackageModule] OnLiteSelectDownloadPopFinished"
  L1_1(L2_1)
end

-- Original source =?, lines 2095-2103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:GetSpecialPakIndexLoginCombine]
LitePackageModule.GetSpecialPakIndexLoginCombine = function(A0_1)
  local L1_1, L2_1
  L1_1 = IsBuildRegionCN
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = {}
    L2_1 = "pakchunk27"
    L1_1[1] = L2_1
    return L1_1
  else
    L1_1 = {}
    L2_1 = "pakchunk27"
    L1_1[1] = L2_1
    return L1_1
  end
end

-- Original source =?, lines 2105-2278.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:UpdatePakRecombinePaks]
LitePackageModule.UpdatePakRecombinePaks = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1
  L1_1 = _ENV
  L2_1 = "[LitePackageModule] UpdatePakRecombinePaks."
  L1_1(L2_1)
  L1_1 = _UPVALUE1_
  L2_1 = L1_1
  L1_1 = L1_1.GetPakNamesByModuleName
  L3_1 = A0_1.ModuleKey
  L4_1 = true
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1.dictNowVersionBeforeLoginPaks = L1_1
  L1_1 = A0_1.dictNowVersionBeforeLoginPaks
  if L1_1 ~= nil then
    L1_1 = A0_1.dictNowVersionBeforeLoginPaks
    L1_1 = #L1_1
    if not (L1_1 <= 0) then
      goto lbl_21
    end
  end
  L1_1 = _ENV
  L2_1 = "self.dictNowVersionBeforeLoginPaks == 0"
  L1_1(L2_1)
  do return end
  ::lbl_21::
  L1_1 = {}
  A0_1.beforeLoginExistPaks = L1_1
  L1_1 = {}
  A0_1.CombinePakWithPatchPakPathAsyncQueue = L1_1
  L1_1 = _UPVALUE2_.IsShipping
  L1_1 = L1_1()
  L2_1 = _UPVALUE3_
  L3_1 = L2_1
  L2_1 = L2_1.GetSavedPath
  L4_1 = L1_1
  L5_1 = "Puffer"
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  L3_1 = {}
  L4_1 = _UPVALUE1_
  L5_1 = L4_1
  L4_1 = L4_1.GetLastVersionAllPaks
  L4_1 = L4_1(L5_1)
  A0_1.dictLastVersionAllPaks = L4_1
  L4_1 = {}
  A0_1.quickOldPakIndexAndPakName = L4_1
  L4_1 = _UPVALUE4_.pairs
  L5_1 = A0_1.dictLastVersionAllPaks
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L10_1 = A0_1
    L9_1 = A0_1.GetPakIndexByPakName
    L11_1 = L8_1
    L9_1 = L9_1(L10_1, L11_1)
    L10_1 = A0_1.quickOldPakIndexAndPakName
    L10_1[L9_1] = L8_1
  end
  L4_1 = A0_1.dictNowVersionBeforeLoginPaks
  if L4_1 ~= nil then
    L4_1 = A0_1.dictNowVersionBeforeLoginPaks
    L4_1 = #L4_1
    if 0 < L4_1 then
      L4_1 = _UPVALUE4_.ipairs
      L5_1 = A0_1.dictNowVersionBeforeLoginPaks
      L4_1, L5_1, L6_1 = L4_1(L5_1)
      for L7_1, L8_1 in L4_1, L5_1, L6_1 do
        L10_1 = A0_1
        L9_1 = A0_1.GetPakIndexByPakName
        L11_1 = L8_1
        L9_1 = L9_1(L10_1, L11_1)
        L10_1 = _UPVALUE4_.pairs
        L11_1 = A0_1.dictLastVersionAllPaks
        L10_1, L11_1, L12_1 = L10_1(L11_1)
        for L13_1, L14_1 in L10_1, L11_1, L12_1 do
          L16_1 = A0_1
          L15_1 = A0_1.GetPakIndexByPakName
          L17_1 = L14_1
          L15_1 = L15_1(L16_1, L17_1)
          if L9_1 == L15_1 then
            L16_1 = L2_1
            L17_1 = "/"
            L18_1 = L14_1
            L16_1 = L16_1 .. L17_1 .. L18_1
            L17_1 = _UPVALUE5_.Ext_FileExists
            L18_1 = L16_1
            L17_1 = L17_1(L18_1)
            if L17_1 then
              L18_1 = _UPVALUE1_
              L19_1 = L18_1
              L18_1 = L18_1.GetPakCombinedCount
              L20_1 = L14_1
              L18_1 = L18_1(L19_1, L20_1)
              if L18_1 < 2 then
                L19_1 = L3_1[L14_1]
                if L19_1 ~= true then
                  L19_1 = _UPVALUE4_.table
                  L19_1 = L19_1.insert
                  L20_1 = A0_1.beforeLoginExistPaks
                  L21_1 = L14_1
                  L19_1(L20_1, L21_1)
                  L3_1[L14_1] = true
                  L19_1 = _ENV
                  L20_1 = "[LitePackageModule] UpdatePakRecombinePaks exists old pakname:"
                  L21_1 = L14_1
                  L20_1 = L20_1 .. L21_1
                  L19_1(L20_1)
                end
                break
              end
              L19_1 = _UPVALUE1_
              L20_1 = L19_1
              L19_1 = L19_1.DeleteFileByPakName
              L21_1 = L16_1
              L19_1(L20_1, L21_1)
              L19_1 = _ENV
              L20_1 = "[LitePackageModule] UpdatePakRecombinePaks exists old pakname but counter > 1:"
              L21_1 = L14_1
              L20_1 = L20_1 .. L21_1
              L19_1(L20_1)
              break
            end
            break
          end
        end
      end
    end
  end
  L5_1 = A0_1
  L4_1 = A0_1.GetSpecialPakIndexLoginCombine
  L4_1 = L4_1(L5_1)
  if L4_1 ~= nil then
    L5_1 = #L4_1
    if 0 < L5_1 then
      L5_1 = _UPVALUE4_.pairs
      L6_1 = L4_1
      L5_1, L6_1, L7_1 = L5_1(L6_1)
      for L8_1, L9_1 in L5_1, L6_1, L7_1 do
        L10_1 = A0_1.quickOldPakIndexAndPakName
        L10_1 = L10_1[L9_1]
        if L10_1 ~= nil then
          L11_1 = L2_1
          L12_1 = "/"
          L13_1 = L10_1
          L11_1 = L11_1 .. L12_1 .. L13_1
          L12_1 = _UPVALUE5_.Ext_FileExists
          L13_1 = L11_1
          L12_1 = L12_1(L13_1)
          if L12_1 then
            L13_1 = L3_1[L10_1]
            if L13_1 ~= true then
              L13_1 = _UPVALUE4_.table
              L13_1 = L13_1.insert
              L14_1 = A0_1.beforeLoginExistPaks
              L15_1 = L10_1
              L13_1(L14_1, L15_1)
              L3_1[L10_1] = true
              L13_1 = _UPVALUE6_
              L14_1 = "[LitePackageModule] UpdatePakRecombinePaks Set Special Pak, exists old pakname:"
              L15_1 = L10_1
              L14_1 = L14_1 .. L15_1
              L13_1(L14_1)
            end
          end
        end
      end
    end
  end
  L5_1 = _UPVALUE1_
  L6_1 = L5_1
  L5_1 = L5_1.GetAllCombineMainfestPaks
  L5_1 = L5_1(L6_1)
  A0_1.dickCombineMainfestPaks = L5_1
  L5_1 = {}
  A0_1.quickPatchMainfestPak = L5_1
  L5_1 = A0_1.dickCombineMainfestPaks
  if L5_1 ~= nil then
    L5_1 = A0_1.dickCombineMainfestPaks
    L5_1 = #L5_1
    if 0 < L5_1 then
      L5_1 = _UPVALUE4_.ipairs
      L6_1 = A0_1.dickCombineMainfestPaks
      L5_1, L6_1, L7_1 = L5_1(L6_1)
      for L8_1, L9_1 in L5_1, L6_1, L7_1 do
        L11_1 = A0_1
        L10_1 = A0_1.GetPakIndexByPakName
        L12_1 = L9_1
        L10_1 = L10_1(L11_1, L12_1)
        L11_1 = A0_1.quickPatchMainfestPak
        L11_1[L10_1] = L9_1
        L11_1 = _UPVALUE6_
        L12_1 = "[LitePackageModule] UpdatePakRecombinePaks add to quickPatchMainfestPak pakName:"
        L13_1 = L9_1
        L12_1 = L12_1 .. L13_1
        L11_1(L12_1)
      end
    end
  end
  L5_1 = _UPVALUE1_
  L6_1 = L5_1
  L5_1 = L5_1.GetAllCombineCachedMainfestPaks
  L5_1 = L5_1(L6_1)
  A0_1.allCachedMainfestPaks = L5_1
  L5_1 = {}
  A0_1.quickCachedMainfestPak = L5_1
  L5_1 = A0_1.allCachedMainfestPaks
  if L5_1 ~= nil then
    L5_1 = A0_1.allCachedMainfestPaks
    L5_1 = #L5_1
    if 0 < L5_1 then
      L5_1 = _UPVALUE4_.ipairs
      L6_1 = A0_1.allCachedMainfestPaks
      L5_1, L6_1, L7_1 = L5_1(L6_1)
      for L8_1, L9_1 in L5_1, L6_1, L7_1 do
        L11_1 = A0_1
        L10_1 = A0_1.GetPakIndexByPakName
        L12_1 = L9_1
        L10_1 = L10_1(L11_1, L12_1)
        L11_1 = A0_1.quickCachedMainfestPak
        L11_1[L10_1] = L9_1
        L11_1 = _UPVALUE6_
        L12_1 = "[LitePackageModule] UpdatePakRecombinePaks add to quickCachedMainfestPak pakName:"
        L13_1 = L9_1
        L12_1 = L12_1 .. L13_1
        L11_1(L12_1)
      end
    end
  end
  L5_1 = _UPVALUE2_.IsShipping
  L5_1 = L5_1()
  L6_1 = _UPVALUE3_
  L7_1 = L6_1
  L6_1 = L6_1.GetSavedPath
  L8_1 = L5_1
  L9_1 = "Puffer"
  L6_1 = L6_1(L7_1, L8_1, L9_1)
  L7_1 = {}
  A0_1.needCombineToDownlaodPak = L7_1
  L7_1 = {}
  A0_1.downloadToCombineQueue = L7_1
  L7_1 = {}
  A0_1.needCombineToDownlaodPakIndexs = L7_1
  A0_1.nowCombineCount = 0
  A0_1.maxCombineCount = 0
  L7_1 = _UPVALUE4_.pairs
  L8_1 = A0_1.beforeLoginExistPaks
  L7_1, L8_1, L9_1 = L7_1(L8_1)
  for L10_1, L11_1 in L7_1, L8_1, L9_1 do
    L13_1 = A0_1
    L12_1 = A0_1.GetPakIndexByPakName
    L14_1 = L11_1
    L12_1 = L12_1(L13_1, L14_1)
    L13_1 = A0_1.quickPatchMainfestPak
    L13_1 = L13_1[L12_1]
    L14_1 = A0_1.quickCachedMainfestPak
    L14_1 = L14_1[L12_1]
    L15_1 = false
    if L13_1 == nil and L14_1 == nil then
      L16_1 = _UPVALUE6_
      L17_1 = "[LitePackageModule] UpdatePakRecombinePaks has no patch and cached pak, pakName:"
      L18_1 = L11_1
      L17_1 = L17_1 .. L18_1
      L16_1(L17_1)
    elseif L13_1 == nil and L14_1 ~= nil then
      L16_1 = _UPVALUE6_
      L17_1 = "[LitePackageModule] UpdatePakRecombinePaks has only cached pak, pakName:"
      L18_1 = L11_1
      L17_1 = L17_1 .. L18_1
      L16_1(L17_1)
      L16_1 = A0_1.combinePath
      L17_1 = "/cached/"
      L18_1 = L14_1
      L16_1 = L16_1 .. L17_1 .. L18_1
      L17_1 = _UPVALUE1_
      L18_1 = L17_1
      L17_1 = L17_1.CheckFileIsInPuffer
      L19_1 = L16_1
      L17_1 = L17_1(L18_1, L19_1)
      L18_1 = _ENV
      L19_1 = "[LitePackageModule] UpdatePakRecombinePaks need download pakname:"
      L20_1 = L16_1
      L21_1 = ", InPuffer:"
      L22_1 = _UPVALUE4_.tostring
      L23_1 = L17_1
      L22_1 = L22_1(L23_1)
      L19_1 = L19_1 .. L20_1 .. L21_1 .. L22_1
      L18_1(L19_1)
      if L17_1 then
        L18_1 = _UPVALUE4_.table
        L18_1 = L18_1.insert
        L19_1 = A0_1.needCombineToDownlaodPak
        L20_1 = L14_1
        L18_1(L19_1, L20_1)
        L18_1 = _UPVALUE4_.table
        L18_1 = L18_1.insert
        L19_1 = A0_1.downloadToCombineQueue
        L20_1 = L14_1
        L18_1(L19_1, L20_1)
        L18_1 = A0_1.needCombineToDownlaodPakIndexs
        L18_1[L12_1] = true
        L15_1 = true
      end
    elseif L13_1 ~= nil and L14_1 == nil then
      L16_1 = _UPVALUE6_
      L17_1 = "[LitePackageModule] UpdatePakRecombinePaks has only patch pak, pakName:"
      L18_1 = L11_1
      L17_1 = L17_1 .. L18_1
      L16_1(L17_1)
      L16_1 = A0_1.combinePath
      L17_1 = "/patch/"
      L18_1 = L13_1
      L16_1 = L16_1 .. L17_1 .. L18_1
      L17_1 = _UPVALUE1_
      L18_1 = L17_1
      L17_1 = L17_1.CheckFileIsInPuffer
      L19_1 = L16_1
      L17_1 = L17_1(L18_1, L19_1)
      L18_1 = _ENV
      L19_1 = "[LitePackageModule] UpdatePakRecombinePaks need download pakname:"
      L20_1 = L16_1
      L21_1 = ", InPuffer:"
      L22_1 = _UPVALUE4_.tostring
      L23_1 = L17_1
      L22_1 = L22_1(L23_1)
      L19_1 = L19_1 .. L20_1 .. L21_1 .. L22_1
      L18_1(L19_1)
      if L17_1 then
        L18_1 = _UPVALUE4_.table
        L18_1 = L18_1.insert
        L19_1 = A0_1.needCombineToDownlaodPak
        L20_1 = L13_1
        L18_1(L19_1, L20_1)
        L18_1 = _UPVALUE4_.table
        L18_1 = L18_1.insert
        L19_1 = A0_1.downloadToCombineQueue
        L20_1 = L13_1
        L18_1(L19_1, L20_1)
        L18_1 = A0_1.needCombineToDownlaodPakIndexs
        L18_1[L12_1] = true
        L15_1 = true
      end
    else
      L16_1 = _UPVALUE6_
      L17_1 = "[LitePackageModule] UpdatePakRecombinePaks has patch and cached pak, pakName:"
      L18_1 = L11_1
      L17_1 = L17_1 .. L18_1
      L16_1(L17_1)
      L16_1 = A0_1.combinePath
      L17_1 = "/patch/"
      L18_1 = L13_1
      L16_1 = L16_1 .. L17_1 .. L18_1
      L17_1 = _UPVALUE1_
      L18_1 = L17_1
      L17_1 = L17_1.CheckFileIsInPuffer
      L19_1 = L16_1
      L17_1 = L17_1(L18_1, L19_1)
      L18_1 = _ENV
      L19_1 = "[LitePackageModule] UpdatePakRecombinePaks need download pakname:"
      L20_1 = L16_1
      L21_1 = ", InPuffer:"
      L22_1 = _UPVALUE4_.tostring
      L23_1 = L17_1
      L22_1 = L22_1(L23_1)
      L19_1 = L19_1 .. L20_1 .. L21_1 .. L22_1
      L18_1(L19_1)
      if L17_1 then
        L18_1 = _UPVALUE4_.table
        L18_1 = L18_1.insert
        L19_1 = A0_1.needCombineToDownlaodPak
        L20_1 = L13_1
        L18_1(L19_1, L20_1)
        L18_1 = _UPVALUE4_.table
        L18_1 = L18_1.insert
        L19_1 = A0_1.downloadToCombineQueue
        L20_1 = L13_1
        L18_1(L19_1, L20_1)
        L18_1 = A0_1.needCombineToDownlaodPakIndexs
        L18_1[L12_1] = true
        L15_1 = true
      end
      L18_1 = A0_1.combinePath
      L19_1 = "/cached/"
      L20_1 = L14_1
      L18_1 = L18_1 .. L19_1 .. L20_1
      L19_1 = _UPVALUE1_
      L20_1 = L19_1
      L19_1 = L19_1.CheckFileIsInPuffer
      L21_1 = L18_1
      L19_1 = L19_1(L20_1, L21_1)
      L20_1 = _ENV
      L21_1 = "[LitePackageModule] UpdatePakRecombinePaks need download pakname:"
      L22_1 = L18_1
      L23_1 = ", InPuffer:"
      L24_1 = _UPVALUE4_.tostring
      L25_1 = L19_1
      L24_1 = L24_1(L25_1)
      L21_1 = L21_1 .. L22_1 .. L23_1 .. L24_1
      L20_1(L21_1)
      if L19_1 then
        L20_1 = _UPVALUE4_.table
        L20_1 = L20_1.insert
        L21_1 = A0_1.needCombineToDownlaodPak
        L22_1 = L14_1
        L20_1(L21_1, L22_1)
        L20_1 = _UPVALUE4_.table
        L20_1 = L20_1.insert
        L21_1 = A0_1.downloadToCombineQueue
        L22_1 = L14_1
        L20_1(L21_1, L22_1)
        L20_1 = A0_1.needCombineToDownlaodPakIndexs
        L20_1[L12_1] = true
        L15_1 = true
      end
    end
    if L15_1 == true then
      L16_1 = A0_1.maxCombineCount
      L16_1 = L16_1 + 1
      A0_1.maxCombineCount = L16_1
    end
  end
  L7_1 = _UPVALUE1_
  L8_1 = L7_1
  L7_1 = L7_1.GetNextLoginToSetCombinedPaks
  L7_1 = L7_1(L8_1)
  A0_1.combinedPakNames = L7_1
  L7_1 = A0_1.combinedPakNames
  if L7_1 == nil then
    L7_1 = {}
    A0_1.combinedPakNames = L7_1
  end
  L8_1 = A0_1
  L7_1 = A0_1.CheckSpaceAndNetState
  L7_1(L8_1)
end

-- Original source =?, lines 2280-2296.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:CheckUpdateSpaceEnough]
LitePackageModule.CheckUpdateSpaceEnough = function(A0_1, A1_1)
  local L2_1
  L2_1 = true
  return L2_1
end

-- Original source =?, lines 2298-2391.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:CheckSpaceAndNetState]
LitePackageModule.CheckSpaceAndNetState = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.GetNetworkState
  L1_1 = L1_1(L2_1)
  L2_1 = false
  L4_1 = A0_1
  L3_1 = A0_1.GetCurrentDownloadBeginTotalSize
  L3_1 = L3_1(L4_1)
  L5_1 = A0_1
  L4_1 = A0_1.GetCurrentDownloadedNowSize
  L4_1 = L4_1(L5_1)
  if L3_1 <= L4_1 then
    L4_1 = L3_1 - 1000
  end
  L5_1 = L3_1 - L4_1
  L6_1 = _UPVALUE1_
  L5_1 = L5_1 / L6_1
  L6_1 = ""
  L7_1 = _UPVALUE2_.Module
  L7_1 = L7_1.LitePackage
  L7_1 = L7_1.Config
  L7_1 = L7_1.Loc
  L7_1 = L7_1.BeforeLogin_Download_Update_Confirm
  L8_1 = _UPVALUE2_.Module
  L8_1 = L8_1.LitePackage
  L8_1 = L8_1.Config
  L8_1 = L8_1.Loc
  L8_1 = L8_1.BeforeLogin_Download_Failed_QuitGame
  L10_1 = A0_1
  L9_1 = A0_1.CheckUpdateSpaceEnough
  L11_1 = 0
  L9_1 = L9_1(L10_1, L11_1)
  if L9_1 == false then
    A0_1.spaceGBNotEough = true
    L2_1 = true
    L10_1 = _UPVALUE2_.Module
    L10_1 = L10_1.LitePackage
    L10_1 = L10_1.Config
    L10_1 = L10_1.Loc
    L6_1 = L10_1.LITE_DOWNLOAD_CHECK_SPACE_NOT_ENOUGH
    L10_1 = _UPVALUE2_.Module
    L10_1 = L10_1.LitePackage
    L10_1 = L10_1.Config
    L10_1 = L10_1.Loc
    L7_1 = L10_1.LITE_SELECT_POP_OK
  else
    A0_1.spaceGBNotEough = false
  end
  if L1_1 == 2 or L2_1 == true then
    L10_1 = A0_1.spaceGBNotEough
    if L10_1 ~= true then
      L10_1 = _UPVALUE3_
      if L5_1 > L10_1 then
        L2_1 = true
        L10_1 = _UPVALUE2_.string
        L10_1 = L10_1.format
        L11_1 = _UPVALUE2_.Module
        L11_1 = L11_1.LitePackage
        L11_1 = L11_1.Config
        L11_1 = L11_1.Loc
        L11_1 = L11_1.BeforeLogin_Download_Update_Not_Wifi
        L12_1 = _UPVALUE2_.tostring
        L13_1 = L5_1
        L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1 = L12_1(L13_1)
        L10_1 = L10_1(L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1)
        L6_1 = L10_1
      end
    end
    if L2_1 then
      L10_1 = _UPVALUE4_.IsInReview
      L10_1 = L10_1()
      
      function L11_1()
        local L0_2, L1_2, L2_2, L3_2, L4_2
        L0_2 = A0_1.spaceGBNotEough
        if L0_2 ~= true then
          A0_1.hasBeenPopNetTips = true
          L0_2 = A0_1.downloadToCombineQueue
          L0_2 = #L0_2
          if L0_2 <= 0 then
            L0_2 = A0_1
            L1_2 = L0_2
            L0_2 = L0_2.UpdateBeforeLoginDLC
            L0_2(L1_2)
          else
            L0_2 = A0_1
            L1_2 = L0_2
            L0_2 = L0_2.DownloadAndCombinePak
            L0_2(L1_2)
          end
          L0_2 = _UPVALUE1_
          L1_2 = "[LitePackageModule] CheckSpaceAndNetState beigin DownloadAndCombinePak."
          L0_2(L1_2)
        else
          L0_2 = _UPVALUE2_.PLATFORM_IOS
          if L0_2 then
            L0_2 = _UPVALUE3_
            if L0_2 then
              L0_2 = _UPVALUE4_.ExecuteConsoleCommand
              L1_2 = _UPVALUE2_.GetGameInstance
              L1_2 = L1_2()
              L2_2 = "GPAudio.GMTestCrash"
              L0_2(L1_2, L2_2)
            end
          else
            L0_2 = _UPVALUE4_.QuitGame
            L1_2 = _UPVALUE2_.GetGameInstance
            L1_2 = L1_2()
            L2_2 = nil
            L3_2 = _UPVALUE5_.Quit
            L4_2 = false
            L0_2(L1_2, L2_2, L3_2, L4_2)
          end
          L0_2 = _UPVALUE1_
          L1_2 = "[LitePackageModule] CheckSpaceAndNetState space not enough."
          L0_2(L1_2)
        end
      end
      
      function L12_1()
        local L0_2, L1_2, L2_2, L3_2, L4_2
        L0_2 = _UPVALUE0_
        L1_2 = "[LitePackageModule] CheckSpaceAndNetState QuitGame."
        L0_2(L1_2)
        L0_2 = _UPVALUE1_.PLATFORM_IOS
        if L0_2 then
          L0_2 = _UPVALUE2_
          if L0_2 then
            L0_2 = _UPVALUE3_.ExecuteConsoleCommand
            L1_2 = _UPVALUE1_.GetGameInstance
            L1_2 = L1_2()
            L2_2 = "GPAudio.GMTestCrash"
            L0_2(L1_2, L2_2)
          end
        else
          L0_2 = _UPVALUE3_.QuitGame
          L1_2 = _UPVALUE1_.GetGameInstance
          L1_2 = L1_2()
          L2_2 = nil
          L3_2 = _UPVALUE4_.Quit
          L4_2 = false
          L0_2(L1_2, L2_2, L3_2, L4_2)
        end
      end
      
      L13_1 = false
      L14_1 = _UPVALUE2_.PLATFORM_IOS
      if L14_1 then
        if L10_1 == false then
          L13_1 = true
        end
      else
        L14_1 = A0_1.spaceGBNotEough
        if L14_1 == true then
          L13_1 = true
        end
      end
      L14_1 = _UPVALUE2_.Module
      L14_1 = L14_1.GCloudSDK
      L15_1 = L14_1
      L14_1 = L14_1.ShowCommonTip
      L16_1 = L6_1
      L17_1 = L7_1
      L18_1 = L8_1
      L19_1 = L13_1
      L20_1 = L11_1
      L21_1 = L12_1
      L22_1 = nil
      L23_1 = false
      L14_1(L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1)
    else
      L10_1 = A0_1.downloadToCombineQueue
      L10_1 = #L10_1
      if L10_1 <= 0 then
        L11_1 = A0_1
        L10_1 = A0_1.UpdateBeforeLoginDLC
        L10_1(L11_1)
      else
        L11_1 = A0_1
        L10_1 = A0_1.DownloadAndCombinePak
        L10_1(L11_1)
      end
    end
  else
    L10_1 = A0_1.downloadToCombineQueue
    L10_1 = #L10_1
    if L10_1 <= 0 then
      L11_1 = A0_1
      L10_1 = A0_1.UpdateBeforeLoginDLC
      L10_1(L11_1)
    else
      L11_1 = A0_1
      L10_1 = A0_1.DownloadAndCombinePak
      L10_1(L11_1)
    end
  end
end

-- Original source =?, lines 2393-2469.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:DownloadAndCombinePak]
LitePackageModule.DownloadAndCombinePak = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  A0_1.bNeedUpdateBeforeLoginDLC = true
  L1_1 = A0_1.nowDonwloadCombinePakPath
  if L1_1 ~= nil then
    L2_1 = A0_1
    L1_1 = A0_1.CombinePakWithPatchPakPathAsync
    L3_1 = A0_1.nowDonwloadCombinePakPath
    L1_1(L2_1, L3_1)
    A0_1.nowDonwloadCombinePakPath = nil
  end
  L1_1 = A0_1.downloadToCombineQueue
  if L1_1 ~= nil then
    L1_1 = A0_1.downloadToCombineQueue
    L1_1 = #L1_1
    if 0 < L1_1 then
      L1_1 = A0_1.downloadToCombineQueue
      L1_1 = L1_1[1]
      L3_1 = A0_1
      L2_1 = A0_1.GetPakIndexByPakName
      L4_1 = L1_1
      L2_1 = L2_1(L3_1, L4_1)
      L3_1 = nil
      L4_1 = 0
      L5_1 = -1
      L6_1 = 2
      L7_1 = A0_1.downloadToCombineQueue
      L7_1 = #L7_1
      L8_1 = 1
      for L9_1 = L6_1, L7_1, L8_1 do
        L10_1 = A0_1.downloadToCombineQueue
        L10_1 = L10_1[L9_1]
        L12_1 = A0_1
        L11_1 = A0_1.GetPakIndexByPakName
        L13_1 = L10_1
        L11_1 = L11_1(L12_1, L13_1)
        if L11_1 == L2_1 then
          L5_1 = L9_1
          L3_1 = L10_1
          L12_1 = _ENV
          L13_1 = "[LitePackageModule] DownloadAndCombinePak has anatherPakName: "
          L14_1 = L3_1
          L13_1 = L13_1 .. L14_1
          L12_1(L13_1)
        end
      end
      L6_1 = {}
      L7_1 = _UPVALUE1_.string
      L7_1 = L7_1.find
      L8_1 = L1_1
      L9_1 = "patch"
      L7_1 = L7_1(L8_1, L9_1)
      if L7_1 then
        L7_1 = A0_1.combinePath
        L8_1 = "/patch/"
        L9_1 = L1_1
        L7_1 = L7_1 .. L8_1 .. L9_1
        L8_1 = _UPVALUE1_.table
        L8_1 = L8_1.insert
        L9_1 = L6_1
        L10_1 = L7_1
        L8_1(L9_1, L10_1)
        if L3_1 ~= nil then
          L8_1 = A0_1.combinePath
          L9_1 = "/cached/"
          L10_1 = L3_1
          L8_1 = L8_1 .. L9_1 .. L10_1
          L9_1 = _UPVALUE1_.table
          L9_1 = L9_1.insert
          L10_1 = L6_1
          L11_1 = L8_1
          L9_1(L10_1, L11_1)
        end
      else
        L7_1 = A0_1.combinePath
        L8_1 = "/cached/"
        L9_1 = L1_1
        L7_1 = L7_1 .. L8_1 .. L9_1
        L8_1 = _UPVALUE1_.table
        L8_1 = L8_1.insert
        L9_1 = L6_1
        L10_1 = L7_1
        L8_1(L9_1, L10_1)
        if L3_1 ~= nil then
          L8_1 = A0_1.combinePath
          L9_1 = "/patch/"
          L10_1 = L3_1
          L8_1 = L8_1 .. L9_1 .. L10_1
          L9_1 = _UPVALUE1_.table
          L9_1 = L9_1.insert
          L10_1 = L6_1
          L11_1 = L8_1
          L9_1(L10_1, L11_1)
        end
      end
      L7_1 = _UPVALUE1_.string
      L7_1 = L7_1.format
      L8_1 = "RuntimeUpdateCombinePakKey%s"
      L9_1 = _UPVALUE1_.tostring
      L10_1 = A0_1.downloadToCombineQueue
      L10_1 = #L10_1
      L9_1, L10_1, L11_1, L12_1, L13_1, L14_1 = L9_1(L10_1)
      L7_1 = L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1)
      A0_1.UpdateCombinePakKey = L7_1
      L7_1 = _UPVALUE2_
      L8_1 = L7_1
      L7_1 = L7_1.RegisterRuntimeMultiModule
      L9_1 = A0_1.UpdateCombinePakKey
      L10_1 = L6_1
      L11_1 = true
      L7_1(L8_1, L9_1, L10_1, L11_1)
      L7_1 = _UPVALUE3_
      L8_1 = "[LitePackageModule] DownloadAndCombinePak DownloadByModuleName:"
      L9_1 = L1_1
      L8_1 = L8_1 .. L9_1
      L7_1(L8_1)
      L7_1 = A0_1.UpdateCombinePakKey
      A0_1.nowdownloadModule = L7_1
      L7_1 = _UPVALUE2_
      L8_1 = L7_1
      L7_1 = L7_1.DownloadByModuleName
      L9_1 = A0_1.UpdateCombinePakKey
      L10_1 = false
      L7_1(L8_1, L9_1, L10_1)
      A0_1.bNeedUpdateBeforeLoginDLC = false
      A0_1.nowDonwloadCombinePakPath = L1_1
      if 1 < L5_1 then
        L7_1 = A0_1.downloadToCombineQueue
        L7_1 = #L7_1
        if L5_1 <= L7_1 then
          L7_1 = _UPVALUE1_.table
          L7_1 = L7_1.remove
          L8_1 = A0_1.downloadToCombineQueue
          L9_1 = L5_1
          L7_1(L8_1, L9_1)
        end
      end
      L7_1 = _UPVALUE1_.table
      L7_1 = L7_1.remove
      L8_1 = A0_1.downloadToCombineQueue
      L9_1 = 1
      L7_1(L8_1, L9_1)
    end
  end
  L1_1 = A0_1.nowCombineOutPak
  if L1_1 == nil then
    L1_1 = A0_1.nowDonwloadCombinePakPath
    if L1_1 == nil then
      L2_1 = A0_1
      L1_1 = A0_1.UpdateBeforeLoginDLC
      L1_1(L2_1)
    end
  end
end

-- Original source =?, lines 2471-2556.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:CombinePakWithPatchPakPathAsync]
LitePackageModule.CombinePakWithPatchPakPathAsync = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1
  L2_1 = _ENV
  L3_1 = "[LitePackageModule] CombinePakWithPatchPakPathAsync:"
  L4_1 = A1_1
  L3_1 = L3_1 .. L4_1
  L2_1(L3_1)
  L2_1 = _UPVALUE1_.IsShipping
  L2_1 = L2_1()
  L3_1 = _UPVALUE2_
  L4_1 = L3_1
  L3_1 = L3_1.GetSavedPath
  L5_1 = L2_1
  L6_1 = "Puffer"
  L3_1 = L3_1(L4_1, L5_1, L6_1)
  L5_1 = A0_1
  L4_1 = A0_1.GetPakIndexByPakName
  L6_1 = A1_1
  L4_1 = L4_1(L5_1, L6_1)
  L5_1 = _UPVALUE3_.pairs
  L6_1 = A0_1.beforeLoginExistPaks
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L11_1 = A0_1
    L10_1 = A0_1.GetPakIndexByPakName
    L12_1 = L9_1
    L10_1 = L10_1(L11_1, L12_1)
    if L10_1 == L4_1 then
      L11_1 = ""
      L12_1 = ""
      L13_1 = _UPVALUE3_.string
      L13_1 = L13_1.find
      L14_1 = A1_1
      L15_1 = "patch"
      L13_1 = L13_1(L14_1, L15_1)
      if L13_1 then
        L11_1 = A1_1
        L13_1 = A0_1.quickCachedMainfestPak
        L13_1 = L13_1[L10_1]
        if L13_1 ~= nil then
          L12_1 = L13_1
        end
      else
        L12_1 = A1_1
        L13_1 = A0_1.quickPatchMainfestPak
        L13_1 = L13_1[L10_1]
        if L13_1 ~= nil then
          L11_1 = L13_1
        end
      end
      L13_1 = _UPVALUE3_.string
      L13_1 = L13_1.format
      L14_1 = "[LitePackageModule] CombinePakWithPatchPakPathAsync patchPakName:%s cachedPakName:%s"
      L15_1 = L11_1
      L16_1 = L12_1
      L13_1 = L13_1(L14_1, L15_1, L16_1)
      L14_1 = _UPVALUE4_
      L15_1 = L13_1
      L14_1(L15_1)
      L14_1 = L3_1
      L15_1 = "/"
      L16_1 = L9_1
      L14_1 = L14_1 .. L15_1 .. L16_1
      L15_1 = ""
      L16_1 = ""
      if L11_1 ~= "" then
        L17_1 = L3_1
        L18_1 = "/"
        L19_1 = A0_1.combinePath
        L20_1 = "/patch/"
        L21_1 = L11_1
        L15_1 = L17_1 .. L18_1 .. L19_1 .. L20_1 .. L21_1
      end
      if L12_1 ~= "" then
        L17_1 = L3_1
        L18_1 = "/"
        L19_1 = A0_1.combinePath
        L20_1 = "/cached/"
        L21_1 = L12_1
        L16_1 = L17_1 .. L18_1 .. L19_1 .. L20_1 .. L21_1
      end
      L17_1 = _UPVALUE5_.Ext_FileExists
      L18_1 = L14_1
      L17_1 = L17_1(L18_1)
      L18_1 = _UPVALUE5_.Ext_FileExists
      L19_1 = L15_1
      L18_1 = L18_1(L19_1)
      L19_1 = _UPVALUE5_.Ext_FileExists
      L20_1 = L16_1
      L19_1 = L19_1(L20_1)
      L20_1 = _ENV
      L21_1 = "[LitePackageModule] CombinePakWithPatchPakPathAsync bOldExists:"
      L22_1 = _UPVALUE3_.tostring
      L23_1 = L17_1
      L22_1 = L22_1(L23_1)
      L21_1 = L21_1 .. L22_1
      L20_1(L21_1)
      L20_1 = _ENV
      L21_1 = "[LitePackageModule] CombinePakWithPatchPakPathAsync bPatchExists:"
      L22_1 = _UPVALUE3_.tostring
      L23_1 = L18_1
      L22_1 = L22_1(L23_1)
      L21_1 = L21_1 .. L22_1
      L20_1(L21_1)
      L20_1 = _ENV
      L21_1 = "[LitePackageModule] CombinePakWithPatchPakPathAsync bCachedExists:"
      L22_1 = _UPVALUE3_.tostring
      L23_1 = L19_1
      L22_1 = L22_1(L23_1)
      L21_1 = L21_1 .. L22_1
      L20_1(L21_1)
      if L17_1 == true and (L18_1 == true or L19_1 == true) then
        L20_1 = _UPVALUE6_
        L21_1 = L20_1
        L20_1 = L20_1.GetAllPakNames
        L20_1 = L20_1(L21_1)
        L21_1 = ""
        L22_1 = ""
        if L20_1 ~= nil then
          L23_1 = #L20_1
          if 0 < L23_1 then
            L23_1 = _UPVALUE3_.pairs
            L24_1 = L20_1
            L23_1, L24_1, L25_1 = L23_1(L24_1)
            for L26_1, L27_1 in L23_1, L24_1, L25_1 do
              L29_1 = A0_1
              L28_1 = A0_1.GetPakIndexByPakName
              L30_1 = L27_1
              L28_1 = L28_1(L29_1, L30_1)
              if L10_1 == L28_1 then
                L29_1 = L3_1
                L30_1 = "/"
                L31_1 = L27_1
                L21_1 = L29_1 .. L30_1 .. L31_1
                L22_1 = L27_1
              end
            end
          end
        end
        L23_1 = _ENV
        L24_1 = "[LitePackageModule] CombinePakWithPatchPakPathAsync outPakPath:"
        L25_1 = L21_1
        L24_1 = L24_1 .. L25_1
        L23_1(L24_1)
        L23_1 = {}
        L24_1 = _UPVALUE3_.table
        L24_1 = L24_1.insert
        L25_1 = L23_1
        L26_1 = L14_1
        L24_1(L25_1, L26_1)
        L24_1 = _UPVALUE3_.table
        L24_1 = L24_1.insert
        L25_1 = L23_1
        L26_1 = L15_1
        L24_1(L25_1, L26_1)
        L24_1 = _UPVALUE3_.table
        L24_1 = L24_1.insert
        L25_1 = L23_1
        L26_1 = L16_1
        L24_1(L25_1, L26_1)
        L24_1 = _UPVALUE3_.table
        L24_1 = L24_1.insert
        L25_1 = L23_1
        L26_1 = L21_1
        L24_1(L25_1, L26_1)
        L24_1 = _UPVALUE3_.table
        L24_1 = L24_1.insert
        L25_1 = L23_1
        L26_1 = L9_1
        L24_1(L25_1, L26_1)
        L24_1 = _UPVALUE3_.table
        L24_1 = L24_1.insert
        L25_1 = L23_1
        L26_1 = L11_1
        L24_1(L25_1, L26_1)
        L24_1 = _UPVALUE3_.table
        L24_1 = L24_1.insert
        L25_1 = L23_1
        L26_1 = L12_1
        L24_1(L25_1, L26_1)
        L24_1 = _UPVALUE3_.table
        L24_1 = L24_1.insert
        L25_1 = L23_1
        L26_1 = L22_1
        L24_1(L25_1, L26_1)
        L24_1 = _UPVALUE3_.table
        L24_1 = L24_1.insert
        L25_1 = A0_1.CombinePakWithPatchPakPathAsyncQueue
        L26_1 = L23_1
        L24_1(L25_1, L26_1)
      end
      break
    end
  end
  L6_1 = A0_1
  L5_1 = A0_1.CheckCombinePakWithPatchPakQuest
  L5_1(L6_1)
end

-- Original source =?, lines 2558-2610.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:CheckCombinePakWithPatchPakQuest]
LitePackageModule.CheckCombinePakWithPatchPakQuest = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
  L1_1 = A0_1.nowDonwloadCombinePakPath
  L1_1 = L1_1 ~= nil
  L2_1 = A0_1.nowCombineOutPak
  if L2_1 == nil then
    L2_1 = A0_1.CombinePakWithPatchPakPathAsyncQueue
    L2_1 = #L2_1
    if 0 < L2_1 then
      L2_1 = A0_1.CombinePakWithPatchPakPathAsyncQueue
      L2_1 = L2_1[1]
      if L2_1 ~= nil then
        L3_1 = #L2_1
        if 8 <= L3_1 then
          L3_1 = table
          L3_1 = L3_1.remove
          L4_1 = A0_1.CombinePakWithPatchPakPathAsyncQueue
          L5_1 = 1
          L3_1(L4_1, L5_1)
          L3_1 = _UPVALUE1_
          L4_1 = L3_1
          L3_1 = L3_1.GetLastVersionPakCorrectlyMD5
          L5_1 = L2_1[5]
          L3_1 = L3_1(L4_1, L5_1)
          L4_1 = _UPVALUE1_
          L5_1 = L4_1
          L4_1 = L4_1.GetPathPakCorrectlyMD5
          L6_1 = L2_1[6]
          L4_1 = L4_1(L5_1, L6_1)
          L5_1 = _UPVALUE1_
          L6_1 = L5_1
          L5_1 = L5_1.GetCachedPakCorrectlyMD5
          L7_1 = L2_1[7]
          L5_1 = L5_1(L6_1, L7_1)
          L6_1 = _UPVALUE1_
          L7_1 = L6_1
          L6_1 = L6_1.GetPakFileCorrectlyMD5
          L8_1 = L2_1[8]
          L6_1 = L6_1(L7_1, L8_1)
          L7_1 = false
          if L3_1 == nil or L4_1 == nil or L5_1 == nil or L6_1 == nil then
            L7_1 = true
            if L3_1 == nil then
              L3_1 = ""
            end
            if L4_1 == nil then
              L4_1 = ""
            end
            if L5_1 == nil then
              L5_1 = ""
            end
            if L6_1 == nil then
              L6_1 = ""
            end
          end
          L8_1 = _UPVALUE1_
          L9_1 = L8_1
          L8_1 = L8_1.SetPakCombinedCount
          L10_1 = L2_1[5]
          L8_1(L9_1, L10_1)
          L8_1 = _UPVALUE1_
          L9_1 = L8_1
          L8_1 = L8_1.MergePaksAsyncChecked2
          L10_1 = L2_1[1]
          L11_1 = L3_1
          L12_1 = L2_1[2]
          L13_1 = L4_1
          L14_1 = L2_1[3]
          L15_1 = L5_1
          L16_1 = L2_1[4]
          L17_1 = L6_1
          L8_1 = L8_1(L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1)
          L9_1 = L2_1[8]
          A0_1.nowCombineOutPak = L9_1
          if L8_1 ~= nil then
            L9_1 = os
            L9_1 = L9_1.time
            L9_1 = L9_1()
            A0_1.nowMergeBeginTime = L9_1
            L9_1 = _UPVALUE2_
            L10_1 = "[LitePackageModule] CheckCombinePakWithPatchPakQuest: nowCombineOutPak: "
            L11_1 = A0_1.nowCombineOutPak
            L10_1 = L10_1 .. L11_1
            L9_1(L10_1)
            L9_1 = L8_1.OnMergeComplete2
            L10_1 = L9_1
            L9_1 = L9_1.Add
            L11_1 = A0_1.OnCombineResult
            L12_1 = A0_1
            L9_1(L10_1, L11_1, L12_1)
          elseif L1_1 == false then
            L9_1 = _UPVALUE2_
            L10_1 = "[LitePackageModule] CheckCombinePakWithPatchPakQuest: pakWorker is nil!!"
            L9_1(L10_1)
          end
      end
      elseif L1_1 == false then
        L3_1 = _UPVALUE2_
        L4_1 = "[LitePackageModule] CheckCombinePakWithPatchPakQuest: infos error!!"
        L3_1(L4_1)
        L4_1 = A0_1
        L3_1 = A0_1.UpdateBeforeLoginDLC
        L3_1(L4_1)
      end
    elseif L1_1 == false then
      L2_1 = _UPVALUE2_
      L3_1 = "[LitePackageModule] CheckCombinePakWithPatchPakQuest finished!"
      L2_1(L3_1)
      L3_1 = A0_1
      L2_1 = A0_1.UpdateBeforeLoginDLC
      L2_1(L3_1)
    end
  end
end

-- Original source =?, lines 2612-2666.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:OnCombineResult]
LitePackageModule.OnCombineResult = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1, A6_1)
  local L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
  L7_1 = string
  L7_1 = L7_1.format
  L8_1 = "[LitePackageModule] CheckCombinePakWithPatchPakQuest OnCombineResult:ErrCode:%s, OutputPakFile:%s, OutputPakFileMD5:%s"
  L9_1 = tostring
  L10_1 = A1_1
  L9_1 = L9_1(L10_1)
  L10_1 = A5_1
  L11_1 = A6_1
  L7_1 = L7_1(L8_1, L9_1, L10_1, L11_1)
  L8_1 = _UPVALUE1_
  L9_1 = L7_1
  L8_1(L9_1)
  if A1_1 == 0 then
    L8_1 = _UPVALUE2_
    L9_1 = L8_1
    L8_1 = L8_1.GetPakFileCorrectlyMD5
    L10_1 = A0_1.nowCombineOutPak
    L8_1 = L8_1(L9_1, L10_1)
    if L8_1 == A6_1 then
      L9_1 = _UPVALUE2_
      L10_1 = L9_1
      L9_1 = L9_1.AddPakToCombined
      L11_1 = A0_1.nowCombineOutPak
      L9_1(L10_1, L11_1)
      L9_1 = _UPVALUE2_
      L10_1 = L9_1
      L9_1 = L9_1.FlushPakCombined
      L9_1(L10_1)
    end
    L9_1 = string
    L9_1 = L9_1.format
    L10_1 = "[LitePackageModule] CheckCombinePakWithPatchPakQuest correctlyMD5:%s, OutputPakFileMD5:%s"
    L11_1 = L8_1
    L12_1 = A6_1
    L9_1 = L9_1(L10_1, L11_1, L12_1)
    L10_1 = _UPVALUE1_
    L11_1 = L9_1
    L10_1(L11_1)
  end
  L8_1 = string
  L8_1 = L8_1.match
  L9_1 = A2_1
  L10_1 = "([^/]+)$"
  L8_1 = L8_1(L9_1, L10_1)
  L9_1 = _UPVALUE2_
  L10_1 = L9_1
  L9_1 = L9_1.DeleteFileByPakName
  L11_1 = L8_1
  L9_1(L10_1, L11_1)
  if A3_1 ~= nil then
    L9_1 = string
    L9_1 = L9_1.match
    L10_1 = A3_1
    L11_1 = "([^/]+)$"
    L9_1 = L9_1(L10_1, L11_1)
    if L9_1 ~= nil then
      L10_1 = A0_1.combinePath
      L11_1 = "/patch/"
      L12_1 = L9_1
      L10_1 = L10_1 .. L11_1 .. L12_1
      L11_1 = _UPVALUE2_
      L12_1 = L11_1
      L11_1 = L11_1.DeleteFileByPakName
      L13_1 = L10_1
      L11_1(L12_1, L13_1)
    end
    L10_1 = _UPVALUE3_
    L11_1 = "allardwang:-->PatchPakFile: "
    L12_1 = A3_1
    L11_1 = L11_1 .. L12_1
    L10_1(L11_1)
  end
  if A4_1 ~= nil then
    L9_1 = string
    L9_1 = L9_1.match
    L10_1 = A4_1
    L11_1 = "([^/]+)$"
    L9_1 = L9_1(L10_1, L11_1)
    if L9_1 ~= nil then
      L10_1 = A0_1.combinePath
      L11_1 = "/cached/"
      L12_1 = L9_1
      L10_1 = L10_1 .. L11_1 .. L12_1
      L11_1 = _UPVALUE2_
      L12_1 = L11_1
      L11_1 = L11_1.DeleteFileByPakName
      L13_1 = L10_1
      L11_1(L12_1, L13_1)
    end
    L10_1 = _UPVALUE3_
    L11_1 = "allardwang:-->CachedPakFile: "
    L12_1 = A4_1
    L11_1 = L11_1 .. L12_1
    L10_1(L11_1)
  end
  L9_1 = ""
  L10_1 = ""
  L11_1 = os
  L11_1 = L11_1.time
  L11_1 = L11_1()
  L12_1 = A0_1.nowMergeBeginTime
  if L12_1 ~= nil then
    L12_1 = tostring
    L13_1 = A0_1.nowMergeBeginTime
    L12_1 = L12_1(L13_1)
    L9_1 = L12_1
  end
  if L11_1 ~= nil then
    L12_1 = tostring
    L13_1 = L11_1
    L12_1 = L12_1(L13_1)
    L10_1 = L12_1
  end
  L12_1 = _UPVALUE2_
  L13_1 = L12_1
  L12_1 = L12_1.ReportPakMergeEvent
  L14_1 = 0
  L15_1 = A1_1
  L16_1 = A0_1.nowCombineOutPak
  L17_1 = A6_1
  L18_1 = L9_1
  L19_1 = L10_1
  L20_1 = ""
  L12_1(L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1)
  A0_1.nowCombineOutPak = nil
  L13_1 = A0_1
  L12_1 = A0_1.CheckCombinePakWithPatchPakQuest
  L12_1(L13_1)
  L12_1 = A0_1.nowCombineCount
  L12_1 = L12_1 + 1
  A0_1.nowCombineCount = L12_1
end

-- Original source =?, lines 2668-2716.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:CombinePakWithPatchPakPath]
LitePackageModule.CombinePakWithPatchPakPath = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1
  L2_1 = _ENV
  L3_1 = "[LitePackageModule] CombinePakWithPatchPakPath:"
  L4_1 = A1_1
  L3_1 = L3_1 .. L4_1
  L2_1(L3_1)
  L2_1 = _UPVALUE1_.IsShipping
  L2_1 = L2_1()
  L3_1 = _UPVALUE2_
  L4_1 = L3_1
  L3_1 = L3_1.GetSavedPath
  L5_1 = L2_1
  L6_1 = "Puffer"
  L3_1 = L3_1(L4_1, L5_1, L6_1)
  L5_1 = A0_1
  L4_1 = A0_1.GetPakIndexByPakName
  L6_1 = A1_1
  L4_1 = L4_1(L5_1, L6_1)
  L5_1 = _UPVALUE3_.pairs
  L6_1 = A0_1.beforeLoginExistPaks
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L11_1 = A0_1
    L10_1 = A0_1.GetPakIndexByPakName
    L12_1 = L9_1
    L10_1 = L10_1(L11_1, L12_1)
    if L10_1 == L4_1 then
      L11_1 = _ENV
      L12_1 = "[LitePackageModule] CombinePakWithPatchPakPath pakIndex:"
      L13_1 = _UPVALUE3_.tostring
      L14_1 = L10_1
      L13_1 = L13_1(L14_1)
      L12_1 = L12_1 .. L13_1
      L11_1(L12_1)
      L11_1 = L3_1
      L12_1 = "/"
      L13_1 = L9_1
      L11_1 = L11_1 .. L12_1 .. L13_1
      L12_1 = L3_1
      L13_1 = "/"
      L14_1 = A0_1.combinePath
      L15_1 = "/"
      L16_1 = A1_1
      L12_1 = L12_1 .. L13_1 .. L14_1 .. L15_1 .. L16_1
      L13_1 = _UPVALUE4_.Ext_FileExists
      L14_1 = L11_1
      L13_1 = L13_1(L14_1)
      L14_1 = _UPVALUE4_.Ext_FileExists
      L15_1 = L12_1
      L14_1 = L14_1(L15_1)
      L15_1 = _ENV
      L16_1 = "[LitePackageModule] CombinePakWithPatchPakPath bExists:"
      L17_1 = _UPVALUE3_.tostring
      L18_1 = L13_1
      L17_1 = L17_1(L18_1)
      L16_1 = L16_1 .. L17_1
      L15_1(L16_1)
      L15_1 = _ENV
      L16_1 = "[LitePackageModule] CombinePakWithPatchPakPath bExistsCombine:"
      L17_1 = _UPVALUE3_.tostring
      L18_1 = L14_1
      L17_1 = L17_1(L18_1)
      L16_1 = L16_1 .. L17_1
      L15_1(L16_1)
      if L13_1 == true and L14_1 == true then
        L15_1 = _ENV
        L16_1 = "[LitePackageModule] CombinePakWithPatchPakPath bExists == true and bExistsCombine == true"
        L15_1(L16_1)
        L15_1 = _UPVALUE5_
        L16_1 = L15_1
        L15_1 = L15_1.GetAllPakNames
        L15_1 = L15_1(L16_1)
        L16_1 = ""
        L17_1 = ""
        if L15_1 ~= nil then
          L18_1 = #L15_1
          if 0 < L18_1 then
            L18_1 = _UPVALUE3_.pairs
            L19_1 = L15_1
            L18_1, L19_1, L20_1 = L18_1(L19_1)
            for L21_1, L22_1 in L18_1, L19_1, L20_1 do
              L24_1 = A0_1
              L23_1 = A0_1.GetPakIndexByPakName
              L25_1 = L22_1
              L23_1 = L23_1(L24_1, L25_1)
              if L10_1 == L23_1 then
                L24_1 = L3_1
                L25_1 = "/"
                L26_1 = L22_1
                L16_1 = L24_1 .. L25_1 .. L26_1
                L17_1 = L22_1
              end
            end
          end
        end
        L18_1 = _ENV
        L19_1 = "[LitePackageModule] CombinePakWithPatchPakPath outPakPath:"
        L20_1 = L16_1
        L19_1 = L19_1 .. L20_1
        L18_1(L19_1)
        L18_1 = _UPVALUE5_
        L19_1 = L18_1
        L18_1 = L18_1.MergePaks
        L20_1 = L11_1
        L21_1 = L12_1
        L22_1 = L16_1
        L23_1 = true
        L18_1 = L18_1(L19_1, L20_1, L21_1, L22_1, L23_1)
        L19_1 = _ENV
        L20_1 = "[LitePackageModule] CombinePakWithPatchPakPath ret:"
        L21_1 = _UPVALUE3_.tostring
        L22_1 = L18_1
        L21_1 = L21_1(L22_1)
        L20_1 = L20_1 .. L21_1
        L19_1(L20_1)
        if L18_1 == 0 then
          L19_1 = _UPVALUE3_.table
          L19_1 = L19_1.insert
          L20_1 = A0_1.combinedPakNames
          L21_1 = L17_1
          L19_1(L20_1, L21_1)
          break
        end
      end
      break
    end
  end
end

-- Original source =?, lines 2723-2726.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:OnStartMatching]
LitePackageModule.OnStartMatching = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = "[LitePackageModule] OnStartMatching MountMapPaks."
  L1_1(L2_1)
end

-- Original source =?, lines 2728-2767.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:UpdatePufferConfig]
LitePackageModule.UpdatePufferConfig = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L1_1 = Facade
  L1_1 = L1_1.ConfigManager
  L2_1 = L1_1
  L1_1 = L1_1.GetString
  L3_1 = A0_1.versionCombineKey
  L4_1 = _UPVALUE1_
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  L2_1 = ""
  L3_1 = ""
  L4_1 = ""
  L5_1 = ""
  L6_1 = _UPVALUE2_
  if L1_1 ~= L6_1 then
    L6_1 = A0_1.localVersion
    L7_1 = _UPVALUE3_
    L8_1 = "[LitePackageModule] UpdatePufferConfig localVersion:"
    L9_1 = tostring
    L10_1 = L6_1
    L9_1 = L9_1(L10_1)
    L8_1 = L8_1 .. L9_1
    L7_1(L8_1)
    if L6_1 ~= "" then
      L7_1 = A0_1.nowVersion
      L8_1 = _UPVALUE3_
      L9_1 = "[LitePackageModule] UpdatePufferConfig nowVersion:"
      L10_1 = tostring
      L11_1 = L7_1
      L10_1 = L10_1(L11_1)
      L9_1 = L9_1 .. L10_1
      L8_1(L9_1)
      if L6_1 ~= L7_1 then
        L8_1 = string
        L8_1 = L8_1.format
        L9_1 = "%s_%s"
        L10_1 = L6_1
        L11_1 = L7_1
        L8_1 = L8_1(L9_1, L10_1, L11_1)
        A0_1.combinePath = L8_1
        L8_1 = _UPVALUE4_
        L9_1 = L8_1
        L8_1 = L8_1.SetCombineInfo
        L10_1 = A0_1.combinePath
        L8_1(L9_1, L10_1)
        L8_1 = string
        L8_1 = L8_1.format
        L9_1 = "%s_%s/patch/manifest.txt"
        L10_1 = L6_1
        L11_1 = L7_1
        L8_1 = L8_1(L9_1, L10_1, L11_1)
        L2_1 = L8_1
        L8_1 = string
        L8_1 = L8_1.format
        L9_1 = "%s_%s/puffer_file_info.df"
        L10_1 = L6_1
        L11_1 = L7_1
        L8_1 = L8_1(L9_1, L10_1, L11_1)
        L3_1 = L8_1
        L8_1 = string
        L8_1 = L8_1.format
        L9_1 = "%s_%s/cached/manifest.txt"
        L10_1 = L6_1
        L11_1 = L7_1
        L8_1 = L8_1(L9_1, L10_1, L11_1)
        L4_1 = L8_1
        L8_1 = string
        L8_1 = L8_1.format
        L9_1 = "%s_%s/cached/cached.dat"
        L10_1 = L6_1
        L11_1 = L7_1
        L8_1 = L8_1(L9_1, L10_1, L11_1)
        L5_1 = L8_1
      end
    end
  end
  A0_1.puffer_config_key = "RuntimeLitePackModuleConfig"
  L6_1 = {}
  L7_1 = "LiteModuleInfo.ini"
  L8_1 = "LiteMultiModuleInfo.ini"
  L9_1 = "puffer_file_info.df"
  L6_1[1] = L7_1
  L6_1[2] = L8_1
  L6_1[3] = L9_1
  if L2_1 ~= "" then
    L7_1 = table
    L7_1 = L7_1.insert
    L8_1 = L6_1
    L9_1 = L2_1
    L7_1(L8_1, L9_1)
    L7_1 = table
    L7_1 = L7_1.insert
    L8_1 = L6_1
    L9_1 = L3_1
    L7_1(L8_1, L9_1)
    L7_1 = table
    L7_1 = L7_1.insert
    L8_1 = L6_1
    L9_1 = L4_1
    L7_1(L8_1, L9_1)
    L7_1 = table
    L7_1 = L7_1.insert
    L8_1 = L6_1
    L9_1 = L5_1
    L7_1(L8_1, L9_1)
  end
  L7_1 = _UPVALUE4_
  L8_1 = L7_1
  L7_1 = L7_1.RegisterRuntimeMultiModule
  L9_1 = A0_1.puffer_config_key
  L10_1 = L6_1
  L11_1 = true
  L7_1(L8_1, L9_1, L10_1, L11_1)
  L7_1 = A0_1.puffer_config_key
  A0_1.nowdownloadModule = L7_1
  L7_1 = _UPVALUE4_
  L8_1 = L7_1
  L7_1 = L7_1.DownloadForceByModuleName
  L9_1 = A0_1.puffer_config_key
  L10_1 = true
  L7_1(L8_1, L9_1, L10_1)
  L7_1 = _UPVALUE5_
  L8_1 = "[LitePackageModule] UpdatePufferConfig."
  L7_1(L8_1)
end

-- Original source =?, lines 2773-3024.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:RegisterRuntimeDownloadModule]
LitePackageModule.RegisterRuntimeDownloadModule = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1
  L3_1 = {}
  L4_1 = REGION_OVERSEAS
  if not L4_1 or not A2_1 then
    A0_1.ModuleKey = "RuntimeBeforeLogin"
    L4_1 = A0_1.ModuleKey
    A0_1.nowdownloadModule = L4_1
    A0_1.haeBeenCalcTotalSize = nil
  end
  L4_1 = false
  L5_1 = _UPVALUE1_
  L6_1 = L5_1
  L5_1 = L5_1.IsSupportLitePackage
  L5_1 = L5_1(L6_1)
  if L5_1 then
    L5_1 = LiteDownloadDataTable
    if not L5_1 then
      L5_1 = Facade
      L5_1 = L5_1.TableManager
      L6_1 = L5_1
      L5_1 = L5_1.GetTable
      L7_1 = "LitePackageDownload"
      L5_1 = L5_1(L6_1, L7_1)
      LiteDownloadDataTable = L5_1
    end
    L5_1 = LiteDownloadDataTable
    if L5_1 then
      L5_1 = pairs
      L6_1 = LiteDownloadDataTable
      L5_1, L6_1, L7_1 = L5_1(L6_1)
      for L8_1, L9_1 in L5_1, L6_1, L7_1 do
        L10_1 = L9_1.TriggerStyle
        if L10_1 == 1 then
          L10_1 = table
          L10_1 = L10_1.insert
          L11_1 = L3_1
          L12_1 = L9_1.ModuleKey
          L10_1(L11_1, L12_1)
          L10_1 = _UPVALUE1_
          L11_1 = L10_1
          L10_1 = L10_1.GetLitePackCustomModulesByTriggleModule
          L12_1 = "BeforeLogin"
          L10_1 = L10_1(L11_1, L12_1)
          if L10_1 ~= nil then
            L11_1 = pairs
            L12_1 = L10_1
            L11_1, L12_1, L13_1 = L11_1(L12_1)
            for L14_1, L15_1 in L11_1, L12_1, L13_1 do
              L16_1 = table
              L16_1 = L16_1.insert
              L17_1 = L3_1
              L18_1 = L15_1
              L16_1(L17_1, L18_1)
              L16_1 = _UPVALUE2_
              L17_1 = "[LitePackageModule] RegisterRuntimeDownloadModule add customModuleName:"
              L18_1 = L15_1
              L16_1(L17_1, L18_1)
            end
          end
          L4_1 = true
        end
      end
    end
    L5_1 = _UPVALUE3_.IsInReview
    L5_1 = L5_1()
    L6_1 = 0
    L7_1 = _UPVALUE4_.Get
    L8_1 = GetWorld
    L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1 = L8_1()
    L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1)
    L7_1 = PLATFORM_IOS
    if L7_1 then
      L7_1 = _UPVALUE4_.GetDeviceLevelByQcc
      L8_1 = "level6"
      L7_1 = L7_1(L8_1)
      L6_1 = L7_1
    else
      L7_1 = PLATFORM_ANDROID
      if L7_1 then
        L7_1 = _UPVALUE4_.GetDeviceLevelByQcc
        L8_1 = "level6"
        L7_1 = L7_1(L8_1)
        L6_1 = L7_1
        if L6_1 == 0 then
          L7_1 = _UPVALUE4_.GetDeviceLevelByQcc
          L8_1 = "level6_regex"
          L7_1 = L7_1(L8_1)
          L6_1 = L7_1
          L7_1 = _UPVALUE2_
          L8_1 = "[LiteDownloadManager] GetLitePackCustomModuleByTriggleModule APMLevel level6_regex:"
          L9_1 = L6_1
          L7_1(L8_1, L9_1)
        end
      else
        L6_1 = 4
      end
    end
    L7_1 = L6_1
    L8_1 = _UPVALUE1_
    L9_1 = L8_1
    L8_1 = L8_1.IsHDDownloadStatus
    L8_1 = L8_1(L9_1)
    L9_1 = 0
    L10_1 = Facade
    L10_1 = L10_1.ConfigManager
    L11_1 = L10_1
    L10_1 = L10_1.GetBoolean
    L12_1 = "LITE_HAS_BEEN_WRITE_HD_FLAG"
    L13_1 = A0_1.nowVersion
    L12_1 = L12_1 .. L13_1
    L13_1 = false
    L10_1 = L10_1(L11_1, L12_1, L13_1)
    L11_1 = Facade
    L11_1 = L11_1.ConfigManager
    L12_1 = L11_1
    L11_1 = L11_1.GetBoolean
    L13_1 = "LITE_HAS_BEEN_DELETE_HD"
    L14_1 = false
    L11_1 = L11_1(L12_1, L13_1, L14_1)
    L12_1 = _UPVALUE1_
    L13_1 = L12_1
    L12_1 = L12_1.GetDeviceFreeSpace
    L12_1 = L12_1(L13_1)
    if L12_1 ~= nil and 0 < L12_1 then
      L13_1 = _UPVALUE5_
      L9_1 = L12_1 / L13_1
    end
    L13_1 = false
    L14_1 = REGION_OVERSEAS
    if L14_1 and A2_1 then
      if L10_1 then
        L14_1 = Facade
        L14_1 = L14_1.ConfigManager
        L15_1 = L14_1
        L14_1 = L14_1.GetBoolean
        L16_1 = "LITE_NEED_UPDATE_HD_FLAG"
        L17_1 = false
        L14_1 = L14_1(L15_1, L16_1, L17_1)
        L13_1 = L14_1
      else
        L14_1 = IsBuildRegionCN
        L14_1 = L14_1()
        if L14_1 then
          L14_1 = _UPVALUE6_
          if L7_1 > L14_1 or L8_1 then
            L13_1 = true
          end
        elseif L8_1 then
          L13_1 = true
        end
        L14_1 = _UPVALUE7_
        L15_1 = IsBuildRegionCN
        L15_1 = L15_1()
        if L15_1 and L13_1 and L8_1 == false then
          L15_1 = _UPVALUE6_
          if L7_1 > L15_1 then
            L14_1 = _UPVALUE8_
          end
        end
        if L13_1 and 0 < L9_1 and L9_1 < L14_1 then
          L13_1 = false
        end
      end
      if L5_1 == true or L11_1 then
        L13_1 = false
      end
    elseif L10_1 == false then
      L14_1 = Facade
      L14_1 = L14_1.ConfigManager
      L15_1 = L14_1
      L14_1 = L14_1.SetBoolean
      L16_1 = "LITE_HAS_BEEN_WRITE_HD_FLAG"
      L17_1 = A0_1.nowVersion
      L16_1 = L16_1 .. L17_1
      L17_1 = true
      L14_1(L15_1, L16_1, L17_1)
      L14_1 = IsBuildRegionCN
      L14_1 = L14_1()
      if L14_1 then
        L14_1 = _UPVALUE6_
        if L7_1 > L14_1 or L8_1 then
          L13_1 = true
        end
      elseif L8_1 then
        L13_1 = true
      end
      L14_1 = _UPVALUE7_
      L15_1 = IsBuildRegionCN
      L15_1 = L15_1()
      if L15_1 and L13_1 and L8_1 == false then
        L15_1 = _UPVALUE6_
        if L7_1 > L15_1 then
          L14_1 = _UPVALUE8_
        end
      end
      if L13_1 and 0 < L9_1 and L9_1 < L14_1 then
        A0_1.nowChangeToLow = true
        L13_1 = false
        L15_1 = _UPVALUE1_
        L16_1 = L15_1
        L15_1 = L15_1.SetHDDownloadFlagStr
        L17_1 = false
        L15_1(L16_1, L17_1)
        L15_1 = _UPVALUE9_
        L16_1 = "[LitePackageModule] DoDownloadBeforeLogin WriteLoginHDFlag spaceGB > 0 and spaceGB < HD_DOWNLOAD_NEED_SPACE, change to HD = false"
        L15_1(L16_1)
      end
      L15_1 = Facade
      L15_1 = L15_1.ConfigManager
      L16_1 = L15_1
      L15_1 = L15_1.SetBoolean
      L17_1 = "LITE_NEED_UPDATE_HD_FLAG"
      L18_1 = L13_1
      L15_1(L16_1, L17_1, L18_1)
      L15_1 = _UPVALUE9_
      L16_1 = "[LitePackageModule] DoDownloadBeforeLogin WriteLoginHDFlag:"
      L17_1 = tostring
      L18_1 = L13_1
      L17_1 = L17_1(L18_1)
      L16_1 = L16_1 .. L17_1
      L15_1(L16_1)
    else
      L14_1 = Facade
      L14_1 = L14_1.ConfigManager
      L15_1 = L14_1
      L14_1 = L14_1.GetBoolean
      L16_1 = "LITE_NEED_UPDATE_HD_FLAG"
      L17_1 = false
      L14_1 = L14_1(L15_1, L16_1, L17_1)
      L13_1 = L14_1
      L14_1 = _UPVALUE9_
      L15_1 = "[LitePackageModule] DoDownloadBeforeLogin GetLoginHDFlag:"
      L16_1 = tostring
      L17_1 = L13_1
      L16_1 = L16_1(L17_1)
      L15_1 = L15_1 .. L16_1
      L14_1(L15_1)
    end
    if L5_1 == true or L11_1 then
      L13_1 = false
      L14_1 = _UPVALUE9_
      L15_1 = "[LitePackageModule] DoDownloadBeforeLogin bisInReview or bHasBeenDeleteHD set HD = false"
      L16_1 = tostring
      L17_1 = L13_1
      L16_1 = L16_1(L17_1)
      L15_1 = L15_1 .. L16_1
      L14_1(L15_1)
    end
    if L13_1 then
      L14_1 = table
      L14_1 = L14_1.insert
      L15_1 = L3_1
      L16_1 = "OtherBeforeLoginHD"
      L14_1(L15_1, L16_1)
    end
    L14_1 = Facade
    L14_1 = L14_1.ConfigManager
    L15_1 = L14_1
    L14_1 = L14_1.GetString
    L16_1 = "DOWNLOAD_BEFORELOGIN_GAME_MODE"
    L17_1 = "MP"
    L14_1 = L14_1(L15_1, L16_1, L17_1)
    L15_1 = REGION_OVERSEAS
    L14_1 = A1_1 or L14_1
    if not (L15_1 and A2_1) or not A1_1 then
    end
    L15_1 = IsBuildRegionCN
    L15_1 = L15_1()
    if L15_1 then
      L14_1 = "SOL"
    end
    if L14_1 == "MP" then
      L15_1 = table
      L15_1 = L15_1.insert
      L16_1 = L3_1
      L17_1 = _UPVALUE10_
      L15_1(L16_1, L17_1)
      if L13_1 then
        L15_1 = table
        L15_1 = L15_1.insert
        L16_1 = L3_1
        L17_1 = _UPVALUE11_
        L15_1(L16_1, L17_1)
      end
      L15_1 = _UPVALUE1_
      L16_1 = L15_1
      L15_1 = L15_1.GetLitePackCustomModulesByTriggleModule
      L17_1 = _UPVALUE10_
      L15_1 = L15_1(L16_1, L17_1)
      if L15_1 ~= nil then
        L16_1 = pairs
        L17_1 = L15_1
        L16_1, L17_1, L18_1 = L16_1(L17_1)
        for L19_1, L20_1 in L16_1, L17_1, L18_1 do
          L21_1 = table
          L21_1 = L21_1.insert
          L22_1 = L3_1
          L23_1 = L20_1
          L21_1(L22_1, L23_1)
          L21_1 = _UPVALUE2_
          L22_1 = "[LitePackageModule] RegisterRuntimeDownloadModule MPModuleName add customModuleName:"
          L23_1 = L20_1
          L21_1(L22_1, L23_1)
        end
      end
    else
      L15_1 = table
      L15_1 = L15_1.insert
      L16_1 = L3_1
      L17_1 = _UPVALUE12_
      L15_1(L16_1, L17_1)
      if L13_1 then
        L15_1 = table
        L15_1 = L15_1.insert
        L16_1 = L3_1
        L17_1 = _UPVALUE13_
        L15_1(L16_1, L17_1)
      end
      L15_1 = _UPVALUE1_
      L16_1 = L15_1
      L15_1 = L15_1.GetLitePackCustomModulesByTriggleModule
      L17_1 = _UPVALUE12_
      L15_1 = L15_1(L16_1, L17_1)
      if L15_1 ~= nil then
        L16_1 = pairs
        L17_1 = L15_1
        L16_1, L17_1, L18_1 = L16_1(L17_1)
        for L19_1, L20_1 in L16_1, L17_1, L18_1 do
          L21_1 = table
          L21_1 = L21_1.insert
          L22_1 = L3_1
          L23_1 = L20_1
          L21_1(L22_1, L23_1)
          L21_1 = _UPVALUE2_
          L22_1 = "[LitePackageModule] RegisterRuntimeDownloadModule SOLModuleName add customModuleName:"
          L23_1 = L20_1
          L21_1(L22_1, L23_1)
        end
      end
    end
    L15_1 = _UPVALUE2_
    L16_1 = "[LitePackageModule] DoDownloadBeforeLogin playerSelectGameMode:"
    L17_1 = L14_1
    L15_1(L16_1, L17_1)
    L15_1 = table
    L15_1 = L15_1.insert
    L16_1 = L3_1
    L17_1 = "MapCommon0"
    L15_1(L16_1, L17_1)
    L15_1 = IsBuildRegionCN
    L15_1 = L15_1()
    if not L15_1 then
      L15_1 = _UPVALUE14_.GetLocalizationResModuleName
      L15_1 = L15_1()
      L16_1 = table
      L16_1 = L16_1.insert
      L17_1 = L3_1
      L18_1 = L15_1
      L16_1(L17_1, L18_1)
      L16_1 = _UPVALUE2_
      L17_1 = "[LitePackageModule] try download cur culture localization pak:"
      L18_1 = L15_1
      L16_1(L17_1, L18_1)
      L16_1 = IsBuildRegionGA
      L16_1 = L16_1()
      if L16_1 then
        L16_1 = _UPVALUE15_.GetCurrentAudioCulture
        L16_1 = L16_1()
        L17_1 = _UPVALUE14_.GetLocalizationVoiceModuleName
        L18_1 = L16_1
        L17_1 = L17_1(L18_1)
        L18_1 = table
        L18_1 = L18_1.insert
        L19_1 = L3_1
        L20_1 = L17_1
        L18_1(L19_1, L20_1)
        L18_1 = _UPVALUE2_
        L19_1 = "[LitePackageModule] try download cur voice culture localization pak:"
        L20_1 = L17_1
        L18_1(L19_1, L20_1)
      end
    end
    L15_1 = REGION_OVERSEAS
    if L15_1 and A2_1 then
      return L3_1
    end
    if L4_1 then
      L15_1 = {}
      L16_1 = pairs
      L17_1 = L3_1
      L16_1, L17_1, L18_1 = L16_1(L17_1)
      for L19_1, L20_1 in L16_1, L17_1, L18_1 do
        L21_1 = _UPVALUE1_
        L22_1 = L21_1
        L21_1 = L21_1.GetPakNamesByModuleName
        L23_1 = L20_1
        L24_1 = true
        L21_1 = L21_1(L22_1, L23_1, L24_1)
        if L21_1 ~= nil then
          L22_1 = #L21_1
          if 0 < L22_1 then
            L22_1 = pairs
            L23_1 = L21_1
            L22_1, L23_1, L24_1 = L22_1(L23_1)
            for L25_1, L26_1 in L22_1, L23_1, L24_1 do
              L27_1 = table
              L27_1 = L27_1.contains
              L28_1 = L15_1
              L29_1 = L26_1
              L27_1 = L27_1(L28_1, L29_1)
              if L27_1 == false then
                L28_1 = table
                L28_1 = L28_1.insert
                L29_1 = L15_1
                L30_1 = L26_1
                L28_1(L29_1, L30_1)
              end
            end
          end
        end
      end
      L16_1 = _UPVALUE1_
      L17_1 = L16_1
      L16_1 = L16_1.RegisterRuntimeMultiModule
      L18_1 = A0_1.ModuleKey
      L19_1 = L15_1
      L20_1 = true
      L16_1(L17_1, L18_1, L19_1, L20_1)
      A0_1.AllDownloadBeforeloginFiles = L15_1
    end
  else
    L4_1 = false
  end
  return L4_1
end

-- Original source =?, lines 3027-3035.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:DoDownloadBeforeLogin]
LitePackageModule.DoDownloadBeforeLogin = function(A0_1, ...)
  local L1_1, L2_1, L3_1, L4_1
  L2_1 = A0_1
  L1_1 = A0_1.RegisterRuntimeDownloadModule
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L2_1 = _ENV
    L3_1 = L2_1
    L2_1 = L2_1.CheckModuleAsync
    L4_1 = A0_1.ModuleKey
    L2_1(L3_1, L4_1)
  else
    L3_1 = A0_1
    L2_1 = A0_1.FinishPufferUpdateStep
    L4_1 = true
    L2_1(L3_1, L4_1)
  end
end

-- Original source =?, lines 3037-3048.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:_afterCheckAndNeedDownload]
LitePackageModule.afterCheckAndNeedDownload = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L1_1 = A0_1.ModuleKey
  A0_1.nowdownloadModule = L1_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.DownloadByModuleName
  L3_1 = A0_1.ModuleKey
  L4_1 = false
  L1_1(L2_1, L3_1, L4_1)
  L2_1 = A0_1
  L1_1 = A0_1.UpdateLoadingTips
  L3_1 = _UPVALUE1_.showStr
  L1_1(L2_1, L3_1)
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.ReportDLCUpdateEvent
  L3_1 = A0_1.recordTotalSize
  L4_1 = A0_1.recordNowSize
  L5_1 = A0_1.recordPercent
  L6_1 = A0_1.recordTimeStart
  L7_1 = ""
  L8_1 = ""
  L9_1 = ""
  L10_1 = 0
  L11_1 = -1
  L12_1 = ""
  L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1)
  L1_1 = _UPVALUE2_
  L2_1 = "[LitePackageModule] _afterCheckAndNeedDownload DoDownloadBeforeLogin."
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.GCloudSDK
  L2_1 = L1_1
  L1_1 = L1_1.PreCompileAllPSOOnDownloading
  L1_1(L2_1)
end

-- Original source =?, lines 3050-3127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:DownloadManagerNtfModuleCheckResult]
LitePackageModule.DownloadManagerNtfModuleCheckResult = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1)
  local L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
  L6_1 = A0_1.ModuleKey
  if A1_1 ~= L6_1 then
    return
  end
  L6_1 = _ENV
  L7_1 = L6_1
  L6_1 = L6_1.SetBGDEnabled
  L8_1 = true
  L6_1(L7_1, L8_1)
  if 0 < A5_1 then
    L6_1 = _UPVALUE1_.string
    L6_1 = L6_1.format
    L7_1 = _UPVALUE1_.Module
    L7_1 = L7_1.LitePackage
    L7_1 = L7_1.Config
    L7_1 = L7_1.Loc
    L7_1 = L7_1.BeforeLogin_Download_Failed
    L8_1 = _UPVALUE1_.tostring
    L9_1 = A5_1
    L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1 = L8_1(L9_1)
    L6_1 = L6_1(L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1)
    L7_1 = _UPVALUE1_.Module
    L7_1 = L7_1.LitePackage
    L7_1 = L7_1.Config
    L7_1 = L7_1.Loc
    L7_1 = L7_1.BeforeLogin_Download_Failed_Retry
    L8_1 = _UPVALUE1_.Module
    L8_1 = L8_1.LitePackage
    L8_1 = L8_1.Config
    L8_1 = L8_1.Loc
    L8_1 = L8_1.BeforeLogin_Download_Failed_QuitGame
    L10_1 = A0_1
    L9_1 = A0_1.ShowUpdateFinishFailWindow
    L11_1 = L6_1
    L12_1 = L7_1
    L13_1 = L8_1
    L9_1(L10_1, L11_1, L12_1, L13_1)
    return
  end
  if A2_1 then
    L7_1 = A0_1
    L6_1 = A0_1.UpdatePercentFloat
    L8_1 = 100
    L6_1(L7_1, L8_1)
    L7_1 = A0_1
    L6_1 = A0_1.FinishPufferUpdateStep
    L8_1 = true
    L6_1(L7_1, L8_1)
  else
    A0_1.needRecord = 1
    L6_1 = _UPVALUE1_.os
    L6_1 = L6_1.date
    L7_1 = "%Y-%m-%d %H:%M:%S"
    L6_1 = L6_1(L7_1)
    A0_1.recordTimeStart = L6_1
    A0_1.recordTimeEnd = L6_1
    A0_1.reportSpeedTimeStart = L6_1
    L7_1 = _UPVALUE1_.os
    L7_1 = L7_1.time
    L7_1 = L7_1()
    A0_1.reportSpeedTimeStamp = L7_1
    A0_1.recordTotalSize = A4_1
    A0_1.recordNowSize = A3_1
    A0_1.reportSizeStart = A3_1
    L7_1 = _UPVALUE1_.math
    L7_1 = L7_1.floor
    L8_1 = A3_1 / A4_1
    L8_1 = L8_1 * 100
    L7_1 = L7_1(L8_1)
    A0_1.recordPercent = L7_1
    L7_1 = _ENV
    L8_1 = L7_1
    L7_1 = L7_1.GetNetworkState
    L7_1 = L7_1(L8_1)
    if L7_1 == 1 then
      L8_1 = _UPVALUE2_.IsInReview
      L8_1 = L8_1()
      L9_1 = A4_1 - A3_1
      L10_1 = _UPVALUE3_
      L9_1 = L9_1 / L10_1
      if L8_1 then
        L10_1 = _UPVALUE1_.string
        L10_1 = L10_1.format
        L11_1 = _UPVALUE1_.Module
        L11_1 = L11_1.LitePackage
        L11_1 = L11_1.Config
        L11_1 = L11_1.Loc
        L11_1 = L11_1.BeforeLogin_Download_Update_CheckText
        L12_1 = _UPVALUE1_.tostring
        L13_1 = L9_1
        L12_1, L13_1, L14_1, L15_1, L16_1, L17_1 = L12_1(L13_1)
        L10_1 = L10_1(L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1)
        L11_1 = _UPVALUE1_.Module
        L11_1 = L11_1.LitePackage
        L11_1 = L11_1.Config
        L11_1 = L11_1.Loc
        L11_1 = L11_1.BeforeLogin_Download_Update_Confirm
        L12_1 = _UPVALUE1_.Module
        L12_1 = L12_1.LitePackage
        L12_1 = L12_1.Config
        L12_1 = L12_1.Loc
        L12_1 = L12_1.BeforeLogin_Download_Failed_QuitGame
        L14_1 = A0_1
        L13_1 = A0_1.ShowBeforeLoginDownloadPop
        L15_1 = L10_1
        L16_1 = L11_1
        L17_1 = L12_1
        L13_1(L14_1, L15_1, L16_1, L17_1)
      else
        L11_1 = A0_1
        L10_1 = A0_1._afterCheckAndNeedDownload
        L10_1(L11_1)
      end
    else
      L8_1 = A4_1 - A3_1
      L9_1 = _UPVALUE3_
      L8_1 = L8_1 / L9_1
      L9_1 = ""
      L10_1 = false
      if L8_1 < 1 then
        L10_1 = true
        L11_1 = _UPVALUE1_.string
        L11_1 = L11_1.format
        L12_1 = _UPVALUE1_.Module
        L12_1 = L12_1.LitePackage
        L12_1 = L12_1.Config
        L12_1 = L12_1.Loc
        L12_1 = L12_1.BeforeLogin_Download_Update_Not_Wifi_NOSize
        L13_1 = _UPVALUE1_.tostring
        L14_1 = L8_1
        L13_1, L14_1, L15_1, L16_1, L17_1 = L13_1(L14_1)
        L11_1 = L11_1(L12_1, L13_1, L14_1, L15_1, L16_1, L17_1)
        L9_1 = L11_1
      end
      L11_1 = _UPVALUE4_
      if L8_1 > L11_1 then
        L10_1 = true
        L11_1 = _UPVALUE1_.string
        L11_1 = L11_1.format
        L12_1 = _UPVALUE1_.Module
        L12_1 = L12_1.LitePackage
        L12_1 = L12_1.Config
        L12_1 = L12_1.Loc
        L12_1 = L12_1.BeforeLogin_Download_Update_Not_Wifi
        L13_1 = _UPVALUE1_.tostring
        L14_1 = L8_1
        L13_1, L14_1, L15_1, L16_1, L17_1 = L13_1(L14_1)
        L11_1 = L11_1(L12_1, L13_1, L14_1, L15_1, L16_1, L17_1)
        L9_1 = L11_1
      end
      if L10_1 then
        L11_1 = A0_1.hasBeenPopNetTips
        if L11_1 ~= true then
          L11_1 = _UPVALUE1_.Module
          L11_1 = L11_1.LitePackage
          L11_1 = L11_1.Config
          L11_1 = L11_1.Loc
          L11_1 = L11_1.BeforeLogin_Download_Update_Confirm
          L12_1 = _UPVALUE1_.Module
          L12_1 = L12_1.LitePackage
          L12_1 = L12_1.Config
          L12_1 = L12_1.Loc
          L12_1 = L12_1.BeforeLogin_Download_Failed_QuitGame
          L14_1 = A0_1
          L13_1 = A0_1.ShowBeforeLoginDownloadPop
          L15_1 = L9_1
          L16_1 = L11_1
          L17_1 = L12_1
          L13_1(L14_1, L15_1, L16_1, L17_1)
      end
      else
        L12_1 = A0_1
        L11_1 = A0_1._afterCheckAndNeedDownload
        L11_1(L12_1)
      end
    end
  end
end

-- Original source =?, lines 3129-3133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:GetSizeStr]
LitePackageModule.GetSizeStr = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = string
  L2_1 = L2_1.format
  L3_1 = "%.1f"
  L4_1 = _UPVALUE1_
  L4_1 = A1_1 / L4_1
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = L2_1
  L4_1 = Module
  L4_1 = L4_1.VersionUpdate
  L4_1 = L4_1.Config
  L4_1 = L4_1.Loc
  L4_1 = L4_1.UpdateSizeMB
  L2_1 = L3_1 .. L4_1
  return L2_1
end

-- Original source =?, lines 3135-3170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:GetCurrentDownloadedNowSize]
LitePackageModule.GetCurrentDownloadedNowSize = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L1_1 = 0
  L2_1 = A0_1.needCombineToDownlaodPak
  if L2_1 ~= nil then
    L2_1 = pairs
    L3_1 = A0_1.needCombineToDownlaodPak
    L2_1, L3_1, L4_1 = L2_1(L3_1)
    for L5_1, L6_1 in L2_1, L3_1, L4_1 do
      L7_1 = ""
      L8_1 = string
      L8_1 = L8_1.find
      L9_1 = L6_1
      L10_1 = "patch"
      L8_1 = L8_1(L9_1, L10_1)
      if L8_1 then
        L8_1 = A0_1.combinePath
        L9_1 = "/patch/"
        L10_1 = L6_1
        L7_1 = L8_1 .. L9_1 .. L10_1
      else
        L8_1 = A0_1.combinePath
        L9_1 = "/cached/"
        L10_1 = L6_1
        L7_1 = L8_1 .. L9_1 .. L10_1
      end
      L8_1 = _UPVALUE1_
      L9_1 = L8_1
      L8_1 = L8_1.GetPufferFileStateAndSize
      L10_1 = L7_1
      L8_1, L9_1, L10_1 = L8_1(L9_1, L10_1)
      L11_1 = table
      L11_1 = L11_1.contains
      L12_1 = A0_1.downloadToCombineQueue
      L13_1 = L6_1
      L11_1 = L11_1(L12_1, L13_1)
      L12_1 = A0_1.nowDonwloadCombinePakPath
      if L12_1 == L6_1 then
        L11_1 = true
      end
      if L11_1 then
        L1_1 = L1_1 + L9_1
      else
        L1_1 = L1_1 + L10_1
      end
    end
  end
  L2_1 = A0_1.CurrentDownloadNoPatchPaks
  if L2_1 ~= nil then
    L2_1 = pairs
    L3_1 = A0_1.CurrentDownloadNoPatchPaks
    L2_1, L3_1, L4_1 = L2_1(L3_1)
    for L5_1, L6_1 in L2_1, L3_1, L4_1 do
      L7_1 = _UPVALUE1_
      L8_1 = L7_1
      L7_1 = L7_1.GetPufferFileStateAndSize
      L9_1 = L6_1
      L7_1, L8_1, L9_1 = L7_1(L8_1, L9_1)
      L1_1 = L1_1 + L8_1
    end
  end
  L2_1 = _UPVALUE2_
  L3_1 = "[LitePackageModule] GetCurrentDownloadedNowSize nowDownloadedSize:"
  L4_1 = L1_1
  L3_1 = L3_1 .. L4_1
  L2_1(L3_1)
  L2_1 = _UPVALUE2_
  L3_1 = "[LitePackageModule] GetCurrentDownloadedNowSize #self.CurrentDownloadNoPatchPaks:"
  L4_1 = tostring
  L5_1 = A0_1.CurrentDownloadNoPatchPaks
  L5_1 = #L5_1
  L4_1 = L4_1(L5_1)
  L3_1 = L3_1 .. L4_1
  L2_1(L3_1)
  return L1_1
end

-- Original source =?, lines 3172-3219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:GetCurrentDownloadBeginTotalSize]
LitePackageModule.GetCurrentDownloadBeginTotalSize = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L1_1 = 1
  L2_1 = A0_1.haeBeenCalcTotalSize
  if L2_1 == nil then
    A0_1.haeBeenCalcTotalSize = true
    A0_1.CurrentDownloadBeginSize = 0
    L2_1 = {}
    A0_1.CurrentDownloadNoPatchPaks = L2_1
    L2_1 = A0_1.needCombineToDownlaodPak
    if L2_1 ~= nil then
      L2_1 = pairs
      L3_1 = A0_1.needCombineToDownlaodPak
      L2_1, L3_1, L4_1 = L2_1(L3_1)
      for L5_1, L6_1 in L2_1, L3_1, L4_1 do
        L7_1 = ""
        L8_1 = string
        L8_1 = L8_1.find
        L9_1 = L6_1
        L10_1 = "patch"
        L8_1 = L8_1(L9_1, L10_1)
        if L8_1 then
          L8_1 = A0_1.combinePath
          L9_1 = "/patch/"
          L10_1 = L6_1
          L7_1 = L8_1 .. L9_1 .. L10_1
        else
          L8_1 = A0_1.combinePath
          L9_1 = "/cached/"
          L10_1 = L6_1
          L7_1 = L8_1 .. L9_1 .. L10_1
        end
        L8_1 = _UPVALUE1_
        L9_1 = L8_1
        L8_1 = L8_1.GetPufferFileStateAndSize
        L10_1 = L7_1
        L8_1, L9_1, L10_1 = L8_1(L9_1, L10_1)
        L11_1 = A0_1.CurrentDownloadBeginSize
        L11_1 = L11_1 + L10_1
        A0_1.CurrentDownloadBeginSize = L11_1
        L11_1 = _UPVALUE2_
        L12_1 = "[LitePackageModule] GetCurrentDownloadBeginTotalSize add:"
        L13_1 = L6_1
        L14_1 = " totalSize:"
        L15_1 = L10_1
        L12_1 = L12_1 .. L13_1 .. L14_1 .. L15_1
        L11_1(L12_1)
      end
    end
    L2_1 = A0_1.AllDownloadBeforeloginFiles
    if L2_1 ~= nil then
      L2_1 = pairs
      L3_1 = A0_1.AllDownloadBeforeloginFiles
      L2_1, L3_1, L4_1 = L2_1(L3_1)
      for L5_1, L6_1 in L2_1, L3_1, L4_1 do
        L8_1 = A0_1
        L7_1 = A0_1.GetPakIndexByPakName
        L9_1 = L6_1
        L7_1 = L7_1(L8_1, L9_1)
        L8_1 = false
        L9_1 = A0_1.needCombineToDownlaodPakIndexs
        if L9_1 ~= nil then
          L9_1 = A0_1.needCombineToDownlaodPakIndexs
          L9_1 = L9_1[L7_1]
          if L9_1 == true then
            L8_1 = true
          end
        end
        if L8_1 == false then
          L9_1 = _UPVALUE1_
          L10_1 = L9_1
          L9_1 = L9_1.GetPufferFileStateAndSize
          L11_1 = L6_1
          L9_1, L10_1, L11_1 = L9_1(L10_1, L11_1)
          if L9_1 == false then
            L12_1 = A0_1.CurrentDownloadBeginSize
            L12_1 = L12_1 + L11_1
            A0_1.CurrentDownloadBeginSize = L12_1
            L12_1 = table
            L12_1 = L12_1.insert
            L13_1 = A0_1.CurrentDownloadNoPatchPaks
            L14_1 = L6_1
            L12_1(L13_1, L14_1)
          end
        end
      end
    end
  end
  L1_1 = A0_1.CurrentDownloadBeginSize
  return L1_1
end

-- Original source =?, lines 3222-3233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:NewGetCurrentDownloadedNowSize]
LitePackageModule.NewGetCurrentDownloadedNowSize = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = 0
  L2_1 = A0_1.NewSizeCaclPaks
  if L2_1 ~= nil then
    L2_1 = pairs
    L3_1 = A0_1.NewSizeCaclPaks
    L2_1, L3_1, L4_1 = L2_1(L3_1)
    for L5_1, L6_1 in L2_1, L3_1, L4_1 do
      L7_1 = _UPVALUE1_
      L8_1 = L7_1
      L7_1 = L7_1.GetPufferFileStateAndSize
      L9_1 = L6_1
      L7_1, L8_1, L9_1 = L7_1(L8_1, L9_1)
      L1_1 = L1_1 + L8_1
    end
  end
  return L1_1
end

-- Original source =?, lines 3235-3264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:NewGetCurrentDownloadBeginTotalSize]
LitePackageModule.NewGetCurrentDownloadBeginTotalSize = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = A0_1.hasBeenCalcNewGetTotalSize
  if L1_1 == nil then
    A0_1.hasBeenCalcNewGetTotalSize = true
    A0_1.NewGetTotalSize = 0
    A0_1.NewGetNowSize = 0
    A0_1.NewBeginSize = 0
    L1_1 = {}
    A0_1.NewSizeCaclPaks = L1_1
    L1_1 = pairs
    L2_1 = A0_1.NewDownloadPaksCollection
    L1_1, L2_1, L3_1 = L1_1(L2_1)
    for L4_1, L5_1 in L1_1, L2_1, L3_1 do
      L6_1 = L5_1
      L7_1 = string
      L7_1 = L7_1.find
      L8_1 = L5_1
      L9_1 = "patch"
      L7_1 = L7_1(L8_1, L9_1)
      if L7_1 then
        L7_1 = A0_1.combinePath
        L8_1 = "/patch/"
        L9_1 = L5_1
        L6_1 = L7_1 .. L8_1 .. L9_1
      else
        L7_1 = string
        L7_1 = L7_1.find
        L8_1 = L5_1
        L9_1 = "cached"
        L7_1 = L7_1(L8_1, L9_1)
        if L7_1 then
          L7_1 = A0_1.combinePath
          L8_1 = "/cached/"
          L9_1 = L5_1
          L6_1 = L7_1 .. L8_1 .. L9_1
        end
      end
      L7_1 = table
      L7_1 = L7_1.insert
      L8_1 = A0_1.NewSizeCaclPaks
      L9_1 = L6_1
      L7_1(L8_1, L9_1)
    end
    L1_1 = pairs
    L2_1 = A0_1.NewSizeCaclPaks
    L1_1, L2_1, L3_1 = L1_1(L2_1)
    for L4_1, L5_1 in L1_1, L2_1, L3_1 do
      L6_1 = _UPVALUE1_
      L7_1 = L6_1
      L6_1 = L6_1.GetPufferFileStateAndSize
      L8_1 = L5_1
      L6_1, L7_1, L8_1 = L6_1(L7_1, L8_1)
      L9_1 = A0_1.NewGetTotalSize
      L9_1 = L9_1 + L8_1
      A0_1.NewGetTotalSize = L9_1
      L9_1 = A0_1.NewGetNowSize
      L9_1 = L9_1 + L7_1
      A0_1.NewGetNowSize = L9_1
    end
    L1_1 = A0_1.NewGetNowSize
    A0_1.NewBeginSize = L1_1
  end
  L1_1 = A0_1.NewGetTotalSize
  return L1_1
end

-- Original source =?, lines 3269-3448.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:OnModuleDownloadProgress]
LitePackageModule.OnModuleDownloadProgress = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1
  L4_1 = A0_1.puffer_config_key
  if L4_1 == A1_1 then
    L4_1 = _ENV
    L5_1 = "[LitePackageModule] OnModuleDownloadProgress modulename = puffer_config_key"
    L4_1(L5_1)
  else
    L4_1 = A0_1.pakResFixModuleName
    if L4_1 == A1_1 then
      L4_1 = _UPVALUE1_.math
      L4_1 = L4_1.floor
      L5_1 = A2_1 / A3_1
      L5_1 = L5_1 * 1000
      L4_1 = L4_1(L5_1)
      L4_1 = L4_1 / 10
      L5_1 = _UPVALUE1_.Module
      L5_1 = L5_1.LitePackage
      L5_1 = L5_1.Config
      L5_1 = L5_1.Loc
      L5_1 = L5_1.LITE_PAK_FIX_DEEP_FIX_PAK
      L7_1 = A0_1
      L6_1 = A0_1.UpdateLoadingTips
      L8_1 = L5_1
      L6_1(L7_1, L8_1)
      L7_1 = A0_1
      L6_1 = A0_1.UpdatePercentFloat
      L8_1 = L4_1
      L6_1(L7_1, L8_1)
    else
      L4_1 = A0_1.UpdateCombinePakKey
      if L4_1 == A1_1 then
        L5_1 = A0_1
        L4_1 = A0_1.GetCurrentDownloadBeginTotalSize
        L4_1 = L4_1(L5_1)
        if L4_1 <= 0 then
          L4_1 = 1
        end
        L6_1 = A0_1
        L5_1 = A0_1.GetCurrentDownloadedNowSize
        L5_1 = L5_1(L6_1)
        if L4_1 <= L5_1 then
          L5_1 = L4_1 - 1000
        end
        L6_1 = _UPVALUE1_.math
        L6_1 = L6_1.floor
        L7_1 = L5_1 / L4_1
        L7_1 = L7_1 * 1000
        L6_1 = L6_1(L7_1)
        L6_1 = L6_1 / 10
        L7_1 = _UPVALUE2_
        L8_1 = L7_1
        L7_1 = L7_1.GetDownlaodSpeed
        L7_1 = L7_1(L8_1)
        L9_1 = A0_1
        L8_1 = A0_1.GetSizeStr
        L10_1 = L5_1
        L8_1 = L8_1(L9_1, L10_1)
        L10_1 = A0_1
        L9_1 = A0_1.GetSizeStr
        L11_1 = L4_1
        L9_1 = L9_1(L10_1, L11_1)
        L11_1 = A0_1
        L10_1 = A0_1.GetSizeStr
        L12_1 = L7_1
        L10_1 = L10_1(L11_1, L12_1)
        L11_1 = ""
        if 0 < L7_1 then
          L12_1 = A3_1 - A2_1
          L12_1 = L12_1 / L7_1
          L13_1 = _UPVALUE1_.math
          L13_1 = L13_1.floor
          L14_1 = L12_1
          L13_1 = L13_1(L14_1)
          if L13_1 ~= nil and 0 < L13_1 then
            L14_1 = _UPVALUE1_.TimeUtil
            L14_1 = L14_1.GetSecondsFormatMMSSStr
            L15_1 = L13_1
            L14_1 = L14_1(L15_1)
            L11_1 = L14_1
          end
        end
        L12_1 = _UPVALUE1_.string
        L12_1 = L12_1.format
        L13_1 = _UPVALUE1_.Module
        L13_1 = L13_1.LitePackage
        L13_1 = L13_1.Config
        L13_1 = L13_1.Loc
        L13_1 = L13_1.BeforeLogin_Download_DLC
        L14_1 = L8_1
        L15_1 = L9_1
        L16_1 = L11_1
        L17_1 = L10_1
        L12_1 = L12_1(L13_1, L14_1, L15_1, L16_1, L17_1)
        L13_1 = _UPVALUE1_.string
        L13_1 = L13_1.format
        L14_1 = _UPVALUE1_.Module
        L14_1 = L14_1.LitePackage
        L14_1 = L14_1.Config
        L14_1 = L14_1.Loc
        L14_1 = L14_1.LITE_PAK_COMBINE_PROGRESS_TIP
        L15_1 = A0_1.nowCombineCount
        L16_1 = A0_1.maxCombineCount
        L17_1 = L12_1
        L13_1 = L13_1(L14_1, L15_1, L16_1, L17_1)
        L15_1 = A0_1
        L14_1 = A0_1.UpdateLoadingTips
        L16_1 = L13_1
        L14_1(L15_1, L16_1)
        L15_1 = A0_1
        L14_1 = A0_1.UpdatePercentFloat
        L16_1 = L6_1
        L14_1(L15_1, L16_1)
      else
        L4_1 = A0_1.NewUpdateCombinePakKey
        if L4_1 == A1_1 then
          L4_1 = A3_1
          L5_1 = A2_1
          if L4_1 <= 0 then
            L4_1 = 1
          end
          L6_1 = _UPVALUE1_.math
          L6_1 = L6_1.floor
          L7_1 = L5_1 / L4_1
          L7_1 = L7_1 * 1000
          L6_1 = L6_1(L7_1)
          L6_1 = L6_1 / 10
          L7_1 = L6_1 * 0.9
          A0_1.NewFakeProgressBase = L7_1
          L8_1 = A0_1
          L7_1 = A0_1.GetFakeProgress
          L9_1 = A0_1.NewFakeProgressBase
          L7_1 = L7_1(L8_1, L9_1)
          L8_1 = _UPVALUE2_
          L9_1 = L8_1
          L8_1 = L8_1.GetDownlaodSpeed
          L8_1 = L8_1(L9_1)
          L10_1 = A0_1
          L9_1 = A0_1.GetSizeStr
          L11_1 = L5_1
          L9_1 = L9_1(L10_1, L11_1)
          L11_1 = A0_1
          L10_1 = A0_1.GetSizeStr
          L12_1 = L4_1
          L10_1 = L10_1(L11_1, L12_1)
          L12_1 = A0_1
          L11_1 = A0_1.GetSizeStr
          L13_1 = L8_1
          L11_1 = L11_1(L12_1, L13_1)
          L12_1 = ""
          if 0 < L8_1 then
            L13_1 = L4_1 - L5_1
            L13_1 = L13_1 / L8_1
            L14_1 = _UPVALUE1_.math
            L14_1 = L14_1.floor
            L15_1 = L13_1
            L14_1 = L14_1(L15_1)
            if L14_1 ~= nil and 0 < L14_1 then
              L15_1 = _UPVALUE1_.TimeUtil
              L15_1 = L15_1.GetSecondsFormatMMSSStr
              L16_1 = L14_1
              L15_1 = L15_1(L16_1)
              L12_1 = L15_1
            end
          end
          L13_1 = _UPVALUE1_.string
          L13_1 = L13_1.format
          L14_1 = _UPVALUE1_.Module
          L14_1 = L14_1.LitePackage
          L14_1 = L14_1.Config
          L14_1 = L14_1.Loc
          L14_1 = L14_1.BeforeLogin_Download_DLC
          L15_1 = L9_1
          L16_1 = L10_1
          L17_1 = L12_1
          L18_1 = L11_1
          L13_1 = L13_1(L14_1, L15_1, L16_1, L17_1, L18_1)
          L14_1 = _UPVALUE1_.string
          L14_1 = L14_1.format
          L15_1 = _UPVALUE1_.Module
          L15_1 = L15_1.LitePackage
          L15_1 = L15_1.Config
          L15_1 = L15_1.Loc
          L15_1 = L15_1.LITE_PAK_BACKGROUND_DOWNLOAD_TIPS
          L16_1 = L13_1
          L14_1 = L14_1(L15_1, L16_1)
          L16_1 = A0_1
          L15_1 = A0_1.UpdateLoadingTips
          L17_1 = L14_1
          L15_1(L16_1, L17_1)
          L16_1 = A0_1
          L15_1 = A0_1.UpdatePercentFloat
          L17_1 = L7_1
          L15_1(L16_1, L17_1)
          A0_1.cachNewCombeTotalSize = L4_1
          A0_1.cachNewCombeNowSize = L5_1
        else
          L4_1 = A0_1.ModuleKey
          if L4_1 == A1_1 and 0 < A3_1 then
            A0_1.recordTotalSize = A3_1
            A0_1.recordNowSize = A2_1
            L4_1 = _UPVALUE1_.math
            L4_1 = L4_1.floor
            L5_1 = A2_1 / A3_1
            L5_1 = L5_1 * 100
            L4_1 = L4_1(L5_1)
            A0_1.recordPercent = L4_1
            L4_1 = _UPVALUE2_
            L5_1 = L4_1
            L4_1 = L4_1.GetDownlaodSpeed
            L4_1 = L4_1(L5_1)
            L6_1 = A0_1
            L5_1 = A0_1.GetCurrentDownloadBeginTotalSize
            L5_1 = L5_1(L6_1)
            L7_1 = A0_1
            L6_1 = A0_1.GetCurrentDownloadedNowSize
            L6_1 = L6_1(L7_1)
            L7_1 = _UPVALUE3_
            if L7_1 == true then
              L5_1 = A0_1.cachNewCombeTotalSize
              L6_1 = A0_1.cachNewCombeNowSize
            end
            if L5_1 <= L6_1 then
              L6_1 = L5_1 - 1000
            end
            if 0 < L5_1 then
              A3_1 = L5_1
              A2_1 = L6_1
            end
            L7_1 = _UPVALUE1_.math
            L7_1 = L7_1.floor
            L8_1 = A2_1 / A3_1
            L8_1 = L8_1 * 1000
            L7_1 = L7_1(L8_1)
            L7_1 = L7_1 / 10
            L9_1 = A0_1
            L8_1 = A0_1.GetFakeProgress
            L10_1 = L7_1
            L8_1 = L8_1(L9_1, L10_1)
            if 0 < L8_1 and L8_1 <= 100 then
              L9_1 = _UPVALUE1_.math
              L9_1 = L9_1.floor
              L10_1 = A3_1 / 100
              L10_1 = L10_1 * L8_1
              L9_1 = L9_1(L10_1)
              A2_1 = L9_1
              L9_1 = L8_1 / L7_1
              if 1.5 < L9_1 then
                L9_1 = 1.5
              end
              L4_1 = L4_1 * L9_1
              L10_1 = _UPVALUE4_
              L10_1 = L4_1 / L10_1
              if 30 < L10_1 then
                L4_1 = 30
              end
            end
            L10_1 = A0_1
            L9_1 = A0_1.GetSizeStr
            L11_1 = A2_1
            L9_1 = L9_1(L10_1, L11_1)
            L11_1 = A0_1
            L10_1 = A0_1.GetSizeStr
            L12_1 = A3_1
            L10_1 = L10_1(L11_1, L12_1)
            L12_1 = A0_1
            L11_1 = A0_1.GetSizeStr
            L13_1 = L4_1
            L11_1 = L11_1(L12_1, L13_1)
            L12_1 = ""
            if 0 < L4_1 then
              L13_1 = A3_1 - A2_1
              L13_1 = L13_1 / L4_1
              L14_1 = _UPVALUE1_.math
              L14_1 = L14_1.floor
              L15_1 = L13_1
              L14_1 = L14_1(L15_1)
              if L14_1 ~= nil and 0 < L14_1 then
                L15_1 = _UPVALUE1_.TimeUtil
                L15_1 = L15_1.GetSecondsFormatMMSSStr
                L16_1 = L14_1
                L15_1 = L15_1(L16_1)
                L12_1 = L15_1
              end
            end
            L13_1 = _UPVALUE1_.string
            L13_1 = L13_1.format
            L14_1 = _UPVALUE1_.Module
            L14_1 = L14_1.LitePackage
            L14_1 = L14_1.Config
            L14_1 = L14_1.Loc
            L14_1 = L14_1.BeforeLogin_Download_DLC
            L15_1 = L9_1
            L16_1 = L10_1
            L17_1 = L12_1
            L18_1 = L11_1
            L13_1 = L13_1(L14_1, L15_1, L16_1, L17_1, L18_1)
            L14_1 = _UPVALUE1_.string
            L14_1 = L14_1.format
            L15_1 = _UPVALUE1_.Module
            L15_1 = L15_1.LitePackage
            L15_1 = L15_1.Config
            L15_1 = L15_1.Loc
            L15_1 = L15_1.LITE_PAK_NO_COMBINE_PROGRESS_TIP
            L16_1 = L13_1
            L14_1 = L14_1(L15_1, L16_1)
            L15_1 = A0_1.bIsRelease
            if L15_1 == false then
              L15_1 = L14_1
              L16_1 = " [RealPercent:"
              L17_1 = L7_1
              L18_1 = "%]"
              L14_1 = L15_1 .. L16_1 .. L17_1 .. L18_1
            end
            L15_1 = A0_1.nowChangeToLow
            if L15_1 == true then
              L15_1 = _UPVALUE1_.string
              L15_1 = L15_1.format
              L16_1 = _UPVALUE1_.Module
              L16_1 = L16_1.LitePackage
              L16_1 = L16_1.Config
              L16_1 = L16_1.Loc
              L16_1 = L16_1.LITE_PAK_UPDATE_HD_TO_LOW
              L17_1 = L13_1
              L15_1 = L15_1(L16_1, L17_1)
              L14_1 = L15_1
            end
            L16_1 = A0_1
            L15_1 = A0_1.UpdateLoadingTips
            L17_1 = L14_1
            L15_1(L16_1, L17_1)
            L16_1 = A0_1
            L15_1 = A0_1.UpdatePercentFloat
            L17_1 = L8_1
            L15_1(L16_1, L17_1)
            L15_1 = _UPVALUE1_.os
            L15_1 = L15_1.time
            L15_1 = L15_1()
            L16_1 = 0
            L17_1 = A0_1.reportSpeedTimeStamp
            if L17_1 ~= nil and L15_1 ~= nil then
              L17_1 = A0_1.reportSpeedTimeStamp
              if 0 < L17_1 and 0 < L15_1 then
                L17_1 = _UPVALUE1_.os
                L17_1 = L17_1.difftime
                L18_1 = L15_1
                L19_1 = A0_1.reportSpeedTimeStamp
                L17_1 = L17_1(L18_1, L19_1)
                L16_1 = L17_1
              end
            end
            if 30 <= L16_1 then
              L17_1 = _UPVALUE1_.os
              L17_1 = L17_1.date
              L18_1 = "%Y-%m-%d %H:%M:%S"
              L17_1 = L17_1(L18_1)
              A0_1.reportSpeedTimeEnd = L17_1
              L18_1 = A0_1.recordNowSize
              A0_1.reportSizeEnd = L18_1
              L18_1 = A0_1.reportSizeEnd
              L19_1 = A0_1.reportSizeStart
              L18_1 = L18_1 - L19_1
              L19_1 = A0_1.reportSizeEnd
              A0_1.reportSizeStart = L19_1
              L19_1 = _UPVALUE2_
              L20_1 = L19_1
              L19_1 = L19_1.ReportDLCUpdateEvent
              L21_1 = A0_1.recordTotalSize
              L22_1 = A0_1.recordNowSize
              L23_1 = A0_1.recordPercent
              L24_1 = A0_1.recordTimeStart
              L25_1 = A0_1.recordTimeEnd
              L26_1 = A0_1.reportSpeedTimeStart
              L27_1 = A0_1.reportSpeedTimeEnd
              L28_1 = L18_1
              L29_1 = -1
              L30_1 = ""
              L19_1(L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1)
              L19_1 = _ENV
              L20_1 = "[LitePackageModule] OnModuleDownloadProgress ReportDLCUpdateEvent traffic"
              L19_1(L20_1)
              A0_1.reportSpeedTimeStart = L17_1
              L19_1 = _UPVALUE1_.os
              L19_1 = L19_1.time
              L19_1 = L19_1()
              A0_1.reportSpeedTimeStamp = L19_1
            end
          end
        end
      end
    end
  end
end

-- Original source =?, lines 3450-3471.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:GetFakeProgress]
LitePackageModule.GetFakeProgress = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = totalSize
  if L2_1 == 0 then
    L2_1 = 0
    return L2_1
  end
  L2_1 = 0
  L4_1 = A0_1
  L3_1 = A0_1.GetPointFromLUT
  L5_1 = A1_1 / 100
  L3_1 = L3_1(L4_1, L5_1)
  if L3_1 == nil then
    return L2_1
  end
  L4_1 = L3_1.y
  L2_1 = L4_1 * 100
  if L2_1 < 0 then
    L4_1 = 0
    return L4_1
  end
  if 100 < L2_1 then
    L4_1 = 100
    return L4_1
  end
  return L2_1
end

-- Original source =?, lines 3473-3560.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:ModuleDownloadResult]
LitePackageModule.ModuleDownloadResult = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
  L4_1 = os
  L4_1 = L4_1.date
  L5_1 = "%Y-%m-%d %H:%M:%S"
  L4_1 = L4_1(L5_1)
  A0_1.recordTimeEnd = L4_1
  if 0 < A3_1 then
    L4_1 = _UPVALUE1_
    L5_1 = L4_1
    L4_1 = L4_1.IsPufferInitSucceed
    L4_1 = L4_1(L5_1)
    if L4_1 == false then
      L5_1 = _UPVALUE1_
      L6_1 = L5_1
      L5_1 = L5_1.GetPufferInitErrorCode
      L5_1 = L5_1(L6_1)
      if 0 < L5_1 then
        L6_1 = _UPVALUE2_
        L7_1 = "[LitePackageModule] ModuleDownloadResult puffer initErrorCode:"
        L8_1 = L5_1
        L7_1 = L7_1 .. L8_1
        L6_1(L7_1)
        A3_1 = L5_1
      end
      L6_1 = string
      L6_1 = L6_1.format
      L7_1 = Module
      L7_1 = L7_1.LitePackage
      L7_1 = L7_1.Config
      L7_1 = L7_1.Loc
      L7_1 = L7_1.BeforeLogin_Download_Failed
      L8_1 = tostring
      L9_1 = A3_1
      L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1 = L8_1(L9_1)
      L6_1 = L6_1(L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1)
      L7_1 = Module
      L7_1 = L7_1.LitePackage
      L7_1 = L7_1.Config
      L7_1 = L7_1.Loc
      L7_1 = L7_1.BeforeLogin_Download_Failed_Retry
      L8_1 = Module
      L8_1 = L8_1.LitePackage
      L8_1 = L8_1.Config
      L8_1 = L8_1.Loc
      L8_1 = L8_1.BeforeLogin_Download_Failed_QuitGame
      L10_1 = A0_1
      L9_1 = A0_1.ShowUpdateFinishFailWindow
      L11_1 = L6_1
      L12_1 = L7_1
      L13_1 = L8_1
      L9_1(L10_1, L11_1, L12_1, L13_1)
    else
      L5_1 = string
      L5_1 = L5_1.format
      L6_1 = Module
      L6_1 = L6_1.LitePackage
      L6_1 = L6_1.Config
      L6_1 = L6_1.Loc
      L6_1 = L6_1.BeforeLogin_Download_Failed
      L7_1 = tostring
      L8_1 = A3_1
      L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1 = L7_1(L8_1)
      L5_1 = L5_1(L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1)
      L6_1 = Module
      L6_1 = L6_1.LitePackage
      L6_1 = L6_1.Config
      L6_1 = L6_1.Loc
      L6_1 = L6_1.BeforeLogin_Download_Failed_Retry
      L7_1 = Module
      L7_1 = L7_1.LitePackage
      L7_1 = L7_1.Config
      L7_1 = L7_1.Loc
      L7_1 = L7_1.BeforeLogin_Download_Failed_QuitGame
      L9_1 = A0_1
      L8_1 = A0_1.ShowUpdateFinishFailWindow
      L10_1 = L5_1
      L11_1 = L6_1
      L12_1 = L7_1
      L8_1(L9_1, L10_1, L11_1, L12_1)
      L8_1 = A0_1.needRecord
      if L8_1 == 1 then
        L8_1 = _UPVALUE1_
        L9_1 = L8_1
        L8_1 = L8_1.ReportDLCUpdateEvent
        L10_1 = A0_1.recordTotalSize
        L11_1 = A0_1.recordNowSize
        L12_1 = A0_1.recordPercent
        L13_1 = A0_1.recordTimeStart
        L14_1 = A0_1.recordTimeEnd
        L15_1 = ""
        L16_1 = ""
        L17_1 = 0
        L18_1 = 1
        L19_1 = tostring
        L20_1 = A3_1
        L19_1, L20_1 = L19_1(L20_1)
        L8_1(L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1)
        L8_1 = _UPVALUE2_
        L9_1 = "[LitePackageModule] ModuleDownloadResult ReportDLCUpdateEvent 1."
        L8_1(L9_1)
      end
    end
    L5_1 = _UPVALUE3_
    if L5_1 then
      L5_1 = _UPVALUE3_
      L6_1 = L5_1
      L5_1 = L5_1.FinishStep
      L7_1 = "PufferResUpdate"
      L8_1 = _UPVALUE4_.ELSR_Failed
      L9_1 = tostring
      L10_1 = A3_1
      L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1 = L9_1(L10_1)
      L5_1(L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1)
    end
    return
  end
  L4_1 = A0_1.puffer_config_key
  if L4_1 == A1_1 then
    L4_1 = _UPVALUE1_
    L5_1 = L4_1
    L4_1 = L4_1.ReloadLiteConfig
    L6_1 = true
    L4_1(L5_1, L6_1)
    L4_1 = _UPVALUE1_
    L5_1 = L4_1
    L4_1 = L4_1.ResetPaksFileSizeAndMD5
    L4_1(L5_1)
    L5_1 = A0_1
    L4_1 = A0_1.RegisterRuntimeDownloadModule
    L4_1 = L4_1(L5_1)
    L5_1 = _UPVALUE1_
    L6_1 = L5_1
    L5_1 = L5_1.StartDeletePaksByModuleNames
    L5_1(L6_1)
    L5_1 = _UPVALUE1_
    L6_1 = L5_1
    L5_1 = L5_1.CheckAndStartDeleteHDRes
    L5_1(L6_1)
    L5_1 = _UPVALUE1_
    L6_1 = L5_1
    L5_1 = L5_1.GetAllPakFixDeep
    L5_1 = L5_1(L6_1)
    L6_1 = _UPVALUE1_
    L7_1 = L6_1
    L6_1 = L6_1.GetLaunchFixPak
    L6_1 = L6_1(L7_1)
    if L5_1 == true then
      L8_1 = A0_1
      L7_1 = A0_1.CheckAndFixPaksAllDeep
      L7_1(L8_1)
    elseif L6_1 == true then
      L7_1 = _UPVALUE1_
      L8_1 = L7_1
      L7_1 = L7_1.SetLaunchFixPakFinished
      L7_1(L8_1)
      L8_1 = A0_1
      L7_1 = A0_1.CheckAndFixPaks
      L7_1(L8_1)
    else
      L8_1 = A0_1
      L7_1 = A0_1.CheckAndStartPakRecombine
      L7_1(L8_1)
    end
  else
    L4_1 = A0_1.pakResFixModuleName
    if L4_1 == A1_1 then
      L4_1 = _UPVALUE1_
      L5_1 = L4_1
      L4_1 = L4_1.ReportPakFixInfoToCrashSight
      L6_1 = "FIXED"
      L4_1(L5_1, L6_1)
      L4_1 = _UPVALUE2_
      L5_1 = "[LitePackageModule] ModuleDownloadResult self.pakResFixModuleName == moduleName."
      L4_1(L5_1)
      L5_1 = A0_1
      L4_1 = A0_1.CheckAndStartPakRecombine
      L4_1(L5_1)
    else
      L4_1 = A0_1.UpdateCombinePakKey
      if L4_1 == A1_1 then
        L4_1 = _UPVALUE2_
        L5_1 = "[LitePackageModule] ModuleDownloadResult DownloadAndCombinePak."
        L4_1(L5_1)
        L5_1 = A0_1
        L4_1 = A0_1.DownloadAndCombinePak
        L4_1(L5_1)
      else
        L4_1 = A0_1.NewUpdateCombinePakKey
        if L4_1 == A1_1 then
          L4_1 = _UPVALUE2_
          L5_1 = "[LitePackageModule] ModuleDownloadResult NewUpdateCombinePakKey. CheckToBeginAllPakCombine"
          L4_1(L5_1)
          A0_1.AsyncBefologinDownloadFinished = true
          L5_1 = A0_1
          L4_1 = A0_1.CheckToBeginAllPakCombine
          L4_1(L5_1)
        else
          L4_1 = A0_1.DownloadCachPakKey
          if L4_1 == A1_1 then
            L4_1 = _UPVALUE2_
            L5_1 = "[LitePackageModule] ModuleDownloadResult DownloadCachPakKey. CheckToBeginAllPakCombine"
            L4_1(L5_1)
            L5_1 = A0_1
            L4_1 = A0_1.CheckToBeginAllPakCombine
            L6_1 = true
            L4_1(L5_1, L6_1)
          else
            L5_1 = A0_1
            L4_1 = A0_1.FinishPufferUpdateStep
            L6_1 = true
            L4_1(L5_1, L6_1)
            L4_1 = _UPVALUE2_
            L5_1 = "[LitePackageModule] ModuleDownloadResult FinishPufferUpdateStep."
            L4_1(L5_1)
            L4_1 = A0_1.needRecord
            if L4_1 == 1 then
              L4_1 = A0_1.recordTotalSize
              L5_1 = A0_1.reportSizeStart
              L4_1 = L4_1 - L5_1
              L5_1 = _UPVALUE1_
              L6_1 = L5_1
              L5_1 = L5_1.ReportDLCUpdateEvent
              L7_1 = A0_1.recordTotalSize
              L8_1 = A0_1.recordTotalSize
              L9_1 = 100
              L10_1 = A0_1.recordTimeStart
              L11_1 = A0_1.recordTimeEnd
              L12_1 = A0_1.reportSpeedTimeStart
              L13_1 = A0_1.recordTimeEnd
              L14_1 = L4_1
              L15_1 = 0
              L16_1 = tostring
              L17_1 = A3_1
              L16_1, L17_1, L18_1, L19_1, L20_1 = L16_1(L17_1)
              L5_1(L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1)
              L5_1 = _UPVALUE2_
              L6_1 = "[LitePackageModule] ModuleDownloadResult ReportDLCUpdateEvent 0."
              L5_1(L6_1)
            end
          end
        end
      end
    end
  end
end

-- Original source =?, lines 3562-3578.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:Retry]
LitePackageModule.Retry = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.GetPufferInitErrorCode
  L1_1 = L1_1(L2_1)
  if 0 < L1_1 then
    L2_1 = _UPVALUE1_
    L3_1 = "[LitePackageModule] ModuleDownloadResult puffer initErrorCode:"
    L4_1 = L1_1
    L3_1 = L3_1 .. L4_1
    L2_1(L3_1)
    L2_1 = _ENV
    L3_1 = L2_1
    L2_1 = L2_1.ReleasePufferDownloader
    L2_1(L3_1)
    L2_1 = _ENV
    L3_1 = L2_1
    L2_1 = L2_1.InitPufferDownloader
    L2_1(L3_1)
  end
  L3_1 = A0_1
  L2_1 = A0_1.UpdateLoadingTips
  L4_1 = _UPVALUE2_.Module
  L4_1 = L4_1.LitePackage
  L4_1 = L4_1.Config
  L4_1 = L4_1.Loc
  L4_1 = L4_1.BeforeLogin_Check_DLC
  L2_1(L3_1, L4_1)
  L2_1 = A0_1.nowdownloadModule
  L3_1 = A0_1.puffer_config_key
  if L2_1 == L3_1 then
    L2_1 = _ENV
    L3_1 = L2_1
    L2_1 = L2_1.DownloadForceByModuleName
    L4_1 = A0_1.nowdownloadModule
    L5_1 = true
    L2_1(L3_1, L4_1, L5_1)
  else
    L2_1 = _ENV
    L3_1 = L2_1
    L2_1 = L2_1.DownloadByModuleName
    L4_1 = A0_1.nowdownloadModule
    L5_1 = false
    L2_1(L3_1, L4_1, L5_1)
  end
  L2_1 = _UPVALUE1_
  L3_1 = "[LitePackageModule] Retry dlc update."
  L2_1(L3_1)
end

-- Original source =?, lines 3580-3595.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:ShowUpdateFinishFailWindow]
LitePackageModule.ShowUpdateFinishFailWindow = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1

  function L4_1()
    local L0_2, L1_2
    L0_2 = A0_1
    L1_2 = L0_2
    L0_2 = L0_2.Retry
    L0_2(L1_2)
  end

  function L5_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2
    L0_2 = QuitGame
    L1_2 = _UPVALUE1_.GetGameInstance
    L1_2 = L1_2()
    L2_2 = nil
    L3_2 = _UPVALUE2_.Quit
    L4_2 = false
    L0_2(L1_2, L2_2, L3_2, L4_2)
    L0_2 = _UPVALUE3_
    L1_2 = "[LitePackageModule] ShowUpdateFinishFailWindow QuitGame."
    L0_2(L1_2)
  end

  L6_1 = false
  L7_1 = _UPVALUE1_.PLATFORM_IOS
  if L7_1 then
    L6_1 = true
  end
  L7_1 = _UPVALUE1_.Module
  L7_1 = L7_1.GCloudSDK
  L8_1 = L7_1
  L7_1 = L7_1.ShowCommonTip
  L9_1 = A1_1
  L10_1 = A2_1
  L11_1 = A3_1
  L12_1 = L6_1
  L13_1 = L4_1
  L14_1 = L5_1
  L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1)
end

-- Original source =?, lines 3601-3694.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:FinishPufferUpdateStep]
LitePackageModule.FinishPufferUpdateStep = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.SetBGDEnabled
  L4_1 = false
  L2_1(L3_1, L4_1)
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.SetReportServerFlag
  L4_1 = true
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_
  L3_1 = "[LitePackageModule] FinishPufferUpdateStep enter."
  L2_1(L3_1)
  L2_1 = _UPVALUE2_.IsRecording
  L2_1 = L2_1()
  if L2_1 then
    L2_1 = _UPVALUE2_.StopAndDump
    L2_1 = L2_1()
    L3_1 = _UPVALUE1_
    L4_1 = "[LitePackageModule] FinishPufferUpdateStep StopAndDump csv="
    L5_1 = _UPVALUE3_.tostring
    L6_1 = L2_1
    L5_1 = L5_1(L6_1)
    L4_1 = L4_1 .. L5_1
    L3_1(L4_1)
  end
  L3_1 = A0_1
  L2_1 = A0_1.RemoveLuaEvent
  L4_1 = _UPVALUE3_.Module
  L4_1 = L4_1.LitePackage
  L4_1 = L4_1.Config
  L4_1 = L4_1.evtDownloadManagerNtfModuleCheckResult
  L2_1(L3_1, L4_1)
  L3_1 = A0_1
  L2_1 = A0_1.RemoveLuaEvent
  L4_1 = _UPVALUE3_.Module
  L4_1 = L4_1.LitePackage
  L4_1 = L4_1.Config
  L4_1 = L4_1.evtDownloadManagerNtfModuleDownloadProgress
  L2_1(L3_1, L4_1)
  L3_1 = A0_1
  L2_1 = A0_1.RemoveLuaEvent
  L4_1 = _UPVALUE3_.Module
  L4_1 = L4_1.LitePackage
  L4_1 = L4_1.Config
  L4_1 = L4_1.evtDownloadManagerNtfModuleDownloadResult
  L2_1(L3_1, L4_1)
  L3_1 = A0_1
  L2_1 = A0_1.RemoveLuaEvent
  L4_1 = _UPVALUE3_.Module
  L4_1 = L4_1.LitePackage
  L4_1 = L4_1.Config
  L4_1 = L4_1.evtPopSelectPopClose
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE4_.CheckAndDeleteUnnecessaryPaks
  L2_1()
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.MountDownloadedPak
  L2_1(L3_1)
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.ProcessPakDebug
  L2_1(L3_1)
  L2_1 = _UPVALUE4_.InitLocalizeRes
  L2_1()
  L2_1 = _UPVALUE5_.Get
  L3_1 = _UPVALUE3_.GetWorld
  L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1 = L3_1()
  L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1)
  L3_1 = L2_1
  L2_1 = L2_1.OnPacUpdateEnd
  L4_1 = true
  L2_1(L3_1, L4_1)
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.ResetAllDownloadedQuestIDsWithNoServer
  L2_1(L3_1)
  L2_1 = _UPVALUE3_.REGION_OVERSEAS
  if L2_1 then
    L2_1 = _UPVALUE3_.pcall
    L3_1 = _UPVALUE3_.require
    L4_1 = "DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS"
    L2_1, L3_1 = L2_1(L3_1, L4_1)
    if L2_1 and L3_1 then
      L4_1 = L3_1.ReportResourceLoadComplete
      L4_1()
      L4_1 = L3_1.ReportLaunchStep_ResourceDownloaded
      L5_1 = _UPVALUE6_
      L4_1(L5_1)
    end
  end
  L2_1 = _UPVALUE7_
  if L2_1 then
    L2_1 = _UPVALUE7_
    L3_1 = L2_1
    L2_1 = L2_1.FinishStep
    L4_1 = "PufferResUpdate"
    L5_1 = _UPVALUE8_.ELSR_Success
    L6_1 = ""
    L2_1(L3_1, L4_1, L5_1, L6_1)
    L2_1 = _UPVALUE1_
    L3_1 = "[LitePackageModule] DFGameLaunchManager:FinishStep PufferResUpdate"
    L2_1(L3_1)
  else
    L2_1 = _UPVALUE1_
    L3_1 = "[LitePackageModule] DFGameLaunchManager == nil!!"
    L2_1(L3_1)
  end
  L2_1 = _UPVALUE3_.IsBuildRegionGlobal
  L2_1 = L2_1()
  if not L2_1 then
    L2_1 = _UPVALUE3_.IsBuildRegionGA
    L2_1 = L2_1()
    if not L2_1 then
    end
  end
  L2_1 = _UPVALUE3_.pairs
  L3_1 = _UPVALUE9_
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = _ENV
    L8_1 = L7_1
    L7_1 = L7_1.CheckModuleAsync
    L9_1 = L6_1
    L7_1(L8_1, L9_1)
  end
  L2_1 = _UPVALUE3_.Facade
  L2_1 = L2_1.ConfigManager
  L3_1 = L2_1
  L2_1 = L2_1.SetString
  L4_1 = A0_1.versionCombineKey
  L5_1 = _UPVALUE10_
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.RegisterHDDownloadStatusMultiModule
  L2_1(L3_1)
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.CalcChildModuleState
  L2_1(L3_1)
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.StartCheckModuleInfosAsync
  L4_1 = true
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE4_
  L3_1 = L2_1
  L2_1 = L2_1.InitPackageReddot
  L2_1(L3_1)
  L2_1 = _UPVALUE3_.PLATFORM_ANDROID
  if not L2_1 then
    L2_1 = _UPVALUE3_.PLATFORM_IOS
    if not L2_1 then
      goto lbl_148
    end
  end
  L2_1 = _UPVALUE3_.Module
  L2_1 = L2_1.GCloudSDK
  L3_1 = L2_1
  L2_1 = L2_1.OnPufferDownloadFinish
  L2_1(L3_1)
  ::lbl_148::
  L2_1 = _UPVALUE11_
  if L2_1 then
    L2_1 = _UPVALUE3_.ApmUtil
    L2_1 = L2_1.IsNeedReleaseAfterMountedPak
    L2_1 = L2_1()
    if L2_1 then
      L2_1 = _UPVALUE11_.ReleaseOldPakReaders
      L3_1 = 0.001
      L2_1(L3_1)
    end
  end
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.CheckAndSetPakFileStateToNeedDownload
  L2_1(L3_1)
  L3_1 = A0_1
  L2_1 = A0_1.CheckAndDeletePreProcesDLCPak
  L2_1(L3_1)
end

-- Original source =?, lines 3696-3698.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:CheckPredownloadMD5]
LitePackageModule.CheckPredownloadMD5 = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.CheckPredownloadMD5
  L1_1(L2_1)
end

-- Original source =?, lines 3702-3704.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:CheckIsMapsDownload]
LitePackageModule.CheckIsMapsDownload = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1
  L3_1 = _ENV
  L4_1 = L3_1
  L3_1 = L3_1.CheckIsMapsDownload
  L5_1 = A1_1
  L6_1 = A2_1
  return L3_1(L4_1, L5_1, L6_1)
end

-- Original source =?, lines 3706-3708.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:GetQuestNameByMapId]
LitePackageModule.GetQuestNameByMapId = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.GetQuestNameByMapId
  L4_1 = A1_1
  return L2_1(L3_1, L4_1)
end

-- Original source =?, lines 3710-3712.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:GetLowModuleName]
LitePackageModule.GetLowModuleName = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.GetLowModuleName
  L4_1 = A1_1
  return L2_1(L3_1, L4_1)
end

-- Original source =?, lines 3714-3716.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:GetQuestNameByModuleName]
LitePackageModule.GetQuestNameByModuleName = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.GetQuestNameByModuleName
  L4_1 = A1_1
  return L2_1(L3_1, L4_1)
end

-- Original source =?, lines 3718-3720.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:GetDownloadCategary]
LitePackageModule.GetDownloadCategary = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.GetDownloadCategary
  L4_1 = A1_1
  return L2_1(L3_1, L4_1)
end

-- Original source =?, lines 3722-3724.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:IsDownloadedByModuleName]
LitePackageModule.IsDownloadedByModuleName = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.IsDownloadedByModuleName
  L4_1 = A1_1
  return L2_1(L3_1, L4_1)
end

-- Original source =?, lines 3726-3728.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:GetWeaponPartItemResDownloaded]
LitePackageModule.GetWeaponPartItemResDownloaded = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.GetWeaponPartItemResDownloaded
  return L1_1(L2_1)
end

-- Original source =?, lines 3731-3733.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:GetWeaponPartModuleKey]
LitePackageModule.GetWeaponPartModuleKey = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.GetWeaponPartModuleKey
  return L1_1(L2_1)
end

-- Original source =?, lines 3735-3737.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:GetRuntimeWeaponPartModuleKey]
LitePackageModule.GetRuntimeWeaponPartModuleKey = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.GetRuntimeWeaponPartModuleKey
  return L1_1(L2_1)
end

-- Original source =?, lines 3739-3741.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:SetUserBoolean]
LitePackageModule.SetUserBoolean = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1
  L3_1 = Facade
  L3_1 = L3_1.ConfigManager
  L4_1 = L3_1
  L3_1 = L3_1.SetBoolean
  L5_1 = A1_1
  L6_1 = A2_1
  L3_1(L4_1, L5_1, L6_1)
end

-- Original source =?, lines 3743-3745.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:DownloadHDCollection]
LitePackageModule.DownloadHDCollection = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.DownloadHDCollection
  L1_1(L2_1)
end

-- Original source =?, lines 3747-3749.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:UpdatePercentFloat]
LitePackageModule.UpdatePercentFloat = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = Module
  L2_1 = L2_1.GCloudSDK
  L3_1 = L2_1
  L2_1 = L2_1.UpdatePercentFloat
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 3751-3753.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:UpdateLoadingTips]
LitePackageModule.UpdateLoadingTips = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = Module
  L2_1 = L2_1.GCloudSDK
  L3_1 = L2_1
  L2_1 = L2_1.UpdateLoadingTips
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 3756-3759.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:GetHDCollectionNeedDownloadSize]
LitePackageModule.GetHDCollectionNeedDownloadSize = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.GetHDCollectionModuleName
  L1_1 = L1_1(L2_1)
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.GetTotalSizeByModuleName
  L4_1 = L1_1
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = _ENV
  L4_1 = L3_1
  L3_1 = L3_1.GetNowSizeByModuleName
  L5_1 = L1_1
  L3_1 = L3_1(L4_1, L5_1)
  L2_1 = L2_1 - L3_1
  return L2_1
end

-- Original source =?, lines 3761-3763.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:ResetAllDownloadedQuestIDs]
LitePackageModule.ResetAllDownloadedQuestIDs = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.ResetAllDownloadedQuestIDs
  L1_1(L2_1)
end

-- Original source =?, lines 3765-3773.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:SendDownloadSettingInfo]
LitePackageModule.SendDownloadSettingInfo = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1
  L3_1 = pb
  L3_1 = L3_1.DownloadSettingInfo
  L4_1 = L3_1
  L3_1 = L3_1.New
  L3_1 = L3_1(L4_1)
  L3_1.DownLoadMode = 0
  L3_1.DefinitionChange = 0
  L3_1.PackageCleanUP = 0
  L3_1.PackageFix = 0
  L3_1[A1_1] = A2_1
  L4_1 = LogAnalysisTool
  L4_1 = L4_1.AddTglog
  L5_1 = L3_1
  L4_1(L5_1)
end

-- Original source =?, lines 3775-3791.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:GetPointFromLUT]
LitePackageModule.GetPointFromLUT = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = A0_1.curveLUT
  if L2_1 == nil then
    L2_1 = {}
    L3_1 = {}
    L3_1.x = 0
    L3_1.y = 0
    L4_1 = {}
    L4_1.x = 0.23
    L4_1.y = 0.67
    L5_1 = {}
    L5_1.x = 0.73
    L5_1.y = 0.73
    L6_1 = {}
    L6_1.x = 1
    L6_1.y = 1
    L2_1[1] = L3_1
    L2_1[2] = L4_1
    L2_1[3] = L5_1
    L2_1[4] = L6_1
    L4_1 = A0_1
    L3_1 = A0_1.PrecomputeCurve
    L5_1 = L2_1
    L6_1 = 1000
    L3_1 = L3_1(L4_1, L5_1, L6_1)
    A0_1.curveLUT = L3_1
  end
  L2_1 = A0_1.curveLUT
  if L2_1 ~= nil then
    L2_1 = math
    L2_1 = L2_1.floor
    L3_1 = A0_1.curveLUT
    L3_1 = #L3_1
    L3_1 = A1_1 * L3_1
    L2_1 = L2_1(L3_1)
    L3_1 = math
    L3_1 = L3_1.min
    L4_1 = L2_1
    L5_1 = A0_1.curveLUT
    L5_1 = #L5_1
    L3_1 = L3_1(L4_1, L5_1)
    L2_1 = L3_1
    L3_1 = A0_1.curveLUT
    L3_1 = L3_1[L2_1]
    return L3_1
  end
  return A1_1
end

-- Original source =?, lines 3793-3795.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:EasyProgress]
LitePackageModule.EasyProgress = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1)
  local L6_1, L7_1, L8_1
  L6_1 = 1 - A5_1
  L6_1 = L6_1 ^ 3
  L6_1 = L6_1 * A1_1
  L7_1 = 3 * A5_1
  L8_1 = 1 - A5_1
  L8_1 = L8_1 ^ 2
  L7_1 = L7_1 * L8_1
  L7_1 = L7_1 * A2_1
  L6_1 = L6_1 + L7_1
  L7_1 = A5_1 ^ 2
  L7_1 = 3 * L7_1
  L8_1 = 1 - A5_1
  L7_1 = L7_1 * L8_1
  L7_1 = L7_1 * A3_1
  L6_1 = L6_1 + L7_1
  L7_1 = A5_1 ^ 3
  L7_1 = L7_1 * A4_1
  L6_1 = L6_1 + L7_1
  return L6_1
end

-- Original source =?, lines 3798-3808.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:CubicBezier]
LitePackageModule.CubicBezier = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1)
  local L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  L6_1 = 1 - A5_1
  L7_1 = L6_1 * L6_1
  L8_1 = A5_1 * A5_1
  L9_1 = L7_1 * L6_1
  L10_1 = L8_1 * A5_1
  L11_1 = A1_1.x
  L11_1 = L9_1 * L11_1
  L12_1 = 3 * L7_1
  L12_1 = L12_1 * A5_1
  L13_1 = A2_1.x
  L12_1 = L12_1 * L13_1
  L11_1 = L11_1 + L12_1
  L12_1 = 3 * L6_1
  L12_1 = L12_1 * L8_1
  L13_1 = A3_1.x
  L12_1 = L12_1 * L13_1
  L11_1 = L11_1 + L12_1
  L12_1 = A4_1.x
  L12_1 = L10_1 * L12_1
  L11_1 = L11_1 + L12_1
  L12_1 = A1_1.y
  L12_1 = L9_1 * L12_1
  L13_1 = 3 * L7_1
  L13_1 = L13_1 * A5_1
  L14_1 = A2_1.y
  L13_1 = L13_1 * L14_1
  L12_1 = L12_1 + L13_1
  L13_1 = 3 * L6_1
  L13_1 = L13_1 * L8_1
  L14_1 = A3_1.y
  L13_1 = L13_1 * L14_1
  L12_1 = L12_1 + L13_1
  L13_1 = A4_1.y
  L13_1 = L10_1 * L13_1
  L12_1 = L12_1 + L13_1
  L13_1 = {}
  L13_1.x = L11_1
  L13_1.y = L12_1
  return L13_1
end

-- Original source =?, lines 3810-3818.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:PrecomputeCurve]
LitePackageModule.PrecomputeCurve = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L3_1 = {}
  L4_1 = 0
  L5_1 = A2_1
  L6_1 = 1
  for L7_1 = L4_1, L5_1, L6_1 do
    L8_1 = L7_1 / A2_1
    L10_1 = A0_1
    L9_1 = A0_1.CubicBezier
    L11_1 = A1_1[1]
    L12_1 = A1_1[2]
    L13_1 = A1_1[3]
    L14_1 = A1_1[4]
    L15_1 = L8_1
    L9_1 = L9_1(L10_1, L11_1, L12_1, L13_1, L14_1, L15_1)
    L3_1[L7_1] = L9_1
  end
  return L3_1
end

-- Original source =?, lines 3821-3823.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:CachQuestToDownload]
LitePackageModule.CachQuestToDownload = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.CachQuestToDownload
  L1_1(L2_1)
end

-- Original source =?, lines 3825-3827.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:ClearQuestToDownload]
LitePackageModule.ClearQuestToDownload = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.ClearQuestToDownload
  L1_1(L2_1)
end

-- Original source =?, lines 3829-3831.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:CheckWIFIDownloadQuests]
LitePackageModule.CheckWIFIDownloadQuests = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.CheckWIFIDownloadQuests
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 3834-3836.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:GetSystemDownloadModuleName]
LitePackageModule.GetSystemDownloadModuleName = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.GetSystemDownloadModuleName
  L4_1 = A1_1
  return L2_1(L3_1, L4_1)
end

-- Original source =?, lines 3838-3840.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:CheckHasPackageReddot]
LitePackageModule.CheckHasPackageReddot = function(A0_1)
  local L1_1
  L1_1 = CheckHasPackageReddot
  return L1_1()
end

-- Original source =?, lines 3842-3844.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:InitPackageReddot]
LitePackageModule.InitPackageReddot = function(A0_1)
  local L1_1
  L1_1 = InitPackageReddot
  L1_1()
end

-- Original source =?, lines 3846-3848.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:ReleasePufferDownloader]
LitePackageModule.ReleasePufferDownloader = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.ReleasePufferDownloader
  L1_1(L2_1)
end

-- Original source =?, lines 3850-3852.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:GetCantReportReason]
LitePackageModule.GetCantReportReason = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.GetCantReportReason
  return L1_1(L2_1)
end

-- Original source =?, lines 3854-3856.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:MountMapPakByMapId]
LitePackageModule.MountMapPakByMapId = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.MountMapPakByMapId
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 3858-3860.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:UnMountMapPakByMapId]
LitePackageModule.UnMountMapPakByMapId = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.UnMountMapPakByMapId
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 3863-3866.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:GetNetworkState]
LitePackageModule.GetNetworkState = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.GetNetworkState
  L1_1 = L1_1(L2_1)
  return L1_1
end

-- Original source =?, lines 3872-3884.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:IsMobileOrMobileEditor]
LitePackageModule.IsMobileOrMobileEditor = function(A0_1)
  local L1_1
  L1_1 = PLATFORM_WINDOWS
  if L1_1 then
    L1_1 = IsWeGameEnabled
    L1_1 = L1_1()
    if L1_1 then
      L1_1 = false
      return L1_1
    else
      L1_1 = IsInEditor
      L1_1 = L1_1()
      if L1_1 then
        L1_1 = IsHD
        L1_1 = L1_1()
        if not L1_1 then
          L1_1 = true
          return L1_1
        end
      end
    end
  else
    L1_1 = IsMobile
    L1_1 = L1_1()
    if L1_1 then
      L1_1 = true
      return L1_1
    end
  end
  L1_1 = false
  return L1_1
end

-- Original source =?, lines 3886-3924.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:GetModeRecommendation]
LitePackageModule.GetModeRecommendation = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L1_1 = A0_1.CurRecommendatedMode
  if L1_1 == nil then
    A0_1.CurRecommendatedMode = "SOL"
    L1_1 = IsBuildRegionCN
    L1_1 = L1_1()
    if L1_1 then
      L1_1 = A0_1.CurRecommendatedMode
      return L1_1
    end
    L1_1 = Facade
    L1_1 = L1_1.TableManager
    L2_1 = L1_1
    L1_1 = L1_1.GetTable
    L3_1 = "ModeRecommendation"
    L1_1 = L1_1(L2_1, L3_1)
    if not L1_1 then
      L2_1 = _UPVALUE1_
      L3_1 = "[LitePackageModule] ModeRecommendationDataTable not valid"
      L2_1(L3_1)
      L2_1 = A0_1.CurRecommendatedMode
      return L2_1
    end
    L2_1 = "9999"
    L3_1 = _UPVALUE2_.GetDefaultLocale
    L3_1 = L3_1()
    L4_1 = string
    L4_1 = L4_1.gsub
    L5_1 = L3_1
    L6_1 = "_"
    L7_1 = "-"
    L4_1 = L4_1(L5_1, L6_1, L7_1)
    L3_1 = L4_1
    L4_1 = _UPVALUE1_
    L5_1 = "[LitePackageModule] Locale:"
    L6_1 = tostring
    L7_1 = L3_1
    L6_1 = L6_1(L7_1)
    L5_1 = L5_1 .. L6_1
    L4_1(L5_1)
    L4_1 = string
    L4_1 = L4_1.split
    L5_1 = L3_1
    L6_1 = "-"
    L4_1 = L4_1(L5_1, L6_1)
    L5_1 = #L4_1
    if L5_1 == 2 then
      L5_1 = string
      L5_1 = L5_1.isempty
      L6_1 = L4_1[2]
      L5_1 = L5_1(L6_1)
      if not L5_1 then
        L5_1 = string
        L5_1 = L5_1.lower
        L6_1 = L4_1[2]
        L5_1 = L5_1(L6_1)
        L2_1 = L5_1
      end
    end
    A0_1.curDeviceRegionCode = L2_1
    L5_1 = pairs
    L6_1 = L1_1
    L5_1, L6_1, L7_1 = L5_1(L6_1)
    for L8_1, L9_1 in L5_1, L6_1, L7_1 do
      L10_1 = string
      L10_1 = L10_1.lower
      L11_1 = L9_1.RegionCode
      L10_1 = L10_1(L11_1)
      if L10_1 == L2_1 then
        L11_1 = A0_1
        L10_1 = A0_1.IsMobileOrMobileEditor
        L10_1 = L10_1(L11_1)
        if L10_1 then
          L10_1 = L9_1.PriorityModeMobile
          A0_1.CurRecommendatedMode = L10_1
        else
          L10_1 = L9_1.PriorityModePC
          A0_1.CurRecommendatedMode = L10_1
        end
        L10_1 = _UPVALUE1_
        L11_1 = "[LitePackageModule] Recom Mode:"
        L12_1 = tostring
        L13_1 = A0_1.CurRecommendatedMode
        L12_1 = L12_1(L13_1)
        L13_1 = " curRegionCode:"
        L14_1 = tostring
        L15_1 = L2_1
        L14_1 = L14_1(L15_1)
        L11_1 = L11_1 .. L12_1 .. L13_1 .. L14_1
        L10_1(L11_1)
        L10_1 = A0_1.CurRecommendatedMode
        return L10_1
      end
    end
  end
  L1_1 = A0_1.CurRecommendatedMode
  return L1_1
end

-- Original source =?, lines 3926-3931.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:GetDeviceRegionCode]
LitePackageModule.GetDeviceRegionCode = function(A0_1)
  local L1_1
  L1_1 = A0_1.curDeviceRegionCode
  if L1_1 then
    L1_1 = A0_1.curDeviceRegionCode
    return L1_1
  end
  L1_1 = ""
  return L1_1
end

-- Original source =?, lines 3933-3938.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:GetReportDownloadSelectInfo]
LitePackageModule.GetReportDownloadSelectInfo = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = A0_1.curDeviceRegionCode
  if L1_1 then
    L1_1 = "DeviceRegionCode:"
    L2_1 = tostring
    L3_1 = A0_1.curDeviceRegionCode
    L2_1 = L2_1(L3_1)
    L1_1 = L1_1 .. L2_1
    return L1_1
  end
  L1_1 = ""
  return L1_1
end

-- Original source =?, lines 3942-3981.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:CalcNewUpdateCombine_CombineStateCheck]
LitePackageModule.CalcNewUpdateCombine_CombineStateCheck = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L1_1 = Facade
  L1_1 = L1_1.ConfigManager
  L2_1 = L1_1
  L1_1 = L1_1.GetString
  L3_1 = A0_1.versionCombineKey
  L4_1 = _UPVALUE1_
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  L2_1 = false
  L3_1 = false
  L4_1 = nil
  L5_1 = _UPVALUE1_
  if L1_1 == L5_1 then
    L5_1 = A0_1.localVersion
    L6_1 = A0_1.nowVersion
    if L5_1 ~= nil and L5_1 ~= "" and L5_1 ~= L6_1 then
      L7_1 = _UPVALUE2_
      L8_1 = L7_1
      L7_1 = L7_1.GetCombinePatchMainfestFileName
      L7_1 = L7_1(L8_1)
      L8_1 = _UPVALUE2_
      L9_1 = L8_1
      L8_1 = L8_1.GetCombineCachedMainfestFileName
      L8_1 = L8_1(L9_1)
      if L7_1 ~= nil and L7_1 ~= "" then
        L9_1 = _UPVALUE3_.IsShipping
        L9_1 = L9_1()
        L10_1 = _UPVALUE4_
        L11_1 = L10_1
        L10_1 = L10_1.GetSavedPath
        L12_1 = L9_1
        L13_1 = "Puffer"
        L10_1 = L10_1(L11_1, L12_1, L13_1)
        L4_1 = L10_1
        L10_1 = _UPVALUE5_.Ext_FileExists
        L11_1 = L4_1
        L12_1 = "/"
        L13_1 = L7_1
        L11_1 = L11_1 .. L12_1 .. L13_1
        L10_1 = L10_1(L11_1)
        L2_1 = L10_1
        L10_1 = _UPVALUE5_.Ext_FileExists
        L11_1 = L4_1
        L12_1 = "/"
        L13_1 = L8_1
        L11_1 = L11_1 .. L12_1 .. L13_1
        L10_1 = L10_1(L11_1)
        L3_1 = L10_1
      end
    else
      L7_1 = false
      L8_1 = nil
      return L7_1, L8_1
    end
  else
    L5_1 = _UPVALUE6_
    if L1_1 == L5_1 then
      L5_1 = _UPVALUE2_
      L6_1 = L5_1
      L5_1 = L5_1.GetCombinePatchMainfestFileName
      L5_1 = L5_1(L6_1)
      L6_1 = _UPVALUE2_
      L7_1 = L6_1
      L6_1 = L6_1.GetCombineCachedMainfestFileName
      L6_1 = L6_1(L7_1)
      if L5_1 ~= nil and L5_1 ~= "" then
        L7_1 = _UPVALUE3_.IsShipping
        L7_1 = L7_1()
        L8_1 = _UPVALUE4_
        L9_1 = L8_1
        L8_1 = L8_1.GetSavedPath
        L10_1 = L7_1
        L11_1 = "Puffer"
        L8_1 = L8_1(L9_1, L10_1, L11_1)
        L4_1 = L8_1
        L8_1 = _UPVALUE5_.Ext_FileExists
        L9_1 = L4_1
        L10_1 = "/"
        L11_1 = L5_1
        L9_1 = L9_1 .. L10_1 .. L11_1
        L8_1 = L8_1(L9_1)
        L2_1 = L8_1
        L8_1 = _UPVALUE5_.Ext_FileExists
        L9_1 = L4_1
        L10_1 = "/"
        L11_1 = L6_1
        L9_1 = L9_1 .. L10_1 .. L11_1
        L8_1 = L8_1(L9_1)
        L3_1 = L8_1
      end
    else
      L5_1 = false
      L6_1 = nil
      return L5_1, L6_1
    end
  end
  if not L2_1 or not L3_1 then
    L5_1 = false
    L6_1 = nil
    return L5_1, L6_1
  end
  L5_1 = true
  L6_1 = L4_1
  return L5_1, L6_1
end

-- Original source =?, lines 3984-4008.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:CalcNewUpdateCombine_BuildBeforeLoginPaks]
LitePackageModule.CalcNewUpdateCombine_BuildBeforeLoginPaks = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
  if A1_1 == nil or A1_1 == "" then
    L2_1 = nil
    return L2_1
  end
  L3_1 = A0_1
  L2_1 = A0_1.RegisterRuntimeDownloadModule
  L4_1 = A1_1
  L5_1 = true
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  if L2_1 ~= nil then
    L3_1 = type
    L4_1 = L2_1
    L3_1 = L3_1(L4_1)
    if L3_1 == "table" then
      goto lbl_20
    end
  end
  L3_1 = nil
  do return L3_1 end
  ::lbl_20::
  L3_1 = {}
  L4_1 = {}
  L5_1 = pairs
  L6_1 = L2_1
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L10_1 = _UPVALUE1_
    L11_1 = L10_1
    L10_1 = L10_1.GetPakNamesByModuleName
    L12_1 = L9_1
    L13_1 = true
    L10_1 = L10_1(L11_1, L12_1, L13_1)
    if L10_1 ~= nil then
      L11_1 = #L10_1
      if 0 < L11_1 then
        L11_1 = pairs
        L12_1 = L10_1
        L11_1, L12_1, L13_1 = L11_1(L12_1)
        for L14_1, L15_1 in L11_1, L12_1, L13_1 do
          L16_1 = L3_1[L15_1]
          if L16_1 ~= true then
            L3_1[L15_1] = true
            L16_1 = table
            L16_1 = L16_1.insert
            L17_1 = L4_1
            L18_1 = L15_1
            L16_1(L17_1, L18_1)
          end
        end
      end
    end
  end
  return L4_1
end

-- Original source =?, lines 4011-4069.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:CalcNewUpdateCombine_BuildOldPakList]
LitePackageModule.CalcNewUpdateCombine_BuildOldPakList = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1
  L3_1 = _ENV
  L4_1 = L3_1
  L3_1 = L3_1.GetLastVersionAllPaks
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    L3_1 = {}
  end
  L4_1 = {}
  L5_1 = _UPVALUE1_.pairs
  L6_1 = L3_1
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L11_1 = A0_1
    L10_1 = A0_1.GetPakIndexByPakName
    L12_1 = L9_1
    L10_1 = L10_1(L11_1, L12_1)
    if L10_1 ~= nil then
      L4_1[L10_1] = L9_1
    end
  end
  L5_1 = {}
  L6_1 = {}
  L7_1 = _UPVALUE1_.ipairs
  L8_1 = A1_1
  L7_1, L8_1, L9_1 = L7_1(L8_1)
  for L10_1, L11_1 in L7_1, L8_1, L9_1 do
    L13_1 = A0_1
    L12_1 = A0_1.GetPakIndexByPakName
    L14_1 = L11_1
    L12_1 = L12_1(L13_1, L14_1)
    if L12_1 ~= nil then
      L13_1 = _UPVALUE1_.pairs
      L14_1 = L3_1
      L13_1, L14_1, L15_1 = L13_1(L14_1)
      for L16_1, L17_1 in L13_1, L14_1, L15_1 do
        L19_1 = A0_1
        L18_1 = A0_1.GetPakIndexByPakName
        L20_1 = L17_1
        L18_1 = L18_1(L19_1, L20_1)
        if L18_1 ~= nil and L12_1 == L18_1 then
          L19_1 = A2_1
          L20_1 = "/"
          L21_1 = L17_1
          L19_1 = L19_1 .. L20_1 .. L21_1
          L20_1 = _UPVALUE2_.Ext_FileExists
          L21_1 = L19_1
          L20_1 = L20_1(L21_1)
          if L20_1 then
            L20_1 = _ENV
            L21_1 = L20_1
            L20_1 = L20_1.GetPakCombinedCount
            L22_1 = L17_1
            L20_1 = L20_1(L21_1, L22_1)
            L21_1 = A2_1
            L22_1 = "/"
            L23_1 = L11_1
            L21_1 = L21_1 .. L22_1 .. L23_1
            L22_1 = _UPVALUE2_.Ext_FileExists
            L23_1 = L21_1
            L22_1 = L22_1(L23_1)
            if L20_1 < 2 and L22_1 == false then
              L23_1 = L5_1[L17_1]
              if L23_1 ~= true then
                L23_1 = _UPVALUE1_.table
                L23_1 = L23_1.insert
                L24_1 = L6_1
                L25_1 = L17_1
                L23_1(L24_1, L25_1)
                L5_1[L17_1] = true
                L23_1 = _UPVALUE3_
                L24_1 = "CalcNewUpdateCombineDownloadSize exists old pakname: "
                L25_1 = L17_1
                L24_1 = L24_1 .. L25_1
                L23_1(L24_1)
              end
            end
          end
          break
        end
      end
    end
  end
  L8_1 = A0_1
  L7_1 = A0_1.GetSpecialPakIndexLoginCombine
  L7_1 = L7_1(L8_1)
  if L7_1 ~= nil then
    L8_1 = #L7_1
    if 0 < L8_1 then
      L8_1 = _UPVALUE1_.pairs
      L9_1 = L7_1
      L8_1, L9_1, L10_1 = L8_1(L9_1)
      for L11_1, L12_1 in L8_1, L9_1, L10_1 do
        L13_1 = L4_1[L12_1]
        if L13_1 ~= nil then
          L14_1 = _UPVALUE2_.Ext_FileExists
          L15_1 = A2_1
          L16_1 = "/"
          L17_1 = L13_1
          L15_1 = L15_1 .. L16_1 .. L17_1
          L14_1 = L14_1(L15_1)
          if L14_1 then
            L14_1 = L5_1[L13_1]
            if L14_1 ~= true then
              L14_1 = _UPVALUE1_.table
              L14_1 = L14_1.insert
              L15_1 = L6_1
              L16_1 = L13_1
              L14_1(L15_1, L16_1)
              L5_1[L13_1] = true
              L14_1 = _UPVALUE3_
              L15_1 = "CalcNewUpdateCombineDownloadSize Set Special Pak, exists old pakname: "
              L16_1 = L13_1
              L15_1 = L15_1 .. L16_1
              L14_1(L15_1)
            end
          end
        end
      end
    end
  end
  L8_1 = _UPVALUE3_
  L9_1 = _UPVALUE1_.string
  L9_1 = L9_1.format
  L10_1 = "[LitePackageModule] CalcNewUpdateCombineDownloadSize BuildOldPakList: oldExist=%d"
  L11_1 = #L6_1
  L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1 = L9_1(L10_1, L11_1)
  L8_1(L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1)
  L8_1 = L6_1
  L9_1 = L4_1
  return L8_1, L9_1
end

-- Original source =?, lines 4072-4217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:CalcNewUpdateCombine_BuildDownloadCollection]
LitePackageModule.CalcNewUpdateCombine_BuildDownloadCollection = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1
  L4_1 = {}
  L5_1 = _ENV
  L6_1 = L5_1
  L5_1 = L5_1.GetAllCombineMainfestPaks
  L5_1 = L5_1(L6_1)
  if L5_1 ~= nil then
    L6_1 = #L5_1
    if 0 < L6_1 then
      L6_1 = _UPVALUE1_.ipairs
      L7_1 = L5_1
      L6_1, L7_1, L8_1 = L6_1(L7_1)
      for L9_1, L10_1 in L6_1, L7_1, L8_1 do
        L12_1 = A0_1
        L11_1 = A0_1.GetPakIndexByPakName
        L13_1 = L10_1
        L11_1 = L11_1(L12_1, L13_1)
        if L11_1 ~= nil then
          L4_1[L11_1] = L10_1
          L12_1 = _UPVALUE2_
          L13_1 = "CalcNewUpdateCombineDownloadSize add to quickPatchMainfestPak pakName: "
          L14_1 = L10_1
          L13_1 = L13_1 .. L14_1
          L12_1(L13_1)
        end
      end
    end
  end
  L6_1 = {}
  L7_1 = _ENV
  L8_1 = L7_1
  L7_1 = L7_1.GetAllCombineCachedMainfestPaks
  L7_1 = L7_1(L8_1)
  if L7_1 ~= nil then
    L8_1 = #L7_1
    if 0 < L8_1 then
      L8_1 = _UPVALUE1_.ipairs
      L9_1 = L7_1
      L8_1, L9_1, L10_1 = L8_1(L9_1)
      for L11_1, L12_1 in L8_1, L9_1, L10_1 do
        L14_1 = A0_1
        L13_1 = A0_1.GetPakIndexByPakName
        L15_1 = L12_1
        L13_1 = L13_1(L14_1, L15_1)
        if L13_1 ~= nil then
          L6_1[L13_1] = L12_1
          L14_1 = _UPVALUE2_
          L15_1 = "CalcNewUpdateCombineDownloadSize add to quickCachedMainfestPak pakName:"
          L16_1 = L12_1
          L15_1 = L15_1 .. L16_1
          L14_1(L15_1)
        end
      end
    end
  end
  L8_1 = {}
  L9_1 = A0_1.combinePath
  if not L9_1 then
    L9_1 = ""
  end
  L10_1 = {}
  L11_1 = _UPVALUE1_.pairs
  L12_1 = A1_1
  L11_1, L12_1, L13_1 = L11_1(L12_1)
  for L14_1, L15_1 in L11_1, L12_1, L13_1 do
    L17_1 = A0_1
    L16_1 = A0_1.GetPakIndexByPakName
    L18_1 = L15_1
    L16_1 = L16_1(L17_1, L18_1)
    if L16_1 == nil then
      L17_1 = _UPVALUE1_.table
      L17_1 = L17_1.insert
      L18_1 = L8_1
      L19_1 = L15_1
      L17_1(L18_1, L19_1)
      L17_1 = _UPVALUE2_
      L18_1 = "CalcNewUpdateCombineDownloadSize pakIndex is nil, fallback add: "
      L19_1 = L15_1
      L18_1 = L18_1 .. L19_1
      L17_1(L18_1)
    else
      L17_1 = L4_1[L16_1]
      L18_1 = L6_1[L16_1]
      if L17_1 == nil and L18_1 == nil then
        L19_1 = _UPVALUE1_.table
        L19_1 = L19_1.insert
        L20_1 = L8_1
        L21_1 = L15_1
        L19_1(L20_1, L21_1)
        L19_1 = _UPVALUE2_
        L20_1 = "CalcNewUpdateCombineDownloadSize UpdatePakRecombinePaks has no patch and cached pak: "
        L21_1 = L15_1
        L20_1 = L20_1 .. L21_1
        L19_1(L20_1)
      elseif L17_1 == nil and L18_1 ~= nil then
        L19_1 = A2_1
        L20_1 = "/"
        L21_1 = A0_1.combinePath
        if not L21_1 then
          L21_1 = ""
        end
        L22_1 = "/cached/"
        L23_1 = L18_1
        L19_1 = L19_1 .. L20_1 .. L21_1 .. L22_1 .. L23_1
        L20_1 = _UPVALUE3_.Ext_FileExists
        L21_1 = L19_1
        L20_1 = L20_1(L21_1)
        if L20_1 == false then
          L20_1 = A0_1.DictCouldBeCachedPakIndexs
          if L20_1 then
            L20_1 = A0_1.DictCouldBeCachedPakIndexs
            L20_1 = L20_1[L16_1]
          end
          if L20_1 ~= true then
            L21_1 = _UPVALUE1_.table
            L21_1 = L21_1.insert
            L22_1 = L8_1
            L23_1 = L18_1
            L21_1(L22_1, L23_1)
            L21_1 = _UPVALUE2_
            L22_1 = "CalcNewUpdateCombineDownloadSize UpdatePakRecombinePaks has only cached pak (cached not exist): "
            L23_1 = L18_1
            L22_1 = L22_1 .. L23_1
            L21_1(L22_1)
          else
            L21_1 = _UPVALUE2_
            L22_1 = "CalcNewUpdateCombineDownloadSize UpdatePakRecombinePaks has only cached pak, already in local: "
            L23_1 = L15_1
            L22_1 = L22_1 .. L23_1
            L21_1(L22_1)
          end
        end
        L10_1[L16_1] = true
      elseif L17_1 ~= nil and L18_1 == nil then
        L19_1 = A2_1
        L20_1 = "/"
        L21_1 = L9_1
        L22_1 = "/patch/"
        L23_1 = L17_1
        L19_1 = L19_1 .. L20_1 .. L21_1 .. L22_1 .. L23_1
        L20_1 = _UPVALUE3_.Ext_FileExists
        L21_1 = L19_1
        L20_1 = L20_1(L21_1)
        if L20_1 == false then
          L20_1 = _UPVALUE1_.table
          L20_1 = L20_1.insert
          L21_1 = L8_1
          L22_1 = L17_1
          L20_1(L21_1, L22_1)
          L20_1 = _UPVALUE2_
          L21_1 = "CalcNewUpdateCombineDownloadSize UpdatePakRecombinePaks has only patch pak: "
          L22_1 = L17_1
          L21_1 = L21_1 .. L22_1
          L20_1(L21_1)
        end
        L10_1[L16_1] = true
      else
        L19_1 = A2_1
        L20_1 = "/"
        L21_1 = A0_1.combinePath
        if not L21_1 then
          L21_1 = ""
        end
        L22_1 = "/patch/"
        L23_1 = L17_1
        L19_1 = L19_1 .. L20_1 .. L21_1 .. L22_1 .. L23_1
        L20_1 = _UPVALUE3_.Ext_FileExists
        L21_1 = L19_1
        L20_1 = L20_1(L21_1)
        if L20_1 == false then
          L20_1 = _UPVALUE1_.table
          L20_1 = L20_1.insert
          L21_1 = L8_1
          L22_1 = L17_1
          L20_1(L21_1, L22_1)
          L20_1 = _UPVALUE2_
          L21_1 = "CalcNewUpdateCombineDownloadSize UpdatePakRecombinePaks has patch and cached pak (patch not exist): "
          L22_1 = L17_1
          L21_1 = L21_1 .. L22_1
          L20_1(L21_1)
        end
        L20_1 = A2_1
        L21_1 = "/"
        L22_1 = A0_1.combinePath
        if not L22_1 then
          L22_1 = ""
        end
        L23_1 = "/cached/"
        L24_1 = L18_1
        L20_1 = L20_1 .. L21_1 .. L22_1 .. L23_1 .. L24_1
        L21_1 = _UPVALUE3_.Ext_FileExists
        L22_1 = L20_1
        L21_1 = L21_1(L22_1)
        if L21_1 == false then
          L21_1 = A0_1.DictCouldBeCachedPakIndexs
          if L21_1 then
            L21_1 = A0_1.DictCouldBeCachedPakIndexs
            L21_1 = L21_1[L16_1]
          end
          if L21_1 ~= true then
            L22_1 = _UPVALUE1_.table
            L22_1 = L22_1.insert
            L23_1 = L8_1
            L24_1 = L18_1
            L22_1(L23_1, L24_1)
            L22_1 = _UPVALUE2_
            L23_1 = "CalcNewUpdateCombineDownloadSize UpdatePakRecombinePaks has patch and cached pak (cached not exist): "
            L24_1 = L18_1
            L23_1 = L23_1 .. L24_1
            L22_1(L23_1)
          else
            L22_1 = _UPVALUE2_
            L23_1 = "CalcNewUpdateCombineDownloadSize UpdatePakRecombinePaks has patch and cached pak, cached already in local: "
            L24_1 = L15_1
            L23_1 = L23_1 .. L24_1
            L22_1(L23_1)
          end
        end
        L10_1[L16_1] = true
      end
    end
  end
  if A3_1 ~= nil then
    L11_1 = #A3_1
    if 0 < L11_1 then
      L11_1 = _UPVALUE1_.ipairs
      L12_1 = A3_1
      L11_1, L12_1, L13_1 = L11_1(L12_1)
      for L14_1, L15_1 in L11_1, L12_1, L13_1 do
        L17_1 = A0_1
        L16_1 = A0_1.GetPakIndexByPakName
        L18_1 = L15_1
        L16_1 = L16_1(L17_1, L18_1)
        L17_1 = A2_1
        L18_1 = "/"
        L19_1 = L15_1
        L17_1 = L17_1 .. L18_1 .. L19_1
        L18_1 = _UPVALUE3_.Ext_FileExists
        L19_1 = L17_1
        L18_1 = L18_1(L19_1)
        if L18_1 == false then
          if L16_1 ~= nil then
            L19_1 = L10_1[L16_1]
          end
          if L19_1 ~= true then
            L19_1 = A0_1.DictCouldBeCachedPakIndexs
            if L19_1 then
              L19_1 = A0_1.DictCouldBeCachedPakIndexs
              L19_1 = L19_1[L16_1]
            end
            if L19_1 ~= true then
              L20_1 = _UPVALUE1_.table
              L20_1 = L20_1.insert
              L21_1 = L8_1
              L22_1 = L15_1
              L20_1(L21_1, L22_1)
              if L16_1 ~= nil then
                L10_1[L16_1] = true
              end
              L20_1 = _UPVALUE2_
              L21_1 = "CalcNewUpdateCombineDownloadSize add now version pak (not exist locally): "
              L22_1 = L15_1
              L21_1 = L21_1 .. L22_1
              L20_1(L21_1)
            else
              L20_1 = _UPVALUE2_
              L21_1 = "CalcNewUpdateCombineDownloadSize add now version pak (not exist locally but in preprocess cache) ignore: "
              L22_1 = L15_1
              L21_1 = L21_1 .. L22_1
              L20_1(L21_1)
            end
          end
        elseif L16_1 ~= nil then
          L10_1[L16_1] = true
        end
      end
    end
  end
  L12_1 = A0_1
  L11_1 = A0_1.GetSpecialPakIndex
  L11_1 = L11_1(L12_1)
  if L11_1 ~= nil then
    L12_1 = #L11_1
    if 0 < L12_1 then
      L12_1 = _UPVALUE1_.ipairs
      L13_1 = L11_1
      L12_1, L13_1, L14_1 = L12_1(L13_1)
      for L15_1, L16_1 in L12_1, L13_1, L14_1 do
        L17_1 = L4_1[L16_1]
        L18_1 = L6_1[L16_1]
        if L17_1 ~= nil then
          L19_1 = _UPVALUE1_.table
          L19_1 = L19_1.insert
          L20_1 = L8_1
          L21_1 = L17_1
          L19_1(L20_1, L21_1)
          L19_1 = _UPVALUE2_
          L20_1 = "CalcNewUpdateCombineDownloadSize add specialPakIndex patch: "
          L21_1 = L17_1
          L20_1 = L20_1 .. L21_1
          L19_1(L20_1)
          L19_1 = L10_1[L16_1]
          if L19_1 == nil then
            L10_1[L16_1] = true
          end
        end
        if L18_1 ~= nil then
          L19_1 = A0_1.DictCouldBeCachedPakIndexs
          if L19_1 then
            L19_1 = A0_1.DictCouldBeCachedPakIndexs
            L19_1 = L19_1[L16_1]
          end
          if L19_1 ~= true then
            L20_1 = _UPVALUE1_.table
            L20_1 = L20_1.insert
            L21_1 = L8_1
            L22_1 = L18_1
            L20_1(L21_1, L22_1)
            L20_1 = _UPVALUE4_
            L21_1 = "CalcNewUpdateCombineDownloadSize add cachedPakName in preprocess, ignore cachedPakName: "
            L22_1 = L18_1
            L21_1 = L21_1 .. L22_1
            L20_1(L21_1)
          else
            L20_1 = _UPVALUE2_
            L21_1 = "CalcNewUpdateCombineDownloadSize add specialPakIndex cach: "
            L22_1 = L18_1
            L21_1 = L21_1 .. L22_1
            L20_1(L21_1)
          end
          L20_1 = L10_1[L16_1]
          if L20_1 == nil then
            L10_1[L16_1] = true
          end
        end
      end
    end
  end
  L12_1 = L8_1
  L13_1 = L10_1
  return L12_1, L13_1
end

-- Original source =?, lines 4220-4239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:CalcNewUpdateCombine_SumTotalSize]
LitePackageModule.CalcNewUpdateCombine_SumTotalSize = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
  L2_1 = A0_1.combinePath
  if not L2_1 then
    L2_1 = ""
  end
  L3_1 = 0
  L4_1 = {}
  L5_1 = pairs
  L6_1 = A1_1
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L10_1 = L9_1
    L11_1 = string
    L11_1 = L11_1.find
    L12_1 = L9_1
    L13_1 = "patch"
    L11_1 = L11_1(L12_1, L13_1)
    if L11_1 then
      L11_1 = L2_1
      L12_1 = "/patch/"
      L13_1 = L9_1
      L10_1 = L11_1 .. L12_1 .. L13_1
    else
      L11_1 = string
      L11_1 = L11_1.find
      L12_1 = L9_1
      L13_1 = "cached"
      L11_1 = L11_1(L12_1, L13_1)
      if L11_1 then
        L11_1 = L2_1
        L12_1 = "/cached/"
        L13_1 = L9_1
        L10_1 = L11_1 .. L12_1 .. L13_1
      end
    end
    L11_1 = L4_1[L10_1]
    if not L11_1 then
      L4_1[L10_1] = true
      L11_1 = _UPVALUE1_
      L12_1 = L11_1
      L11_1 = L11_1.GetPufferFileStateAndSize
      L13_1 = L10_1
      L11_1, L12_1, L13_1 = L11_1(L12_1, L13_1)
      L14_1 = _UPVALUE2_
      L15_1 = "[LitePackageModule] CalcNewUpdateCombineDownloadSize queryKey:"
      L16_1 = tostring
      L17_1 = L10_1
      L16_1 = L16_1(L17_1)
      L17_1 = " totalSize:"
      L18_1 = tostring
      L19_1 = L13_1
      L18_1 = L18_1(L19_1)
      L15_1 = L15_1 .. L16_1 .. L17_1 .. L18_1
      L14_1(L15_1)
      L14_1 = L13_1 or L14_1
      if not L13_1 then
        L14_1 = 0
      end
      L3_1 = L3_1 + L14_1
    end
  end
  return L3_1
end

-- Original source =?, lines 4243-4271.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.LitePackageModule][string:CalcNewUpdateCombineDownloadSize]
LitePackageModule.CalcNewUpdateCombineDownloadSize = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  L2_1 = _ENV
  L3_1 = "[LitePackageModule] CalcNewUpdateCombineDownloadSize gameMode:"
  L4_1 = _UPVALUE1_.tostring
  L5_1 = A1_1
  L4_1 = L4_1(L5_1)
  L3_1 = L3_1 .. L4_1
  L2_1(L3_1)
  L3_1 = A0_1
  L2_1 = A0_1.CalcNewUpdateCombine_CombineStateCheck
  L2_1, L3_1 = L2_1(L3_1)
  if not L2_1 then
    L4_1 = 0
    L5_1 = {}
    return L4_1, L5_1
  end
  L5_1 = A0_1
  L4_1 = A0_1.CalcNewUpdateCombine_BuildBeforeLoginPaks
  L6_1 = A1_1
  L4_1 = L4_1(L5_1, L6_1)
  if L4_1 ~= nil then
    L5_1 = #L4_1
    if not (L5_1 <= 0) then
      goto lbl_26
    end
  end
  L5_1 = 0
  L6_1 = {}
  do return L5_1, L6_1 end
  ::lbl_26::
  L6_1 = A0_1
  L5_1 = A0_1.CalcNewUpdateCombine_BuildOldPakList
  L7_1 = L4_1
  L8_1 = L3_1
  L5_1 = L5_1(L6_1, L7_1, L8_1)
  if L5_1 ~= nil then
    L6_1 = #L5_1
    if not (L6_1 <= 0) then
      goto lbl_41
    end
  end
  L6_1 = _ENV
  L7_1 = "[LitePackageModule] CalcNewUpdateCombineDownloadSize NewBeforeLoginExistPaks is empty, return 0 (will use fallback)"
  L6_1(L7_1)
  L6_1 = 0
  L7_1 = {}
  do return L6_1, L7_1 end
  ::lbl_41::
  L7_1 = A0_1
  L6_1 = A0_1.CalcNewUpdateCombine_BuildDownloadCollection
  L8_1 = L5_1
  L9_1 = L3_1
  L10_1 = L4_1
  L6_1, L7_1 = L6_1(L7_1, L8_1, L9_1, L10_1)
  L9_1 = A0_1
  L8_1 = A0_1.CalcNewUpdateCombine_SumTotalSize
  L10_1 = L6_1
  L8_1 = L8_1(L9_1, L10_1)
  L9_1 = _ENV
  L10_1 = "[LitePackageModule] CalcNewUpdateCombineDownloadSize total:"
  L11_1 = _UPVALUE1_.tostring
  L12_1 = L8_1
  L11_1 = L11_1(L12_1)
  L12_1 = " pakCount:"
  L13_1 = _UPVALUE1_.tostring
  L14_1 = #L6_1
  L13_1 = L13_1(L14_1)
  L10_1 = L10_1 .. L11_1 .. L12_1 .. L13_1
  L9_1(L10_1)
  L9_1 = L8_1
  L10_1 = L7_1
  return L9_1, L10_1
end

return LitePackageModule
