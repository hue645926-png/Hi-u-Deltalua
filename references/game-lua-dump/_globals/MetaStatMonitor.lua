-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @MetaStatMonitor.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MetaStatMonitor = {}

-- Original source @MetaStatMonitor.lua, lines 3-5.
-- First live path: PRIMARY._G[string:MetaStatistics_Analyze]
MetaStatMonitor.MetaStatistics_Analyze = function()
end

-- Original source @MetaStatMonitor.lua, lines 8-10.
-- First live path: PRIMARY._G[string:MetaStatistics_OnCollectOneCallTrace]
MetaStatMonitor.MetaStatistics_OnCollectOneCallTrace = function(InCallName, Record, StatisticsMonitor)
  print("Collect call trace for ", InCallName)
end

-- Original source @MetaStatMonitor.lua, lines 12-16.
-- First live path: PRIMARY._G[string:MetaStatistics_Init]
MetaStatMonitor.MetaStatistics_Init = function()
  logerror("MetaStatistics_Init() called")
end

return MetaStatMonitor
