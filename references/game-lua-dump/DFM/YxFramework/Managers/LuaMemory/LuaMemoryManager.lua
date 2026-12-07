-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.LuaMemory.LuaMemoryManager
-- Debug sources: @LuaMemoryManager.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LuaMemoryManager = {}

-- Original source @LuaMemoryManager.lua, lines 25-41.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaMemory.LuaMemoryManager][string:Ctor]
LuaMemoryManager.Ctor = function(self)
  local memotyTotal = MemoryUtil.GetMemoryTotal()
  local isLogicLowMemoryDevice = MemoryUtil.IsLogicLowMemoryDevice()
  logerror("LuaMemoryManager, total:", memotyTotal, isLogicLowMemoryDevice)
  LuaMemoryReleaser.Init()
  LuaGlobalEvents.evtGameFlowState4GameEnter:AddListener(self._OnGameFlowState4GameEnter, self)
  LuaGlobalEvents.evtStageChangeLeavePostProcess:AddListener(self._PostProcessSubStageUpdated, self)
  local luaSubSystem = ULuaSubsystem.Get()
  if isvalid(luaSubSystem) then
    luaSubSystem.OnLuaUObjectNumWarningDelegate:Add(self.OnLuaUObjectNumWarning, self)
    luaSubSystem.OnLuaLowMemoryWarningDelegate:Add(self.OnLuaLowMemoryWarning, self)
    luaSubSystem.OnLuaPreGarbageCollect:Add(self.OnLuaPreGarbageCollect, self)
  end
end

-- Original source @LuaMemoryManager.lua, lines 43-53.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaMemory.LuaMemoryManager][string:Destroy]
LuaMemoryManager.Destroy = function(self)
  LuaGlobalEvents.evtGameFlowState4GameEnter:RemoveListener(self._OnGameFlowState4GameEnter, self)
  LuaGlobalEvents.evtStageChangeLeavePostProcess:RemoveListener(self._PostProcessSubStageUpdated, self)
  local luaSubSystem = ULuaSubsystem.Get()
  if isvalid(luaSubSystem) then
    luaSubSystem.OnLuaUObjectNumWarningDelegate:Remove(self.OnLuaUObjectNumWarning, self)
    luaSubSystem.OnLuaLowMemoryWarningDelegate:Remove(self.OnLuaLowMemoryWarning, self)
    luaSubSystem.OnLuaPreGarbageCollect:Remove(self.OnLuaPreGarbageCollect, self)
  end
end

-- Original source @LuaMemoryManager.lua, lines 56-60.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaMemory.LuaMemoryManager][string:ReleaseResource]
LuaMemoryManager.ReleaseResource = function(self, group)
  logerror("[MemoryDebug] ReleaseResource ", group)
  LuaMemoryReleaser.ReleaseResource(group)
  self:_PostReleaseResource()
end

-- Original source @LuaMemoryManager.lua, lines 62-64.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaMemory.LuaMemoryManager][string:GameFlowChangeEnter]
LuaMemoryManager.GameFlowChangeEnter = function(self, gameFlowType)
  self:_CheckProcessGC(gameFlowType)
end

-- Original source @LuaMemoryManager.lua, lines 66-68.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaMemory.LuaMemoryManager][string:GameFlowChangeLeave]
LuaMemoryManager.GameFlowChangeLeave = function(self, gameFlowType)
  self:_CancelProcessGCTimer()
end

-- Original source @LuaMemoryManager.lua, lines 73-87.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaMemory.LuaMemoryManager][string:OnLoading2Frontend]
LuaMemoryManager.OnLoading2Frontend = function(self)
  LuaDynamicGC.StartDynamicGC()
  LuaDynamicGC.SetIsSlabCompactCheckFragRatioWhenGC(false)
  local isProcessMemoryFeature = MemoryUtil.IsLogicLowMemoryDevice()
  if isProcessMemoryFeature then
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "gc.MinTimeBetweenGC -1")
  end
  if PLATFORM_ANDROID then
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "s.AntiExternalMapRef 1")
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "s.SkipExternalRefMapPackages 1")
    logerror("[MemoryDebug] SetExternalMapRefCVars", 1)
  end
end

-- Original source @LuaMemoryManager.lua, lines 89-91.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaMemory.LuaMemoryManager][string:OnLoading2FrontendPostProcess]
LuaMemoryManager.OnLoading2FrontendPostProcess = function(self)
  MemTool.CleanAllCppObjects()
end

-- Original source @LuaMemoryManager.lua, lines 93-108.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaMemory.LuaMemoryManager][string:OnLoadingFrontend2Game]
LuaMemoryManager.OnLoadingFrontend2Game = function(self)
  LuaDynamicGC.StopDynamicGC()
  self:_LuaVMProtosPageOut()
  local luaMemory = collectgarbage("count") / 1024
  local uobjectCount = ULuaSubsystem.GetUObjectCount()
  logerror("LuaMemoryManager,LoadingFrontend2Game", luaMemory, uobjectCount)
  LogAnalysisTool.UObjectMonitorTLog(uobjectCount, luaMemory)
  if PLATFORM_ANDROID then
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "s.AntiExternalMapRef 0")
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "s.SkipExternalRefMapPackages 0")
    logerror("[MemoryDebug] SetExternalMapRefCVars", 0)
  end
end

-- Original source @LuaMemoryManager.lua, lines 114-119.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaMemory.LuaMemoryManager][string:_OnGameFlowState4GameEnter]
LuaMemoryManager.OnGameFlowState4GameEnter = function(self)
  LuaDynamicGC.SetIsSlabCompactCheckFragRatioWhenGC(true)
  if USluaEnvBridge.GetIsLuaSnapshotOnEnterGame() then
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "slua.snapshotluav2", nil)
  end
end

-- Original source @LuaMemoryManager.lua, lines 121-123.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaMemory.LuaMemoryManager][string:_PostProcessSubStageUpdated]
LuaMemoryManager.PostProcessSubStageUpdated = function(self, stage)
  self:_Clean4SubStageUpdated()
end

-- Original source @LuaMemoryManager.lua, lines 146-165.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaMemory.LuaMemoryManager][string:_Clean4SubStageUpdated]
LuaMemoryManager.Clean4SubStageUpdated = function(self)
  logerror("LuaMemoryManager:_Clean4SubStageUpdated()")
  local WeaponDataAttributeManager = UWeaponDataAttributeManager.Get()
  if isvalid(WeaponDataAttributeManager) then
    WeaponDataAttributeManager:ClearCaches()
  end
  local isProcessMemoryFeature = MemoryUtil.IsLogicLowMemoryDevice()
  if isProcessMemoryFeature == false then
    return
  end
  UGPAudioStatics.UnloadAllNonPlayingAudioEvents()
  local audioPlayer = UDFMUIAudioPlayer.Get(GetGameInstance())
  if isvalid(audioPlayer) then
    audioPlayer:ReleaseCachedAudio()
  end
end

-- Original source @LuaMemoryManager.lua, lines 167-171.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaMemory.LuaMemoryManager][string:_PostReleaseResource]
LuaMemoryManager.PostReleaseResource = function(self)
  if not VersionUtil.IsShipping() then
    Facade.UIManager:DumpStackUIList()
  end
end

-- Original source @LuaMemoryManager.lua, lines 173-185.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaMemory.LuaMemoryManager][string:_CheckProcessGC]
LuaMemoryManager.CheckProcessGC = function(self, gameFlowType)
  if gameFlowType ~= EGameFlowStageType.LobbySOLChallenge then
    return
  end
  local isLogicLowMemoryDevice = MemoryUtil.IsLogicLowMemoryDevice()
  if not isLogicLowMemoryDevice then
    return
  end
  self:_CancelProcessGCTimer()
  self._processGCTimer = Timer.DelayCall(2, self._ProcessLuaGCOn4LobbySOLChallengeLeave)
end

-- Original source @LuaMemoryManager.lua, lines 187-192.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaMemory.LuaMemoryManager][string:_CancelProcessGCTimer]
LuaMemoryManager.CancelProcessGCTimer = function(self)
  if self._processGCTimer ~= nil then
    Timer.CancelDelay(self._processGCTimer)
    self._processGCTimer = nil
  end
end

-- Original source @LuaMemoryManager.lua, lines 194-204.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaMemory.LuaMemoryManager][string:_ProcessLuaGCOn4LobbySOLChallengeLeave]
LuaMemoryManager.ProcessLuaGCOn4LobbySOLChallengeLeave = function(self)
  local luaMemory = collectgarbage("count")
  logerror("[MemoryDebug] _ProcessLuaGCOn4LobbySOLChallengeLeave", luaMemory)
  if luaMemory < 300000 then
    return
  end
  collectgarbage("collect")
end

-- Original source @LuaMemoryManager.lua, lines 208-210.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaMemory.LuaMemoryManager][string:_LuaVMProtosPageOut]
LuaMemoryManager.LuaVMProtosPageOut = function(self)
  LuaVMProtoOpter.PageoutToGame()
end

return LuaMemoryManager
