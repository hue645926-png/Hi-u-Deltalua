-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.TransitionModule.TransitionModule
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TransitionModule = {}

-- Original source =?, lines 19-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.TransitionModule][string:OnInitModule].<upvalue:(*no name)>
TransitionModule.OnInitModule = function(...)
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "[TransitionModule]"
  L2_1 = ...
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 23-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.TransitionModule][string:Ctor]
TransitionModule.Ctor = function(A0_1)
  local L1_1
end

-- Original source =?, lines 26-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.TransitionModule][string:OnInitModule]
TransitionModule.OnInitModule__L26_60 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = _ENV
  L2_1 = "TransitionModule:OnInitModule()"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.AddListeners
  L1_1()
  L1_1 = _UPVALUE2_.IsHD
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = _UPVALUE3_.CheckIsHDD
    L1_1 = L1_1()
    if L1_1 then
      L1_1 = _UPVALUE2_.UKismetSystemLibrary
      L1_1 = L1_1.ExecuteConsoleCommand
      L2_1 = _UPVALUE2_.GetGameInstance
      L2_1 = L2_1()
      L3_1 = "r.Loading.EnableMPLoadingVideo 0"
      L4_1 = nil
      L1_1(L2_1, L3_1, L4_1)
    end
  end
  L1_1 = _UPVALUE2_.UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = _UPVALUE2_.GetGameInstance
  L2_1 = L2_1()
  L3_1 = "Slate.EnableIntersectTextByLayoutRect 1"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE2_.IsBuildRegionCN
  L1_1 = L1_1()
  if not L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.AddLuaEvent
    L3_1 = _UPVALUE2_.Facade
    L3_1 = L3_1.UIManager
    L3_1 = L3_1.Events
    L3_1 = L3_1.evtOnCultureChanged
    L4_1 = A0_1.OnCultureChanged
    L5_1 = A0_1
    L1_1(L2_1, L3_1, L4_1, L5_1)
    L1_1 = _UPVALUE4_.GetCurrentCulture
    L1_1 = L1_1()
    if L1_1 == "ar" then
      L2_1 = _UPVALUE2_.UKismetSystemLibrary
      L2_1 = L2_1.ExecuteConsoleCommand
      L3_1 = _UPVALUE2_.GetGameInstance
      L3_1 = L3_1()
      L4_1 = "Slate.EnableSingleWordsEllipsis 0"
      L5_1 = nil
      L2_1(L3_1, L4_1, L5_1)
    end
  end
  L1_1 = _UPVALUE5_
  if L1_1 then
    L1_1 = _UPVALUE5_
    L2_1 = L1_1
    L1_1 = L1_1.WarmUp
    L1_1(L2_1)
  end
  L1_1 = _UPVALUE2_.IsHD
  L1_1 = L1_1()
  if not L1_1 then
    L1_1 = _UPVALUE2_.UKismetSystemLibrary
    L1_1 = L1_1.ExecuteConsoleCommand
    L2_1 = _UPVALUE2_.GetGameInstance
    L2_1 = L2_1()
    L3_1 = "r.BinkCloseWithRenderingFlush 1"
    L4_1 = nil
    L1_1(L2_1, L3_1, L4_1)
  end
  L2_1 = A0_1
  L1_1 = A0_1.DeviceStreamingWaitting
  L1_1(L2_1)
end

-- Original source =?, lines 62-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.TransitionModule][string:DeviceStreamingWaitting]
TransitionModule.DeviceStreamingWaitting = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = _UPVALUE1_.CheckIsHDD
    L1_1 = L1_1()
    if not L1_1 then
      L1_1 = IsConsole
      L1_1 = L1_1()
      if not L1_1 then
        goto lbl_21
      end
    end
    L1_1 = UKismetSystemLibrary
    L1_1 = L1_1.ExecuteConsoleCommand
    L2_1 = GetGameInstance
    L2_1 = L2_1()
    L3_1 = "r.Loading.StreamingLevelFinishedWaitingTime 5"
    L4_1 = nil
    L1_1(L2_1, L3_1, L4_1)
    goto lbl_28
    ::lbl_21::
    L1_1 = UKismetSystemLibrary
    L1_1 = L1_1.ExecuteConsoleCommand
    L2_1 = GetGameInstance
    L2_1 = L2_1()
    L3_1 = "r.Loading.StreamingLevelFinishedWaitingTime 2"
    L4_1 = nil
    L1_1(L2_1, L3_1, L4_1)
  end
  ::lbl_28::
end

-- Original source =?, lines 75-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.TransitionModule][string:OnCultureChanged]
TransitionModule.OnCultureChanged = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  if A1_1 == "ar" then
    L2_1 = _ENV
    L3_1 = "[Hotfix] Close Ar SingleWordEllipsis Slate.EnableSingleWordsEllipsis 0"
    L2_1(L3_1)
    L2_1 = _UPVALUE1_.UKismetSystemLibrary
    L2_1 = L2_1.ExecuteConsoleCommand
    L3_1 = _UPVALUE1_.GetGameInstance
    L3_1 = L3_1()
    L4_1 = "Slate.EnableSingleWordsEllipsis 0"
    L5_1 = nil
    L2_1(L3_1, L4_1, L5_1)
  else
    L2_1 = _ENV
    L3_1 = "[Hotfix] Open SingleWordEllipsis Slate.EnableSingleWordsEllipsis 1"
    L2_1(L3_1)
    L2_1 = _UPVALUE1_.UKismetSystemLibrary
    L2_1 = L2_1.ExecuteConsoleCommand
    L3_1 = _UPVALUE1_.GetGameInstance
    L3_1 = L3_1()
    L4_1 = "Slate.EnableSingleWordsEllipsis 1"
    L5_1 = nil
    L2_1(L3_1, L4_1, L5_1)
  end
end

-- Original source =?, lines 86-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.TransitionModule][string:OnDestroyModule]
TransitionModule.OnDestroyModule = function(A0_1)
  local L1_1
  L1_1 = RemoveListeners
  L1_1()
end

-- Original source =?, lines 92-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.TransitionModule][string:OnGameFlowChangeEnter].<upvalue:(*no name)>
TransitionModule.OnGameFlowChangeEnter = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L2_1 = import
  L3_1 = "SoftObjectPath"
  L2_1 = L2_1(L3_1)
  L3_1 = L2_1
  L3_1 = L3_1()
  L5_1 = L3_1
  L4_1 = L3_1.SetPath
  L6_1 = "/Script/OpenWorldStreaming.Default__OpenWorldFilterSettings~"
  L7_1 = A0_1
  L6_1 = L6_1 .. L7_1
  L4_1(L5_1, L6_1)
  L5_1 = L3_1
  L4_1 = L3_1.ResolveObject
  L4_1 = L4_1(L5_1)
  if L4_1 ~= nil then
    L5_1 = L4_1.DisabledParentFilterMaps
    L6_1 = L5_1
    L5_1 = L5_1.Num
    L5_1 = L5_1(L6_1)
    if L5_1 == 0 then
      L5_1 = L4_1.DisabledParentFilterMaps
      L6_1 = L5_1
      L5_1 = L5_1.Add
      L7_1 = A1_1
      L5_1(L6_1, L7_1)
      L5_1 = _UPVALUE1_
      L6_1 = "[zipengzhong]Discard "
      L7_1 = A1_1
      L8_1 = " from "
      L9_1 = A0_1
      L6_1 = L6_1 .. L7_1 .. L8_1 .. L9_1
      L5_1(L6_1)
    end
  end
end

-- Original source =?, lines 112-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.TransitionModule][string:OnGameFlowChangeEnter]
TransitionModule.OnGameFlowChangeEnter__L112_176 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = UpdateDestination
  L3_1 = A1_1
  L2_1(L3_1)
  L2_1 = _UPVALUE1_.EGameFlowStageType
  L2_1 = L2_1.LoginToModeHall
  if A1_1 == L2_1 then
    L2_1 = _UPVALUE2_
    L3_1 = "AZ-5_Level21"
    L4_1 = "AZ-5"
    L2_1(L3_1, L4_1)
    L2_1 = _UPVALUE2_
    L3_1 = "AZ-5_Level22"
    L4_1 = "AZ-5"
    L2_1(L3_1, L4_1)
    L2_1 = _UPVALUE2_
    L3_1 = "AZ-5_Level23"
    L4_1 = "AZ-5"
    L2_1(L3_1, L4_1)
    L2_1 = _UPVALUE1_.Server
    L2_1 = L2_1.AccountServer
    L3_1 = L2_1
    L2_1 = L2_1.GetPlayerRegisterState
    L2_1 = L2_1(L3_1)
    if L2_1 == false then
      L2_1 = _UPVALUE1_.IsHD
      L2_1 = L2_1()
      if L2_1 then
        L2_1 = _UPVALUE1_.IsBuildRegionCN
        L2_1 = L2_1()
        if L2_1 then
          L2_1 = _UPVALUE1_.Facade
          L2_1 = L2_1.SoundManager
          L3_1 = L2_1
          L2_1 = L2_1.PreLoadAssetByName
          L4_1 = "CS_Openning_Season"
          L2_1(L3_1, L4_1)
        else
          L2_1 = _UPVALUE1_.Facade
          L2_1 = L2_1.SoundManager
          L3_1 = L2_1
          L2_1 = L2_1.PreLoadAssetByName
          L4_1 = "CS_Openning_S1_Oversea"
          L2_1(L3_1, L4_1)
        end
      end
      L2_1 = _UPVALUE1_.Facade
      L2_1 = L2_1.SoundManager
      L3_1 = L2_1
      L2_1 = L2_1.PreLoadAssetByName
      L4_1 = "CS_Battlefield_Tutorial"
      L2_1(L3_1, L4_1)
    end
  end
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.GameFlowManager
  L3_1 = L2_1
  L2_1 = L2_1.CheckMainFlowSOL
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
    L2_1 = _UPVALUE1_.Server
    L2_1 = L2_1.AccountServer
    L3_1 = L2_1
    L2_1 = L2_1.GetPlayerRegisterState
    L2_1 = L2_1(L3_1)
    if L2_1 == false then
      L2_1 = _UPVALUE1_.Facade
      L2_1 = L2_1.SoundManager
      L3_1 = L2_1
      L2_1 = L2_1.PreLoadAssetByName
      L4_1 = "CS_SOL_Tutorial"
      L2_1(L3_1, L4_1)
    end
  end
  L2_1 = _UPVALUE1_.EGameFlowStageType
  L2_1 = L2_1.GameToLobby
  if A1_1 ~= L2_1 then
    L2_1 = _UPVALUE1_.EGameFlowStageType
    L2_1 = L2_1.GameToSafeHouse
    if A1_1 ~= L2_1 then
      goto lbl_115
    end
  end
  L2_1 = _UPVALUE3_
  L3_1 = L2_1
  L2_1 = L2_1.GetRHIInfo
  L2_1 = L2_1(L3_1)
  if L2_1 == 2 then
    L2_1 = _UPVALUE4_.SetInt
    L3_1 = "AndroidRHIPlatformInfo"
    L4_1 = "VulkanCrashSize"
    L5_1 = 0
    L6_1 = "Engine"
    L2_1(L3_1, L4_1, L5_1, L6_1)
    L2_1 = _UPVALUE1_.FConfigCacheIni
    L2_1 = L2_1.GetGlobalConfig
    L2_1 = L2_1()
    L3_1 = _UPVALUE1_.FConfigCacheIni
    L3_1 = L3_1.LoadGlobalIni
    L4_1 = "Engine"
    L3_1 = L3_1(L4_1)
    L5_1 = L2_1
    L4_1 = L2_1.Flush
    L6_1 = false
    L7_1 = L3_1
    L4_1(L5_1, L6_1, L7_1)
    L4_1 = _UPVALUE5_
    L5_1 = "[oricai] reset crash size 0 !!!"
    L4_1(L5_1)
  end
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = L2_1
  L2_1 = L2_1.IsModuleValid
  L4_1 = "Settlement"
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
    L2_1 = _UPVALUE6_
    if L2_1 then
      L2_1 = _UPVALUE1_.Module
      L2_1 = L2_1.Settlement
      L3_1 = L2_1
      L2_1 = L2_1.InvokeGameNotifyCloseNetDirver
      L2_1(L3_1)
    end
  end
  ::lbl_115::
  L2_1 = _UPVALUE1_.EGameFlowStageType
  L2_1 = L2_1.LobbyToGame
  if A1_1 == L2_1 then
    L2_1 = ReleaseAllStringTables
    L2_1()
    L2_1 = _UPVALUE1_.clearlualoctext
    L2_1()
  end
  L2_1 = _UPVALUE1_.EGameFlowStageType
  L2_1 = L2_1.Game
  if A1_1 == L2_1 then
    L2_1 = _UPVALUE1_.UKismetSystemLibrary
    L2_1 = L2_1.ExecuteConsoleCommand
    L3_1 = _UPVALUE1_.GetGameInstance
    L3_1 = L3_1()
    L4_1 = "Slate.EnableIntersectTextByLayoutRect 0"
    L5_1 = nil
    L2_1(L3_1, L4_1, L5_1)
  end
  L2_1 = _UPVALUE7_.GetCurrentCulture
  L2_1 = L2_1()
  L3_1 = _UPVALUE7_.SetCurrentCulture
  L4_1 = L2_1
  L3_1(L4_1)
  L3_1 = UpdateBinkLevel
  L3_1()
end

-- Original source =?, lines 179-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.TransitionModule][string:ShowLoadingDebugPanel]
TransitionModule.ShowLoadingDebugPanel = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = _ENV
  L2_1 = "TransitionModule:ShowLoadingDebugPanel()"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.import
  L2_1 = "ImGuiPanelManager"
  L1_1 = L1_1(L2_1)
  L2_1 = L1_1.AddDirectShowLuaPanel
  L3_1 = "LoadingDebugPanel"
  L2_1(L3_1)
  L2_1 = _UPVALUE1_.UKismetSystemLibrary
  L2_1 = L2_1.ExecuteConsoleCommand
  L3_1 = _UPVALUE1_.GetGameInstance
  L3_1 = L3_1()
  L4_1 = "ImGui.ShowLuaPanel LoadingDebugPanel"
  L5_1 = nil
  L2_1(L3_1, L4_1, L5_1)
end

-- Original source =?, lines 187-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.TransitionModule][string:OnGameFlowChangeLeave]
TransitionModule.OnGameFlowChangeLeave = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = EGameFlowStageType
  L2_1 = L2_1.ModeHall
  if A1_1 ~= L2_1 then
    L2_1 = EGameFlowStageType
    L2_1 = L2_1.Lobby
    if A1_1 ~= L2_1 then
      L2_1 = Facade
      L2_1 = L2_1.GameFlowManager
      L3_1 = L2_1
      L2_1 = L2_1.CheckMainFlowSOL
      L4_1 = A1_1
      L2_1 = L2_1(L3_1, L4_1)
      if not L2_1 then
        goto lbl_20
      end
    end
  end
  L2_1 = _UPVALUE1_.UpdatePlayerLevel
  L2_1()
  L2_1 = _UPVALUE1_.UpdateGameNum
  L2_1()
  ::lbl_20::
  L2_1 = EGameFlowStageType
  L2_1 = L2_1.LobbyToGame
  if A1_1 == L2_1 then
    L2_1 = _UPVALUE1_.UpdatePreMapId
    L2_1()
  end
  L2_1 = EGameFlowStageType
  L2_1 = L2_1.Game
  if A1_1 == L2_1 then
    L2_1 = UKismetSystemLibrary
    L2_1 = L2_1.ExecuteConsoleCommand
    L3_1 = GetGameInstance
    L3_1 = L3_1()
    L4_1 = "Slate.EnableIntersectTextByLayoutRect 1"
    L5_1 = nil
    L2_1(L3_1, L4_1, L5_1)
  end
end

return TransitionModule
