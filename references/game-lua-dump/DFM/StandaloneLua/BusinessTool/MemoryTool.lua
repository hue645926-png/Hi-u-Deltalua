-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.StandaloneLua.BusinessTool.MemoryTool
-- Debug sources: @MemoryTool.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MemoryTool = {}

-- Original source @MemoryTool.lua, lines 6-16.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.MemoryTool][string:IsReleaseResourceOnBeginPlaySOL]
MemoryTool.IsReleaseResourceOnBeginPlaySOL = function()
  local isSeamlessTravelEnabled = Server.MatchServer:IsSeamlessTravelEnabled()
  if isSeamlessTravelEnabled == false then
    return false
  end
  local isLogicLowMemoryDevice = MemoryUtil.IsLogicLowMemoryDevice()
  return isLogicLowMemoryDevice
end

-- Original source @MemoryTool.lua, lines 18-25.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.MemoryTool][string:ProcessReleaseResourceOnSOLMatchSuccess]
MemoryTool.ProcessReleaseResourceOnSOLMatchSuccess = function()
  local isReleaseResource = MemoryTool.IsReleaseResourceOnBeginPlaySOL()
  if isReleaseResource == false then
    return
  end
  Facade.LuaMemoryManager:ReleaseResource(LuaMemoryPolicy.EReleaseResourceGroup.SOLMatchSuccess)
end

-- Original source @MemoryTool.lua, lines 27-34.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.MemoryTool][string:ProcessReleaseResourceOnSOLHeroReady]
MemoryTool.ProcessReleaseResourceOnSOLHeroReady = function()
  local isReleaseResource = MemoryTool.IsReleaseResourceOnBeginPlaySOL()
  if isReleaseResource == false then
    return
  end
  Facade.LuaMemoryManager:ReleaseResource(LuaMemoryPolicy.EReleaseResourceGroup.SOLHeroReady)
end

-- Original source @MemoryTool.lua, lines 36-38.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.MemoryTool][string:ProcessReleaseResourceOnForceBackConfirm]
MemoryTool.ProcessReleaseResourceOnForceBackConfirm = function()
  Facade.LuaMemoryManager:ReleaseResource(LuaMemoryPolicy.EReleaseResourceGroup.ForceBackConfirm)
end

return MemoryTool
