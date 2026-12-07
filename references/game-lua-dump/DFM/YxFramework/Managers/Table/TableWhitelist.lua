-- Tool By : t.me/xvaluex 
-- Official channel: t.me/UltimateEngine .
-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.Table.TableWhitelist
-- Debug sources: @TableWhitelist.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TableWhitelist = {}

-- Original source @TableWhitelist.lua, lines 34-44.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Table.TableWhitelist][string:IsTableUseLessGCPairs]
TableWhitelist.IsTableUseLessGCPairs = function(tableName)
  if tableName == nil then
    return false
  end
  tableName = string.lower(tableName)
  local bInList = TablesUseLessGCPairsMapping[tableName]
  if bInList ~= nil then
    return true
  end
  return false
end

return TableWhitelist
