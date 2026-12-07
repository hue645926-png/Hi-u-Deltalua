-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.ItemUnlockPathServer
-- Debug sources: @ItemUnlockPathServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemUnlockPathServer = {}

-- Original source @ItemUnlockPathServer.lua, lines 14-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ItemUnlockPathServer][string:RemoveItemUnlockPathInfo].<upvalue:SafeGetter>
ItemUnlockPathServer.RemoveItemUnlockPathInfo = function(t, pathTable)
  local val = t
  for _, key in ipairs(pathTable) do
    if type(val) ~= "table" then
      return nil
    end
    if key == nil then
      return nil
    end
    val = val[key]
  end
  return val
end

-- Original source @ItemUnlockPathServer.lua, lines 33-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ItemUnlockPathServer][string:AddItemUnlockPathInfo].<upvalue:SafeSetter>
ItemUnlockPathServer.AddItemUnlockPathInfo = function(t, pathTable, value, bCreatePathAlong)
  if type(t) ~= "table" then
    return false
  end
  local path = t
  for i = 1, #pathTable - 1 do
    local key = pathTable[i]
    if key == nil then
      return false
    end
    if path[key] == nil then
      if bCreatePathAlong then
        path[key] = {}
      else
        return false
      end
    end
    path = path[key]
    if type(path) ~= "table" then
      return false
    end
  end
  if pathTable[#pathTable] == nil then
    return false
  end
  path[pathTable[#pathTable]] = value
  return true
end

-- Original source @ItemUnlockPathServer.lua, lines 67-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ItemUnlockPathServer][string:RemoveItemUnlockPathInfo].<upvalue:RecursiveRemove>
ItemUnlockPathServer.RemoveItemUnlockPathInfo__L67_97 = function(t, pathTable)
  if type(t) ~= "table" then
    return false
  end
  local path = t
  local visitedTablesInfo = {}
  for i = 1, #pathTable - 1 do
    local currKey = pathTable[i]
    if currKey == nil then
      return false
    end
    if type(path[currKey]) ~= "table" then
      return false
    end
    table.insert(visitedTablesInfo, {
      table = path[currKey],
      keyInParent = currKey,
      parent = path
    })
    path = path[currKey]
  end
  if pathTable[#pathTable] == nil then
    return false
  end
  path[pathTable[#pathTable]] = nil
  for i = #visitedTablesInfo, 1, -1 do
    if next(visitedTablesInfo[i].table, nil) == nil then
      visitedTablesInfo[i].parent[visitedTablesInfo[i].keyInParent] = nil
    end
  end
  return true
end

-- Original source @ItemUnlockPathServer.lua, lines 110-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ItemUnlockPathServer][string:Ctor]
ItemUnlockPathServer.Ctor = function(self)
  self.registry = {}
  self.index = {}
end

-- Original source @ItemUnlockPathServer.lua, lines 123-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ItemUnlockPathServer][string:AddItemUnlockPathInfo]
ItemUnlockPathServer.AddItemUnlockPathInfo__L123_135 = function(self, groupKey, gameMode, source, itemID, jumpID, optExtraData)
  local registryItem = {
    groupKey = groupKey,
    gameMode = gameMode,
    source = source,
    itemID = itemID,
    jumpID = jumpID,
    extraData = optExtraData
  }
  SafeSetter(self.registry, {
    groupKey,
    itemID,
    gameMode
  }, registryItem, true)
  SafeSetter(self.index, {
    itemID,
    source,
    gameMode,
    groupKey
  }, registryItem, true)
end

-- Original source @ItemUnlockPathServer.lua, lines 141-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ItemUnlockPathServer][string:RemoveItemUnlockPathInfo]
ItemUnlockPathServer.RemoveItemUnlockPathInfo__L141_147 = function(self, groupKey, gameMode, itemID)
  local registryItem = SafeGetter(self.registry, {
    groupKey,
    itemID,
    gameMode
  })
  if registryItem == nil then
    return
  end
  RecursiveRemove(self.registry, {
    groupKey,
    itemID,
    gameMode
  })
  RecursiveRemove(self.index, {
    itemID,
    registryItem.source,
    gameMode,
    groupKey
  })
end

-- Original source @ItemUnlockPathServer.lua, lines 151-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ItemUnlockPathServer][string:RemoveItemUnlockPathsByGroup]
ItemUnlockPathServer.RemoveItemUnlockPathsByGroup = function(self, groupKey)
  if self.registry[groupKey] == nil then
    return
  end
  for itemID, _nextLayer in pairs(self.registry[groupKey]) do
    for gameMode, registryItem in pairs(_nextLayer) do
      self:RemoveItemUnlockPathInfo(groupKey, gameMode, itemID)
    end
  end
end

-- Original source @ItemUnlockPathServer.lua, lines 164-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ItemUnlockPathServer][string:GetItemUnlockPathRegistryItems]
ItemUnlockPathServer.GetItemUnlockPathRegistryItems = function(self, gameMode, itemID)
  if self.index[itemID] == nil then
    return {}
  end
  local result = {}
  for source = 1, EItemUnlockSources._total do
    local mapGroupKey_RegistryItem = SafeGetter(self.index, {
      itemID,
      source,
      gameMode
    })
    if mapGroupKey_RegistryItem ~= nil then
      for groupKey, registryItem in pairs(mapGroupKey_RegistryItem) do
        table.insert(result, registryItem)
      end
    end
  end
  return result
end

-- Original source @ItemUnlockPathServer.lua, lines 186-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ItemUnlockPathServer][string:GetPreferredItemUnlockPathRegistryItem]
ItemUnlockPathServer.GetPreferredItemUnlockPathRegistryItem = function(self, gameMode, itemID)
  if self.index[itemID] == nil then
    return
  end
  local selectedSource
  for source = 1, EItemUnlockSources._total do
    if self.index[itemID][source] ~= nil and self.index[itemID][source][gameMode] ~= nil then
      selectedSource = source
      break
    end
  end
  if selectedSource == nil then
    return
  end
  for groupKey, registryItem in pairs(self.index[itemID][selectedSource][gameMode]) do
    if registryItem ~= nil then
      return registryItem
    end
  end
end

-- Original source @ItemUnlockPathServer.lua, lines 209-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ItemUnlockPathServer][string:GetPreferredItemUnlockSource]
ItemUnlockPathServer.GetPreferredItemUnlockSource = function(self, gameMode, itemID)
  local registryItem = self:GetPreferredItemUnlockPathRegistryItem(gameMode, itemID)
  if registryItem then
    return registryItem.source
  end
end

-- Original source @ItemUnlockPathServer.lua, lines 220-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ItemUnlockPathServer][string:GetPreferredItemUnlockJumpID]
ItemUnlockPathServer.GetPreferredItemUnlockJumpID = function(self, gameMode, itemID)
  local registryItem = self:GetPreferredItemUnlockPathRegistryItem(gameMode, itemID)
  if registryItem then
    return registryItem.jumpID
  end
end

-- Original source @ItemUnlockPathServer.lua, lines 231-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ItemUnlockPathServer][string:GetPriorityEnum]
ItemUnlockPathServer.GetPriorityEnum = function(self, gameMode, itemID)
  return self:GetPreferredItemUnlockSource(gameMode, itemID)
end

-- Original source @ItemUnlockPathServer.lua, lines 239-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ItemUnlockPathServer][string:GetTopPriorityJumpId]
ItemUnlockPathServer.GetTopPriorityJumpId = function(self, gameMode, itemID)
  return self:GetPreferredItemUnlockJumpID(gameMode, itemID)
end

-- Original source @ItemUnlockPathServer.lua, lines 247-253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ItemUnlockPathServer][string:HasItemUnlockPath]
ItemUnlockPathServer.HasItemUnlockPath = function(self, gameMode, itemID)
  local result = self:GetItemUnlockPathRegistryItems(gameMode, itemID)
  if table.isempty(result) then
    return false
  end
  return true
end

-- Original source @ItemUnlockPathServer.lua, lines 260-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ItemUnlockPathServer][string:HasItemUnlockPathBySource]
ItemUnlockPathServer.HasItemUnlockPathBySource = function(self, gameMode, itemID, source)
  if source == nil then
    return false
  end
  local result = self:GetItemUnlockPathRegistryItems(gameMode, itemID)
  if table.isempty(result) then
    return false
  end
  for _, item in ipairs(result) do
    if item.source == source then
      return true
    end
  end
  return false
end

-- Original source @ItemUnlockPathServer.lua, lines 281-295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ItemUnlockPathServer][string:HasItemUnlockPathBySources]
ItemUnlockPathServer.HasItemUnlockPathBySources = function(self, gameMode, itemID, sources)
  if source == nil or table.isempty(sources) then
    return false
  end
  local result = self:GetItemUnlockPathRegistryItems(gameMode, itemID)
  if table.isempty(result) then
    return false
  end
  for _, item in ipairs(result) do
    if table.contains(sources, item.source) then
      return true
    end
  end
  return false
end

return ItemUnlockPathServer
