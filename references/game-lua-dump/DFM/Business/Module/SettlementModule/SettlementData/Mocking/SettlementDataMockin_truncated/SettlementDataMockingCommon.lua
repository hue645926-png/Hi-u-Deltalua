-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SettlementModule.SettlementData.Mocking.SettlementDataMockin<truncated>
-- Debug sources: @SettlementDataMockingCommon.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SettlementDataMockin_truncated = {}

-- Original source @SettlementDataMockingCommon.lua, lines 7-9.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.Mocking.SettlementDataMockin<truncated>][string:RandInt]
SettlementDataMockin_truncated.RandInt = function(min, max)
  return math.random(min, max)
end

-- Original source @SettlementDataMockingCommon.lua, lines 12-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.Mocking.SettlementDataMockin<truncated>][string:RandFloat]
SettlementDataMockin_truncated.RandFloat = function(min, max)
  return min + math.random() * (max - min)
end

-- Original source @SettlementDataMockingCommon.lua, lines 17-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.Mocking.SettlementDataMockin<truncated>][string:RandPick]
SettlementDataMockin_truncated.RandPick = function(array)
  if not array or #array == 0 then
    return nil
  end
  return array[math.random(1, #array)]
end

-- Original source @SettlementDataMockingCommon.lua, lines 25-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.Mocking.SettlementDataMockin<truncated>][string:RandChance]
SettlementDataMockin_truncated.RandChance = function(probability)
  return math.random() < (probability or 0.5)
end

-- Original source @SettlementDataMockingCommon.lua, lines 30-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.Mocking.SettlementDataMockin<truncated>][string:RandPlayerName]
SettlementDataMockin_truncated.RandPlayerName = function()
  local prefixes = {
    "Alpha",
    "Bravo",
    "Charlie",
    "Delta",
    "Echo",
    "Foxtrot",
    "Ghost",
    "Hawk",
    "Iron",
    "Jade"
  }
  local suffixes = {
    "Wolf",
    "Bear",
    "Fox",
    "Eagle",
    "Viper",
    "Storm",
    "Blade",
    "Shadow",
    "Fang",
    "Bolt"
  }
  return prefixes[math.random(1, #prefixes)] .. suffixes[math.random(1, #suffixes)] .. tostring(math.random(10, 99))
end

-- Original source @SettlementDataMockingCommon.lua, lines 37-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.Mocking.SettlementDataMockin<truncated>][string:RandUID]
SettlementDataMockin_truncated.RandUID = function()
  return tostring(math.random(100000000, 999999999))
end

-- Original source @SettlementDataMockingCommon.lua, lines 42-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.Mocking.SettlementDataMockin<truncated>][string:RandRecentTimestamp]
SettlementDataMockin_truncated.RandRecentTimestamp = function(maxSecondsAgo)
  maxSecondsAgo = maxSecondsAgo or 3600
  return os.time() - math.random(0, maxSecondsAgo)
end

-- Original source @SettlementDataMockingCommon.lua, lines 48-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.Mocking.SettlementDataMockin<truncated>][string:RandEscapeResult]
SettlementDataMockin_truncated.RandEscapeResult = function()
  return SettlementDataMockingCommon.RandPick({
    EGspPlayerResultType.kGspPlayerResultEscaped,
    EGspPlayerResultType.kGspPlayerResultKilled,
    EGspPlayerResultType.kGspPlayerResultMissing
  })
end

return SettlementDataMockin_truncated
