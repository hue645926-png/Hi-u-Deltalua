-- Tool By : t.me/xvaluex 
-- Official channel: t.me/UltimateEngine .
-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Util.MemoryUtil
-- Debug sources: @MemoryUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MemoryUtil = {}

-- Original source @MemoryUtil.lua, lines 8-11.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.MemoryUtil][string:GetMemoryTotal]
MemoryUtil.GetMemoryTotal = function()
  local memoryTotalGB = PerfGearInst:GetMemoryTotal()
  return memoryTotalGB
end

-- Original source @MemoryUtil.lua, lines 13-21.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.MemoryUtil][string:GetCurrentAvailableMemory]
MemoryUtil.GetCurrentAvailableMemory = function()
  local GameInstance = GetGameInstance()
  local PerfManager = UGPPerfManager.Get(GameInstance)
  if isinvalid(PerfManager) then
    return 0
  end
  local availableMemoryMB = PerfManager:GetCurrentAvailableMemory()
  return availableMemoryMB
end

-- Original source @MemoryUtil.lua, lines 23-42.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.MemoryUtil][string:IsLogicLowMemoryDevice]
MemoryUtil.IsLogicLowMemoryDevice = function()
  local isMoiblePlatform = IsMobile()
  if isMoiblePlatform == false then
    return false
  end
  local memoryTotalGB = MemoryUtil.GetMemoryTotal()
  local thresholdGB = 6
  if IsIOS() then
    thresholdGB = 4
  end
  if memoryTotalGB > thresholdGB then
    return false
  end
  return true
end

-- Original source @MemoryUtil.lua, lines 44-56.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.MemoryUtil][string:IsLogicVeryLowMemoryDevice]
MemoryUtil.IsLogicVeryLowMemoryDevice = function()
  local isMoiblePlatform = IsMobile()
  if isMoiblePlatform == false then
    return false
  end
  local memoryTotalGB = MemoryUtil.GetMemoryTotal()
  if memoryTotalGB < 4 then
    return true
  end
  return false
end

-- Original source @MemoryUtil.lua, lines 58-63.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.MemoryUtil][string:ImmediateFullGC]
MemoryUtil.ImmediateFullGC = function(bCallLuaGC, bCallUEGC, bImmediateUEGC)
  local bCallLuaGC = setdefault(bCallLuaGC, true)
  local bCallUEGC = setdefault(bCallUEGC, true)
  local bImmediateUEGC = setdefault(bImmediateUEGC, false)
  ULuaSubsystem.ImmediateFullGC(bCallLuaGC, bCallUEGC, bImmediateUEGC)
end

return MemoryUtil
