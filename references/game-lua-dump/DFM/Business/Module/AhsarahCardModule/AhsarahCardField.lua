-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.AhsarahCardModule.AhsarahCardField
-- Debug source: @AhsarahCardField.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/AhsarahCardModule/AhsarahCardField.lua
-- Native chunk: module_bytecode/000168_AhsarahCardField.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMAhsarahCard)
local Config = require("DFM.Business.Module.AhsarahCardModule.AhsarahCardConfig")
local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
local AhsarahCardField = class("AhsarahCardField", require("DFM.YxFramework.Managers.Module.FieldBase"))

function AhsarahCardField:Ctor()
  self._pokerInfoList = nil
  self._pokerCount = 0
  self._sortMode = Config.DEFAULT_SORT_MODE
  self._pageIndex = 1
  self._mgmtMode = false
  self._pokerBoxGid = nil
  self._lastPokerSnapshot = {}
  self._lastBgLeaveTs = nil
  self._isRemovePending = false
  self._removeTimeoutHandle = nil
end

function AhsarahCardField:OnDeclareField()
  self._pokerInfoList = nil
  self._pokerCount = 0
  self._sortMode = Config.DEFAULT_SORT_MODE
  self._pageIndex = 1
  self._mgmtMode = false
  self._pokerBoxGid = nil
  self._lastPokerSnapshot = {}
  self._lastBgLeaveTs = nil
  self._isRemovePending = false
  self._removeTimeoutHandle = nil
end

function AhsarahCardField:OnClearField()
  self._pokerInfoList = nil
  self._pokerCount = 0
  self._sortMode = Config.DEFAULT_SORT_MODE
  self._pageIndex = 1
  self._mgmtMode = false
  self._pokerBoxGid = nil
  self._lastPokerSnapshot = {}
  self._lastBgLeaveTs = nil
  if self._removeTimeoutHandle ~= nil then
    Timer.CancelDelay(self._removeTimeoutHandle)
  end
  self._isRemovePending = false
  self._removeTimeoutHandle = nil
end

function AhsarahCardField:OnDestroyField()
end

function AhsarahCardField:SetPokerInfoList(list)
  self._pokerInfoList = list
  if list ~= nil then
    self._pokerCount = #list
  else
    self._pokerCount = 0
  end
end

function AhsarahCardField:GetPokerInfoList()
  return self._pokerInfoList
end

function AhsarahCardField:GetPokerCount()
  return self._pokerCount
end

function AhsarahCardField:IncrPokerCount(delta)
  if delta == nil then
    return
  end
  self._pokerCount = self._pokerCount + delta
  if self._pokerCount < 0 then
    self._pokerCount = 0
  end
  if self._pokerCount > Config.BOX_MAX_COUNT then
    self._pokerCount = Config.BOX_MAX_COUNT
  end
end

function AhsarahCardField:SetSortMode(mode)
  self._sortMode = mode
end

function AhsarahCardField:GetSortMode()
  return self._sortMode
end

function AhsarahCardField:SetPageIndex(idx)
  self._pageIndex = idx
end

function AhsarahCardField:GetPageIndex()
  return self._pageIndex
end

function AhsarahCardField:GetTotalPages()
  return Config.TOTAL_PAGES
end

function AhsarahCardField:SetMgmtMode(bMode)
  self._mgmtMode = bMode
end

function AhsarahCardField:GetMgmtMode()
  return self._mgmtMode
end

function AhsarahCardField:SetPokerBoxGid(gid)
  self._pokerBoxGid = gid
end

function AhsarahCardField:GetPokerBoxGid()
  return self._pokerBoxGid
end

function AhsarahCardField:SetLastBgLeaveTs(ts)
  self._lastBgLeaveTs = ts
end

function AhsarahCardField:GetLastBgLeaveTs()
  return self._lastBgLeaveTs
end

function AhsarahCardField:GetSuitAndRank(itemId)
  if itemId == nil then
    return nil, nil
  end
  if itemId < Config.POKER_ID_MIN or itemId > Config.POKER_ID_MAX then
    return nil, nil
  end
  local offset = itemId - Config.POKER_ID_MIN
  if 52 <= offset then
    return Config.ESuit.Joker, offset - 52 + 1
  end
  local rank = math.floor(offset / Config.SUIT_COUNT) + 1
  local suit = offset % Config.SUIT_COUNT + 1
  return suit, rank
end

function AhsarahCardField:GetPokerRarity(itemId)
  if itemId == nil then
    return nil
  end
  if itemId < Config.POKER_ID_MIN or itemId > Config.POKER_ID_MAX then
    return nil
  end
  local configRow = ItemConfigTool.GetItemConfigById(itemId)
  if configRow == nil then
    logwarning("[AhsarahCard Poker] GetPokerRarity configRow 为 nil, itemId:", itemId)
    return nil
  end
  return configRow.Rarity
end

function AhsarahCardField:BuildPokerSlotData(rawList)
  local slotData = {}
  if rawList == nil then
    return slotData
  end
  for _, item in ipairs(rawList) do
    if item ~= nil and item.id ~= nil then
      local pokerIdx = item.id - Config.POKER_ID_MIN + 1
      if 1 <= pokerIdx and pokerIdx <= Config.POKER_TOTAL then
        local configRow = ItemConfigTool.GetItemConfigById(item.id)
        slotData[pokerIdx] = {pokerInfo = item, configRow = configRow}
      end
    end
  end
  return slotData
end

function AhsarahCardField:GetPokerNameById(id)
  if id == nil then
    return ""
  end
  local configRow = ItemConfigTool.GetItemConfigById(id)
  if configRow ~= nil and configRow.name ~= nil then
    return configRow.name
  end
  return ""
end

function AhsarahCardField:GetSortedPokerSlots()
  local pageIdx = self._pageIndex
  local sortMode = self._sortMode
  local displayOrder = self:_BuildDisplayOrder(sortMode)
  local priorityMap = {}
  for priority, pokerIdx in ipairs(displayOrder) do
    priorityMap[pokerIdx] = priority
  end
  local filledSlots = {}
  if self._pokerInfoList ~= nil then
    for _, item in ipairs(self._pokerInfoList) do
      if item ~= nil and item.id ~= nil then
        local pokerIdx = item.id - Config.POKER_ID_MIN + 1
        if 1 <= pokerIdx and pokerIdx <= Config.POKER_TOTAL then
          local configRow = ItemConfigTool.GetItemConfigById(item.id)
          table.insert(filledSlots, {
            pokerIdx = pokerIdx,
            pokerInfo = item,
            configRow = configRow,
            empty = false,
            _sortPriority = priorityMap[pokerIdx] or 999
          })
        end
      end
    end
  end
  table.sort(filledSlots, function(a, b)
    return a._sortPriority < b._sortPriority
  end)
  local totalSlots = 0
  for _, count in ipairs(Config.PAGE_LAYOUT) do
    totalSlots = totalSlots + count
  end
  local allSlots = {}
  for _, s in ipairs(filledSlots) do
    s._sortPriority = nil
    table.insert(allSlots, s)
  end
  local emptyCount = totalSlots - #allSlots
  for _ = 1, emptyCount do
    table.insert(allSlots, {
      pokerIdx = nil,
      pokerInfo = nil,
      configRow = nil,
      empty = true
    })
  end
  local startPos = 1
  for i = 1, pageIdx - 1 do
    startPos = startPos + Config.PAGE_LAYOUT[i]
  end
  local pageSize = Config.PAGE_LAYOUT[pageIdx] or 13
  local endPos = startPos + pageSize - 1
  local result = {}
  for pos = startPos, endPos do
    if allSlots[pos] ~= nil then
      table.insert(result, allSlots[pos])
    end
  end
  return result
end

function AhsarahCardField:_GetPageSlotsFixed(displayOrder, slotData, pageIdx)
  local startPos = 1
  for i = 1, pageIdx - 1 do
    startPos = startPos + Config.PAGE_LAYOUT[i]
  end
  local pageSize = Config.PAGE_LAYOUT[pageIdx] or 13
  local endPos = startPos + pageSize - 1
  local result = {}
  for pos = startPos, endPos do
    local pokerIdx = displayOrder[pos]
    if pokerIdx ~= nil then
      local data = slotData[pokerIdx]
      if data ~= nil then
        table.insert(result, {
          pokerIdx = pokerIdx,
          pokerInfo = data.pokerInfo,
          configRow = data.configRow,
          empty = false
        })
      else
        table.insert(result, {
          pokerIdx = pokerIdx,
          pokerInfo = nil,
          configRow = nil,
          empty = true
        })
      end
    end
  end
  return result
end

function AhsarahCardField:_GetPageSlotsPacked(displayOrder, slotData, pageIdx)
  local filledSlots = {}
  local emptySlots = {}
  for _, pokerIdx in ipairs(displayOrder) do
    local data = slotData[pokerIdx]
    if data ~= nil then
      table.insert(filledSlots, {
        pokerIdx = pokerIdx,
        pokerInfo = data.pokerInfo,
        configRow = data.configRow,
        empty = false
      })
    else
      table.insert(emptySlots, {
        pokerIdx = pokerIdx,
        pokerInfo = nil,
        configRow = nil,
        empty = true
      })
    end
  end
  local allSlots = {}
  for _, s in ipairs(filledSlots) do
    table.insert(allSlots, s)
  end
  for _, s in ipairs(emptySlots) do
    table.insert(allSlots, s)
  end
  local startPos = 1
  for i = 1, pageIdx - 1 do
    startPos = startPos + Config.PAGE_LAYOUT[i]
  end
  local pageSize = Config.PAGE_LAYOUT[pageIdx] or 13
  local endPos = startPos + pageSize - 1
  local result = {}
  for pos = startPos, endPos do
    if allSlots[pos] ~= nil then
      table.insert(result, allSlots[pos])
    end
  end
  return result
end

function AhsarahCardField:_BuildDisplayOrder(sortMode)
  if sortMode == Config.ESortMode.NumberDesc then
    return self:_BuildNumberDescOrder()
  elseif sortMode == Config.ESortMode.BySuitAsc then
    return self:_BuildBySuitAscOrder()
  elseif sortMode == Config.ESortMode.BySuitDesc then
    return self:_BuildBySuitDescOrder()
  end
  return self:_BuildNumberAscOrder()
end

function AhsarahCardField:_BuildNumberAscOrder()
  local order = {}
  table.insert(order, 53)
  table.insert(order, 54)
  for rank = 1, Config.CARDS_PER_SUIT do
    for _, suitOffset in ipairs(Config.SUIT_SORT_OFFSET_ORDER) do
      local offset = (rank - 1) * Config.SUIT_COUNT + suitOffset
      local pokerIdx = offset + 1
      table.insert(order, pokerIdx)
    end
  end
  return order
end

function AhsarahCardField:_BuildNumberDescOrder()
  local order = {}
  table.insert(order, 54)
  table.insert(order, 53)
  for rank = Config.CARDS_PER_SUIT, 1, -1 do
    for i = #Config.SUIT_SORT_OFFSET_ORDER, 1, -1 do
      local suitOffset = Config.SUIT_SORT_OFFSET_ORDER[i]
      local offset = (rank - 1) * Config.SUIT_COUNT + suitOffset
      local pokerIdx = offset + 1
      table.insert(order, pokerIdx)
    end
  end
  return order
end

function AhsarahCardField:_BuildBySuitAscOrder()
  local order = {}
  table.insert(order, 53)
  table.insert(order, 54)
  for _, suitOffset in ipairs(Config.SUIT_SORT_OFFSET_ORDER) do
    for rank = 1, Config.CARDS_PER_SUIT do
      local offset = (rank - 1) * Config.SUIT_COUNT + suitOffset
      local pokerIdx = offset + 1
      table.insert(order, pokerIdx)
    end
  end
  return order
end

function AhsarahCardField:_BuildBySuitDescOrder()
  local order = {}
  table.insert(order, 54)
  table.insert(order, 53)
  for i = #Config.SUIT_SORT_OFFSET_ORDER, 1, -1 do
    local suitOffset = Config.SUIT_SORT_OFFSET_ORDER[i]
    for rank = Config.CARDS_PER_SUIT, 1, -1 do
      local offset = (rank - 1) * Config.SUIT_COUNT + suitOffset
      local pokerIdx = offset + 1
      table.insert(order, pokerIdx)
    end
  end
  return order
end

function AhsarahCardField:GetCapacityText()
  return tostring(self._pokerCount) .. "/" .. tostring(Config.POKER_TOTAL)
end

function AhsarahCardField:IsFullDeck()
  return self._pokerCount >= Config.POKER_TOTAL
end

function AhsarahCardField:DiffSnapshot(newList)
  local removedIdx = {}
  local newSnapshot = {}
  if newList ~= nil then
    for _, item in ipairs(newList) do
      if item ~= nil and item.id ~= nil then
        local idx = item.id - Config.POKER_ID_MIN + 1
        if 1 <= idx and idx <= Config.POKER_TOTAL then
          newSnapshot[idx] = true
        end
      end
    end
  end
  for idx, _ in pairs(self._lastPokerSnapshot) do
    if not newSnapshot[idx] then
      table.insert(removedIdx, idx)
    end
  end
  return removedIdx
end

function AhsarahCardField:UpdateSnapshot(list)
  self._lastPokerSnapshot = {}
  if list ~= nil then
    for _, item in ipairs(list) do
      if item ~= nil and item.id ~= nil then
        local idx = item.id - Config.POKER_ID_MIN + 1
        if 1 <= idx and idx <= Config.POKER_TOTAL then
          self._lastPokerSnapshot[idx] = true
        end
      end
    end
  end
end

function AhsarahCardField:IsRemovePending()
  return self._isRemovePending
end

function AhsarahCardField:SetRemovePending(bPending)
  self._isRemovePending = bPending
end

function AhsarahCardField:SetRemoveTimeoutHandle(handle)
  self._removeTimeoutHandle = handle
end

function AhsarahCardField:GetRemoveTimeoutHandle()
  return self._removeTimeoutHandle
end

function AhsarahCardField:CancelRemoveTimeout()
  if self._removeTimeoutHandle ~= nil then
    Timer.CancelDelay(self._removeTimeoutHandle)
    self._removeTimeoutHandle = nil
  end
end

function AhsarahCardField:GetPokerTexturePath(itemId)
  if itemId == nil then
    return nil
  end
  local cardTable = Facade.TableManager:GetTable("AhsarahCardConfig")
  if cardTable == nil then
    return nil
  end
  local row = cardTable[tostring(itemId)]
  if row ~= nil and row.PokerTexture ~= nil and row.PokerTexture ~= "" then
    return row.PokerTexture
  end
  return nil
end

return AhsarahCardField
