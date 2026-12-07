-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.Table.TableWhitelistInGame
-- Debug sources: @TableWhitelistInGame.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TableWhitelistInGame = {}

-- Original source @TableWhitelistInGame.lua, lines 30-40.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Table.TableWhitelistInGame][string:IsTableWhitelistInGame]
TableWhitelistInGame.IsTableWhitelistInGame = function(tableName)
  if tableName == nil then
    return false
  end
  tableName = string.lower(tableName)
  local bWhiteList = TableWhitelistInGameConfig[tableName]
  if bWhiteList == nil then
    return false
  end
  return true
end

return TableWhitelistInGame
