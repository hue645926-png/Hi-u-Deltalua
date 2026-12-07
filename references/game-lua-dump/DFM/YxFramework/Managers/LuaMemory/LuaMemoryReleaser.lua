-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.LuaMemory.LuaMemoryReleaser
-- Debug sources: @LuaMemoryReleaser.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LuaMemoryReleaser = {}

-- Original source @LuaMemoryReleaser.lua, lines 15-26.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaMemory.LuaMemoryReleaser][string:Init]
LuaMemoryReleaser.Init = function()
  LuaMemoryReleaseResourceHandle = {
    [LuaMemoryPolicy.ResourceTypes.Level] = LuaMemoryReleaser._ReleaseLevel,
    [LuaMemoryPolicy.ResourceTypes.LevelNoMatch] = LuaMemoryReleaser._ReleaseLevelNoMatch,
    [LuaMemoryPolicy.ResourceTypes.RTIRT] = LuaMemoryReleaser._ReleaseRTIRT,
    [LuaMemoryPolicy.ResourceTypes.RTCapture] = LuaMemoryReleaser._ReleaseRTCapture,
    [LuaMemoryPolicy.ResourceTypes.CDNIcon] = LuaMemoryReleaser._ReleaseCDNIcon,
    [LuaMemoryPolicy.ResourceTypes.ObjectPool] = LuaMemoryReleaser._ReleaseObjectPool,
    [LuaMemoryPolicy.ResourceTypes.UIImageCache] = LuaMemoryReleaser._ReleaseUIImageCache,
    [LuaMemoryPolicy.ResourceTypes.UI] = LuaMemoryReleaser._ReleaseUI
  }
end

-- Original source @LuaMemoryReleaser.lua, lines 29-40.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaMemory.LuaMemoryReleaser][string:ReleaseResource]
LuaMemoryReleaser.ReleaseResource = function(group)
  if group == nil then
    return
  end
  local groupConfig = LuaMemoryPolicy.ReleaseResourceGroupCongigs[group]
  if groupConfig == nil then
    return
  end
  LuaMemoryReleaser._ProcessReleaseResouces(groupConfig)
end

-- Original source @LuaMemoryReleaser.lua, lines 44-60.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaMemory.LuaMemoryReleaser][string:_ProcessReleaseResouces]
LuaMemoryReleaser.ProcessReleaseResouces = function(groupConfig)
  local resourcesType = groupConfig.ResourceType
  if resourcesType == nil then
    return
  end
  local priorityList = LuaMemoryPolicy.ResourceTypesPriorityList
  for i, type in ipairs(priorityList) do
    if LuaMemoryReleaser._TestBitMask(resourcesType, type) then
      local handle = LuaMemoryReleaseResourceHandle[type]
      if handle ~= nil then
        loginfo("[MemoryDebug] HandleReleaseResource", type)
        handle(groupConfig)
      end
    end
  end
end

-- Original source @LuaMemoryReleaser.lua, lines 62-69.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaMemory.LuaMemoryReleaser][string:_ReleaseLevel]
LuaMemoryReleaser.ReleaseLevel = function(groupConfig)
  local isInFrontend = Facade.GameFlowManager:IsInFrontendFromProcessor()
  if isInFrontend == false then
    return
  end
  Facade.LevelLoadManager:UnLoadAllLevelExceptMainAndCurrent(ESubStage.Range)
end

-- Original source @LuaMemoryReleaser.lua, lines 71-73.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaMemory.LuaMemoryReleaser][string:_ReleaseLevelNoMatch]
LuaMemoryReleaser.ReleaseLevelNoMatch = function(groupConfig)
  Facade.LevelLoadManager:UnLoadAllLevelExceptMainAndCurrent(ESubStage.HallMatch)
end

-- Original source @LuaMemoryReleaser.lua, lines 75-80.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaMemory.LuaMemoryReleaser][string:_ReleaseRTIRT]
LuaMemoryReleaser.ReleaseRTIRT = function(groupConfig)
  local weaponAssembleSubsystem = UWeaponAssembleSubsystem.Get()
  if isvalid(weaponAssembleSubsystem) then
    weaponAssembleSubsystem:ClearRTI()
  end
end

-- Original source @LuaMemoryReleaser.lua, lines 82-84.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaMemory.LuaMemoryReleaser][string:_ReleaseCDNIcon]
LuaMemoryReleaser.ReleaseCDNIcon = function(groupConfig)
  Module.CDNIcon:ClearAll()
end

-- Original source @LuaMemoryReleaser.lua, lines 86-94.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaMemory.LuaMemoryReleaser][string:_ReleaseObjectPool]
LuaMemoryReleaser.ReleaseObjectPool = function(self)
  local inFrontend = Facade.GameFlowManager:IsInFrontendFromProcessor()
  logerror("LuaMemoryReleaser:_ReleaseObjectPool", inFrontend)
  if inFrontend then
    ObjectPool.CleanAllPool()
    FrontendWorldResourcesTool.ProcessReleaseFrontendWorldResources()
  end
end

-- Original source @LuaMemoryReleaser.lua, lines 96-101.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaMemory.LuaMemoryReleaser][string:_ReleaseRTCapture]
LuaMemoryReleaser.ReleaseRTCapture = function(groupConfig)
  local weaponAssembleSubsystem = UWeaponAssembleSubsystem.Get()
  if isvalid(weaponAssembleSubsystem) then
    weaponAssembleSubsystem:DestroyRTICapture()
  end
end

-- Original source @LuaMemoryReleaser.lua, lines 103-105.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaMemory.LuaMemoryReleaser][string:_ReleaseUIImageCache]
LuaMemoryReleaser.ReleaseUIImageCache = function(groupConfig)
  Facade.UIManager:ClearUIImageRes()
end

-- Original source @LuaMemoryReleaser.lua, lines 107-118.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaMemory.LuaMemoryReleaser][string:_ReleaseUI]
LuaMemoryReleaser.ReleaseUI = function(groupConfig)
  local gcType = groupConfig.GCType
  if gcType == nil then
    return
  end
  local bCallFullGC = LuaMemoryReleaser._TestBitMask(gcType, LuaMemoryPolicy.GCTypes.CheckFullGC)
  local bImmediateCallGC = LuaMemoryReleaser._TestBitMask(gcType, LuaMemoryPolicy.GCTypes.ImmediateFullGC)
  local bImmediateUEGC = LuaMemoryReleaser._TestBitMask(gcType, LuaMemoryPolicy.GCTypes.ImmediateUEGC)
  Facade.UIManager:UltimateClearAllPoolWithRes(bCallFullGC, bImmediateCallGC, bImmediateUEGC)
end

-- Original source @LuaMemoryReleaser.lua, lines 120-123.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaMemory.LuaMemoryReleaser][string:_TestBitMask]
LuaMemoryReleaser.TestBitMask = function(lhs, rhs)
  local result = lhs & rhs ~= 0
  return result
end

return LuaMemoryReleaser
