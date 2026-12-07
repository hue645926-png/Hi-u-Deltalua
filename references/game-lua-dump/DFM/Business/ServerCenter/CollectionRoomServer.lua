-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.CollectionRoomServer
-- Debug sources: @CollectionRoomServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CollectionRoomServer = {}

-- Original source @CollectionRoomServer.lua, lines 56-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:_UpdateCabinetData].<upvalue:GenerateKey>
CollectionRoomServer.UpdateCabinetData = function(cabinetType, cabinetId, gridId)
  return cabinetType * 10000 + cabinetId * 1000 + gridId
end

-- Original source @CollectionRoomServer.lua, lines 60-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:Ctor]
CollectionRoomServer.Ctor = function(self)
  self.idToCabinetDataMap = {}
  self.key2ShelveReqTime = {}
  self.key2WithdrawReqTime = {}
  self.gid2PropInfo = {}
  self.gid2Item = {}
end

-- Original source @CollectionRoomServer.lua, lines 73-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:OnInitServer]
CollectionRoomServer.OnInitServer = function(self)
  self.Events = {
    evtCollectionRoomCabinetGridChange = LuaEvent:NewIns("CollectionRoomServer.evtCollectionRoomCabinetGridChange"),
    evtIsClickedReddot = LuaEvent:NewIns("CollectionRoomServer.evtIsClickedReddot")
  }
end

-- Original source @CollectionRoomServer.lua, lines 81-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:OnLoadingLogin2Frontend]
CollectionRoomServer.OnLoadingLogin2Frontend = function(self, gameFlowType)
  loginfo("CollectionRoomServer:OnLoadingLogin2Frontend")
  self:FetchServerData()
end

-- Original source @CollectionRoomServer.lua, lines 86-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:FetchServerData]
CollectionRoomServer.FetchServerData = function(self, callback)
  self:_ReqGetShowRoom(callback)
end

-- Original source @CollectionRoomServer.lua, lines 90-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:OnGameFlowChangeEnter]
CollectionRoomServer.OnGameFlowChangeEnter = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) then
    logerror("CollectionRoomServer:OnGameFlowChangeEnter SafeHouse")
    self:FetchServerData()
  end
end

-- Original source @CollectionRoomServer.lua, lines 98-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:_UpdateCabinetData]
CollectionRoomServer.UpdateCabinetData__L98_210 = function(self, CSShowCabinet, bFraming)
  bFraming = setdefault(bFraming, false)
  local cabinetId = CSShowCabinet.cabinet_id
  self.idToCabinetDataMap[CSShowCabinet.type] = self.idToCabinetDataMap[CSShowCabinet.type] or {}
  self.idToCabinetDataMap[CSShowCabinet.type][cabinetId] = self.idToCabinetDataMap[CSShowCabinet.type][cabinetId] or {}
  local cabinetData = self.idToCabinetDataMap[CSShowCabinet.type][cabinetId]
  cabinetData.type = CSShowCabinet.type
  cabinetData.id = CSShowCabinet.cabinet_id
  local eventList = {}
  if cabinetData.unlocked ~= nil and cabinetData.unlocked ~= not CSShowCabinet.locked then
    table.insert(eventList, {
      ECabinetGridDiffType.LockState,
      CSShowCabinet.type,
      CSShowCabinet.cabinet_id,
      0,
      bFraming
    })
  end
  cabinetData.unlocked = not CSShowCabinet.locked
  cabinetData.price = CSShowCabinet.price
  cabinetData.grids = cabinetData.grids or {}
  local currentGridIds = table.keys(cabinetData.grids)
  local remainedGrids = {}
  for _, CSShowGrid in pairs(CSShowCabinet.grids) do
    local gridId = CSShowGrid.grid_id
    local PropInfo = CSShowGrid.item
    local grid = cabinetData.grids[gridId]
    grid = grid or {}
    local cabinetGridDiffType
    if PropInfo.gid ~= 0 then
      self.gid2PropInfo[PropInfo.gid] = PropInfo
      if not grid or not grid.item then
        cabinetGridDiffType = ECabinetGridDiffType.Add
      elseif grid.item.gid ~= PropInfo.gid then
        cabinetGridDiffType = ECabinetGridDiffType.Change
      end
      grid = grid or {}
      grid.item = PropInfo
      remainedGrids[gridId] = true
    elseif grid and grid.item then
      self.gid2PropInfo[grid.item.gid] = nil
      cabinetGridDiffType = ECabinetGridDiffType.Remove
      grid.item = nil
    end
    cabinetData.grids[gridId] = grid or {}
    grid = cabinetData.grids[gridId]
    grid.id = gridId
    if grid.level ~= nil and CSShowGrid.level > grid.level then
      cabinetGridDiffType = ECabinetGridDiffType.LevelUp
    end
    grid.level = CSShowGrid.level
    grid.price = CSShowGrid.price
    local bSubmissionItemChanged = false
    grid.levelup_CostItems = grid.levelup_CostItems or {}
    local newlevelup_CostItems = {}
    for _, items in pairs(CSShowGrid.levelup_cost_items or {}) do
      newlevelup_CostItems[items.item_id] = items.num
    end
    for itemID, itemNum in pairs(newlevelup_CostItems) do
      if grid.levelup_CostItems[itemID] ~= itemNum then
        bSubmissionItemChanged = true
        break
      end
    end
    if not bSubmissionItemChanged then
      for itemID, itemNum in pairs(grid.levelup_CostItems) do
        if newlevelup_CostItems[itemID] ~= itemNum then
          bSubmissionItemChanged = true
          break
        end
      end
    end
    grid.levelup_CostItems = newlevelup_CostItems
    if bSubmissionItemChanged then
      table.insert(eventList, {
        ECabinetGridDiffType.SubmissionItem,
        CSShowCabinet.type,
        CSShowCabinet.cabinet_id,
        gridId,
        bFraming
      })
    end
    if cabinetGridDiffType then
      if cabinetGridDiffType == ECabinetGridDiffType.Change then
        table.insert(eventList, {
          ECabinetGridDiffType.Remove,
          CSShowCabinet.type,
          CSShowCabinet.cabinet_id,
          gridId,
          bFraming
        })
        table.insert(eventList, {
          ECabinetGridDiffType.Add,
          CSShowCabinet.type,
          CSShowCabinet.cabinet_id,
          gridId,
          bFraming
        })
      else
        table.insert(eventList, {
          cabinetGridDiffType,
          CSShowCabinet.type,
          CSShowCabinet.cabinet_id,
          gridId,
          bFraming
        })
      end
    end
  end
  for _, gridId in pairs(currentGridIds) do
    if not remainedGrids[gridId] then
      local grid = cabinetData.grids[gridId]
      if grid.item then
        self.gid2PropInfo[grid.item.gid] = nil
        grid.item = nil
        table.insert(eventList, {
          ECabinetGridDiffType.Remove,
          CSShowCabinet.type,
          CSShowCabinet.cabinet_id,
          gridId,
          bFraming
        })
      end
    end
  end
  table.sort(eventList, function(a, b)
    if a == b or a == nil or b == nil or a[1] == nil or b[1] == nil or a[1] == b[1] then
      return false
    end
    return a[1] > b[1]
  end)
  for _, event in ipairs(eventList) do
    local key = GenerateKey(event[2], event[3], event[4])
    self.key2ShelveReqTime[key] = nil
    self.key2WithdrawReqTime[key] = nil
    self.Events.evtCollectionRoomCabinetGridChange:Invoke(table.unpack(event))
  end
end

-- Original source @CollectionRoomServer.lua, lines 213-306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:_UpdateWeaponRackData]
CollectionRoomServer.UpdateWeaponRackData = function(self, CSWeaponRack, bFraming)
  if CSWeaponRack == nil then
    return
  end
  bFraming = setdefault(bFraming, false)
  local cabinetId = 1
  local cabinetType = EShowCabinetType.WeaponRack
  self.idToCabinetDataMap[cabinetType] = self.idToCabinetDataMap[cabinetType] or {}
  self.idToCabinetDataMap[cabinetType][cabinetId] = self.idToCabinetDataMap[cabinetType][cabinetId] or {}
  local cabinetData = self.idToCabinetDataMap[cabinetType][cabinetId]
  cabinetData.type = cabinetType
  cabinetData.id = 1
  local eventList = {}
  if cabinetData.unlocked == false and CSWeaponRack.is_unlocked then
    table.insert(eventList, {
      ECabinetGridDiffType.LockState,
      cabinetType,
      1,
      0,
      bFraming
    })
  end
  cabinetData.unlocked = CSWeaponRack.is_unlocked
  cabinetData.unlock_slot_num = CSWeaponRack.unlock_slot_num or 0
  cabinetData.price = 0
  cabinetData.grids = cabinetData.grids or {}
  local currentGridIds = table.keys(cabinetData.grids)
  local remainedGrids = {}
  for gridId, RackSlot in ipairs(CSWeaponRack.slots) do
    local cabinetGridDiffType
    local PropInfo = RackSlot.gun
    local grid = cabinetData.grids[gridId]
    if PropInfo.gid ~= 0 then
      Server.InventoryServer:OverridePropInfoSkinInfos(PropInfo)
      self.gid2PropInfo[PropInfo.gid] = PropInfo
      if not self.gid2Item[PropInfo.gid] then
        self.gid2Item[PropInfo.gid] = ItemBase:New(PropInfo.id, PropInfo.num, PropInfo.gid)
      end
      self.gid2Item[PropInfo.gid]:SetRawPropInfo(PropInfo)
      if not grid or not grid.item then
        cabinetGridDiffType = ECabinetGridDiffType.Add
      elseif grid.item.gid ~= PropInfo.gid then
        cabinetGridDiffType = ECabinetGridDiffType.Change
      end
      grid = grid or {}
      grid.item = PropInfo
      remainedGrids[gridId] = true
    elseif grid and grid.item then
      self.gid2PropInfo[grid.item.gid] = nil
      self.gid2Item[PropInfo.gid] = nil
      cabinetGridDiffType = ECabinetGridDiffType.Remove
      grid.item = nil
    end
    cabinetData.grids[gridId] = grid or {}
    grid = cabinetData.grids[gridId]
    grid.id = gridId
    grid.level = 0
    grid.price = 0
    if cabinetGridDiffType then
      if cabinetGridDiffType == ECabinetGridDiffType.Change then
        table.insert(eventList, {
          ECabinetGridDiffType.Remove,
          cabinetType,
          1,
          gridId,
          bFraming
        })
        table.insert(eventList, {
          ECabinetGridDiffType.Add,
          cabinetType,
          1,
          gridId,
          bFraming
        })
      else
        table.insert(eventList, {
          cabinetGridDiffType,
          cabinetType,
          1,
          gridId,
          bFraming
        })
      end
    end
  end
  for _, gridId in pairs(currentGridIds) do
    if not remainedGrids[gridId] then
      local grid = cabinetData.grids[gridId]
      if grid.item then
        self.gid2PropInfo[grid.item.gid] = nil
        self.gid2Item[grid.item.gid] = nil
        grid.item = nil
        table.insert(eventList, {
          ECabinetGridDiffType.Remove,
          cabinetType,
          1,
          gridId,
          bFraming
        })
      end
    end
  end
  table.sort(eventList, function(a, b)
    if a == b or a == nil or b == nil or a[1] == nil or b[1] == nil or a[1] == b[1] then
      return false
    end
    return a[1] > b[1]
  end)
  for _, event in ipairs(eventList) do
    local key = GenerateKey(event[2], event[3], event[4])
    self.key2ShelveReqTime[key] = nil
    self.key2WithdrawReqTime[key] = nil
    self.Events.evtCollectionRoomCabinetGridChange:Invoke(table.unpack(event))
  end
  if CSWeaponRack.tasks then
    cabinetData.tasks = CSWeaponRack.tasks
  end
end

-- Original source @CollectionRoomServer.lua, lines 309-355.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:UpdateWeaponRackSkinsAndPendant]
CollectionRoomServer.UpdateWeaponRackSkinsAndPendant = function(self, WeaponRackSlots, bFraming)
  if WeaponRackSlots == nil or #WeaponRackSlots == 0 then
    return
  end
  bFraming = setdefault(bFraming, false)
  local cabinetId = 1
  local cabinetType = EShowCabinetType.WeaponRack
  self.idToCabinetDataMap[cabinetType] = self.idToCabinetDataMap[cabinetType] or {}
  self.idToCabinetDataMap[cabinetType][cabinetId] = self.idToCabinetDataMap[cabinetType][cabinetId] or {}
  local cabinetData = self.idToCabinetDataMap[cabinetType][cabinetId]
  cabinetData.grids = cabinetData.grids or {}
  local cabinetGid2Grid = {}
  for _, cabinetGrid in ipairs(cabinetData.grids) do
    if cabinetGrid.item and cabinetGrid.item.gid ~= 0 then
      cabinetGid2Grid[cabinetGrid.item.gid] = cabinetGrid
    end
  end
  local eventList = {}
  for _, RackSlot in ipairs(WeaponRackSlots) do
    local PropInfo = RackSlot.gun
    local grid = cabinetGid2Grid[PropInfo.gid]
    if grid then
      Server.InventoryServer:OverridePropInfoSkinInfos(PropInfo)
      self.gid2PropInfo[PropInfo.gid] = PropInfo
      if not self.gid2Item[PropInfo.gid] then
        self.gid2Item[PropInfo.gid] = ItemBase:New(PropInfo.id, PropInfo.num, PropInfo.gid)
      end
      self.gid2Item[PropInfo.gid]:SetRawPropInfo(PropInfo)
      grid.item = PropInfo
      table.insert(eventList, {
        ECabinetGridDiffType.Remove,
        cabinetType,
        1,
        grid.id,
        bFraming
      })
      table.insert(eventList, {
        ECabinetGridDiffType.Add,
        cabinetType,
        1,
        grid.id,
        bFraming
      })
    end
  end
  table.sort(eventList, function(a, b)
    if a == b or a == nil or b == nil or a[1] == nil or b[1] == nil or a[1] == b[1] then
      return false
    end
    return a[1] > b[1]
  end)
  for _, event in ipairs(eventList) do
    local key = GenerateKey(event[2], event[3], event[4])
    self.key2ShelveReqTime[key] = nil
    self.key2WithdrawReqTime[key] = nil
    self.Events.evtCollectionRoomCabinetGridChange:Invoke(table.unpack(event))
  end
end

-- Original source @CollectionRoomServer.lua, lines 357-365.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:GetCabinetItemByGrid]
CollectionRoomServer.GetCabinetItemByGrid = function(self, cabinetType, cabinetId, gridId)
  if self.idToCabinetDataMap[cabinetType] and self.idToCabinetDataMap[cabinetType][cabinetId] and self.idToCabinetDataMap[cabinetType][cabinetId].grids[gridId] then
    return self.idToCabinetDataMap[cabinetType][cabinetId].grids[gridId].item
  end
end

-- Original source @CollectionRoomServer.lua, lines 367-369.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:GetWeaponItemBaseStruct]
CollectionRoomServer.GetWeaponItemBaseStruct = function(self, gid)
  return self.gid2Item[gid]
end

-- Original source @CollectionRoomServer.lua, lines 371-373.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:IsSingleCabinetType]
CollectionRoomServer.IsSingleCabinetType = function(self, cabinetType)
  return cabinetType == EShowCabinetType.Display or cabinetType == EShowCabinetType.Special or cabinetType == EShowCabinetType.WeaponRack
end

-- Original source @CollectionRoomServer.lua, lines 376-386.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:IsCabinetUnlocked]
CollectionRoomServer.IsCabinetUnlocked = function(self, cabinetType, cabinetId)
  if self:IsSingleCabinetType(cabinetType) then
    cabinetId = 1
  end
  if Server.CollectionRoomServer.idToCabinetDataMap[cabinetType] and Server.CollectionRoomServer.idToCabinetDataMap[cabinetType][cabinetId] then
    return Server.CollectionRoomServer.idToCabinetDataMap[cabinetType][cabinetId].unlocked or false
  end
  return false
end

-- Original source @CollectionRoomServer.lua, lines 388-400.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:GetCabinetGridLevel]
CollectionRoomServer.GetCabinetGridLevel = function(self, cabinetType, cabinetId, gridId)
  if self:IsSingleCabinetType(cabinetType) then
    cabinetId = 1
  end
  if self.idToCabinetDataMap[cabinetType] and self.idToCabinetDataMap[cabinetType][cabinetId] and self.idToCabinetDataMap[cabinetType][cabinetId].grids[gridId] then
    return self.idToCabinetDataMap[cabinetType][cabinetId].grids[gridId].level or 0
  end
  return 0
end

-- Original source @CollectionRoomServer.lua, lines 403-412.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:GetGridDataMap]
CollectionRoomServer.GetGridDataMap = function(self, cabinetType, cabinetId)
  if self:IsSingleCabinetType(cabinetType) then
    cabinetId = 1
  end
  if Server.CollectionRoomServer.idToCabinetDataMap[cabinetType] and Server.CollectionRoomServer.idToCabinetDataMap[cabinetType][cabinetId] then
    return Server.CollectionRoomServer.idToCabinetDataMap[cabinetType][cabinetId].grids
  end
end

-- Original source @CollectionRoomServer.lua, lines 415-424.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:GetGridData]
CollectionRoomServer.GetGridData = function(self, cabinetType, cabinetId, gridId)
  if self:IsSingleCabinetType(cabinetType) then
    cabinetId = 1
  end
  if self.idToCabinetDataMap[cabinetType] and self.idToCabinetDataMap[cabinetType][cabinetId] then
    return self.idToCabinetDataMap[cabinetType][cabinetId].grids[gridId]
  end
end

-- Original source @CollectionRoomServer.lua, lines 428-451.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:GetWeaponRackData]
CollectionRoomServer.GetWeaponRackData = function(self, cabinetType, cabinetID, rackID)
  local weaponRackData = self.idToCabinetDataMap[cabinetType][cabinetID].grids
  local totalCount = #weaponRackData
  local weaponData = {}
  if rackID == 1 then
    table.insert(weaponData, weaponRackData[1])
  elseif rackID == 2 then
    local remaining = totalCount - 1
    local halfCount = math.floor(remaining / 2)
    for i = 2, 1 + halfCount do
      table.insert(weaponData, weaponRackData[i])
    end
  else
    local remaining = totalCount - 1
    local halfCount = math.floor(remaining / 2)
    for i = 2 + halfCount, totalCount do
      table.insert(weaponData, weaponRackData[i])
    end
  end
  return weaponData
end

-- Original source @CollectionRoomServer.lua, lines 455-477.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:GetWeaponRackGridKeys]
CollectionRoomServer.GetWeaponRackGridKeys = function(self, cabinetType, cabinetID, rackID)
  local grids = self.idToCabinetDataMap[cabinetType][cabinetID].grids
  local totalCount = #grids
  local keys = {}
  if rackID == 1 then
    table.insert(keys, 1)
  elseif rackID == 2 then
    local endIdx = math.min(7, totalCount)
    for i = 2, endIdx do
      table.insert(keys, i)
    end
  elseif rackID == 3 then
    local startIdx = math.min(8, totalCount + 1)
    local endIdx = math.min(13, totalCount)
    for i = startIdx, endIdx do
      table.insert(keys, i)
    end
  end
  return keys
end

-- Original source @CollectionRoomServer.lua, lines 482-489.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:GetWeaponRackSlotNum]
CollectionRoomServer.GetWeaponRackSlotNum = function(self)
  local cabinetType = EShowCabinetType.WeaponRack
  local cabinetId = 1
  if self.idToCabinetDataMap[cabinetType] and self.idToCabinetDataMap[cabinetType][cabinetId] then
    return self.idToCabinetDataMap[cabinetType][cabinetId].unlock_slot_num or 0
  end
  return 0
end

-- Original source @CollectionRoomServer.lua, lines 493-500.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:GetWeaponRackTaskList]
CollectionRoomServer.GetWeaponRackTaskList = function(self)
  local cabinetType = EShowCabinetType.WeaponRack
  local cabinetId = 1
  if self.idToCabinetDataMap[cabinetType] and self.idToCabinetDataMap[cabinetType][cabinetId] then
    return self.idToCabinetDataMap[cabinetType][cabinetId].tasks
  end
  return nil
end

-- Original source @CollectionRoomServer.lua, lines 502-511.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:GetGridLevelUpSubmitItems]
CollectionRoomServer.GetGridLevelUpSubmitItems = function(self, cabinetType, cabinetId, gridId)
  if self:IsSingleCabinetType(cabinetType) then
    cabinetId = 1
  end
  if self.idToCabinetDataMap[cabinetType] and self.idToCabinetDataMap[cabinetType][cabinetId] then
    return self.idToCabinetDataMap[cabinetType][cabinetId].grids[gridId].levelup_CostItems
  end
end

-- Original source @CollectionRoomServer.lua, lines 515-546.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:_ReqGetShowRoom]
CollectionRoomServer.ReqGetShowRoom = function(self, callback)
  logerror("CollectionRoomServer:_ReqGetShowRoom")

  local function fOnCSDepositGetShowRoomRes(res)
    logerror("CollectionRoomServer:_ReqGetShowRoom res")
    if res.result ~= 0 then
      logerror(string.format("CollectionRoomServer:_ReqGetShowRoom res.result=%d", res.result))
      return
    end
    self:_UpdateCabinetData(res.display_cabinet, true)
    self:_UpdateCabinetData(res.special_cabinet, true)
    for _, CSShowCabinet in pairs(res.DIY_cabinet) do
      self:_UpdateCabinetData(CSShowCabinet, true)
    end
    self:_UpdateWeaponRackData(res.weapon_rack, true)
    trycall(self._SpecialOperation, self, res.display_cabinet)
    if callback then
      callback()
    end
  end

  if bEnableCollectionRoomDebug then
    self:_ResGetShowRoom(fOnCSDepositGetShowRoomRes)
    return
  end
  local req = pb.CSDepositGetShowRoomReq:New()
  req:Request(fOnCSDepositGetShowRoomRes, {bEnableHighFrequency = true})
end

-- Original source @CollectionRoomServer.lua, lines 549-626.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:_ReqShelveShowCabinet]
CollectionRoomServer.ReqShelveShowCabinet = function(self, cabinetType, cabinetId, gridId, itemGid)
  loginfo("CollectionRoomServer:_ReqShelveShowCabinet", cabinetType, cabinetId, gridId, itemGid)
  local item = Server.InventoryServer:GetItemByGid(itemGid)
  if not item then
    logerror("CollectionRoomServer:_ReqShelveShowCabinet no item found for gid=", itemGid)
    return
  end
  local cabinetItem = self:GetCabinetItemByGrid(cabinetType, cabinetId, gridId)
  if cabinetItem and cabinetItem.gid == itemGid then
    loginfo("CollectionRoomServer:_ReqShelveShowCabinet item is already shelved for gid=", itemGid)
    return
  end
  local nowTime = TimeUtil.GetCurrentTimeMillis()
  local key = GenerateKey(cabinetType, cabinetId, gridId)
  if self.key2ShelveReqTime[key] and nowTime < self.key2ShelveReqTime[key] + REQ_MIN_GAP_TIME then
    loginfo("CollectionRoomServer:_ReqShelveShowCabinet blocked because req gap time")
    return
  end
  self.key2ShelveReqTime[key] = TimeUtil.GetCurrentTimeMillis()
  ItemOperaTool.PlayLootingDropAudio(item.id)
  if cabinetType == EShowCabinetType.WeaponRack then
    local function fOnCSDepositShelveWeaponRackRes(res)
      loginfo("CollectionRoomServer:_ReqShelveShowCabinet res")
      
      if res.result ~= 0 then
        logerror(string.format("CollectionRoomServer:_ReqShelveShowCabinet res.result=%d", res.result))
        return
      end
      if res.deposit_change then
        Server.InventoryServer:ProcessPbDataChange(res.deposit_change, true, false, false)
      end
      self:_UpdateWeaponRackData(res.weapon_rack)
    end
    
    if bEnableCollectionRoomDebug then
      self:_ResShelveWeaponRack(fOnCSDepositShelveWeaponRackRes, cabinetType, cabinetId, gridId, itemGid)
      return
    end
    local req = pb.CSDepositShelveWeaponRackReq:New()
    req.prop_gid = itemGid
    req.prop_pos = item.InSlot.SlotType
    req.prop_id = item.id
    req.slot_idx = gridId - 1
    req:Request(fOnCSDepositShelveWeaponRackRes, {bEnableHighFrequency = true})
  else
    local function fOnCSDepositShelveShowCabinetRes(res)
      loginfo("CollectionRoomServer:_ReqShelveShowCabinet res")
      
      if res.result ~= 0 then
        logerror(string.format("CollectionRoomServer:_ReqShelveShowCabinet res.result=%d", res.result))
        return
      end
      if res.deposit_change then
        Server.InventoryServer:ProcessPbDataChange(res.deposit_change, true, false, false)
      end
      self:_UpdateCabinetData(res.cabinet)
    end
    
    if bEnableCollectionRoomDebug then
      self:_ResShelveShowCabinet(fOnCSDepositShelveShowCabinetRes, cabinetType, cabinetId, gridId, itemGid)
      return
    end
    local req = pb.CSDepositShelveShowCabinetReq:New()
    req.type = cabinetType
    req.cabinet_id = cabinetId
    req.grid_id = gridId
    req.prop_gid = itemGid
    req.prop_pos = item.InSlot.SlotType
    req.prop_id = item.id
    req:Request(fOnCSDepositShelveShowCabinetRes, {bEnableHighFrequency = true})
  end
end

-- Original source @CollectionRoomServer.lua, lines 630-715.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:_ReqWithdrawShowCabinet]
CollectionRoomServer.ReqWithdrawShowCabinet = function(self, cabinetType, cabinetId, gridId, itemLocation)
  if itemLocation then
    if itemLocation.ItemSlot then
      loginfo("CollectionRoomServer:_ReqWithdrawShowCabinet", cabinetType, cabinetId, gridId, itemLocation.ItemSlot:GetSlotGroup(), itemLocation.ItemSlot.SlotType, itemLocation.SubIndex, itemLocation.X, itemLocation.Y)
    else
      loginfo("CollectionRoomServer:_ReqWithdrawShowCabinet", cabinetType, cabinetId, gridId, itemLocation.SubIndex, itemLocation.X, itemLocation.Y)
    end
  else
    loginfo("CollectionRoomServer:_ReqWithdrawShowCabinet", cabinetType, cabinetId, gridId)
  end
  if not itemLocation then
    return
  end
  if not self.idToCabinetDataMap[cabinetType] then
    return
  end
  if not self.idToCabinetDataMap[cabinetType][cabinetId] then
    return
  end
  if not self.idToCabinetDataMap[cabinetType][cabinetId].grids[gridId] then
    return
  end
  local shelveItemInfo = self:GetCabinetItemByGrid(cabinetType, cabinetId, gridId)
  ItemOperaTool.PlayLootingDropAudio(shelveItemInfo.id)
  local nowTime = TimeUtil.GetCurrentTimeMillis()
  local key = GenerateKey(cabinetType, cabinetId, gridId)
  if self.key2WithdrawReqTime[key] and nowTime < self.key2WithdrawReqTime[key] + REQ_MIN_GAP_TIME then
    loginfo("CollectionRoomServer:_ReqWithdrawShowCabinet blocked because req gap time")
    return
  end
  self.key2WithdrawReqTime[key] = TimeUtil.GetCurrentTimeMillis()
  if cabinetType == EShowCabinetType.WeaponRack then
    local function fOnCSDepositWithdrawWeaponRackRes(res)
      loginfo("CollectionRoomServer:CSDepositWithdrawWeaponRackRes res")
      
      if res.result ~= 0 then
        logerror(string.format("CollectionRoomServer:CSDepositWithdrawWeaponRackRes res.result=%d", res.result))
        return
      end
      if res.deposit_change then
        Server.InventoryServer:ProcessPbDataChange(res.deposit_change, true, false, false)
      end
      self:_UpdateWeaponRackData(res.weapon_rack)
    end
    
    local req = pb.CSDepositWithdrawWeaponRackReq:New()
    req.dest_pos_id = itemLocation.ItemSlot.SlotType
    req.location = itemLocation:ToPbLocation()
    req.slot_idx = gridId - 1
    req:Request(fOnCSDepositWithdrawWeaponRackRes, {bEnableHighFrequency = true})
  else
    local function fOnCSDepositWithdrawShowCabinetRes(res)
      loginfo("CollectionRoomServer:CSDepositWithdrawShowCabinetRes res")
      
      if res.result ~= 0 then
        logerror(string.format("CollectionRoomServer:CSDepositWithdrawShowCabinetRes res.result=%d", res.result))
        return
      end
      if res.deposit_change then
        Server.InventoryServer:ProcessPbDataChange(res.deposit_change, true, false, false)
      end
      self:_UpdateCabinetData(res.cabinet)
    end
    
    if bEnableCollectionRoomDebug then
      self:_ResWithdrawShowCabinet(fOnCSDepositWithdrawShowCabinetRes, cabinetType, cabinetId, gridId)
      return
    end
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIClick)
    local cabinetData = self.idToCabinetDataMap[cabinetType][cabinetId]
    local req = pb.CSDepositWithdrawShowCabinetReq:New()
    req.type = cabinetData.type
    req.cabinet_id = cabinetId
    req.grid_id = gridId
    req.dest_pos_id = itemLocation.ItemSlot.SlotType
    req.location = itemLocation:ToPbLocation()
    req:Request(fOnCSDepositWithdrawShowCabinetRes, {bEnableHighFrequency = true})
  end
end

-- Original source @CollectionRoomServer.lua, lines 718-779.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:_ReqMoveShowCabinet]
CollectionRoomServer.ReqMoveShowCabinet = function(self, cabinetType, cabinetId, srcGridId, destGridId)
  loginfo("CollectionRoomServer:_ReqMoveShowCabinet", cabinetType, cabinetId, srcGridId, destGridId)
  if not self.idToCabinetDataMap[cabinetType] then
    return
  end
  if not self.idToCabinetDataMap[cabinetType][cabinetId] then
    return
  end
  if not self.idToCabinetDataMap[cabinetType][cabinetId].grids[srcGridId] then
    return
  end
  if not self.idToCabinetDataMap[cabinetType][cabinetId].grids[destGridId] then
    return
  end
  local srcGrid = self.idToCabinetDataMap[cabinetType][cabinetId].grids[srcGridId]
  if srcGrid and srcGrid.item and srcGrid.item.id then
    ItemOperaTool.PlayLootingDropAudio(srcGrid.item.id)
  end

  local function fOnCSDepositMoveShowCabinetRes(res)
    loginfo("CollectionRoomServer:_ReqMoveShowCabinet res")
    if res.result ~= 0 then
      logerror(string.format("CollectionRoomServer:_ReqMoveShowCabinet res.result=%d", res.result))
      return
    end
    self:_UpdateCabinetData(res.cabinet)
  end

  local function fOnCSDepositMoveWeaponRackRes(res)
    loginfo("CollectionRoomServer:_ReqMoveWeaponRack res")
    if res.result ~= 0 then
      logerror(string.format("CollectionRoomServer:_ReqMoveWeaponRack res.result=%d", res.result))
      return
    end
    self:_UpdateWeaponRackData(res.weapon_rack)
  end

  if bEnableCollectionRoomDebug then
    self:_ResMoveShowCabinet(fOnCSDepositMoveShowCabinetRes, cabinetType, cabinetId, srcGridId, destGridId)
    return
  end
  if cabinetType == EShowCabinetType.WeaponRack then
    local req = pb.CSDepositMoveWeaponRackReq:New()
    req.src_slot_idx = srcGridId - 1
    req.dest_slot_idx = destGridId - 1
    req:Request(fOnCSDepositMoveWeaponRackRes, {bEnableHighFrequency = true})
  else
    local cabinetData = self.idToCabinetDataMap[cabinetType][cabinetId]
    local req = pb.CSDepositMoveShowCabinetReq:New()
    req.type = cabinetData.type
    req.cabinet_id = cabinetId
    req.src_grid_id = srcGridId
    req.dest_grid_id = destGridId
    req:Request(fOnCSDepositMoveShowCabinetRes, {bEnableHighFrequency = true})
  end
end

-- Original source @CollectionRoomServer.lua, lines 782-819.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:_ReqLevelUpShowCabinet]
CollectionRoomServer.ReqLevelUpShowCabinet = function(self, cabinetType, cabinetId, gridId)
  loginfo("CollectionRoomServer:_ReqLevelUpShowCabinet", cabinetType, cabinetId, gridId)
  if not self.idToCabinetDataMap[cabinetType] then
    return
  end
  if not self.idToCabinetDataMap[cabinetType][cabinetId] then
    return
  end
  local cabinetData = self.idToCabinetDataMap[cabinetType][cabinetId]
  if not cabinetData.grids[gridId] then
    return
  end

  local function fOnCSDepositLevelUpShowCabinetRes(res)
    loginfo("CollectionRoomServer:_ReqLevelUpShowCabinet res")
    if res.result ~= 0 then
      logerror(string.format("CollectionRoomServer:_ReqLevelUpShowCabinet res.result=%d", res.result))
      return
    end
    if res.deposit_change then
      Server.InventoryServer:ProcessPbDataChange(res.deposit_change, true, false, false)
    end
    self:_UpdateCabinetData(res.cabinet)
  end

  if bEnableCollectionRoomDebug then
    self:_ResLevelUpShowCabinet(fOnCSDepositLevelUpShowCabinetRes, cabinetType, cabinetId, gridId)
    return
  end
  local req = pb.CSDepositLevelUpShowCabinetReq:New()
  req.type = cabinetData.type
  req.cabinet_id = cabinetId
  req.grid_id = gridId
  req:Request(fOnCSDepositLevelUpShowCabinetRes, {bEnableHighFrequency = true})
end

-- Original source @CollectionRoomServer.lua, lines 822-927.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:_ReqExchangeShowCabinet]
CollectionRoomServer.ReqExchangeShowCabinet = function(self, cabinetType, cabinetId, gridId, sourceItemInfo)
  if cabinetType == EShowCabinetType.WeaponRack then
    local cabinetItem = self:GetCabinetItemByGrid(cabinetType, cabinetId, gridId)
    if not cabinetItem or cabinetItem.gid == 0 then
      self:_ReqShelveShowCabinet(cabinetType, cabinetId, gridId, sourceItemInfo.gid)
      return
    end
    local withdrawItem = ItemBase:NewIns(cabinetItem.id)
    local targetItemLocation
    local allDepositIds = Server.InventoryServer:GetAllDepositIds()
    allDepositIds = table.unique(allDepositIds, true)
    for _, depositId in ipairs(allDepositIds) do
      local depositSlot = Server.InventoryServer:GetSlot(depositId)
      if depositSlot and depositSlot:CheckItemFitSlot(withdrawItem) then
        local itemLocation = depositSlot:TryFindLocationForItem(withdrawItem)
        if itemLocation then
          targetItemLocation = itemLocation
          break
        end
      end
    end
    if not targetItemLocation then
      logerror("CollectionRoomServer:_ReqExchangeShowCabinet 武器架下架失败，仓库没有空位")
      return
    end
    
    local function fOnWithdrawRes(res)
      loginfo("CollectionRoomServer:_ReqExchangeShowCabinet WeaponRack withdraw res")
      if res.result ~= 0 then
        logerror(string.format("CollectionRoomServer:_ReqExchangeShowCabinet WeaponRack withdraw res.result=%d", res.result))
        return
      end
      if res.deposit_change then
        Server.InventoryServer:ProcessPbDataChange(res.deposit_change, true, false, false)
      end
      self:_UpdateWeaponRackData(res.weapon_rack)
      local shelveItem = Server.InventoryServer:GetItemByGid(sourceItemInfo.gid)
      if not shelveItem then
        logerror("CollectionRoomServer:_ReqExchangeShowCabinet 上架失败，仓库中找不到道具 gid=", sourceItemInfo.gid)
        return
      end
      
      local function fOnShelveRes(shelveRes)
        loginfo("CollectionRoomServer:_ReqExchangeShowCabinet WeaponRack shelve res")
        if shelveRes.result ~= 0 then
          logerror(string.format("CollectionRoomServer:_ReqExchangeShowCabinet WeaponRack shelve res.result=%d", shelveRes.result))
          return
        end
        if shelveRes.deposit_change then
          Server.InventoryServer:ProcessPbDataChange(shelveRes.deposit_change, true, false, false)
        end
        self:_UpdateWeaponRackData(shelveRes.weapon_rack)
      end
      
      local shelveReq = pb.CSDepositShelveWeaponRackReq:New()
      shelveReq.prop_gid = sourceItemInfo.gid
      shelveReq.prop_pos = shelveItem.InSlot.SlotType
      shelveReq.prop_id = shelveItem.id
      shelveReq.slot_idx = gridId - 1
      shelveReq:Request(fOnShelveRes, {bEnableHighFrequency = true})
    end
    
    local withdrawReq = pb.CSDepositWithdrawWeaponRackReq:New()
    withdrawReq.dest_pos_id = targetItemLocation.ItemSlot.SlotType
    withdrawReq.location = targetItemLocation:ToPbLocation()
    withdrawReq.slot_idx = gridId - 1
    withdrawReq:Request(fOnWithdrawRes, {bEnableHighFrequency = true})
    return
  end

  local function fOnCSDepositSwapDIYCabinetRes(res)
    if res.result ~= 0 then
      logerror(string.format("CollectionRoomServer:_ReqExchangeShowCabinet res.result=%d", res.result))
      return
    end
    if res.deposit_change then
      Server.InventoryServer:ProcessPbDataChange(res.deposit_change, true, false, false)
    end
    self:_UpdateCabinetData(res.cabinet)
  end

  local req = pb.CSDepositSwapDIYCabinetReq:New()
  req.cabinet_id = cabinetId
  req.grid_id = gridId
  req.prop_gid = sourceItemInfo.gid
  req.prop_pos = sourceItemInfo.ItemLocation
  req.prop_id = sourceItemInfo.id
  req.rotate = sourceItemInfo.bRotate
  req:Request(fOnCSDepositSwapDIYCabinetRes)
end

-- Original source @CollectionRoomServer.lua, lines 930-955.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:_ReqSubmitLevelUpItem]
CollectionRoomServer.ReqSubmitLevelUpItem = function(self, cabinetType, cabinetId, gridId, submitItemID, submitItemGids, fRequestCallBack)
  local function CSDepositSubmitShowCabinetCostItemsRes(res)
    loginfo("CollectionRoomServer:_ReqSubmitLevelUpItem res")
    
    if res.result ~= 0 then
      logerror(string.format("CollectionRoomServer:_ReqLevelUpShowCabinet res.result=%d", res.result))
      return
    end
    if res.deposit_change then
      Server.InventoryServer:ProcessPbDataChange(res.deposit_change, true, false, false)
    end
    self:_UpdateCabinetData(res.cabinet)
    if fRequestCallBack then
      fRequestCallBack()
    end
  end

  local req = pb.CSDepositSubmitShowCabinetCostItemsReq:New()
  req.type = cabinetType
  req.cabinet_id = cabinetId
  req.grid_id = gridId
  req.cost_prop_id = submitItemID
  req.cost_prop_gid = submitItemGids
  req:Request(CSDepositSubmitShowCabinetCostItemsRes, {bEnableHighFrequency = true})
end

-- Original source @CollectionRoomServer.lua, lines 958-981.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:_ReqSubmitWeaponRackCostItems]
CollectionRoomServer.ReqSubmitWeaponRackCostItems = function(self, taskId, costPropId, costPropGids, fRequestCallBack)
  local function fOnCSDepositSubmitWeaponRackCostItemsRes(res)
    loginfo("CollectionRoomServer:_ReqSubmitWeaponRackCostItems res")
    
    if res.result ~= 0 then
      logerror(string.format("CollectionRoomServer:_ReqSubmitWeaponRackCostItems res.result=%d", res.result))
      return
    end
    if res.deposit_change then
      Server.InventoryServer:ProcessPbDataChange(res.deposit_change, true, false, false)
    end
    self:_UpdateWeaponRackData(res.weapon_rack)
    if fRequestCallBack then
      fRequestCallBack()
    end
  end

  local req = pb.CSDepositSubmitWeaponRackCostItemsReq:New()
  req.task_id = taskId
  req.cost_prop_id = costPropId
  req.cost_prop_gid = costPropGids
  req:Request(fOnCSDepositSubmitWeaponRackCostItemsRes, {bEnableHighFrequency = true})
end

-- Original source @CollectionRoomServer.lua, lines 984-1005.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:_ReqGetWeaponRackPrize]
CollectionRoomServer.ReqGetWeaponRackPrize = function(self, taskId, fRequestCallBack)
  local function fOnCSDepositGetWeaponRackPrizeRes(res)
    loginfo("CollectionRoomServer:_ReqGetWeaponRackPrize res")
    
    if res.result ~= 0 then
      logerror(string.format("CollectionRoomServer:_ReqGetWeaponRackPrize res.result=%d", res.result))
      return
    end
    if res.deposit_change then
      Server.InventoryServer:ProcessPbDataChange(res.deposit_change, true, false, false)
    end
    self:_UpdateWeaponRackData(res.weapon_rack)
    if fRequestCallBack then
      fRequestCallBack()
    end
  end

  local req = pb.CSDepositGetWeaponRackPrizeReq:New()
  req.task_id = taskId
  req:Request(fOnCSDepositGetWeaponRackPrizeRes, {bEnableHighFrequency = true})
end

-- Original source @CollectionRoomServer.lua, lines 1008-1033.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:_ReqGetWeaponRackTasks]
CollectionRoomServer.ReqGetWeaponRackTasks = function(self, fRequestCallBack)
  local function fOnCSDepositGetWeaponRackTasksRes(res)
    loginfo("CollectionRoomServer:_ReqGetWeaponRackTasks res")
    
    if res.result ~= 0 then
      logerror(string.format("CollectionRoomServer:_ReqGetWeaponRackTasks res.result=%d", res.result))
      return
    end
    local cabinetType = EShowCabinetType.WeaponRack
    local cabinetId = 1
    self.idToCabinetDataMap[cabinetType] = self.idToCabinetDataMap[cabinetType] or {}
    self.idToCabinetDataMap[cabinetType][cabinetId] = self.idToCabinetDataMap[cabinetType][cabinetId] or {}
    local cabinetData = self.idToCabinetDataMap[cabinetType][cabinetId]
    if res.tasks then
      cabinetData.tasks = res.tasks
    end
    if fRequestCallBack then
      fRequestCallBack()
    end
  end

  local req = pb.CSDepositGetWeaponRackTasksReq:New()
  req:Request(fOnCSDepositGetWeaponRackTasksRes, {bEnableHighFrequency = true})
end

-- Original source @CollectionRoomServer.lua, lines 1039-1102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:_ResGetShowRoom]
CollectionRoomServer.ResGetShowRoom = function(self, callback)
  local globalItemGid = 1
  CollectionRoomServerConfig.PlaceActorToCabinetAndGridId = {}

  local function FakeCabinetGridData(cabinetType, cabinetId, gridId)
    local grid = {}
    grid.grid_id = gridId
    grid.item = {}
    grid.item.id = CollectionRoomServerConfig.CollectionItemIds[cabinetType][cabinetId][gridId] or 0
    grid.item.gid = grid.item.id and globalItemGid or 0
    grid.item.num = 1
    grid.level = 2
    table.insert(CollectionRoomServerConfig.PlaceActorToCabinetAndGridId, {
      cabinetType,
      cabinetId,
      gridId
    })
    globalItemGid = globalItemGid + 1
    return grid
  end

  local res = {}
  res.result = 0
  res.display_cabinet = {}
  res.display_cabinet.type = EShowCabinetType.Display
  res.display_cabinet.cabinet_id = 1
  res.display_cabinet.price = 123456
  res.display_cabinet.grids = {}
  for i = 1, #CollectionRoomServerConfig.CollectionItemIds[EShowCabinetType.Display][1] do
    res.display_cabinet.grids[i] = FakeCabinetGridData(EShowCabinetType.Display, 1, i)
  end
  res.special_cabinet = {}
  res.special_cabinet.type = EShowCabinetType.Special
  res.special_cabinet.cabinet_id = 1
  res.special_cabinet.price = 789456
  res.special_cabinet.grids = {}
  for i = 1, #CollectionRoomServerConfig.CollectionItemIds[EShowCabinetType.Special][1] do
    res.special_cabinet.grids[i] = FakeCabinetGridData(EShowCabinetType.Special, 1, i)
  end
  res.DIY_cabinet = {}
  for i = 1, 1 do
    res.DIY_cabinet[i] = {}
    res.DIY_cabinet[i].type = EShowCabinetType.DIY
    res.DIY_cabinet[i].cabinet_id = i
    res.DIY_cabinet[i].price = 459786
    res.DIY_cabinet[i].grids = {}
    for j = 1, #CollectionRoomServerConfig.CollectionItemIds[EShowCabinetType.DIY][i] do
      res.DIY_cabinet[i].grids[j] = FakeCabinetGridData(EShowCabinetType.DIY, i, j)
    end
  end
  res.weapon_rack = {}
  res.weapon_rack.is_unlocked = true
  res.weapon_rack.unlock_slot_num = 13
  res.weapon_rack.slots = {}
  for i = 1, 13 do
    local CSShowGrid = {}
    CSShowGrid.gun = {}
    CSShowGrid.gun.gid = 0
    table.insert(res.weapon_rack.slots, CSShowGrid)
  end
  callback(res)
end

-- Original source @CollectionRoomServer.lua, lines 1104-1140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:_ResShelveWeaponRack]
CollectionRoomServer.ResShelveWeaponRack = function(self, callback, cabinetType, cabinetId, gridId, itemGid)
  local res = {}
  res.result = 0
  local item = Server.InventoryServer:GetItemByGid(itemGid)
  if not item then
    callback(res)
    return
  end
  if not self.idToCabinetDataMap[cabinetType] then
    callback(res)
    return
  end
  if not self.idToCabinetDataMap[cabinetType][cabinetId] then
    callback(res)
    return
  end
  local cabinetData = self.idToCabinetDataMap[cabinetType][cabinetId]
  res.weapon_rack = {}
  res.weapon_rack.is_unlocked = true
  res.weapon_rack.unlock_slot_num = 13
  res.weapon_rack.slots = {}
  for gridIdx, cabinetGridData in ipairs(cabinetData.grids) do
    local CSShowGrid = {}
    if gridId == gridIdx then
      local propInfo = {}
      deepcopy(propInfo, item:GetRawPropInfo())
      CSShowGrid.gun = propInfo
    else
      CSShowGrid.gun = cabinetGridData.item or {gid = 0}
    end
    table.insert(res.weapon_rack.slots, CSShowGrid)
  end
  callback(res)
end

-- Original source @CollectionRoomServer.lua, lines 1142-1192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:_ResShelveShowCabinet]
CollectionRoomServer.ResShelveShowCabinet = function(self, callback, cabinetType, cabinetId, gridId, itemGid)
  local res = {}
  res.result = 0
  local item = Server.InventoryServer:GetItemByGid(itemGid)
  if not item then
    callback(res)
    return
  end
  if not self.idToCabinetDataMap[cabinetType] then
    callback(res)
    return
  end
  if not self.idToCabinetDataMap[cabinetType][cabinetId] then
    callback(res)
    return
  end
  local cabinetData = self.idToCabinetDataMap[cabinetType][cabinetId]
  res.cabinet = {}
  res.cabinet.type = cabinetData.type
  res.cabinet.cabinet_id = cabinetId
  res.cabinet.locked = true
  res.cabinet.price = 13141314
  res.cabinet.grids = {}
  for _, cabinetGridData in pairs(cabinetData.grids) do
    local CSShowGrid = {}
    local gridId = cabinetGridData.id
    CSShowGrid.item = CSShowGrid.item and CSShowGrid.item or {}
    CSShowGrid.grid_id = cabinetGridData.id
    CSShowGrid.level = cabinetGridData.level
    CSShowGrid.item.id = cabinetGridData.item and cabinetGridData.item.id or 0
    CSShowGrid.item.gid = cabinetGridData.item and cabinetGridData.item.gid or 0
    if gridId == cabinetGridData.id then
      CSShowGrid.item.id = item.id
      CSShowGrid.item.gid = item.gid
    end
    table.insert(res.cabinet.grids, CSShowGrid)
  end
  if not cabinetData.grids or not cabinetData.grids[gridId] then
    local addGrid = {}
    addGrid.item = addGrid.item and addGrid.item or {}
    addGrid.grid_id = gridId
    addGrid.item.id = item.id
    addGrid.item.gid = itemGid
    table.insert(res.cabinet.grids, addGrid)
  end
  callback(res)
end

-- Original source @CollectionRoomServer.lua, lines 1194-1232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:_ResWithdrawShowCabinet]
CollectionRoomServer.ResWithdrawShowCabinet = function(self, callback, cabinetType, cabinetId, gridId)
  local res = {}
  res.result = 1
  if not self.idToCabinetDataMap[cabinetType] then
    callback(res)
    return
  end
  if not self.idToCabinetDataMap[cabinetType][cabinetId] then
    callback(res)
    return
  end
  local cabinetData = self.idToCabinetDataMap[cabinetType][cabinetId]
  if not cabinetData.grids or not cabinetData.grids[gridId] then
    callback(res)
    return
  end
  res.cabinet = {}
  res.cabinet.type = cabinetData.type
  res.cabinet.grids = {}
  for _, cabinetGridData in pairs(cabinetData.grids) do
    local CSShowGrid = {}
    local gridId = cabinetGridData.id
    CSShowGrid.grid_id = cabinetGridData.id
    CSShowGrid.level = cabinetGridData.level
    CSShowGrid.item = {}
    CSShowGrid.item.id = cabinetGridData.item and cabinetGridData.item.id or 0
    CSShowGrid.item.gid = cabinetGridData.item and cabinetGridData.item.gid or 0
    if gridId == cabinetGridData.id then
      CSShowGrid.item.id = 0
      CSShowGrid.item.gid = 0
    end
    table.insert(res.cabinet.grids, CSShowGrid)
  end
  callback(res)
end

-- Original source @CollectionRoomServer.lua, lines 1234-1278.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:_ResMoveShowCabinet]
CollectionRoomServer.ResMoveShowCabinet = function(self, callback, cabinetType, cabinetId, srcGridId, destGridId)
  local res = {}
  res.result = 1
  if not self.idToCabinetDataMap[cabinetType] then
    callback(res)
    return
  end
  if not self.idToCabinetDataMap[cabinetType][cabinetId] then
    callback(res)
    return
  end
  local cabinetData = self.idToCabinetDataMap[cabinetType][cabinetId]
  if not (cabinetData.grids and cabinetData.grids[srcGridId]) or not cabinetData.grids[destGridId] then
    callback(res)
    return
  end
  local srcGrid = cabinetData.grids[srcGridId]
  local destGrid = cabinetData.grids[destGridId]
  res.cabinet = {}
  res.cabinet.type = cabinetData.type
  res.cabinet.grids = {}
  for _, cabinetGridData in pairs(cabinetData.grids) do
    local CSShowGrid = {}
    local gridId = cabinetGridData.id
    CSShowGrid.grid_id = cabinetGridData.id
    CSShowGrid.level = cabinetGridData.level
    CSShowGrid.item.id = cabinetGridData.item and cabinetGridData.item.id or 0
    CSShowGrid.item.gid = cabinetGridData.item and cabinetGridData.item.gid or 0
    if gridId == srcGridId then
      CSShowGrid.item.id = destGrid.item and destGrid.item.id or 0
      CSShowGrid.item.gid = destGrid.item and destGrid.item.gid or 0
    end
    if gridId == destGridId then
      CSShowGrid.item.id = srcGrid.item and srcGrid.item.id or 0
      CSShowGrid.item.gid = srcGrid.item and srcGrid.item.gid or 0
    end
    table.insert(res.cabinet.grids, CSShowGrid)
  end
  callback(res)
end

-- Original source @CollectionRoomServer.lua, lines 1280-1316.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:_ResLevelUpShowCabinet]
CollectionRoomServer.ResLevelUpShowCabinet = function(self, callback, cabinetType, cabinetId, gridId)
  local res = {}
  res.result = 1
  if not self.idToCabinetDataMap[cabinetType] then
    callback(res)
    return
  end
  if not self.idToCabinetDataMap[cabinetType][cabinetId] then
    callback(res)
    return
  end
  local cabinetData = self.idToCabinetDataMap[cabinetType][cabinetId]
  if not cabinetData.grids or not cabinetData.grids[gridId] then
    callback(res)
    return
  end
  res.cabinet = {}
  res.cabinet.type = cabinetData.type
  res.cabinet.grids = {}
  for _, cabinetGridData in pairs(cabinetData.grids) do
    local CSShowGrid = {}
    local gridId = cabinetGridData.id
    CSShowGrid.grid_id = cabinetGridData.id
    CSShowGrid.level = cabinetGridData.level
    CSShowGrid.item.id = cabinetGridData.item and cabinetGridData.item.id or 0
    CSShowGrid.item.gid = cabinetGridData.item and cabinetGridData.item.gid or 0
    if gridId == gridId then
      CSShowGrid.level = cabinetGridData.level + 1
    end
    table.insert(res.cabinet.grids, CSShowGrid)
  end
  callback(res)
end

-- Original source @CollectionRoomServer.lua, lines 1324-1326.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:ShelveShowCabinet]
CollectionRoomServer.ShelveShowCabinet = function(self, cabinetType, cabinetId, gridId, itemGid)
  self:_ReqShelveShowCabinet(cabinetType, cabinetId, gridId, itemGid)
end

-- Original source @CollectionRoomServer.lua, lines 1329-1331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:MoveShowCabinet]
CollectionRoomServer.MoveShowCabinet = function(self, cabinetType, cabinetId, srcGridId, destGridId)
  self:_ReqMoveShowCabinet(cabinetType, cabinetId, srcGridId, destGridId)
end

-- Original source @CollectionRoomServer.lua, lines 1335-1337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:WithdrawShowCabinet]
CollectionRoomServer.WithdrawShowCabinet = function(self, cabinetType, cabinetId, gridId, itemLocation)
  self:_ReqWithdrawShowCabinet(cabinetType, cabinetId, gridId, itemLocation)
end

-- Original source @CollectionRoomServer.lua, lines 1340-1342.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:LevelUpShowCabinet]
CollectionRoomServer.LevelUpShowCabinet = function(self, cabinetType, cabinetId, gridId)
  self:_ReqLevelUpShowCabinet(cabinetType, cabinetId, gridId)
end

-- Original source @CollectionRoomServer.lua, lines 1345-1361.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:ExchangeShowCabinet]
CollectionRoomServer.ExchangeShowCabinet = function(self, cabinetType, cabinetId, gridId, sourceItem, targetItem)
  local itemInfo = {}
  itemInfo.id = sourceItem.id
  itemInfo.gid = sourceItem.gid
  itemInfo.ItemLocation = sourceItem and sourceItem.InSlot and sourceItem.InSlot.SlotType
  local targetLen = targetItem.width
  local targetWidth = targetItem.length
  if targetItem.length <= sourceItem.length and targetItem.width <= sourceItem.width then
    itemInfo.bRotate = false
  elseif targetLen <= sourceItem.length and targetWidth <= sourceItem.width then
    itemInfo.bRotate = true
  end
  self:_ReqExchangeShowCabinet(cabinetType, cabinetId, gridId, itemInfo)
end

-- Original source @CollectionRoomServer.lua, lines 1364-1366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:SubmitWeaponRackCostItems]
CollectionRoomServer.SubmitWeaponRackCostItems = function(self, taskId, costPropId, costPropGids, fRequestCallBack)
  self:_ReqSubmitWeaponRackCostItems(taskId, costPropId, costPropGids, fRequestCallBack)
end

-- Original source @CollectionRoomServer.lua, lines 1371-1373.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:GetWeaponRackPrize]
CollectionRoomServer.GetWeaponRackPrize = function(self, taskId, fRequestCallBack)
  self:_ReqGetWeaponRackPrize(taskId, fRequestCallBack)
end

-- Original source @CollectionRoomServer.lua, lines 1375-1379.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:GetDIYCabinetPrice]
CollectionRoomServer.GetDIYCabinetPrice = function(self, cabinetID)
  if self.idToCabinetDataMap[EShowCabinetType.DIY] and self.idToCabinetDataMap[EShowCabinetType.DIY][cabinetID] then
    return self.idToCabinetDataMap[EShowCabinetType.DIY][cabinetID].price
  end
end

-- Original source @CollectionRoomServer.lua, lines 1381-1387.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:GetDisplayCabinetPrice]
CollectionRoomServer.GetDisplayCabinetPrice = function(self, cabinetID)
  local price = 0
  if self.idToCabinetDataMap[EShowCabinetType.Display] and self.idToCabinetDataMap[EShowCabinetType.Display][cabinetID] then
    return self.idToCabinetDataMap[EShowCabinetType.Display][cabinetID].price or 0
  end
  return price
end

-- Original source @CollectionRoomServer.lua, lines 1389-1394.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:GetSpecialCabinetPrice]
CollectionRoomServer.GetSpecialCabinetPrice = function(self, cabinetID)
  if self.idToCabinetDataMap[EShowCabinetType.Special] and self.idToCabinetDataMap[EShowCabinetType.Special][cabinetID] then
    return self.idToCabinetDataMap[EShowCabinetType.Special][cabinetID].price or 0
  end
  return 0
end

-- Original source @CollectionRoomServer.lua, lines 1397-1399.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:GetCollectionItemInfo]
CollectionRoomServer.GetCollectionItemInfo = function(self)
  return Facade.TableManager:GetTable("CollectionRoomCollection")
end

-- Original source @CollectionRoomServer.lua, lines 1401-1403.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:IsItemOnCabinet]
CollectionRoomServer.IsItemOnCabinet = function(self, itemGid)
  return itemGid and self.gid2PropInfo[itemGid] and true or false
end

-- Original source @CollectionRoomServer.lua, lines 1405-1407.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:GetPropInfoByItemGid]
CollectionRoomServer.GetPropInfoByItemGid = function(self, itemGid)
  return itemGid and self.gid2PropInfo[itemGid] or nil
end

-- Original source @CollectionRoomServer.lua, lines 1409-1425.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:IsItemOnWeaponRack]
CollectionRoomServer.IsItemOnWeaponRack = function(self, itemGid)
  if not self:IsItemOnCabinet(itemGid) then
    return false
  end
  if self.idToCabinetDataMap[EShowCabinetType.WeaponRack] then
    for _, cabinetData in pairs(self.idToCabinetDataMap[EShowCabinetType.WeaponRack]) do
      if cabinetData.grids then
        for _, grid in pairs(cabinetData.grids) do
          if grid.item and grid.item.gid == itemGid then
            return true
          end
        end
      end
    end
  end
  return false
end

-- Original source @CollectionRoomServer.lua, lines 1431-1482.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:_SpecialOperation]
CollectionRoomServer.SpecialOperation = function(self, CSShowCabinet)
  local oldGridIdToNewGridId = {
    [50] = 56,
    [51] = 50,
    [52] = 57,
    [53] = 58,
    [54] = 59,
    [55] = 60,
    [56] = 61
  }
  local oldGridIdToOldItemID = {
    [50] = 15200000034,
    [51] = 15200000060,
    [52] = 15200000049,
    [53] = 15200000059,
    [54] = 15200000069,
    [55] = 15200000071,
    [56] = 15200000072
  }
  local unEquipInfo = {}
  local equipInfo = {}
  local gridIdList = {
    56,
    55,
    54,
    53,
    52,
    51,
    50
  }
  for _, gridId in ipairs(gridIdList) do
    local grid = CSShowCabinet.grids[gridId]
    if grid and grid.item and grid.item.gid ~= 0 and oldGridIdToOldItemID[grid.grid_id] == grid.item.id then
      local itemInfo = {}
      itemInfo.id = grid.item.id
      itemInfo.gid = grid.item.gid
      itemInfo.cabinetType = CSShowCabinet.type
      itemInfo.cabinetid = CSShowCabinet.cabinet_id
      itemInfo.grid = grid.grid_id
      table.insert(unEquipInfo, itemInfo)
      local equipTempInfo = {}
      equipTempInfo.id = grid.item.id
      equipTempInfo.gid = grid.item.gid
      equipTempInfo.cabinetType = CSShowCabinet.type
      equipTempInfo.cabinetid = CSShowCabinet.cabinet_id
      equipTempInfo.grid = oldGridIdToNewGridId[grid.grid_id]
      table.insert(equipInfo, equipTempInfo)
      break
    end
  end
  self:WithDrawAndShelve(unEquipInfo, equipInfo)
end

-- Original source @CollectionRoomServer.lua, lines 1484-1546.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CollectionRoomServer][string:WithDrawAndShelve]
CollectionRoomServer.WithDrawAndShelve = function(self, unEquipInfo, equipInfo)
  if table.isempty(unEquipInfo) or table.isempty(equipInfo) then
    return
  end
  local index = 1
  local item = ItemBase:NewIns(unEquipInfo[index].id)
  local allDepositIds = Server.InventoryServer:GetAllDepositIds()
  allDepositIds = table.unique(allDepositIds, true)
  for _, depositId in ipairs(allDepositIds) do
    local depositSlot = Server.InventoryServer:GetSlot(depositId)
    if depositSlot and depositSlot:CheckItemFitSlot(item) then
      local itemLocation = depositSlot:TryFindLocationForItem(item)
      if itemLocation then
        do
          local function fOnCSDepositWithdrawShowCabinetRes(res)
            logerror("CollectionRoomServer:_ReqWithdrawShowCabinet res")
            
            if res.result ~= 0 then
              logerror(string.format("CollectionRoomServer:_ReqWithdrawShowCabinet res.result=%d", res.result))
              return
            end
            if res.deposit_change then
              Server.InventoryServer:ProcessPbDataChange(res.deposit_change, true, false, false)
            end
            self:_UpdateCabinetData(res.cabinet)
            if self:GetCabinetItemByGrid(equipInfo[index].cabinetType, equipInfo[index].cabinetid, equipInfo[index].grid) then
              return
            end
            
            local function fOnCSDepositShelveShowCabinetRes(res)
              logerror("CollectionRoomServer:_ReqShelveShowCabinet res")
              if res.result ~= 0 then
                logerror(string.format("CollectionRoomServer:_ReqShelveShowCabinet res.result=%d", res.result))
                return
              end
              if res.deposit_change then
                Server.InventoryServer:ProcessPbDataChange(res.deposit_change, true, false, false)
              end
              self:_UpdateCabinetData(res.cabinet)
            end
            
            local req = pb.CSDepositShelveShowCabinetReq:New()
            req.type = equipInfo[index].cabinetType
            req.cabinet_id = equipInfo[index].cabinetid
            req.grid_id = equipInfo[index].grid
            req.prop_gid = equipInfo[index].gid
            req.prop_pos = itemLocation.ItemSlot.SlotType
            req.prop_id = equipInfo[index].id
            req:Request(fOnCSDepositShelveShowCabinetRes, {bEnableHighFrequency = true})
          end
          
          local req = pb.CSDepositWithdrawShowCabinetReq:New()
          req.type = unEquipInfo[index].cabinetType
          req.cabinet_id = unEquipInfo[index].cabinetid
          req.grid_id = unEquipInfo[index].grid
          req.dest_pos_id = itemLocation.ItemSlot.SlotType
          req.location = itemLocation:ToPbLocation()
          req:Request(fOnCSDepositWithdrawShowCabinetRes, {bEnableHighFrequency = true})
          return
        end
      end
    end
  end
end

return CollectionRoomServer
