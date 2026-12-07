-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.QuestStruct.QuestRebirthLineStruct
-- Debug source: @QuestRebirthLineStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/QuestStruct/QuestRebirthLineStruct.lua
-- Native chunk: module_bytecode/000098_QuestRebirthLineStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local QuestRebirthLineStruct = class("QuestRebirthLineStruct", LuaObject)

function QuestRebirthLineStruct:Ctor(lineCfg)
  self:InitRebirthLine(lineCfg)
end

function QuestRebirthLineStruct:InitRebirthLine(lineCfg)
  self.rebirthLineId = lineCfg.LineID
  self.name = lineCfg.Name
  self.desc = lineCfg.Desc
  self.startTime = lineCfg.StartTime
  self.endTime = lineCfg.EndTime
  self.bossQuestlineId = lineCfg.BossQuestLineID
  self.minionQuestlineId = lineCfg.SoldierQuestLineID
  self.table_prerequestGroup = {}
  for _, groupId in pairs(lineCfg.PrologueQuestGroupID) do
    local groupCfg = Facade.TableManager:GetRowByKey("RebirthPrerequestGroup", tostring(groupId))
    if groupCfg then
      self:InitPrerequestGroup(groupCfg)
    end
  end
  self.unlockRewardPoint = lineCfg.FinalQuestUnlockParam1
  self.weeklyActivityId = lineCfg.WeeklyActivityID
  self.experienceUpLimit = lineCfg.WeeklyQuestExpLimit
  self.textRowId = lineCfg.TextRowId
  local textCfg = Facade.TableManager:GetRowByKey("RebirthTextConfig", tostring(lineCfg.TextRowId))
  self:InitTextConfig(textCfg)
  self.weeklyBgPathBoss = lineCfg.WeeklyBgPathBoss
  self.weeklyBgPathSoldier = lineCfg.WeeklyBgPathSoldier
  self.bossFinalQuestId = lineCfg.BossFinalQuestId
  self.minionFinalQuestId = lineCfg.SoldierFinalQuestId
  self.unlockGrowthLevel = lineCfg.GrowthLevel
  self._bIsUnlock = false
  self._weeklyActivityInfo = nil
  self._bIsBonusBgmUnlock = false
  self._bNeedForceUpdate = false
end

function QuestRebirthLineStruct:InitPrerequestGroup(groupCfg)
  self.table_prerequestGroup[groupCfg.GroupId] = {
    groupId = groupCfg.GroupId,
    name = groupCfg.Name,
    desc = groupCfg.Desc,
    order = groupCfg.Sequence,
    orderText = groupCfg.SequenceStr,
    bgPath = groupCfg.GroupType,
    questArr = groupCfg.QuestIdArr,
    rewardPoint = groupCfg.GroupStarCount
  }
end

function QuestRebirthLineStruct:InitTextConfig(textCfg)
  if textCfg == nil then
    return
  end
  self.textModeName = textCfg.Name
  self.textBossName = textCfg.BossName
  self.textBossCodeName = textCfg.BossCodeName
  self.textPrerequestQuestName = textCfg.PrologueQuestName
  self.textPrerequestQuestDesc = textCfg.PrologueQuestDesc
  self.textWeeklyName = textCfg.WeeklyName
  self.textBossWeekly = textCfg.BossWeekly
  self.textMinionWeekly = textCfg.SoldierWeekly
  self.textChallengeName = textCfg.ChallengeName
  self.textBossChallenge = textCfg.BossChallenge
  self.textMinionChallenge = textCfg.SoldierChallenge
  self.textExperienceName = textCfg.ExperienceName
  self.textTagChallenge = textCfg.TagChallenge
  self.textTagWeekly = textCfg.TagWeekly
  self.textTagPrerequest = textCfg.TagPrerequest
end

function QuestRebirthLineStruct:IsRebirthLineOpen()
  local now = Facade.ClockManager:GetLocalTimestamp()
  if self.startTime and self.startTime ~= "" and self.endTime and self.endTime ~= "" then
    local start_date = self:StringToTimeStamp(self.startTime)
    local end_date = self:StringToTimeStamp(self.endTime)
    return start_date ~= nil and start_date ~= 0 and now >= start_date and end_date ~= nil and end_date ~= 0 and now <= end_date
  end
  logerror("[QuestRebirthLineStruct] Invalid Start End time for rebirthline", self.rebirthLineId)
end

function QuestRebirthLineStruct:StringToTimeStamp(timeString)
  local isSuccess, timeStamp = TimeUtil.GetTimeStampFromString(timeString)
  return timeStamp
end

function QuestRebirthLineStruct:UpdateRebirthlineData(bIsUnlock)
  self._bIsUnlock = bIsUnlock
end

function QuestRebirthLineStruct:SetQuestRebirthData(fCallback)
  for id, groupInfo in pairs(self.table_prerequestGroup) do
    for key, value in pairs(groupInfo.questArr) do
      fCallback(value, groupInfo.groupId)
    end
  end
end

function QuestRebirthLineStruct:GetSortedPrerequestGroup()
  local resGroups = self.table_prerequestGroup
  local res = {}
  for key, value in pairs(resGroups) do
    table.insert(res, value)
  end
  table.sort(res, function(a, b)
    return a.order < b.order
  end)
  return res
end

function QuestRebirthLineStruct:GetGroupInfoById(groupId)
  return self.table_prerequestGroup[groupId]
end

function QuestRebirthLineStruct:IsGroupComplete(groupId)
  local groupInfo = self:GetGroupInfoById(groupId)
  if groupInfo then
    return Server.QuestServer:IsQuestRewarded(groupInfo.questArr)
  end
end

function QuestRebirthLineStruct:CalFinishedQuestByGroupId(groupId)
  local groupInfo = self:GetGroupInfoById(groupId)
  if groupInfo == nil then
    return
  end
  local num = 0
  for index, value in ipairs(groupInfo.questArr) do
    local questInfo = Server.QuestServer:GetQuestInfoById(value)
    if questInfo and questInfo.state >= QuestState.Rewarded then
      num = num + 1
    end
  end
  return num
end

function QuestRebirthLineStruct:CalTotalQuestByGroupId(groupId)
  local groupInfo = self:GetGroupInfoById(groupId)
  if groupInfo then
    return #groupInfo.questArr
  end
end

function QuestRebirthLineStruct:CalGainedPrerequestPoint()
  local points = 0
  for id, groupInfo in pairs(self.table_prerequestGroup) do
    if self:IsGroupComplete(id) then
      points = points + groupInfo.rewardPoint
    end
  end
  return points
end

function QuestRebirthLineStruct:IsPrerequestFinished()
  if self._bIsUnlock == true then
    return true
  end
  local gainedPoint = self:CalGainedPrerequestPoint()
  return gainedPoint >= self.unlockRewardPoint
end

function QuestRebirthLineStruct:GetBossProgress()
  return Module.Quest:CalCompletedQuestByQuestlineId(self.bossQuestlineId)
end

function QuestRebirthLineStruct:GetBossProgressTotal()
  local questline = Server.QuestServer:GetQuestLineInfoById(self.bossQuestlineId)
  if questline then
    return questline:GetTotalQuestNum()
  else
    logerror("Boss Questline invalid")
    return
  end
end

function QuestRebirthLineStruct:GetMinionProgress()
  return Module.Quest:CalCompletedQuestByQuestlineId(self.minionQuestlineId)
end

function QuestRebirthLineStruct:GetMinionProgressTotal()
  local questline = Server.QuestServer:GetQuestLineInfoById(self.minionQuestlineId)
  if questline then
    return questline:GetTotalQuestNum()
  else
    logerror("Minion Questline invalid")
    return
  end
end

function QuestRebirthLineStruct:GetBossWeeklyProgress()
  local taskList = self:GetWeeklyQuestsByType(true)
  local res = 0
  if taskList then
    for key, value in pairs(taskList) do
      if value.state == ActivityTaskState.ActivityTaskStateRewarded then
        res = res + 1
      end
    end
  end
  return res
end

function QuestRebirthLineStruct:GetBossWeeklyTotal()
  return 3
end

function QuestRebirthLineStruct:GetMinionWeeklyProgress()
  local taskList = self:GetWeeklyQuestsByType(false)
  local res = 0
  if taskList then
    for key, value in pairs(taskList) do
      if value.state == ActivityTaskState.ActivityTaskStateRewarded then
        res = res + 1
      end
    end
  end
  return res
end

function QuestRebirthLineStruct:GetMinionWeeklyTotal()
  return 3
end

function QuestRebirthLineStruct:IsWeeklyExperUpLimitReached()
  local activityInfo = self:GetWeeklyActivityInfo()
  if activityInfo == nil then
    logerror("[QuestRebirthLineStruct] IsWeeklyExperUpLimitReached Invalid ActivityInfo", self.weeklyActivityId)
    return
  end
  return activityInfo.play_boss_weekly_info.current_exp >= activityInfo.play_boss_weekly_info.max_exp
end

function QuestRebirthLineStruct:GetWeeklyQuestsByType(bIsBoss)
  local res = {}
  local activityInfo = self:GetWeeklyActivityInfo()
  if activityInfo == nil then
    logerror("[QuestRebirthLineStruct] GetWeeklyQuestsByType Invalid ActivityInfo", self.weeklyActivityId)
    return res
  end
  local type
  if bIsBoss then
    type = PlayBossWeeklySlotType.PlayBossWeeklySlotTypeBoss
  else
    type = PlayBossWeeklySlotType.PlayBossWeeklySlotTypeFollower
  end
  local slotList = {}
  for key, value in pairs(activityInfo.play_boss_weekly_info.type_infos) do
    if value.type == type then
      slotList = value.slots
    end
  end
  local slotSet = {}
  for _, slot in pairs(slotList) do
    slotSet[slot] = true
  end
  for key, value in pairs(activityInfo.task_info) do
    if slotSet[value.task_slot] and slotSet[value.task_slot] == true then
      value._rebirthlineId = self.rebirthLineId
      table.insert(res, value)
    end
  end
  table.sort(res, function(a, b)
    return a.task_slot < b.task_slot
  end)
  return res
end

function QuestRebirthLineStruct:GetRefreshCountByType(bIsBoss)
  local activityInfo = self:GetWeeklyActivityInfo()
  if activityInfo == nil then
    logerror("[QuestRebirthLineStruct] GetRefreshCountByType Invalid ActivityInfo", self.weeklyActivityId)
    return 0
  end
  local type
  if bIsBoss then
    type = PlayBossWeeklySlotType.PlayBossWeeklySlotTypeBoss
  else
    type = PlayBossWeeklySlotType.PlayBossWeeklySlotTypeFollower
  end
  for key, value in pairs(activityInfo.play_boss_weekly_info.type_infos) do
    if value.type == type then
      return value.refresh_time
    end
  end
  logerror("[QuestRebirthLineStruct] GetRefreshCountByType no matching type info")
end

function QuestRebirthLineStruct:GetWeeklyActivityInfo()
  self._weeklyActivityInfo = Server.ActivityServer:GetActivityInfoByActivityID(self.weeklyActivityId)
  if self._weeklyActivityInfo == nil then
    logerror("[QuestRebirthLineStruct] GetWeeklyActivityInfo Invalid ActivityInfo", self.weeklyActivityId)
    return
  end
  return self._weeklyActivityInfo
end

function QuestRebirthLineStruct:IsBonusBgmUnlocked()
  if self._bIsBonusBgmUnlock == true then
    return true
  end
  local bQuestFinished = Server.QuestServer:IsQuestRewarded({
    self.bossFinalQuestId,
    self.minionFinalQuestId
  })
  local bGrowthLevel = Server.RebornGrowthLineServer:GetBossLevelById(self._rebirthlineId) >= self.unlockGrowthLevel
  if bGrowthLevel and bQuestFinished then
    self._bIsBonusBgmUnlock = true
  end
  return self._bIsBonusBgmUnlock
end

return QuestRebirthLineStruct
