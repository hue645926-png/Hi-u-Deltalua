-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.GameFlow.InGameControl.InGameController
-- Debug sources: @InGameController.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InGameController = {}

-- Original source @InGameController.lua, lines 28-42.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.InGameControl.InGameController][string:Ctor]
InGameController.Ctor = function(self)
  self._bInited = false
  self._luaSubSystem = ULuaSubsystem.Get()
  self:StartMemorize()
  self._luaSubSystem.OnLuaPreClearDynamicObjectsDelegate:Add(self._OnLuaPreClearDynamicObjects, self)
  self._luaSubSystem.OnLuaClientSeamlessTravelStart:Add(self._OnLuaClientSeamlessTravelStart, self)
  self._luaSubSystem.OnLuaClientSeamlessTravelEnd:Add(self._OnLuaClientSeamlessTravelEnd, self)
  self._luaSubSystem.OnActorProxyUpdate:Add(self._OnActorProxyUpdate, self)
  UDFMGameplayGlobalDelegates.Get(GetGameInstance()).OnClientCharacterSpawnSuccess:Add(self._OnCharacterSpawnSuccess, self)
  self._CoTaskManager = CoTaskManager:NewIns()
end

-- Original source @InGameController.lua, lines 45-56.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.InGameControl.InGameController][string:Destroy]
InGameController.Destroy = function(self)
  self._CoTaskManager:StopAllCoroutines()
  self._luaSubSystem.OnLuaPreClearDynamicObjectsDelegate:Remove(self._OnLuaPreClearDynamicObjects, self)
  self._luaSubSystem.OnLuaClientSeamlessTravelStart:Remove(self._OnLuaClientSeamlessTravelStart, self)
  self._luaSubSystem.OnLuaClientSeamlessTravelEnd:Remove(self._OnLuaClientSeamlessTravelEnd, self)
  self._luaSubSystem.OnActorProxyUpdate:Remove(self._OnActorProxyUpdate, self)
  UDFMGameplayGlobalDelegates.Get(GetGameInstance()).OnClientCharacterSpawnSuccess:Remove(self._OnCharacterSpawnSuccess, self)
  self._bInited = false
end

-- Original source @InGameController.lua, lines 58-73.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.InGameControl.InGameController][string:StartMemorize]
InGameController.StartMemorize = function(self)
  if not self._bMemorized then
    log("StartMemorize")
    self._bMemorized = true
    self.cache = {}
    memoize.quick_memoize_no_args(self, "GetGPPlayerController", self.cache, true)
    memoize.quick_memoize_no_args(self, "GetGPCharacter", self.cache, true)
    memoize.quick_memoize_no_args(self, "GetGameState", self.cache, true)
    memoize.quick_memoize_no_args(self, "GetPlayerState", self.cache, true)
    memoize.quick_memoize_no_args(self, "GetGPCharacterInventoryMgr", self.cache, true)
    memoize.quick_memoize_no_args(self, "GetInputManager", self.cache, true)
    memoize.quick_memoize_no_args(self, "GetUseItemMgr", self.cache, true)
  end
end

-- Original source @InGameController.lua, lines 75-90.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.InGameControl.InGameController][string:CancelMemorize]
InGameController.CancelMemorize = function(self)
  if self._bMemorized then
    log("CancelMemorize")
    self._bMemorized = false
    self.cache = {}
    memoize.restore(self, "GetGPPlayerController")
    memoize.restore(self, "GetGPCharacter")
    memoize.restore(self, "GetGameState")
    memoize.restore(self, "GetPlayerState")
    memoize.restore(self, "GetGPCharacterInventoryMgr")
    memoize.restore(self, "GetInputManager")
    memoize.restore(self, "GetUseItemMgr")
  end
end

-- Original source @InGameController.lua, lines 92-95.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.InGameControl.InGameController][string:ClearMemorizeCache]
InGameController.ClearMemorizeCache = function(self)
  log("ClearMemorizeCache")
  self.cache = {}
end

-- Original source @InGameController.lua, lines 135-138.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.InGameControl.InGameController][string:GetGameState]
InGameController.GetGameState = function(self)
  local gameState = self._luaSubSystem:LuaGetGameState(nil)
  return gameState
end

-- Original source @InGameController.lua, lines 140-142.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.InGameControl.InGameController][string:GetGPPlayerController]
InGameController.GetGPPlayerController = function(self)
  return self._luaSubSystem:LuaGetFirstPlayerController(nil)
end

-- Original source @InGameController.lua, lines 145-148.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.InGameControl.InGameController][string:GetPlayerState]
InGameController.GetPlayerState = function(self)
  local playerState = self._luaSubSystem:LuaGetFirstPlayerState(nil)
  return playerState
end

-- Original source @InGameController.lua, lines 150-152.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.InGameControl.InGameController][string:GetGPCharacter]
InGameController.GetGPCharacter = function(self)
  return self._luaSubSystem:LuaGetFirstCharacter(nil)
end

-- Original source @InGameController.lua, lines 157-164.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.InGameControl.InGameController][string:GetGamePlayerMode]
InGameController.GetGamePlayerMode = function(self)
  local gameState = self:GetGameState()
  if gameState then
    return gameState.DFMGamePlayerMode
  end
  return nil
end

-- Original source @InGameController.lua, lines 169-176.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.InGameControl.InGameController][string:GetGamePlayerSubMode]
InGameController.GetGamePlayerSubMode = function(self)
  local gameState = self:GetGameState()
  if gameState then
    return gameState.DFMGamePlayerSubMode
  end
  return nil
end

-- Original source @InGameController.lua, lines 178-183.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.InGameControl.InGameController][string:GetGPCharacterInventoryMgr]
InGameController.GetGPCharacterInventoryMgr = function(self)
  local character = self:GetGPCharacter()
  if character then
    return UInventoryManager.Get(character)
  end
end

-- Original source @InGameController.lua, lines 185-190.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.InGameControl.InGameController][string:GetPlayerSettlementComponent]
InGameController.GetPlayerSettlementComponent = function(self)
  local PlayerController = self:GetGPPlayerController()
  if isvalid(PlayerController) then
    return PlayerController:GetComponentByClass(UBasePlayerSettlementComponent)
  end
end

-- Original source @InGameController.lua, lines 192-197.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.InGameControl.InGameController][string:IsTDMMode]
InGameController.IsTDMMode = function(self)
  local gamePlayerMode = self:GetGamePlayerMode()
  return gamePlayerMode and (gamePlayerMode == EDFMGamePlayMode.GamePlayMode_BattleField or gamePlayerMode == EDFMGamePlayMode.GamePlayMode_Breakthrough or gamePlayerMode == EDFMGamePlayMode.GamePlayMode_Conquest)
end

-- Original source @InGameController.lua, lines 199-203.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.InGameControl.InGameController][string:IsMPMode]
InGameController.IsMPMode = function(self)
  local gamePlayerMode = self:GetGamePlayerMode()
  return gamePlayerMode and (gamePlayerMode == EDFMGamePlayMode.GamePlayMode_BattleField or gamePlayerMode == EDFMGamePlayMode.GamePlayMode_Breakthrough)
end

-- Original source @InGameController.lua, lines 205-208.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.InGameControl.InGameController][string:IsConquestMode]
InGameController.IsConquestMode = function(self)
  local gamePlayerMode = self:GetGamePlayerMode()
  return gamePlayerMode and gamePlayerMode == EDFMGamePlayMode.GamePlayMode_Conquest
end

-- Original source @InGameController.lua, lines 210-213.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.InGameControl.InGameController][string:IsSOLMode]
InGameController.IsSOLMode = function(self)
  local gamePlayerMode = self:GetGamePlayerMode()
  return gamePlayerMode and gamePlayerMode == EDFMGamePlayMode.GamePlayMode_SOL
end

-- Original source @InGameController.lua, lines 215-223.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.InGameControl.InGameController][string:IsStrictSOLMode]
InGameController.IsStrictSOLMode = function(self)
  if self:IsSOLMode() then
    local gamePlayerSubMode = self:GetGamePlayerSubMode()
    return gamePlayerSubMode == EDFMGamePlaySubMode.None or gamePlayerSubMode == EDFMGamePlaySubMode.GamePlaySubMode_Trials or gamePlayerSubMode == EDFMGamePlaySubMode.GamePlaySubMode_ApexGame
  end
  return false
end

-- Original source @InGameController.lua, lines 225-230.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.InGameControl.InGameController][string:IsSOLTrialsGame]
InGameController.IsSOLTrialsGame = function(self)
  if self:IsSOLMode() then
    return self:GetGamePlayerSubMode() == EDFMGamePlaySubMode.GamePlaySubMode_Trials
  end
  return false
end

-- Original source @InGameController.lua, lines 232-237.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.InGameControl.InGameController][string:IsSOLPeakRanksGame]
InGameController.IsSOLPeakRanksGame = function(self)
  if self:IsSOLMode() then
    return self:GetGamePlayerSubMode() == EDFMGamePlaySubMode.GamePlaySubMode_PeakRanks
  end
  return false
end

-- Original source @InGameController.lua, lines 239-242.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.InGameControl.InGameController][string:IsIntro]
InGameController.IsIntro = function(self)
  local gamePlayerMode = self:GetGamePlayerMode()
  return gamePlayerMode and gamePlayerMode == EDFMGamePlayMode.GamePlayMode_Intro
end

-- Original source @InGameController.lua, lines 244-247.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.InGameControl.InGameController][string:IsBattleField]
InGameController.IsBattleField = function(self)
  local gamePlayerMode = self:GetGamePlayerMode()
  return gamePlayerMode and gamePlayerMode == EDFMGamePlayMode.GamePlayMode_BattleField
end

-- Original source @InGameController.lua, lines 249-252.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.InGameControl.InGameController][string:IsBreakThrough]
InGameController.IsBreakThrough = function(self)
  local gamePlayerMode = self:GetGamePlayerMode()
  return gamePlayerMode and gamePlayerMode == EDFMGamePlayMode.GamePlayMode_Breakthrough
end

-- Original source @InGameController.lua, lines 254-257.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.InGameControl.InGameController][string:IsRaid]
InGameController.IsRaid = function(self)
  local gamePlayerMode = self:GetGamePlayerMode()
  return gamePlayerMode and gamePlayerMode == EDFMGamePlayMode.GamePlayMode_Raid
end

-- Original source @InGameController.lua, lines 259-262.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.InGameControl.InGameController][string:IsArena]
InGameController.IsArena = function(self)
  local gamePlayerMode = self:GetGamePlayerSubMode()
  return gamePlayerMode and gamePlayerMode == EDFMGamePlaySubMode.GamePlaySubMode_Arena
end

-- Original source @InGameController.lua, lines 264-267.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.InGameControl.InGameController][string:IsCaptureFlag]
InGameController.IsCaptureFlag = function(self)
  local gamePlayerSubMode = self:GetGamePlayerSubMode()
  return gamePlayerSubMode and gamePlayerSubMode == EDFMGamePlaySubMode.GamePlaySubMode_CaptureFlag
end

-- Original source @InGameController.lua, lines 269-272.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.InGameControl.InGameController][string:IsCommander]
InGameController.IsCommander = function(self)
  local gamePlayerSubMode = self:GetGamePlayerSubMode()
  return gamePlayerSubMode and gamePlayerSubMode == EDFMGamePlaySubMode.GamePlaySubMode_Commander
end

-- Original source @InGameController.lua, lines 274-281.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.InGameControl.InGameController][string:GetInputManager]
InGameController.GetInputManager = function(self)
  local pc = self:GetGPPlayerController()
  if pc then
    pc:GetInputManager()
  end
  return nil
end

-- Original source @InGameController.lua, lines 283-290.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.InGameControl.InGameController][string:GetUseItemMgr]
InGameController.GetUseItemMgr = function(self)
  local character = self:GetGPCharacter()
  if character then
    return UInventoryUseItemManager.Get(character)
  end
  return nil
end

-- Original source @InGameController.lua, lines 292-295.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.InGameControl.InGameController][string:GetIsInited]
InGameController.GetIsInited = function(self)
  return true
end

-- Original source @InGameController.lua, lines 297-304.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.InGameControl.InGameController][string:GetCurrentMapId]
InGameController.GetCurrentMapId = function(self)
  local gameState = self:GetGameState()
  if gameState and gameState.GetMapId then
    return gameState:GetMapId()
  end
  return 0
end

-- Original source @InGameController.lua, lines 307-328.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.InGameControl.InGameController][string:GetGameModeByWorldName]
InGameController.GetGameModeByWorldName = function(self)
  local worldName = UGPGameplayStatics.GetWorldName(GetWorld())
  if worldName ~= "" then
    local mapConfig = Facade.TableManager:GetTable("MapConfig")
    if mapConfig then
      for _, row in pairs(mapConfig) do
        if row.LevelName == worldName then
          local matchDataConfig = Facade.TableManager:GetTable("MatchModeDataConfig")
          if matchDataConfig then
            for _, v in pairs(matchDataConfig) do
              if v.MapID == row.MapID then
                return v.GameMode
              end
            end
          end
          break
        end
      end
    end
  end
  return 0
end

-- Original source @InGameController.lua, lines 331-334.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.InGameControl.InGameController][string:IsVictoryUniteMatch]
InGameController.IsVictoryUniteMatch = function(self)
  local gameState = self:GetGameState()
  return isvalid(gameState) and gameState.MatchInfo.bIsVictoryUniteMatch or false
end

-- Original source @InGameController.lua, lines 343-380.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.InGameControl.InGameController][string:GameCameraCutForFSR]
InGameController.GameCameraCutForFSR = function(self, delayTime, callReason)
  if callReason ~= nil then
    loginfo("InGameController:GameCameraCutForFSR callReason: " .. callReason)
  end
  delayTime = setdefault(delayTime, 0.1)

  local function DoGameCameraCutForFSR()
    local controller = self:GetGPPlayerController()
    if controller == nil then
      logerror("InGameController:GameCameraCutForFSR controller is nil")
      return
    end
    local playerCameraManager = controller.PlayerCameraManager
    if playerCameraManager == nil then
      logerror("InGameController:GameCameraCutForFSR playerCameraManager is nil")
      return
    end
    playerCameraManager:SetGameCameraCutThisFrame()
  end

  local function Co_GameCameraCutForFSR()
    loginfo("InGameController:GameCameraCutForFSR start")
    co_yield(CoWaitFrames(1))
    DoGameCameraCutForFSR()
    if 0 < delayTime then
      co_yield(CoWaitForSeconds(delayTime))
      DoGameCameraCutForFSR()
    end
  end

  self._CoTaskManager:StartCoroutine(Co_GameCameraCutForFSR)
end

-- Original source @InGameController.lua, lines 383-440.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.InGameControl.InGameController][string:Co_GCPurge]
InGameController.Co_GCPurge = function(self, TriggerThresholdMB)
  local function ToastInfo(format, ...)
    logerror(string.format(format, ...))
  end

  local function Co_GCPurgeCheckOnce()
    local availableMemoryMB = MemoryUtil.GetCurrentAvailableMemory()
    if availableMemoryMB < TriggerThresholdMB then
      ToastInfo("availableMemoryMB: %f < %f, Do GC Purge", availableMemoryMB, TriggerThresholdMB)
      UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "gc.CollectGarbageEveryFrame 1", nil)
      co_yield(CoWaitFrames(1))
      UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "gc.CollectGarbageEveryFrame 0", nil)
      return 0.2
    elseif availableMemoryMB < 2 * TriggerThresholdMB then
      return 0.1
    else
      return 0.2
    end
    return 0.2
  end

  ToastInfo("Auto GC Purge Started")
  while self._ShouldRunGCPurge == true do
    local waitTime = co_yield(CoCall(Co_GCPurgeCheckOnce))
    if waitTime ~= nil then
      co_yield(CoWaitForSeconds(waitTime))
    end
  end
  ToastInfo("Auto Purge loop finished, will keep checking memory for 5 seconds")
  local totalWaitTime = 0
  for i = 1, 50 do
    local waitTime = co_yield(CoCall(Co_GCPurgeCheckOnce))
    if waitTime ~= nil then
      co_yield(CoWaitForSeconds(waitTime))
      totalWaitTime = totalWaitTime + waitTime
      if 5 <= totalWaitTime then
        break
      end
    end
  end
  ToastInfo("Auto GC Purge Finished")
end

-- Original source @InGameController.lua, lines 444-459.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.InGameControl.InGameController][string:StartCustomGCPurge]
InGameController.StartCustomGCPurge = function(self, TriggerThresholdMB)
  if self._customGCPurgeTaskIndex ~= nil and self._CoTaskManager:IsCoroutineRunning(self._customGCPurgeTaskIndex) then
    self._CoTaskManager:StopCoroutine(self._customGCPurgeTaskIndex)
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "gc.CollectGarbageEveryFrame 0", nil)
    self._customGCPurgeTaskIndex = nil
  end
  if TriggerThresholdMB == nil then
    TriggerThresholdMB = 1024
    if IsXboxSeries() then
      TriggerThresholdMB = 512
    end
  end
  self._ShouldRunGCPurge = true
  self._customGCPurgeTaskIndex = self._CoTaskManager:StartCoroutine(self.Co_GCPurge, self, TriggerThresholdMB)
end

-- Original source @InGameController.lua, lines 462-464.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.InGameControl.InGameController][string:StopCustomGCPurge]
InGameController.StopCustomGCPurge = function(self)
  self._ShouldRunGCPurge = false
end

return InGameController
