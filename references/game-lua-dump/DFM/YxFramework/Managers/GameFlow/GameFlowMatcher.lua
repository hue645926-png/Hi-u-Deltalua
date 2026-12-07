-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.GameFlow.GameFlowMatcher
-- Debug sources: @GameFlowMatcher.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GameFlowMatcher = {}

-- Original source @GameFlowMatcher.lua, lines 13-23.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowMatcher][string:MatchWithLocation]
GameFlowMatcher.MatchWithLocation = function(location, callback)
  if callback == nil or location == nil then
    return
  end
  for flow, config in pairs(GameFlowLuaConfig) do
    if config.location == location then
      callback(flow)
    end
  end
end

-- Original source @GameFlowMatcher.lua, lines 27-37.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowMatcher][string:MatchWithNextLocation]
GameFlowMatcher.MatchWithNextLocation = function(nextLocation, callback)
  if callback == nil or nextLocation == nil then
    return
  end
  for flow, config in pairs(GameFlowLuaConfig) do
    if config.nextLocation == nextLocation then
      callback(flow)
    end
  end
end

-- Original source @GameFlowMatcher.lua, lines 42-52.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowMatcher][string:MatchWithPreAndNextLocation]
GameFlowMatcher.MatchWithPreAndNextLocation = function(preLocation, nextLocation, callback)
  if callback == nil or preLocation == nil or nextLocation == nil then
    return
  end
  for flow, config in pairs(GameFlowLuaConfig) do
    if config.preLocation == preLocation and config.nextLocation == nextLocation then
      callback(flow)
    end
  end
end

-- Original source @GameFlowMatcher.lua, lines 56-66.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.GameFlowMatcher][string:MatchWithMode]
GameFlowMatcher.MatchWithMode = function(mode, callback)
  if callback == nil or mode == nil then
    return
  end
  for flow, config in pairs(GameFlowLuaConfig) do
    if config.mode == mode then
      callback(flow)
    end
  end
end

return GameFlowMatcher
