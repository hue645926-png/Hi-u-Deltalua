-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @AnalysisUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local AnalysisUtil = {}

-- Original source @AnalysisUtil.lua, lines 49-56.
-- First live path: PRIMARY._G[string:gStartTrace]
AnalysisUtil.gStartTrace = function(bTraceUILife)
  AnalysisUtil.bTraceUI = true
  if bTraceUILife == true then
    AnalysisUtil.bTraceUILife = true
  end
  AnalysisUtil.GetUICostMonitor().bEnabled = true
  Facade.LuaCreateUIManager:SetNeedSetSlateProfileFlag(true)
end

-- Original source @AnalysisUtil.lua, lines 58-62.
-- First live path: PRIMARY._G[string:gStopTrace]
AnalysisUtil.gStopTrace = function()
  AnalysisUtil.bTraceUI = false
  AnalysisUtil.GetUICostMonitor().bEnabled = false
  Facade.LuaCreateUIManager:SetNeedSetSlateProfileFlag(false)
end

-- Original source @AnalysisUtil.lua, lines 64-69.
-- First live path: PRIMARY._G[string:gSaveData]
AnalysisUtil.gSaveData = function()
  local mgr = AnalysisUtil.GetUICostMonitor()
  mgr:SaveData("")
  ULuautils.SaveFramePerfData()
end

return AnalysisUtil
