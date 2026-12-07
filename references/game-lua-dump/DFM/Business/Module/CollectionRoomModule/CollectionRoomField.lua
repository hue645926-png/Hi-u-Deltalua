-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CollectionRoomModule.CollectionRoomField
-- Debug sources: @CollectionRoomField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CollectionRoomField = {}

-- Original source @CollectionRoomField.lua, lines 15-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomField][string:Ctor]
CollectionRoomField.Ctor = function(self)
  self.collectionDIYCabinetData = {}
  self.notLimitedGridId = {}
  self.limitedGridId = {}
  self.gridIdToItemMap = {}
  self.upgradeItems = {}
  self.displayGridIdToLevel = {}
  self.bFirstEnterAfterLogin = true
  self.needReopenHistoricallyLimitedPop = false
  self.bLockBtnClick = false
  self.bLockEnterSceneBtnClick = false
  self.taskMap = {}
  self.procedureMap = {}
  self.stubRes = ResStub:NewIns("stubCollectionRoomRes")
  self:ResetField()
end

-- Original source @CollectionRoomField.lua, lines 37-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomField][string:ResetField]
CollectionRoomField.ResetField = function(self)
  self.mainPanel = nil
  self.fromSafeHouseLoc = nil
  self.fromSafeHouseRot = nil
  self.framingTaskHandles = {}
  self.bIsSpawnOrDestroyingAllPickups = false
  self.bImmediately = false
  self.playedTriggerNames = {}
  self.lastDragItemGid = nil
  self.limitedPickupActor = nil
  self.fallbackPickupActor = nil
  self.bSpecialCabinetAnimHasTriggered = false
  self.currFocusGridAddr = nil
  self.targetFocusGridAddr = nil
  self.enterFrom = nil
  self.leaveFrom = nil
  self.extraParams = {}
  self.bHasPlayedWholeLevelSequence = false
  self.enterCollectionRoomMethod = nil
  self.enterCollectionRoomTime = nil
  self.pickupTimes = 0
  self.enterMainPanelMethod = nil
  self.fromSafeHouseLoc = nil
  self.fromSafeHouseRot = nil
  self.displayGridLevelUpInfo = {}
  self.bCallbackIsEnterCollectionRoom = false
  self.bIsFirstLoadLevel = true
  self.oldRadiusThreshold = -1
  self.bIsPoppingAllUIForEnterCollectionRoom = false
  self.diyCabinetInteractNum = {}
  self.displayCabinetCameraId = 2
  self:CancelLoadingCharacterMeshTimer()
  self:LockOrUnLockBtnClick(false)
  self:LockOrUnLockEnterSceneBtnClick(false)
  self:StopAllProcedure()
  self.bCollectionListMode = false
  self.stubRes:ClearAllResRefs()
  self.mainPanelCurrentFloor = 1
  self.mainPanelForcePageId = nil
  self.floor2Teleport = nil
  self.playerCurrentFloor = nil
  self.bIsSwitchingCabinet = false
  self.weaponRackShelveNum = 0
  self.weaponRackWithdrawNum = 0
  self.putBackNumList = {}
  self.takeNumList = {}
  self.rewarehouseNum = 0
  self.bShow3DUI = true
  self.weaponRack3DUISwitchers = {}
  self.OpenNopakUpgradePanel = false
end

-- Original source @CollectionRoomField.lua, lines 93-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomField][string:LoadDataTable]
CollectionRoomField.LoadDataTable = function(self)
  if self._hasLoadDataTable then
    return
  end
  self._hasLoadDataTable = true
  self:_GetDIYCabinetBoothInfo()
  self:_LoadDisplayCabinetSToCMap()
  self:GetCabinetUpgradeData()
  self:LoadDisplayCabinetLevels()
  self:LoadWeaponRackUnlockData()
end

-- Original source @CollectionRoomField.lua, lines 105-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomField][string:CancelLoadingCharacterMeshTimer]
CollectionRoomField.CancelLoadingCharacterMeshTimer = function(self)
  if self.loadingCharacterMeshTimer then
    Timer.CancelDelay(self.loadingCharacterMeshTimer)
    self.loadingCharacterMeshTimer = nil
  end
end

-- Original source @CollectionRoomField.lua, lines 112-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomField][string:LockOrUnLockBtnClick]
CollectionRoomField.LockOrUnLockBtnClick = function(self, bLock)
  bLock = setdefault(bLock, false)
  self.bLockBtnClick = false
  if self.lockBtnClickTimer then
    Timer.CancelDelay(self.lockBtnClickTimer)
    self.lockBtnClickTimer = nil
  end
  if bLock then
    self.bLockBtnClick = true
    self.lockBtnClickTimer = Timer.DelayCall(0.1, function(caller)
      caller:LockOrUnLockBtnClick(false)
    end, self)
  end
end

-- Original source @CollectionRoomField.lua, lines 127-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomField][string:LockOrUnLockEnterSceneBtnClick]
CollectionRoomField.LockOrUnLockEnterSceneBtnClick = function(self, bLock)
  bLock = setdefault(bLock, false)
  self.bLockEnterSceneBtnClick = false
  if self.lockEnterSceneBtnClickTimer then
    Timer.CancelDelay(self.lockEnterSceneBtnClickTimer)
    self.lockEnterSceneBtnClickTimer = nil
  end
  if bLock then
    self.bLockEnterSceneBtnClick = true
    self.lockEnterSceneBtnClickTimer = Timer.DelayCall(0.1, function(caller)
      caller:LockOrUnLockEnterSceneBtnClick(false)
    end, self)
  end
end

-- Original source @CollectionRoomField.lua, lines 142-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomField][string:SetFramingTaskHandle]
CollectionRoomField.SetFramingTaskHandle = function(self, cabinetType, cabinetId, cabinetGridId, handle)
  local key = cabinetType * 100 * 1000 + cabinetId * 1000 + cabinetGridId
  self.framingTaskHandles[key] = handle
end

-- Original source @CollectionRoomField.lua, lines 147-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomField][string:GetFramingTaskHandle]
CollectionRoomField.GetFramingTaskHandle = function(self, cabinetType, cabinetId, cabinetGridId)
  local key = cabinetType * 100 * 1000 + cabinetId * 1000 + cabinetGridId
  return self.framingTaskHandles[key]
end

-- Original source @CollectionRoomField.lua, lines 152-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomField][string:CancelAllFramingTasks]
CollectionRoomField.CancelAllFramingTasks = function(self)
  for _, handle in pairs(self.framingTaskHandles) do
    Facade.LuaFramingManager:CancelFrameTask(handle)
  end
  table.empty(self.framingTaskHandles)
end

-- Original source @CollectionRoomField.lua, lines 159-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomField][string:HasNoFramingTasks]
CollectionRoomField.HasNoFramingTasks = function(self)
  return table.isempty(self.framingTaskHandles)
end

-- Original source @CollectionRoomField.lua, lines 163-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomField][string:SetCurCabinetInfo]
CollectionRoomField.SetCurCabinetInfo = function(self, cabinetInfo)
  self.curCabinetInfo = cabinetInfo
end

-- Original source @CollectionRoomField.lua, lines 167-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomField][string:GetCurCabinetInfo]
CollectionRoomField.GetCurCabinetInfo = function(self)
  return self.curCabinetInfo
end

-- Original source @CollectionRoomField.lua, lines 171-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomField][string:SetPlayerCurrentFloor]
CollectionRoomField.SetPlayerCurrentFloor = function(self, floor)
  if self.playerCurrentFloor ~= floor then
    local oldFloor = self.playerCurrentFloor
    self.playerCurrentFloor = floor
    Module.CollectionRoom.Config.Events.evtOnPlayerSwitchFloor:Invoke(oldFloor, floor)
  end
end

-- Original source @CollectionRoomField.lua, lines 182-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomField][string:_LoadDisplayCabinetSToCMap]
CollectionRoomField.LoadDisplayCabinetSToCMap = function(self)
  self.limitedGridId = {}
  self.notLimitedGridId = {}
  self.gridIdToItemMap = {}
  local configTable = Facade.TableManager:GetTable("CollectionRoomCollection")
  if configTable then
    for _, config in ipairs(configTable) do
      if not config.IsLimited then
        if config.SlotType == 1 then
          declare_if_nil(self.notLimitedGridId, EShowCabinetType.Display, {})
          table.insert(self.notLimitedGridId[EShowCabinetType.Display], config.SlotID)
          declare_if_nil(self.gridIdToItemMap, EShowCabinetType.Display, {})
          self.gridIdToItemMap[EShowCabinetType.Display][config.SlotID] = config.ItemID
        elseif config.SlotType == 2 then
          declare_if_nil(self.notLimitedGridId, EShowCabinetType.Special, {})
          table.insert(self.notLimitedGridId[EShowCabinetType.Special], config.SlotID)
          declare_if_nil(self.gridIdToItemMap, EShowCabinetType.Special, {})
          self.gridIdToItemMap[EShowCabinetType.Special][config.SlotID] = config.ItemID
        end
      else
        self.limitedGridId[config.SlotID] = true
      end
    end
  end
end

-- Original source @CollectionRoomField.lua, lines 214-259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomField][string:_GetDIYCabinetBoothInfo]
CollectionRoomField.GetDIYCabinetBoothInfo = function(self)
  self.collectionDIYCabinetData = {}
  local collectionDIYCabinetInfo = Facade.TableManager:GetTable("CollectionDIYCabinet")
  for _, tableInfo in pairs(collectionDIYCabinetInfo) do
    loginfo("CollectionRoomField:_GetDIYCabinetBoothInfo")
    declare_if_nil(self.collectionDIYCabinetData, tableInfo.DIYRackID, {})
    declare_if_nil(self.collectionDIYCabinetData[tableInfo.DIYRackID], tableInfo.SortID, {})
    local rackSlotInfo = {}
    rackSlotInfo.RackSlotID = tableInfo.RackSlotID
    rackSlotInfo.SlotType = tableInfo.SlotType
    rackSlotInfo.CanbinetType = EShowCabinetType.DIY
    rackSlotInfo.BannedItemID = tableInfo.BannedItemID
    rackSlotInfo.DisplayID = string.split(tableInfo.DisplayID, "-")
    table.map(rackSlotInfo.DisplayID, function(v, k)
      return tonumber(v)
    end)
    table.insert(self.collectionDIYCabinetData[tableInfo.DIYRackID][tableInfo.SortID], rackSlotInfo)
  end
  for _, cabinetData in pairs(self.collectionDIYCabinetData) do
    for _, sortGroup in pairs(cabinetData) do
      table.sort(sortGroup, function(a, b)
        if a == nil or b == nil or a == b then
          return false
        end
        if a.DisplayID == nil or b.DisplayID == nil then
          return false
        end
        if a.DisplayID[1] == b.DisplayID[1] and a.DisplayID[2] == b.DisplayID[2] then
          return false
        end
        if a.DisplayID[1] == nil or a.DisplayID[2] == nil or b.DisplayID[1] == nil or b.DisplayID[2] == nil then
          return false
        end
        return a.DisplayID[1] < b.DisplayID[1] or a.DisplayID[1] == b.DisplayID[1] and a.DisplayID[2] < b.DisplayID[2]
      end)
    end
  end
end

-- Original source @CollectionRoomField.lua, lines 267-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomField][string:SetRackDepositIsVisible]
CollectionRoomField.SetRackDepositIsVisible = function(self, bVisible)
  self._RackDepositVisible = bVisible
end

-- Original source @CollectionRoomField.lua, lines 271-273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomField][string:GetRackDepositIsVisible]
CollectionRoomField.GetRackDepositIsVisible = function(self, bVisible)
  return self._RackDepositVisible
end

-- Original source @CollectionRoomField.lua, lines 279-302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomField][string:GetCabinetUpgradeData]
CollectionRoomField.GetCabinetUpgradeData = function(self)
  self.upgradeItems = {}
  local gridInfo = Facade.TableManager:GetTable("CollectionRoomCollection")
  if gridInfo then
    for _, config in ipairs(gridInfo) do
      declare_if_nil(self.upgradeItems, config.SlotType, {})
      declare_if_nil(self.upgradeItems[config.SlotType], config.SlotID, {})
      if config.Level1Item and config.Level1ItemBind and config.Level1ItemQuan then
        local itemList1 = {}
        itemList1.items = string.split(config.Level1Item, ",")
        itemList1.bindInfo = string.split(config.Level1ItemBind, ",")
        itemList1.quantity = string.split(config.Level1ItemQuan, ",")
        table.insert(self.upgradeItems[config.SlotType][config.SlotID], itemList1)
      end
      if config.Level2Item and config.Level2ItemBind and config.Level2ItemQuan then
        local itemList2 = {}
        itemList2.items = string.split(config.Level2Item, ",")
        itemList2.bindInfo = string.split(config.Level2ItemBind, ",")
        itemList2.quantity = string.split(config.Level2ItemQuan, ",")
        table.insert(self.upgradeItems[config.SlotType][config.SlotID], itemList2)
      end
    end
  end
end

-- Original source @CollectionRoomField.lua, lines 304-315.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomField][string:LoadDisplayCabinetLevels]
CollectionRoomField.LoadDisplayCabinetLevels = function(self)
  self.displayGridIdToLevel = {}
  local str = Facade.ConfigManager:GetUserString("DisplayCabinetLevels", "")
  loginfo("CollectionRoomLogic.LoadDisplayCabinetLevels", str)
  local array = string.split(str, ",")
  for _, pair in ipairs(array) do
    local arr = string.split(pair, ":")
    if #arr == 2 then
      self.displayGridIdToLevel[tonumber(arr[1])] = tonumber(arr[2])
    end
  end
end

-- Original source @CollectionRoomField.lua, lines 321-356.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomField][string:LoadWeaponRackUnlockData]
CollectionRoomField.LoadWeaponRackUnlockData = function(self)
  self.weaponRackUnlockMap = {}
  local unlockTable = Facade.TableManager:GetTable("CollectionRoomWeaponRackUnlockCondition")
  if not unlockTable then
    return
  end
  for _, config in ipairs(unlockTable) do
    local costRequireStr = config.SlotUnlockCostList or ""
    local costGroups = string.split(costRequireStr, ";")
    local bindAllowed = config.CostListBindIsAllowed == true or config.CostListBindIsAllowed == 1 or config.CostListBindIsAllowed == "1"
    local costItemList = {}
    for _, group in ipairs(costGroups) do
      local pair = string.split(group, ",")
      if 2 <= #pair then
        local reqId = tonumber(pair[1]) or 0
        local reqNum = tonumber(pair[2]) or 0
        table.insert(costItemList, {prop_id = reqId, count = reqNum})
      end
    end
    local data = {
      ID = config.ID,
      LimitNum = config.LimitNum,
      Sort = config.Sort,
      SlotUnlockCondition = config.SlotUnlockCondition,
      SlotUnlockMoney = config.SlotUnlockMoney,
      costItemList = costItemList,
      bindAllowed = bindAllowed
    }
    self.weaponRackUnlockMap[tostring(config.SlotUnlockCondition)] = data
  end
end

-- Original source @CollectionRoomField.lua, lines 361-366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomField][string:GetWeaponRackUnlockConfig]
CollectionRoomField.GetWeaponRackUnlockConfig = function(self, taskId)
  if not self.weaponRackUnlockMap or #self.weaponRackUnlockMap == 0 then
    self:LoadWeaponRackUnlockData()
  end
  return self.weaponRackUnlockMap[tostring(taskId)]
end

-- Original source @CollectionRoomField.lua, lines 371-377.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomField][string:GetOrCreateTask]
CollectionRoomField.GetOrCreateTask = function(self, param, parentProcedure)
  if not self.taskMap[param.eType] then
    self.taskMap[param.eType] = ProcedureTask:NewIns(param)
  end
  self.taskMap[param.eType]:AddParentProcedure(parentProcedure)
  return self.taskMap[param.eType]
end

-- Original source @CollectionRoomField.lua, lines 379-381.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomField][string:IsTaskNotCompleted]
CollectionRoomField.IsTaskNotCompleted = function(self, eType)
  return self.taskMap[eType] and not self.taskMap[eType].bCompleted
end

-- Original source @CollectionRoomField.lua, lines 383-387.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomField][string:SetExtraCallbackForTask]
CollectionRoomField.SetExtraCallbackForTask = function(self, eType, callback)
  if self.taskMap[eType] then
    self.taskMap[eType].extraCallback = callback
  end
end

-- Original source @CollectionRoomField.lua, lines 389-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomField][string:GetOrCreateProcedure]
CollectionRoomField.GetOrCreateProcedure = function(self, eType, param, callback, params)
  if not self.procedureMap[eType] then
    self.procedureMap[eType] = Procedure:NewIns(param, callback, params)
  end
  self.procedureMap[eType].callback = callback
  self.procedureMap[eType].params = params
  return self.procedureMap[eType]
end

-- Original source @CollectionRoomField.lua, lines 399-401.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomField][string:GetProcedure]
CollectionRoomField.GetProcedure = function(self, eType)
  return self.procedureMap[eType]
end

-- Original source @CollectionRoomField.lua, lines 403-407.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomField][string:StopAllProcedure]
CollectionRoomField.StopAllProcedure = function(self)
  for _, procedure in pairs(self.procedureMap) do
    procedure:Stop()
  end
end

return CollectionRoomField
