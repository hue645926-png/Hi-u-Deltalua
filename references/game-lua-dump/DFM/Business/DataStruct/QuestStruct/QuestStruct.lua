-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.QuestStruct.QuestStruct
-- Debug source: @QuestStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/QuestStruct/QuestStruct.lua
-- Native chunk: module_bytecode/000101_QuestStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local QuestStruct = class("QuestStruct", LuaObject)
OverrideClassByDynamicUD(QuestStruct, {
  "_isConnectPrevious",
  FieldType.Boolean
}, {
  "_lastFinishObjectiveID",
  FieldType.Integer
}, {
  "_multiPostQuestList",
  FieldType.Table
}, {
  "_objectiveDict",
  FieldType.Table
}, {
  "_postQuestList",
  FieldType.Table
}, {
  "_questConditionDict",
  FieldType.Table
}, {
  "_questLineId",
  FieldType.Integer
}, {
  "_rewardId2RewardInfo",
  FieldType.Table
}, {
  "_rewardItemList",
  FieldType.Table
}, {
  "_seasonGroupID",
  FieldType.Integer
}, {
  "_seasonLineID",
  FieldType.Integer
}, {
  "_seasonStageID",
  FieldType.Integer
}, {
  "_submitObjectiveList",
  FieldType.Table
}, {
  "acceptDiaIogId",
  FieldType.String
}, {
  "acceptTime",
  FieldType.Integer
}, {
  "bCgQuest",
  FieldType.Boolean
}, {
  "bIsInMapDetail",
  FieldType.Boolean
}, {
  "bShouldAutoAccept",
  FieldType.Boolean
}, {
  "bShowRewardPrview",
  FieldType.Boolean
}, {
  "bulletin",
  FieldType.Userdata
}, {
  "cgPath",
  FieldType.String
}, {
  "desc",
  FieldType.Userdata
}, {
  "expire_time",
  FieldType.Integer
}, {
  "id",
  FieldType.Integer
}, {
  "levelLimit",
  FieldType.Integer
}, {
  "lockTime",
  FieldType.Integer
}, {
  "mapId",
  FieldType.Userdata
}, {
  "mapmaker",
  FieldType.String
}, {
  "name",
  FieldType.Userdata
}, {
  "preQuestIdList",
  FieldType.Userdata
}, {
  "questClass",
  FieldType.Integer
}, {
  "questIcon",
  FieldType.String
}, {
  "questImage",
  FieldType.String
}, {
  "resetAllWhenSettlementFailed",
  FieldType.Boolean
}, {
  "rewardDialogId",
  FieldType.String
}, {
  "rewardNPCDesc",
  FieldType.String
}, {
  "rewardNPCImage",
  FieldType.String
}, {
  "rewardNPCJob",
  FieldType.String
}, {
  "rewardNPCName",
  FieldType.String
}, {
  "reward_time",
  FieldType.Integer
}, {
  "complete_time",
  FieldType.Integer
}, {
  "seasonGroupID",
  FieldType.Integer
}, {
  "seasonStarNum",
  FieldType.Integer
}, {
  "state",
  FieldType.Integer
}, {
  "trackingObjectivesId",
  FieldType.Table
}, {
  "type",
  FieldType.Integer
}, {
  "yOffset",
  FieldType.Integer
})
local QuestObjectiveStruct = require("DFM.Business.DataStruct.QuestStruct.QuestObjectiveStruct")
local QuestConditionStruct = require("DFM.Business.DataStruct.QuestStruct.QuestConditionStruct")
local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
local WeaponAssemblyTool = require("DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool")
local WeaponHelperTool = require("DFM.StandaloneLua.BusinessTool.WeaponHelperTool")
local RewardInfoDefine = MakeDynamicUDClass("RewardInfoDefine", {
  "id",
  FieldType.Integer
}, {
  "type",
  FieldType.Integer
}, {
  "num",
  FieldType.Integer
}, {
  "bindType",
  FieldType.Integer
}, {
  "important",
  FieldType.Boolean
})

function QuestStruct:Ctor(questCfg)
  self.id = questCfg.QuestID
  self.questClass = questCfg.QuestClass
  self.type = questCfg.QuestType
  self.mapId = questCfg.MapID
  self.preQuestIdList = questCfg.PreviousIDList
  self.levelLimit = questCfg.AcceptRequiredLevel
  self.bShouldAutoAccept = questCfg.ShouldAutoAccept
  self.acceptDiaIogId = questCfg.AcceptDiaIogID
  self.rewardDialogId = questCfg.RewardDialogID
  self._submitObjectiveList = {}
  self._objectiveDict = {}
  self._questConditionDict = {}
  self._rewardId2RewardInfo = {}
  self._rewardItemList = {}
  self.bCgQuest = questCfg.IsCG > 0
  self.cgPath = questCfg.CgPath
  self.name = questCfg.Name
  self.desc = questCfg.Desc
  self.bulletin = questCfg.Bulletin
  self.questImage = questCfg.QuestImage
  self.questIcon = questCfg.QuestIcon
  self.yOffset = questCfg.Yoffset
  self.bShowRewardPrview = questCfg.ShowRewardPrview
  self.rewardNPCImage = questCfg.RewardNPCImage
  self.rewardNPCJob = questCfg.RewardNPCJob
  self.rewardNPCName = questCfg.RewardNPCName
  self.rewardNPCDesc = questCfg.RewardNPCDesc
  self.bIsInMapDetail = questCfg.IsInMapDetail
  self.resetAllWhenSettlementFailed = questCfg.ResetAllWhenSettlementFailed or false
  self._postQuestList = {}
  self._multiPostQuestList = {}
  self._questLineId = 0
  self._isConnectPrevious = questCfg.IsConnectPrevious or false
  self.state = QuestState.Locked
  self.acceptTime = 0
  self.trackingObjectivesId = {}
  self.expire_time = 0
  self.mapmaker = ""
  self.lockTime = questCfg.FrozenTimeAfterPreQuestReward or 0
  self.reward_time = 0
  self.complete_time = 0
  self._lastFinishObjectiveID = 0
  self.seasonGroupID = questCfg.SeasonGroupID or 0
  self.seasonStarNum = questCfg.StarNum or 0
  self._seasonLineID = 0
  self._seasonStageID = 0
  self._seasonGroupID = 0
  self._rebirthGroupId = 0
  self._rebirthLineId = 0
end

function QuestStruct:HotFixQuest(questCfg)
  self.mapId = questCfg.MapID
  self.preQuestIdList = questCfg.PreviousIDList
  self.levelLimit = questCfg.AcceptRequiredLevel
  self.acceptDiaIogId = questCfg.AcceptDiaIogID
  self.rewardDialogId = questCfg.RewardDialogID
  self.bCgQuest = questCfg.IsCG > 0
  self.cgPath = questCfg.CgPath
  self.name = questCfg.Name
  self.desc = questCfg.Desc
  self.bulletin = questCfg.Bulletin
  self.questImage = questCfg.QuestImage
  self.questIcon = questCfg.QuestIcon
  self.yOffset = questCfg.Yoffset
  self.bShowRewardPrview = questCfg.ShowRewardPrview
  self.rewardNPCImage = questCfg.RewardNPCImage
  self.rewardNPCJob = questCfg.RewardNPCJob
  self.rewardNPCName = questCfg.RewardNPCName
  self.rewardNPCDesc = questCfg.RewardNPCDesc
  self.bIsInMapDetail = questCfg.IsInMapDetail
  self.lockTime = questCfg.FrozenTimeAfterPreQuestReward or 0
  self.resetAllWhenSettlementFailed = questCfg.ResetAllWhenSettlementFailed or false
  self._isConnectPrevious = questCfg.IsConnectPrevious or false
  self.seasonGroupID = questCfg.SeasonGroupID or 0
  self.seasonStarNum = questCfg.StarNum or 0
end

function QuestStruct:ResetQuestCondition()
  self._questConditionDict = {}
end

function QuestStruct:AddQuestCondition(condtionTable)
  if self._questConditionDict[condtionTable.QuestConditionID] == nil then
    local conditionInfo = QuestConditionStruct:New(condtionTable, self)
    self._questConditionDict[conditionInfo.id] = conditionInfo
  else
    logwarning(string.format("【Error】 : Quest 【%d】 has duplicate Condition ID 【%d】 in Condition Table !", self.id, condtionTable.QuestConditionID))
  end
end

function QuestStruct:DeleteQuestCondition(conditionId)
  if self._questConditionDict[conditionId] ~= nil then
    self._questConditionDict[conditionId] = nil
  end
end

function QuestStruct:GetAllQusetConditions()
  local list = {}
  for key, value in pairs(self._questConditionDict) do
    table.insert(list, value)
  end
  return list
end

function QuestStruct:GetQusetConditionById(questConditionID)
  return self._questConditionDict[questConditionID]
end

function QuestStruct:GetConditionIDList()
  local list = {}
  for key, value in pairs(self._questConditionDict) do
    table.insert(list, value.id)
  end
  return list
end

function QuestStruct:AddQuestObjective(objectiveTable, complexPropObjTable)
  if self._objectiveDict[objectiveTable.ObjectiveID] == nil then
    local objectiveInfo = QuestObjectiveStruct:New(objectiveTable, self)
    self._objectiveDict[objectiveInfo.id] = objectiveInfo
    if complexPropObjTable then
      objectiveInfo:AddComplexPropObjective(complexPropObjTable)
    end
    if objectiveInfo.type == QuestObjectiveType.Submit then
      table.insert(self._submitObjectiveList, objectiveInfo)
    end
  else
    logwarning(string.format("【Error】 : Quest 【%d】 has duplicate Objective ID 【%d】 in Quest Table !", self.id, objectiveTable.ObjectiveID))
  end
end

function QuestStruct:DeleteQuestObjective(ObjectID)
  if self._objectiveDict[ObjectID] ~= nil then
    if objectiveInfo.type == QuestObjectiveType.Submit then
      table.removebyvalue(self._submitObjectiveList, self._objectiveDict[ObjectID])
    end
    self._objectiveDict[ObjectID] = nil
  end
end

function QuestStruct:DeleteAllQuestObjective()
  self._submitObjectiveList = {}
  self._objectiveDict = {}
end

function QuestStruct:HotFixQuestRewardById(rewardId, rewardCfg)
  local rewardInfo = self._rewardId2RewardInfo[rewardId]
  if rewardInfo then
    if rewardInfo.rewardType ~= rewardCfg.Type then
      if rewardInfo.rewardType ~= QuestRewardType.UnknownQuestRewardType then
        table.removebyvalue(self._rewardItemList, rewardInfo.rewardItem)
      end
      self:AddQuestReward(rewardCfg)
    else
      if rewardCfg.Type ~= QuestRewardType.RewardExp then
        rewardInfo.rewardItem.id = rewardCfg.ItemID
      end
      rewardInfo.rewardItem.num = rewardCfg.Number
    end
  end
end

function QuestStruct:AddQuestReward(rewardTable)
  local rewardItem
  local rewardInfo = RewardInfoDefine:new()
  rewardInfo.id = rewardTable.ItemID
  rewardInfo.type = rewardTable.Type
  rewardInfo.num = rewardTable.Number
  rewardInfo.bindType = rewardTable.bindType
  rewardInfo.important = rewardTable.ImportantReward
  rewardItem = {rewardInfo = rewardInfo, rewardItemBase = nil}
  self._rewardId2RewardInfo[rewardTable.RewardID] = {
    rewardItem = rewardItem,
    rewardType = rewardTable.Type
  }
  table.insert(self._rewardItemList, rewardItem)
end

function QuestStruct:_GenerateRewardItem(rewardInfo)
  local item = ItemBase:New(rewardInfo.id, rewardInfo.num)
  if ItemHelperTool.GetMainTypeById(rewardInfo.id) == EItemType.Weapon then
    local weaponDesc = WeaponAssemblyTool.PresetRow_to_Desc(item.id)
    item:SetRawDescObj(weaponDesc)
    local propinfo = WeaponAssemblyTool.Desc_To_PropInfo(weaponDesc)
    if propinfo then
      propinfo.bind_type = rewardInfo.bindType
    end
    local partsPropInfo = propinfo.components
    
    local function fRecursiveGetPart(partInfo)
      if partInfo.prop_data then
        partInfo.prop_data.bind_type = rewardInfo.bindType
        for _, subPartInfo in ipairs(partInfo.prop_data.components) do
          fRecursiveGetPart(subPartInfo)
        end
      end
    end
    
    for _, partInfo in ipairs(partsPropInfo) do
      fRecursiveGetPart(partInfo)
    end
    item:SetRawPropInfo(propinfo)
  end
  if rewardInfo.type == QuestRewardType.RewardProp then
    item:ForceSetBindType(rewardInfo.bindType)
  end
  return item
end

function QuestStruct:GetRewardList()
  local list = {}
  for index, value in ipairs(self._rewardItemList) do
    if value.rewardItemBase == nil then
      local rewardItem = self:_GenerateRewardItem(value.rewardInfo)
      if rewardItem then
        value.rewardItemBase = rewardItem
      end
    end
    if value.rewardItemBase then
      table.insert(list, value.rewardItemBase)
    end
  end
  return list
end

function QuestStruct:GetRewardListNoExperience()
  local list = {}
  for index, value in ipairs(self._rewardItemList) do
    if value.rewardInfo.type ~= QuestRewardType.RewardExp then
      if value.rewardItemBase == nil then
        local rewardItem = self:_GenerateRewardItem(value.rewardInfo)
        if rewardItem then
          value.rewardItemBase = rewardItem
        end
      end
      if value.rewardItemBase then
        table.insert(list, value.rewardItemBase)
      end
    end
  end
  return list
end

function QuestStruct:DeleteAllQuestReward()
  self._rewardItemList = {}
  self._rewardId2RewardInfo = {}
end

function QuestStruct:GetAllQuestRewards()
  local allquestRewardItems = {}
  for rewardId, rewardInfo in pairs(self._rewardId2RewardInfo) do
    allquestRewardItems[rewardId] = rewardInfo.rewardItem
  end
  return allquestRewardItems
end

function QuestStruct:GetQuestImportantReward()
  local rewardItem
  local questRewards = self:GetAllQuestRewards()
  for id, rewardInfo in pairs(questRewards) do
    if rewardInfo.rewardInfo.important then
      if rewardInfo.rewardItemBase == nil then
        rewardInfo.rewardItemBase = self:_GenerateRewardItem(rewardInfo.rewardInfo)
      end
      rewardItem = rewardInfo.rewardItemBase
    end
  end
  return rewardItem
end

function QuestStruct:UpdateQuest(questData, canNotify, bIsInit)
  self.acceptTime = setdefault(questData.quest_accept_time, self.acceptTime)
  self.reward_time = setdefault(questData.reward_time, self.reward_time)
  self.complete_time = setdefault(questData.complete_time, self.complete_time)
  self.trackingObjectivesId = questData.marked_objective_id
  if self.state ~= QuestState.Completed and questData.quest_state == QuestState.Completed and questData.quest_objectives then
    for _, objectiveData in ipairs(questData.quest_objectives) do
      local objective = self._objectiveDict[objectiveData.quest_objective_id]
      if objective ~= nil and objective.bIsFinsih == false and objectiveData.has_completed then
        self._lastFinishObjectiveID = objectiveData.quest_objective_id
      end
    end
  end
  self:UpdateState(questData.quest_state, canNotify, bIsInit)
  if questData.quest_objectives then
    for _, objectiveData in ipairs(questData.quest_objectives) do
      local objective = self._objectiveDict[objectiveData.quest_objective_id]
      if objective ~= nil then
        objective:UpdateObjective(objectiveData, canNotify)
      end
    end
  else
    for _, objective in ipairs(self:GetAllQusetObjectives()) do
      objective:ResetObjective()
    end
  end
end

function QuestStruct:ResetQuest()
  self.acceptTime = 0
  for _, objective in ipairs(self:GetAllQusetObjectives()) do
    objective:ResetObjective()
  end
  self:UpdateState(QuestState.Locked)
end

function QuestStruct:GiveUpQuest()
  self.acceptTime = 0
  self:UpdateState(QuestState.Unaccepted, true)
  for _, objective in ipairs(self:GetAllQusetObjectives()) do
    objective:ResetObjective()
  end
end

function QuestStruct:UpdateQuestObjectiveTrack(objectId, bTracking)
  local objective = self._objectiveDict[objectId]
  if objective ~= nil then
    objective:UpdateTrack(bTracking)
  end
end

function QuestStruct:UpdateState(questState, canNotify, bIsInit)
  bIsInit = setdefault(bIsInit, false)
  if self.state == QuestState.Accepted and questState ~= QuestState.Accepted then
    Server.QuestServer:RemoveNotUnderwayQuestId(self.id)
  end
  local notifyExc = canNotify and self.state ~= questState or false
  if self.state ~= QuestState.Unread and self.state ~= QuestState.Unaccepted and (questState == QuestState.Unread or questState == QuestState.Unaccepted) and not bIsInit then
    if self.type == QuestType.SeasonQuest and self._seasonGroupID and self._seasonGroupID ~= 0 then
      Server.QuestServer:UpdateSeasonQuestReddotRecord(self._seasonGroupID, false)
    end
    if (self.type == QuestType.BossQuest or self.type == QuestType.SoldierQuest) and self._questLineId and self._questLineId ~= 0 and self._rebirthLineId and self._rebirthLineId ~= 0 then
      Server.QuestServer:UpdateRebirthChallengeReddotRecord(self._questLineId, false)
    end
    if self.type == QuestType.BossPrologueQuest and self._rebirthGroupId and self._rebirthGroupId ~= 0 then
      Server.QuestServer:UpdateRebirthPrerequestReddotRecord(self._rebirthGroupId, false)
    end
  end
  self.state = questState
  if self.state >= QuestState.Completed or self.state == QuestState.Paused then
    local postQusetState = self.state == QuestState.Completed and QuestState.Unread or QuestState.Unaccepted
    for _, postQuset in ipairs(self._postQuestList) do
      if postQuset.state < QuestState.Accepted and postQuset:IsPreQuestAllFinished() then
        postQuset:UpdateState(postQusetState, true, bIsInit)
      end
    end
    for _, multiPostQuset in ipairs(self._multiPostQuestList) do
      if multiPostQuset.state < QuestState.Accepted and multiPostQuset:IsPreQuestAllFinished() then
        multiPostQuset:UpdateState(postQusetState, true, bIsInit)
      end
    end
  end
  if self.state == QuestState.Accepted then
    Server.QuestServer:AddUnderwayQuestId(self.id)
  end
  if notifyExc then
    Server.QuestServer.Events.evtUpdateQuestState:Invoke(self.id)
  end
end

function QuestStruct:UpdateQuestLockState()
  if self.state < QuestState.Unaccepted and self:IsPreQuestAllFinished() then
    self:UpdateState(QuestState.Unaccepted, nil, true)
  end
end

function QuestStruct:GetQusetObjectiveById(objectiveId)
  return self._objectiveDict[objectiveId]
end

function QuestStruct:GetObjectIDList()
  local list = {}
  for key, value in pairs(self._objectiveDict) do
    table.insert(list, value.id)
  end
  return list
end

function QuestStruct:GetAllQusetObjectives()
  local list = {}
  for key, value in pairs(self._objectiveDict) do
    table.insert(list, value)
  end
  table.sort(list, function(quest1, quest2)
    return quest1.id < quest2.id
  end)
  return list
end

function QuestStruct:GetQusetObjectives()
  local unLockObjectives = {}
  for _, objective in ipairs(self:GetAllQusetObjectives()) do
    if objective.bUnLock == false then
      local preObjective = self._objectiveDict[objective.preObjectiveID]
      objective.bUnLock = preObjective and preObjective.bIsFinsih
    end
    if objective.bUnLock then
      table.insert(unLockObjectives, objective)
    end
  end
  table.sort(unLockObjectives, function(q1, q2)
    return q1.id < q2.id
  end)
  return unLockObjectives
end

function QuestStruct:GetQuestObjectivesById(objId)
  for _, objective in ipairs(self:GetAllQusetObjectives()) do
    if objective.id == objId then
      return objective
    end
  end
end

function QuestStruct:IsNeedShowUpdateTip()
  local need = true
  local objective = self._objectiveDict[self._lastFinishObjectiveID]
  if objective ~= nil then
    need = objective:IsNeedShowUpdateTip()
  end
  if not need then
    logwarning("QuestStruct:IsNeedShowUpdateTip _lastFinishObjectiveID = ", self._lastFinishObjectiveID)
  end
  return need
end

function QuestStruct:GetSubmitObjectives()
  local unLockObjectives = {}
  for _, objective in ipairs(self._submitObjectiveList) do
    if objective.bUnLock == false then
      local preObjective = self._objectiveDict[objective.preObjectiveID]
      objective.bUnLock = preObjective and preObjective.bIsFinsih
    end
    if objective.bUnLock then
      table.insert(unLockObjectives, objective)
    end
  end
  return unLockObjectives
end

function QuestStruct:AddPostQuests(questInfo)
  for index, value in ipairs(self._postQuestList) do
    if value.id == questInfo.id then
      return
    end
  end
  table.insert(self._postQuestList, questInfo)
  table.sort(self._postQuestList, function(quest1, quest2)
    return quest1.id < quest2.id
  end)
end

function QuestStruct:AddMultiPostQuest(questInfo)
  for index, value in ipairs(self._multiPostQuestList) do
    if value.id == questInfo.id then
      return
    end
  end
  table.insert(self._multiPostQuestList, questInfo)
end

function QuestStruct:DeletePostQuests()
  self._postQuestList = {}
end

function QuestStruct:IsConnectToPrevious()
  return self._isConnectPrevious
end

function QuestStruct:GetPostQuests()
  local openPostQuset = {}
  for _, questInfo in ipairs(self._postQuestList) do
    table.insert(openPostQuset, questInfo)
  end
  return openPostQuset
end

function QuestStruct:GetMultiPostQuests()
  local openPostQuset = {}
  for _, questInfo in ipairs(self._multiPostQuestList) do
    table.insert(openPostQuset, questInfo)
  end
  return openPostQuset
end

function QuestStruct:IsPostQuestsHasExistConnectPrevious()
  local isHasExist = false
  for index, value in ipairs(self._postQuestList) do
    if value:IsConnectToPrevious() then
      isHasExist = true
    end
  end
  return isHasExist
end

function QuestStruct:GetPostQuestLayer()
  local layer = 0
  local allPostQusets = self:GetPostQuests()
  if 1 < #allPostQusets then
    layer = layer + 1
  end
  for _, questInfo in ipairs(self:GetPostQuests()) do
    layer = layer + questInfo:GetPostQuestLayer()
  end
  return layer
end

function QuestStruct:SetQuestLine(questLineId)
  if questLineId ~= nil then
    self._questLineId = questLineId
    local allPostQusets = self:GetPostQuests()
    for _, questInfo in ipairs(allPostQusets) do
      questInfo:SetQuestLine(questLineId)
    end
  end
end

function QuestStruct:GetQuestLine()
  return self._questLineId
end

function QuestStruct:IsQuestNeedShow()
  local ret = false
  if self.type == QuestType.BossPrologueQuest then
    ret = Server.QuestServer:IsRebirthLineOpenById(self._rebirthLineId)
  elseif self.type == QuestType.BossQuest or self.type == QuestType.SoldierQuest then
    local lineInfo = Server.QuestServer:GetQuestLineInfoById(self._questLineId)
    if lineInfo then
      ret = Server.QuestServer:IsRebirthLineOpenById(self:GetRebirthlineId()) and lineInfo:IsLineNeedShow()
    else
      ret = false
    end
  elseif self.type == QuestType.SeasonQuest then
    local seasonLine = Server.QuestServer:GetSeasonLineData(self._seasonLineID)
    if seasonLine then
      ret = seasonLine:IsCurSeasonLine() and seasonLine:IsSeasonLineOpen()
    else
      ret = false
    end
  elseif self.type == QuestType.FateQuest then
    ret = Server.QuestServer:IsFactQuestById(self.id)
  else
    local lineInfo = Server.QuestServer:GetQuestLineInfoById(self._questLineId)
    if lineInfo then
      ret = lineInfo:IsLineNeedShow()
    else
      ret = false
    end
  end
  return ret
end

function QuestStruct:IsFinishSubmitObjectives()
  for _, objectiveInfo in pairs(self:GetSubmitObjectives()) do
    if not objectiveInfo.bIsFinsih then
      return false
    end
  end
  return true
end

function QuestStruct:HasTrackingObjections()
  local bTrackingQuset = false
  for _, objectiveInfo in pairs(self:GetAllQusetObjectives()) do
    bTrackingQuset = bTrackingQuset or not objectiveInfo.bIsFinsih and objectiveInfo.bShowTracking
  end
  return bTrackingQuset
end

function QuestStruct:IsPreQuest(questId)
  for _, preId in ipairs(self.preQuestIdList) do
    if preId == questId then
      return true
    end
  end
  return false
end

function QuestStruct:GetPreRewardTime()
  local rewardTime = 0
  for _, preId in ipairs(self.preQuestIdList) do
    local preQuset = Server.QuestServer:GetQuestInfoById(preId)
    if preQuset and rewardTime < preQuset.reward_time then
      rewardTime = preQuset.reward_time
    end
  end
  return rewardTime
end

function QuestStruct:IsPreQuestAllFinished()
  local ret = true
  for _, preId in ipairs(self.preQuestIdList) do
    local preQuset = Server.QuestServer:GetQuestInfoById(preId)
    if preQuset and preQuset.state < QuestState.Rewarded then
      ret = false
      break
    end
  end
  return ret
end

function QuestStruct:GetRemainToAcceptTime()
  local time = -1
  local preRewardTime = self:GetPreRewardTime()
  if 0 < preRewardTime and 0 < self.lockTime then
    local lockMinTime = self.lockTime * 60
    local delta = Facade.ClockManager:GetLocalTimestamp() - preRewardTime
    if lockMinTime > delta then
      time = lockMinTime - delta
    end
  end
  return time
end

function QuestStruct:SetSeasonInfo(lineId, stageId, groupId)
  self._seasonLineID = lineId
  self._seasonStageID = stageId
  self._seasonGroupID = groupId
end

function QuestStruct:GetRebirthlineId()
  local questlineStruct = Server.QuestServer:GetQuestLineInfoById(self._questLineId)
  if questlineStruct then
    return questlineStruct._rebirthID
  else
    return self._rebirthLineId
  end
end

return QuestStruct
