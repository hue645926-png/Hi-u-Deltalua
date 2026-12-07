-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.ArmoryServer
-- Debug sources: @ArmoryServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ArmoryServer = {}

-- Original source @ArmoryServer.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmoryServer][string:UpdateLastShownState].<upvalue:EncodeArmoryLastStageAndUnlockState>
ArmoryServer.UpdateLastShownState = function(taskStage, unlockState)
  return taskStage + (unlockState and 100 or 0)
end

-- Original source @ArmoryServer.lua, lines 22-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmoryServer][string:FetchServerData].<upvalue:DecodeArmoryLastStageAndUnlockState>
ArmoryServer.FetchServerData = function(encoded)
  local taskStage = encoded % 100
  local unlockState = 100 <= encoded
  local result = {lastShownStage = taskStage, lastUnlockState = unlockState}
  return result
end

-- Original source @ArmoryServer.lua, lines 33-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmoryServer][string:Ctor]
ArmoryServer.Ctor = function(self)
  logctx:Info("[Server Life Cycle] Ctor")
  self.armoryItems = {}
  self.idMap = {}
  self.bRedDot = false
  self.Events = {
    evtArmoryUpdateRedDotState = LuaEvent:NewIns("evtArmoryUpdateRedDotState")
  }
end

-- Original source @ArmoryServer.lua, lines 45-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmoryServer][string:TryFindItemByGoalID]
ArmoryServer.TryFindItemByGoalID = function(self, goalID)
  local found = {}
  for _, item in pairs(self.armoryItems) do
    for _, task in pairs(item.unlockTasks) do
      if task and task.goalID == goalID then
        table.insert(found, item)
      end
    end
  end
  if #found == 0 then
    return nil
  end
  local Sort = require("DFM.Business.DataStruct.Common.Base.Sort")
  Sort.MergeSort(found, Sort.Preferenced({
    Sort.MatchCriteria(function(item)
      return item.bActivated
    end),
    Sort.ByField("queueOrder")
  }))
  return found[1]
end

-- Original source @ArmoryServer.lua, lines 71-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmoryServer][string:GetArmoryItems]
ArmoryServer.GetArmoryItems = function(self)
  return self.armoryItems
end

-- Original source @ArmoryServer.lua, lines 75-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmoryServer][string:OnInitServer]
ArmoryServer.OnInitServer = function(self)
end

-- Original source @ArmoryServer.lua, lines 78-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmoryServer][string:OnGameFlowChangeEnter]
ArmoryServer.OnGameFlowChangeEnter = function(self, gameFlowType)
end

-- Original source @ArmoryServer.lua, lines 81-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmoryServer][string:OnLoadingLogin2Frontend]
ArmoryServer.OnLoadingLogin2Frontend = function(self, gameFlowType)
  self:FetchServerData()
end

-- Original source @ArmoryServer.lua, lines 85-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmoryServer][string:OnLoadingFrontend2Game]
ArmoryServer.OnLoadingFrontend2Game = function(self)
  self:FetchServerData(function()
    local key, item = Filter.FirstMatch(self.armoryItems, function(item)
      return item.bActivated
    end)
    if item then
      local key = Server.TipsRecordServer.keys.ArmoryLastActivatedItem
      Server.TipsRecordServer:SetNumber(key, item.actualItemID)
    end
  end)
end

-- Original source @ArmoryServer.lua, lines 105-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmoryServer][string:GetLastActivatedItemWhenEnteredGame]
ArmoryServer.GetLastActivatedItemWhenEnteredGame = function(self)
  local key = Server.TipsRecordServer.keys.ArmoryLastActivatedItem
  local id = Server.TipsRecordServer:GetNumber(key)
  if id then
    return ItemBase:NewIns(id)
  end
end

-- Original source @ArmoryServer.lua, lines 113-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmoryServer][string:OnLoadingGame2Frontend]
ArmoryServer.OnLoadingGame2Frontend = function(self)
  self:FetchServerData()
end

-- Original source @ArmoryServer.lua, lines 117-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmoryServer][string:FetchServerData]
ArmoryServer.FetchServerData__L117_141 = function(self, callback)
  local rawLastStateInfo = Server.TipsRecordServer:GetMap(Server.TipsRecordServer.keys.ArmoryLastStateShown)
  local lastStateInfo = {}
  for armoryId, lastStateCode in pairs(rawLastStateInfo) do
    lastStateInfo[armoryId] = DecodeArmoryLastStageAndUnlockState(lastStateCode)
  end

  local function onRes(res)
    logctx:Info("[Net] CSArmoryGetPlayerDataRes")
    if self:IntegrityCheck_CSArmoryGetPlayerDataRes(res) then
      self:SaveResponseData(res, lastStateInfo)
    else
      logctx:Info("[Failsafe] CSArmoryGetPlayerDataRes - Server response invalid, no data saved.")
    end
    if callback then
      callback()
    end
  end

  local req = pb.CSArmoryGetPlayerDataReq:New()
  req:Request(onRes, {bEnableHighFrequency = true})
end

-- Original source @ArmoryServer.lua, lines 144-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmoryServer][string:UpdateLastShownState]
ArmoryServer.UpdateLastShownState__L144_158 = function(self, armoryIdList)
  local updateSet = Table.Exchange(armoryIdList)
  local map = {}
  for _, item in pairs(self.armoryItems) do
    if updateSet[item.itemID] then
      item.lastShownTaskStage = item:GetCurrentStageAndTask()
      item.lastShownUnlockState = item:GetState() >= ArmoryItemState.Completed
    end
    map[tostring(item.itemID)] = EncodeArmoryLastStageAndUnlockState(item.lastShownTaskStage, item.bUnlocked)
  end
  Server.TipsRecordServer:SetMap(Server.TipsRecordServer.keys.ArmoryLastStateShown, map)
  self:UpdateRedDotState()
end

-- Original source @ArmoryServer.lua, lines 160-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmoryServer][string:RequestActivateArmoryItem]
ArmoryServer.RequestActivateArmoryItem = function(self, armoryItemID, callback)
  local function OnRes(res)
    if res.result ~= 0 then
      LogUtil.LogError("[Armory][ArmoryServer] failed to activate armory item.")
      
      return
    end
    self:FetchServerData(callback)
  end

  local req = pb.CSPlayerAcceptArmoryTaskReq:New()
  req.armory_id = armoryItemID
  req:Request(OnRes, {bEnableHighFrequency = true})
end

-- Original source @ArmoryServer.lua, lines 174-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmoryServer][string:RequestClaimItem]
ArmoryServer.RequestClaimItem = function(self, armoryItemID, callback)
  local function OnRes(res)
    if res.result ~= 0 then
      LogUtil.LogError("[Armory][ArmoryServer] failed to claim armory reward.")
      
      return
    end
    self:FetchServerData(callback)
  end

  local req = pb.CSPlayerArmoryTakeRewardReq:New()
  req.armory_id = armoryItemID
  req:Request(OnRes, {bEnableHighFrequency = true})
end

-- Original source @ArmoryServer.lua, lines 189-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmoryServer][string:RequestEnqueueArmoryItem]
ArmoryServer.RequestEnqueueArmoryItem = function(self, armoryItemID, callback)
  local function OnRes(res)
    if res.result ~= 0 then
      LogUtil.LogError("[Armory][ArmoryServer] failed to enqueue armory item.")
      
      return
    end
    self:FetchServerData(callback)
  end

  local req = pb.CSPlayerArmoryAddQueueReq:New()
  req.armory_id = armoryItemID
  req:Request(OnRes, {bEnableHighFrequency = true})
end

-- Original source @ArmoryServer.lua, lines 206-219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmoryServer][string:IntegrityCheck_CSArmoryGetPlayerDataRes]
ArmoryServer.IntegrityCheck_CSArmoryGetPlayerDataRes = function(self, res)
  local bValid = true
  if res.result ~= 0 then
    bValid = false
    logctx:Error("[Integrity][CSArmoryGetPlayerDataRes][Failed] result=", res.result)
    return false
  end
  return true
end

-- Original source @ArmoryServer.lua, lines 227-307.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmoryServer][string:SaveResponseData]
ArmoryServer.SaveResponseData = function(self, res, lastStateInfo)
  local queueOrderByArmoryID = table.exchangekv(res.wait_active_armory_ids)
  Server.ItemUnlockPathServer:RemoveItemUnlockPathsByGroup(self.serverName)

  local function PBArmoryItemToClientRepresentation(idx, data)
    local result = ArmoryItemData.Create()
    result.itemID = data.item_id
    result.seasonID = data.season_id
    result.actualItemID = data.related_id
    result.itemType = data.item_type
    result.onShelfTime = data.on_shelf_time
    result.offShelfTime = data.off_shelf_time
    result.bActivated = false
    result.queueOrder = queueOrderByArmoryID[result.itemID] or 0
    result.unlockTime = data.finish_stamp
    local mapkey = tostring(data.item_id)
    if lastStateInfo[mapkey] then
      result.lastShownTaskStage = lastStateInfo[mapkey].lastShownStage
      result.lastShownUnlockState = lastStateInfo[mapkey].lastUnlockState
    else
      result.lastShownTaskStage = 1
      result.lastShownUnlockState = false
    end
    if __armory_debug3 then
      result.onShelfTime = 0
      result.offShelfTime = Facade.ClockManager:GetLocalTimestamp() + 100000
    end
    result.shouldPlayUnlockAnim = false
    result.unlockTasks = {}
    for stageIdx, goalInfo in ipairs(data.armory_objective) do
      local goalConfig = Facade.TableManager:GetRowByKey("ActivityTaskGoals", goalInfo.task_id)
      assert(goalConfig, string.format("军械库：请策划检查活动目标表 id = %d 配置是否缺失", goalInfo.task_id))
      local taskStruct = {
        taskDesc = goalConfig.Remark,
        taskGoal = goalConfig.RequiredCount,
        taskProgress = data.armory_objective[stageIdx].value,
        goalID = data.armory_objective[stageIdx].task_id
      }
      result.unlockTasks[stageIdx] = taskStruct
    end
    result.bUnlocked = data.state == 1
    result.bActivated = data.state == 0
    if not result.bCompleted and result:IsOnShelf() then
      logctx:Info("Register unlock path for item ", result.itemID)
      Server.ItemUnlockPathServer:AddItemUnlockPathInfo(self.serverName, EArmedForceMode.MP, EItemUnlockSources.Armory, result.itemID, 21400000, {
        result.itemID
      })
    end
    result:GetItemBase()
    return {
      {result}
    }
  end

  local function PBArmoryItemToClientRepresentation_Protected(idx, data)
    local success, result = pcall(PBArmoryItemToClientRepresentation, idx, data)
    if success then
      return result
    end
    LogUtil.LogError("[Armory][ArmoryServer]: " .. result)
    return {}
  end

  self.armoryItems = Table.Transform(res.armory_data, PBArmoryItemToClientRepresentation_Protected)
  self.idMap = Table.Transform(res.armory_data, function(_, item)
    return {
      {
        item.item_id,
        item.related_id
      }
    }
  end)
  self:UpdateRedDotState()
end

-- Original source @ArmoryServer.lua, lines 309-317.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmoryServer][string:UpdateRedDotState]
ArmoryServer.UpdateRedDotState = function(self)
  self.bRedDot = Filter.AnyMatch(self.armoryItems, function(item)
    return item:GetState() == ArmoryItemData.ArmoryItemState.Completed
  end)
  self.Events.evtArmoryUpdateRedDotState:Invoke(self.bRedDot)
end

-- Original source @ArmoryServer.lua, lines 319-321.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmoryServer][string:CheckRedDotState]
ArmoryServer.CheckRedDotState = function(self)
  return self.bRedDot
end

return ArmoryServer
