-- Tool By : t.me/xvaluex 
-- Official channel: t.me/UltimateEngine .
-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.LuaMemory.LuaDynamicGC
-- Debug sources: @LuaDynamicGC.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LuaDynamicGC = {}

-- Original source @LuaDynamicGC.lua, lines 6-21.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaMemory.LuaDynamicGC][string:StartDynamicGC]
LuaDynamicGC.StartDynamicGC = function()
  local bLuaLowMemoryEnable = ULuaSubsystem.GetIsLuaLowMemoryEnable()
  local useDynamicGC = 1
  local gcCountLimit = 32
  local stepGCTimeLimit = 0.001
  local isWorkOnPauseState = false
  if bLuaLowMemoryEnable then
    gcCountLimit = 48
    isWorkOnPauseState = true
  end
  ULuaDynamicGCProcessorConfig.SetUseDynamicGC(useDynamicGC)
  ULuaDynamicGCProcessorConfig.SetStepGCCountLimit(gcCountLimit)
  ULuaDynamicGCProcessorConfig.SetStepGCTimeLimit(stepGCTimeLimit)
  ULuaDynamicGCProcessorConfig.SetIsWorkOnPauseState(isWorkOnPauseState)
  ULuaDynamicGCProcessorConfig.SetStepTickTimeLimit(0.016666666666666666)
end

-- Original source @LuaDynamicGC.lua, lines 23-31.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaMemory.LuaDynamicGC][string:StopDynamicGC]
LuaDynamicGC.StopDynamicGC = function()
  local bLuaLowMemoryEnable = ULuaSubsystem.GetIsLuaLowMemoryEnable()
  if not bLuaLowMemoryEnable then
    ULuaDynamicGCProcessorConfig.SetUseDynamicGC(0)
    return
  end
  ULuaDynamicGCProcessorConfig.SetStepGCCountLimit(24)
end

-- Original source @LuaDynamicGC.lua, lines 33-36.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaMemory.LuaDynamicGC][string:SetIsSlabCompactCheckFragRatioWhenGC]
LuaDynamicGC.SetIsSlabCompactCheckFragRatioWhenGC = function(isChck)
  logerror("LuaDynamicGC.SetIsSlabCompactCheckFragRatioWhenGC", isChck)
  ULuaDynamicGCProcessorConfig.SetIsSlabCompactCheckFragRatioWhenGC(isChck)
end

return LuaDynamicGC
