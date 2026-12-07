-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.PrepareMainFlowLobbyMap<truncated>
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PrepareMainFlowLobbyMap_truncated = {}

-- Original source =?, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.PrepareMainFlowLobbyMap<truncated>][string:Preload3DSafeHouse].<upvalue:(*no name)>
PrepareMainFlowLobbyMap_truncated.Preload3DSafeHouse = function(...)
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "PrepareMainFlowLobbyMapWrapper"
  L2_1 = ...
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 36-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.PrepareMainFlowLobbyMap<truncated>][string:Ctor]
PrepareMainFlowLobbyMap_truncated.Ctor = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  A0_1.deltaCount = 0
  L1_1 = {}
  A0_1.taskStatus = L1_1
  L1_1 = IsInEditor
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = 120
    _UPVALUE1_ = L1_1
    L1_1 = 120
    _UPVALUE2_ = L1_1
  end
  L1_1 = rawset
  L2_1 = A0_1
  L3_1 = "_bIgnoreWorldForceGc"
  L4_1 = true
  L1_1(L2_1, L3_1, L4_1)
  L2_1 = A0_1
  L1_1 = A0_1.SetIsIgnoreWorldForceGc
  L3_1 = true
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 52-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.PrepareMainFlowLobbyMap<truncated>][string:Imp_BP_Run]
PrepareMainFlowLobbyMap_truncated.Imp_BP_Run = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.GetCurrentGameFlow
  L1_1 = L1_1(L2_1)
  L2_1 = EGameFlowStageType
  L2_1 = L2_1.Game
  if L1_1 == L2_1 then
    L3_1 = A0_1
    L2_1 = A0_1.Finished
    L4_1 = _UPVALUE1_.EDFLFR_Success
    L5_1 = ""
    L2_1(L3_1, L4_1, L5_1)
    return
  end
  L2_1 = _UPVALUE2_
  L3_1 = "PrepareMainFlowLobbyMapWrapper:Imp_BP_Run"
  L2_1(L3_1)
  L3_1 = A0_1
  L2_1 = A0_1.Imp_BP_OnFlowStart
  L2_1(L3_1)
  L2_1 = LuaTickController
  L3_1 = L2_1
  L2_1 = L2_1.Get
  L2_1 = L2_1(L3_1)
  L3_1 = L2_1
  L2_1 = L2_1.RegisterTick
  L4_1 = A0_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 66-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.PrepareMainFlowLobbyMap<truncated>][string:Imp_BP_OnFinished]
PrepareMainFlowLobbyMap_truncated.Imp_BP_OnFinished = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1
  L3_1 = _ENV
  L4_1 = "PrepareMainFlowLobbyMapWrapper:Imp_BP_OnFinished"
  L5_1 = A1_1
  L6_1 = A2_1
  L3_1(L4_1, L5_1, L6_1)
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.GameFlowManager
  L4_1 = L3_1
  L3_1 = L3_1.GetCurrentGameFlow
  L3_1 = L3_1(L4_1)
  L4_1 = _UPVALUE1_.EGameFlowStageType
  L4_1 = L4_1.Game
  if L3_1 == L4_1 then
    return
  end
  L4_1 = _UPVALUE1_.LuaTickController
  L5_1 = L4_1
  L4_1 = L4_1.Get
  L4_1 = L4_1(L5_1)
  L5_1 = L4_1
  L4_1 = L4_1.RemoveTick
  L6_1 = A0_1
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.Module
  L4_1 = L4_1.IrisSafeHouse
  L5_1 = L4_1
  L4_1 = L4_1.PostInitMainFlowLobby
  L4_1(L5_1)
end

-- Original source =?, lines 78-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.PrepareMainFlowLobbyMap<truncated>][string:Update]
PrepareMainFlowLobbyMap_truncated.Update = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L3_1 = A0_1
  L2_1 = A0_1.CheckAllTaskFinished
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L3_1 = A0_1
    L2_1 = A0_1.Finished
    L4_1 = EDFLFR_Success
    L5_1 = ""
    L2_1(L3_1, L4_1, L5_1)
    return
  end
  L3_1 = A0_1
  L2_1 = A0_1.CheckTimeOut
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
    L2_1 = _UPVALUE1_
    L3_1 = "PrepareMainFlowLobbyMapWrapper:::::::::>>>>Time Out!!!"
    L2_1(L3_1)
    L3_1 = A0_1
    L2_1 = A0_1.Finished
    L4_1 = EDFLFR_Success
    L5_1 = ""
    L2_1(L3_1, L4_1, L5_1)
    return
  end
end

-- Original source =?, lines 94-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.PrepareMainFlowLobbyMap<truncated>][string:Imp_BP_IsMainFlow]
PrepareMainFlowLobbyMap_truncated.Imp_BP_IsMainFlow = function(A0_1)
  local L1_1
  L1_1 = true
  return L1_1
end

-- Original source =?, lines 98-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.PrepareMainFlowLobbyMap<truncated>][string:Imp_BP_OnFlowStart]
PrepareMainFlowLobbyMap_truncated.Imp_BP_OnFlowStart = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  A0_1.deltaCount = 0
  L1_1 = {}
  A0_1.taskStatus = L1_1
  L1_1 = _ENV
  if L1_1 then
    L1_1 = _ENV
    L2_1 = L1_1
    L1_1 = L1_1.GetLoadingContext
    L1_1 = L1_1(L2_1)
    L2_1 = L1_1.LoadingDestination
    L4_1 = A0_1
    L3_1 = A0_1.LoadNecessaryLevels
    L5_1 = L2_1
    L3_1(L4_1, L5_1)
    L3_1 = _UPVALUE1_.EGPLoadingDestination
    L3_1 = L3_1.EGPLD_NONE
    if L2_1 ~= L3_1 then
      L3_1 = _UPVALUE1_.EGPLoadingDestination
      L3_1 = L3_1.EGPLD_SOLGame
      if L2_1 ~= L3_1 then
        L3_1 = _UPVALUE1_.EGPLoadingDestination
        L3_1 = L3_1.EGPLD_MPGame
        if L2_1 ~= L3_1 then
          L3_1 = _UPVALUE1_.EGPLoadingDestination
          L3_1 = L3_1.EGPLD_RaidGame
          if L2_1 ~= L3_1 then
            L4_1 = A0_1
            L3_1 = A0_1.PreloadNecessaryUIs
            L5_1 = L2_1
            L3_1(L4_1, L5_1)
          end
        end
      end
    end
    L3_1 = _UPVALUE1_.EGPLoadingDestination
    L3_1 = L3_1.EGPLD_SOLHall
    if L2_1 == L3_1 then
      L3_1 = _UPVALUE1_.IsHD
      L3_1 = L3_1()
      if L3_1 then
        L4_1 = A0_1
        L3_1 = A0_1.Preload3DSafeHouse
        L3_1(L4_1)
      end
    else
      L4_1 = A0_1
      L3_1 = A0_1.Unload3DSafeHouse
      L3_1(L4_1)
    end
  end
end

-- Original source =?, lines 126-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.PrepareMainFlowLobbyMap<truncated>][string:Imp_BP_Tick]
PrepareMainFlowLobbyMap_truncated.Imp_BP_Tick = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L3_1 = A0_1
  L2_1 = A0_1.CheckAllTaskFinished
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L3_1 = A0_1
    L2_1 = A0_1.OnFlowFinish
    L4_1 = EFR_Success
    L2_1(L3_1, L4_1)
    return
  end
  L3_1 = A0_1
  L2_1 = A0_1.CheckTimeOut
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
    L2_1 = _UPVALUE1_
    L3_1 = "Time Out!!!"
    L2_1(L3_1)
    L3_1 = A0_1
    L2_1 = A0_1.OnFlowFinish
    L4_1 = EFR_Success
    L2_1(L3_1, L4_1)
    return
  end
end

-- Original source =?, lines 139-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.PrepareMainFlowLobbyMap<truncated>][string:Imp_BP_OnFlowFinish]
PrepareMainFlowLobbyMap_truncated.Imp_BP_OnFlowFinish = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = Module
  L2_1 = L2_1.IrisSafeHouse
  L3_1 = L2_1
  L2_1 = L2_1.PostInitMainFlowLobby
  L2_1(L3_1)
end

-- Original source =?, lines 146-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.PrepareMainFlowLobbyMap<truncated>][string:MarkTaskStatus]
PrepareMainFlowLobbyMap_truncated.MarkTaskStatus = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1
  L3_1 = A0_1.taskStatus
  L3_1[A1_1] = A2_1
  if A2_1 then
    L3_1 = LoadNecessaryLevel
    if A1_1 == L3_1 then
      L4_1 = A0_1
      L3_1 = A0_1.LoadUnnecessaryLevels
      L3_1(L4_1)
    else
      L3_1 = LoadNecessaryUI
      if A1_1 == L3_1 then
        L4_1 = A0_1
        L3_1 = A0_1.PreloadUnnecessaryUIs
        L3_1(L4_1)
      end
    end
  end
end

-- Original source =?, lines 158-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.PrepareMainFlowLobbyMap<truncated>][string:CheckAllTaskFinished]
PrepareMainFlowLobbyMap_truncated.CheckAllTaskFinished = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = pairs
  L2_1 = A0_1.taskStatus
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    if L5_1 == false then
      L6_1 = false
      return L6_1
    end
  end
  L1_1 = true
  return L1_1
end

-- Original source =?, lines 168-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.PrepareMainFlowLobbyMap<truncated>][string:CheckTimeOut]
PrepareMainFlowLobbyMap_truncated.CheckTimeOut = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = A0_1.deltaCount
  L2_1 = L2_1 + A1_1
  A0_1.deltaCount = L2_1
  L2_1 = A0_1.deltaCount
  L3_1 = _ENV
  if L2_1 > L3_1 then
    L2_1 = true
    return L2_1
  end
  L2_1 = false
  return L2_1
end

-- Original source =?, lines 177-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.PrepareMainFlowLobbyMap<truncated>][string:LoadLevels].<upvalue:(*no name)>
PrepareMainFlowLobbyMap_truncated.LoadLevels = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1
  L3_1 = GetMapStage2SceneSubLevelNames
  L4_1 = A0_1
  L3_1, L4_1 = L3_1(L4_1)
  L5_1 = table
  L5_1 = L5_1.append
  L6_1 = A1_1
  L7_1 = L3_1
  L5_1(L6_1, L7_1)
  L5_1 = table
  L5_1 = L5_1.append
  L6_1 = A2_1
  L7_1 = L4_1
  L5_1(L6_1, L7_1)
end

-- Original source =?, lines 183-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.PrepareMainFlowLobbyMap<truncated>][string:LoadLevels].<upvalue:(*no name)>
PrepareMainFlowLobbyMap_truncated.LoadLevels__L183_187 = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1
  L3_1 = GetMapSceneName2SceneSubLevelNames
  L4_1 = A0_1
  L3_1, L4_1 = L3_1(L4_1)
  L5_1 = table
  L5_1 = L5_1.append
  L6_1 = A1_1
  L7_1 = L3_1
  L5_1(L6_1, L7_1)
  L5_1 = table
  L5_1 = L5_1.append
  L6_1 = A2_1
  L7_1 = L4_1
  L5_1(L6_1, L7_1)
end

-- Original source =?, lines 189-231.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.PrepareMainFlowLobbyMap<truncated>][string:LoadLevels]
PrepareMainFlowLobbyMap_truncated.LoadLevels__L189_231 = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1)
  local L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
  if A3_1 then
    L7_1 = A0_1
    L6_1 = A0_1.MarkTaskStatus
    L8_1 = LoadNecessaryLevel
    L9_1 = false
    L6_1(L7_1, L8_1, L9_1)
  end
  L6_1 = {}
  L7_1 = {}
  L8_1 = _UPVALUE1_.ipairs
  L9_1 = A1_1
  L8_1, L9_1, L10_1 = L8_1(L9_1)
  for L11_1, L12_1 in L8_1, L9_1, L10_1 do
    L13_1 = _UPVALUE2_
    L14_1 = L12_1
    L15_1 = L6_1
    L16_1 = L7_1
    L13_1(L14_1, L15_1, L16_1)
  end
  L8_1 = _UPVALUE1_.ipairs
  L9_1 = A2_1
  L8_1, L9_1, L10_1 = L8_1(L9_1)
  for L11_1, L12_1 in L8_1, L9_1, L10_1 do
    L13_1 = _UPVALUE3_
    L14_1 = L12_1
    L15_1 = L6_1
    L16_1 = L7_1
    L13_1(L14_1, L15_1, L16_1)
  end
  if A4_1 then
    L8_1 = _UPVALUE1_.table
    L8_1 = L8_1.append
    L9_1 = L6_1
    L10_1 = A4_1
    L8_1(L9_1, L10_1)
  end
  if A5_1 then
    L8_1 = _UPVALUE1_.table
    L8_1 = L8_1.append
    L9_1 = L7_1
    L10_1 = A5_1
    L8_1(L9_1, L10_1)
  end
  L8_1 = _UPVALUE1_.ipairs
  L9_1 = L6_1
  L8_1, L9_1, L10_1 = L8_1(L9_1)
  for L11_1, L12_1 in L8_1, L9_1, L10_1 do
    if A3_1 then
      L13_1 = _UPVALUE4_
      L14_1 = "LoadNecessaryLevels[Necessary] level existed:"
      L15_1 = L12_1
      L13_1(L14_1, L15_1)
    else
      L13_1 = _UPVALUE4_
      L14_1 = "LoadNecessaryLevels[Unnecessary] level existed:"
      L15_1 = L12_1
      L13_1(L14_1, L15_1)
    end
  end
  L8_1 = _UPVALUE1_.ipairs
  L9_1 = L7_1
  L8_1, L9_1, L10_1 = L8_1(L9_1)
  for L11_1, L12_1 in L8_1, L9_1, L10_1 do
    if A3_1 then
      L13_1 = _UPVALUE4_
      L14_1 = "LoadNecessaryLevels[Necessary] level not existed:"
      L15_1 = L12_1
      L13_1(L14_1, L15_1)
    else
      L13_1 = _UPVALUE4_
      L14_1 = "LoadNecessaryLevels[Unnecessary] level not existed:"
      L15_1 = L12_1
      L13_1(L14_1, L15_1)
    end
  end

  function L8_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
    L2_2 = _UPVALUE0_
    L3_2 = _UPVALUE1_.string
    L3_2 = L3_2.format
    L4_2 = "fAllLevelFinishCallback is necessary:%s, level num:%d, result:%d"
    L5_2 = _UPVALUE2_
    if L5_2 then
      L5_2 = "TRUE"
      if L5_2 then
        goto lbl_12
      end
    end
    L5_2 = "FALSE"
    ::lbl_12::
    L6_2 = #A0_2
    L7_2 = A1_2
    L3_2, L4_2, L5_2, L6_2, L7_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
    L2_2 = _UPVALUE2_
    if L2_2 then
      L2_2 = A0_1
      L3_2 = L2_2
      L2_2 = L2_2.MarkTaskStatus
      L4_2 = LoadNecessaryLevel
      L5_2 = true
      L2_2(L3_2, L4_2, L5_2)
    end
  end

  L9_1 = _UPVALUE1_.Facade
  L9_1 = L9_1.LevelLoadManager
  L10_1 = L9_1
  L9_1 = L9_1.AsyncOperateStreamLevels
  L11_1 = L6_1
  L12_1 = L7_1
  L13_1 = true
  L14_1 = nil
  L15_1 = L8_1
  L16_1 = false
  L17_1 = _UPVALUE5_
  L9_1(L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1)
end

-- Original source =?, lines 233-244.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.PrepareMainFlowLobbyMap<truncated>][string:LoadNecessaryLevels]
PrepareMainFlowLobbyMap_truncated.LoadNecessaryLevels = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L2_1 = {}
  L3_1 = ESubStage
  L3_1 = L3_1.HallMain
  L4_1 = ESubStage
  L4_1 = L4_1.None
  L2_1[1] = L3_1
  L2_1[2] = L4_1
  L3_1 = {}
  L4_1 = "MainFlowNecessaryLevel"
  L3_1[1] = L4_1
  L4_1 = import
  L5_1 = "DFMIrisEnterSubsystem"
  L4_1 = L4_1(L5_1)
  L5_1 = table
  L5_1 = L5_1.insert
  L6_1 = L3_1
  L7_1 = "MainFlowSOLNecessaryLevel"
  L5_1(L6_1, L7_1)
  L6_1 = A0_1
  L5_1 = A0_1.GetLobbyLevels
  L7_1 = A1_1
  L5_1, L6_1 = L5_1(L6_1, L7_1)
  L8_1 = A0_1
  L7_1 = A0_1.LoadLevels
  L9_1 = L2_1
  L10_1 = L3_1
  L11_1 = true
  L12_1 = L5_1
  L13_1 = L6_1
  L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1)
end

-- Original source =?, lines 246-253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.PrepareMainFlowLobbyMap<truncated>][string:GetLobbyLevels]
PrepareMainFlowLobbyMap_truncated.GetLobbyLevels = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = {}
  L3_1 = {}
  L4_1 = GetLobbySublevels
  L5_1 = _UPVALUE1_[A1_1]
  L4_1, L5_1 = L4_1(L5_1)
  L3_1 = L5_1
  L2_1 = L4_1
  L4_1 = {}
  L5_1 = {}
  L6_1 = _UPVALUE2_.table
  L6_1 = L6_1.append
  L7_1 = L4_1
  L8_1 = L2_1
  L6_1(L7_1, L8_1)
  L6_1 = _UPVALUE2_.table
  L6_1 = L6_1.append
  L7_1 = L5_1
  L8_1 = L3_1
  L6_1(L7_1, L8_1)
  L6_1 = L4_1
  L7_1 = L5_1
  return L6_1, L7_1
end

-- Original source =?, lines 255-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.PrepareMainFlowLobbyMap<truncated>][string:LoadUnnecessaryLevels]
PrepareMainFlowLobbyMap_truncated.LoadUnnecessaryLevels = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L1_1 = {}
  L2_1 = ESubStage
  L2_1 = L2_1.HallHero
  L3_1 = ESubStage
  L3_1 = L3_1.HallWeaponShow
  L4_1 = ESubStage
  L4_1 = L4_1.CollectionHanging
  L5_1 = ESubStage
  L5_1 = L5_1.HallCollectionNew
  L6_1 = ESubStage
  L6_1 = L6_1.HallMatch
  L7_1 = ESubStage
  L7_1 = L7_1.WeaponAssemble
  L8_1 = ESubStage
  L8_1 = L8_1.WeaponDisplay
  L9_1 = ESubStage
  L9_1 = L9_1.WeaponSequence
  L10_1 = ESubStage
  L10_1 = L10_1.OperatorItem
  L1_1[1] = L2_1
  L1_1[2] = L3_1
  L1_1[3] = L4_1
  L1_1[4] = L5_1
  L1_1[5] = L6_1
  L1_1[6] = L7_1
  L1_1[7] = L8_1
  L1_1[8] = L9_1
  L1_1[9] = L10_1
  L2_1 = {}
  L4_1 = A0_1
  L3_1 = A0_1.LoadLevels
  L5_1 = L1_1
  L6_1 = L2_1
  L7_1 = false
  L3_1(L4_1, L5_1, L6_1, L7_1)
end

-- Original source =?, lines 271-293.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.PrepareMainFlowLobbyMap<truncated>][string:PreloadNecessaryUIs]
PrepareMainFlowLobbyMap_truncated.PreloadNecessaryUIs = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = {}
  L3_1 = _ENV[A1_1]
  if L3_1 then
    L3_1 = _UPVALUE1_.next
    L4_1 = _ENV[A1_1]
    L3_1 = L3_1(L4_1)
    if L3_1 then
      L3_1 = _UPVALUE1_.table
      L3_1 = L3_1.append
      L4_1 = L2_1
      L5_1 = _ENV[A1_1]
      L3_1(L4_1, L5_1)
    end
  end
  L3_1 = _UPVALUE1_.IsHD
  L3_1 = L3_1()
  if L3_1 then
    L3_1 = _UPVALUE1_.table
    L3_1 = L3_1.insert
    L4_1 = L2_1
    L5_1 = _UPVALUE1_.UIName2ID
    L5_1 = L5_1.TopBarHD
    L3_1(L4_1, L5_1)
  else
    L3_1 = _UPVALUE1_.table
    L3_1 = L3_1.insert
    L4_1 = L2_1
    L5_1 = _UPVALUE1_.UIName2ID
    L5_1 = L5_1.TopBar
    L3_1(L4_1, L5_1)
  end
  L3_1 = _UPVALUE1_.Server
  L3_1 = L3_1.AccountServer
  L4_1 = L3_1
  L3_1 = L3_1.GetPlayerRegisterState
  L3_1 = L3_1(L4_1)
  if L3_1 == false then
    L3_1 = _UPVALUE1_.table
    L3_1 = L3_1.insert
    L4_1 = L2_1
    L5_1 = _UPVALUE1_.UIName2ID
    L5_1 = L5_1.CommonVideoFullScreenView
    L3_1(L4_1, L5_1)
    L3_1 = _UPVALUE1_.table
    L3_1 = L3_1.insert
    L4_1 = L2_1
    L5_1 = _UPVALUE1_.UIName2ID
    L5_1 = L5_1.RegisterView
    L3_1(L4_1, L5_1)
  end
  L3_1 = _UPVALUE2_
  L4_1 = "[aiden] PreloadNecessaryUIs Start!"
  L3_1(L4_1)
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.UIManager
  L4_1 = L3_1
  L3_1 = L3_1.PreloadLoadingUIAssetList
  L5_1 = {}
  L6_1 = _UPVALUE1_.UIName2ID
  L6_1 = L6_1.ModeLobbyView
  L5_1[1] = L6_1

  function L6_1()
    local L0_2, L1_2
    L0_2 = _UPVALUE0_
    L1_2 = "[aiden] Preload modehall End!"
    L0_2(L1_2)
  end

  L3_1(L4_1, L5_1, L6_1)
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.UIManager
  L4_1 = L3_1
  L3_1 = L3_1.PreloadLoadingUIAssetList
  L5_1 = L2_1
  L3_1(L4_1, L5_1)
  L3_1 = _UPVALUE1_.IsHD
  L3_1 = L3_1()
  if L3_1 then
    L3_1 = _UPVALUE1_.Module
    L3_1 = L3_1.IrisSafeHouse
    L4_1 = L3_1
    L3_1 = L3_1.PreloadModeHallImage
    L3_1(L4_1)
  end
end

-- Original source =?, lines 295-304.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.PrepareMainFlowLobbyMap<truncated>][string:PreloadUnnecessaryUIs]
PrepareMainFlowLobbyMap_truncated.PreloadUnnecessaryUIs = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = {}
  L2_1 = IsHD
  L2_1 = L2_1()
  if L2_1 then
  else
    L2_1 = table
    L2_1 = L2_1.insert
    L3_1 = L1_1
    L4_1 = UIName2ID
    L4_1 = L4_1.StarLinkView
    L2_1(L3_1, L4_1)
  end
  L2_1 = Facade
  L2_1 = L2_1.UIManager
  L3_1 = L2_1
  L2_1 = L2_1.PreloadLoadingUIAssetListObsolete
  L4_1 = L1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 306-320.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.PrepareMainFlowLobbyMap<truncated>][string:Preload3DSafeHouse]
PrepareMainFlowLobbyMap_truncated.Preload3DSafeHouse__L306_320 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = IsHD
  L1_1 = L1_1()
  if not L1_1 then
    return
  end
  L1_1 = _UPVALUE1_
  L2_1 = "Preload3DSafeHouse"
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1.MarkTaskStatus
  L3_1 = _UPVALUE2_.Load3DSafeHouse
  L4_1 = false
  L1_1(L2_1, L3_1, L4_1)

  function L1_1()
    local L0_2, L1_2, L2_2, L3_2
    L0_2 = _UPVALUE0_
    L1_2 = "Preload3DSafeHouse finished."
    L0_2(L1_2)
    L0_2 = Module
    L0_2 = L0_2.IrisSafeHouse
    L1_2 = L0_2
    L0_2 = L0_2.TeleportTo3DSafeHouseDefaultLoc
    L0_2(L1_2)
    L0_2 = A0_1
    L1_2 = L0_2
    L0_2 = L0_2.MarkTaskStatus
    L2_2 = _UPVALUE3_.Load3DSafeHouse
    L3_2 = true
    L0_2(L1_2, L2_2, L3_2)
  end

  L2_1 = Module
  L2_1 = L2_1.IrisSafeHouse
  L3_1 = L2_1
  L2_1 = L2_1.Preload3DSafeHouse
  L4_1 = 120
  L5_1 = L1_1
  L2_1(L3_1, L4_1, L5_1)
end

-- Original source =?, lines 322-324.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.PrepareMainFlowLobbyMap<truncated>][string:Unload3DSafeHouse]
PrepareMainFlowLobbyMap_truncated.Unload3DSafeHouse = function(A0_1)
  local L1_1, L2_1
  L1_1 = Module
  L1_1 = L1_1.IrisSafeHouse
  L2_1 = L1_1
  L1_1 = L1_1.Unload3DSafeHouse
  L1_1(L2_1)
end

return PrepareMainFlowLobbyMap_truncated
