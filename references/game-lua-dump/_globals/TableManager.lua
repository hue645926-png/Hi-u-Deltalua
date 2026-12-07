-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @TableManager.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TableManager = {}

-- Original source @TableManager.lua, lines 189-192.
-- First live path: PRIMARY.debug.registry[number:91]
TableManager.TableManager = function(self, tableName)
  loginfo("GameCoreDataTable: [TableManager _OnReloadTable] tableName:", tableName)
  self:EmptyTable(tableName)
end

-- Original source @TableManager.lua, lines 194-197.
-- First live path: PRIMARY.debug.registry[number:95]
TableManager.TableManager__L194_197 = function(self, tableName)
  loginfo("GameCoreDataTable: [TableManager _OnResetTable] tableName:", tableName)
  self:EmptyTable(tableName)
end

-- Original source @TableManager.lua, lines 201-205.
-- First live path: PRIMARY.debug.registry[number:93]
TableManager.TableManager__L201_205 = function(self, useSceneType, asyncLoadingNum)
  loginfo("GameCoreDataTable: [TableManager _OnPreloadTableFinish] useSceneType and num: ", useSceneType, asyncLoadingNum)
  self:_DoPreloadCallback()
end

-- Original source @TableManager.lua, lines 287-292.
-- First live path: PRIMARY._G[string:UECall_EmptyTable]
TableManager.UECall_EmptyTable = function(path)
  if DataTableManagerInstance.OnTableResetDelegate == nil then
    logformat("GameCoreDataTable: [TableManager UECall_EmptyTable] path: %s", path)
    Facade.TableManager:EmptyTable(path)
  end
end

return TableManager
