-- Tool By : t.me/xvaluex 
-- Official channel: t.me/UltimateEngine .
-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.Table.TableManager
-- Debug sources: @TableManager.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TableManager = {}

-- Original source @TableManager.lua, lines 115-133.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Table.TableManager][string:EmptyTable].<upvalue:internalEmptyTable>
TableManager.EmptyTable = function(t, path)
  loginfo("GameCoreDataTable: [TableManager _InternalEmptyTable]", t, path)
  local oldMt = getmetatable(t)
  local newMt = {}
  newMt.__oldMt = oldMt
  newMt.__path = path
  newMt.__index = metaIndexAfterClear
  newMt.__pairs = metaPairsAfterClear
  newMt.__ipairs = metaIpairsAfterClear
  setmetatable(t, nil)
  local keys = table.keys(t)
  for _, key in ipairs(keys) do
    t[key] = nil
  end
  setmetatable(t, newMt)
end

-- Original source @TableManager.lua, lines 135-138.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Table.TableManager][string:_ClearLuaTableRowCache].<upvalue:isEmptyTable>
TableManager.ClearLuaTableRowCache = function(t)
  local mt = getmetatable(t)
  return mt and mt.__index == metaIndexAfterClear
end

-- Original source @TableManager.lua, lines 140-153.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Table.TableManager][string:Ctor]
TableManager.Ctor = function(self)
  self._cachedTable = {}
  self._cachedDelegate = {}
  self._fAllTablesLoaded = nil
  self._caller = nil
  self._loadingNum = 0
  LuaPerfTool.AddObjFuncCache(self, "GetTable", "_InternalGetTable")
end

-- Original source @TableManager.lua, lines 155-157.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Table.TableManager][string:Destroy]
TableManager.Destroy = function(self)
  self:_RemoveWaitingTimer()
end

-- Original source @TableManager.lua, lines 173-187.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Table.TableManager][string:GetDataTableManager]
TableManager.GetDataTableManager = function(self)
  if DataTableManagerInstance ~= nil then
    return DataTableManagerInstance
  end
  local UDataTableManager = import("DataTableSystemImpl")
  local useLiteTableManager = UDataTableManager and UDataTableManager:IsUseLiteTableManager()
  local DataTableManager = import("DataTableSystemManagerLite")
  DataTableManagerInstance = DataTableManager:Get()
  DataTableManagerInstance.OnTableReloadDelegate:Add(self._OnReloadTable, self)
  DataTableManagerInstance.OnPreloadFinishDelegate:Add(self._OnPreloadTableFinish, self)
  if DataTableManagerInstance.OnTableResetDelegate then
    DataTableManagerInstance.OnTableResetDelegate:Add(self._OnResetTable, self)
  end
  return DataTableManagerInstance
end

-- Original source @TableManager.lua, lines 207-214.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Table.TableManager][string:_OnPreloadTimeout]
TableManager.OnPreloadTimeout = function(self)
  logerror("GameCoreDataTable: [TableManager _OnPreloadTimeout] preload timeout!")
  for path, delegate in pairs(self._cachedDelegate) do
    logerror("GameCoreDataTable: [TableManager _OnPreloadTimeout] Datatable not loaded for some reason: ", path)
  end
  self:_DoPreloadCallback()
end

-- Original source @TableManager.lua, lines 216-222.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Table.TableManager][string:_DoPreloadCallback]
TableManager.DoPreloadCallback = function(self)
  if self._fAllTablesLoaded then
    self._fAllTablesLoaded(self._caller)
    self._fAllTablesLoaded = nil
  end
  self:_RemoveWaitingTimer()
end

-- Original source @TableManager.lua, lines 224-229.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Table.TableManager][string:_RemoveWaitingTimer]
TableManager.RemoveWaitingTimer = function(self)
  if self._waitingTimer then
    Timer.CancelDelay(self._waitingTimer)
    self._waitingTimer = nil
  end
end

-- Original source @TableManager.lua, lines 233-235.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Table.TableManager][string:GetTable]
TableManager.GetTable = function(self, path)
  return self:_InternalGetTable(path)
end

-- Original source @TableManager.lua, lines 237-267.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Table.TableManager][string:_InternalGetTable]
TableManager.InternalGetTable = function(self, path, bReinit)
  local luaTable = self._cachedTable[path]
  if luaTable then
    if not bReinit then
      return luaTable
    end
  else
    luaTable = {}
  end
  loginfo("GameCoreDataTable: [TableManager _InternalGetTable] cant find table [", path, "]  in cache, try to load from c++")
  local dataTableMgr = self:GetDataTableManager()
  if not dataTableMgr then
    return nil
  end
  local originData = dataTableMgr:GetDataTable(path)
  if originData ~= nil then
    local dataTableForLua = FLuaDataTableHelper.UnfoldDataTable(originData)
    local bTableUseLessGCPairs = TableWhiteList.IsTableUseLessGCPairs(path)
    if bTableUseLessGCPairs then
      loginfo("GameCoreDataTable: [TableManager _InternalGetTable] use less gc pairs", path)
    end
    dataTableForLua:GetAllRows(luaTable, bTableUseLessGCPairs, true)
    self._cachedTable[path] = luaTable
    return luaTable
  else
    LogUtil.LogMsgBox("[TableManager] load table fail: ", path)
  end
  return nil
end

-- Original source @TableManager.lua, lines 269-276.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Table.TableManager][string:_ClearLuaTableRowCache]
TableManager.ClearLuaTableRowCache__L269_276 = function(self)
  loginfo("GameCoreDataTable: [TableManager _ClearLuaTableRowCache]")
  for k, v in pairs(self._cachedTable) do
    if not isEmptyTable(v) then
      v:ClearAllRowsCache()
    end
  end
end

-- Original source @TableManager.lua, lines 278-285.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Table.TableManager][string:EmptyTable]
TableManager.EmptyTable__L278_285 = function(self, tableName)
  local lowerCaseTableName = string.lower(tableName)
  for k, v in pairs(self._cachedTable) do
    if not isEmptyTable(v) and string.lower(k) == lowerCaseTableName then
      internalEmptyTable(v, k)
    end
  end
end

-- Original source @TableManager.lua, lines 298-307.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Table.TableManager][string:GetRowByKey]
TableManager.GetRowByKey = function(self, path, key)
  local dataTable = self:GetTable(path)
  local dataRow = emptyRow
  if dataTable then
    dataRow = dataTable[key]
  else
    logerror("GameCoreDataTable: [TableManager GetRowByKey] cant find table: ", path, key)
  end
  return dataRow
end

-- Original source @TableManager.lua, lines 309-313.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Table.TableManager][string:GetRowColumnsByKey]
TableManager.GetRowColumnsByKey = function(self, path, key, ...)
  local dataTable = self:GetTable(path)
  assert(dataTable)
  return dataTable:GetRowMultiFields(key, ...)
end

-- Original source @TableManager.lua, lines 316-317.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Table.TableManager][string:OnGameFlowChangeLeave]
TableManager.OnGameFlowChangeLeave = function(self, gameFlowType)
end

-- Original source @TableManager.lua, lines 320-322.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Table.TableManager][string:OnGameFlowChangeEnter]
TableManager.OnGameFlowChangeEnter = function(self, gameFlowType)
  self:_ClearLuaTableRowCache()
end

-- Original source @TableManager.lua, lines 324-326.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Table.TableManager][string:OnLoadingFrontend2Game]
TableManager.OnLoadingFrontend2Game = function(self, gameFlowType)
  self:_OnLoadTablesInGame()
end

-- Original source @TableManager.lua, lines 328-339.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Table.TableManager][string:_OnLoadTablesInGame]
TableManager.OnLoadTablesInGame = function(self)
  if self._cachedTable == nil then
    return
  end
  loginfo("GameCoreDataTable: [TableManager _OnLoadTablesInGame]")
  for key, value in pairs(self._cachedTable) do
    local bWhiteListInGame = TableWhitelistInGame.IsTableWhitelistInGame(key)
    if not bWhiteListInGame and key ~= nil then
      self:EmptyTable(key)
    end
  end
end

return TableManager
