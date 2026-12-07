-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.QuestStruct.QuestCollectorStruct
-- Debug source: @QuestCollectorStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/QuestStruct/QuestCollectorStruct.lua
-- Native chunk: module_bytecode/000093_QuestCollectorStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local QuestCollectorStruct = class("QuestCollectorStruct", LuaObject)

function QuestCollectorStruct:Ctor()
  self.finishCount = 0
  self.autoTime = 0
  self.refreshRemaindCount = 0
  self.collectorDataList = {}
  self.alreadyRewardsList = {}
end

function QuestCollectorStruct:UpdateCollectorData(dataInfo)
  self.finishCount = dataInfo.finish_count
  self.autoTime = dataInfo.auto_refresh_stamp
  self.refreshRemaindCount = dataInfo.refresh_count
  self.collectorDataList = dataInfo.collections
  self.alreadyRewardsList = dataInfo.already_take_rewards
end

function QuestCollectorStruct:GetCollectorList()
  return self.collectorDataList
end

function QuestCollectorStruct:GetCollectorRewards(seasonId)
  local list = {}
  local CollectorRewards = Facade.TableManager:GetTable("CollectorRewards")
  for _, value in pairs(CollectorRewards) do
    if value.SeasonId == seasonId then
      table.insert(list, value)
    end
  end
  table.sort(list, function(a, b)
    return a.CollectorCount < b.CollectorCount
  end)
  return list
end

function QuestCollectorStruct:IsAlreadyReward(collectorRewardId)
  return table.contains(self.alreadyRewardsList, collectorRewardId)
end

function QuestCollectorStruct:GetAlreadyReward()
  return self.alreadyRewardsList
end

function QuestCollectorStruct:UpdateCollectorRewardInfo(list)
  self.alreadyRewardsList = list
end

function QuestCollectorStruct:GetAutoRefreshTimeDelta()
  local deltaTime = 0
  deltaTime = self.autoTime - Facade.ClockManager:GetLocalTimestamp()
  return deltaTime
end

function QuestCollectorStruct:GetCollectorProgress()
  local maxCompleteCount = 0
  local rewardsList = self:GetCollectorRewards(Server.QuestServer.curSeasonId)
  for _, value in ipairs(rewardsList) do
    if maxCompleteCount < value.CollectorCount then
      maxCompleteCount = value.CollectorCount
    end
  end
  return self.finishCount, maxCompleteCount
end

function QuestCollectorStruct:UpdateCollectorTaskLock(id, is_locked)
  local ret = false
  for index, value in ipairs(self.collectorDataList) do
    if value.id == id then
      if not value.is_locked and is_locked then
        ret = true
      end
      value.is_locked = is_locked
    end
  end
  Server.QuestServer.Events.evtSeasonCollectorLockRefresh:Invoke(id, ret)
end

function QuestCollectorStruct:IsAllTaskBeLocked()
  local ret = true
  for index, value in ipairs(self.collectorDataList) do
    if not value.is_locked then
      ret = false
    end
  end
  return ret
end

function QuestCollectorStruct:IsCanGainRewardExist()
  local ret = false
  local rewardsList = self:GetCollectorRewards(Server.QuestServer.curSeasonId)
  for _, value in ipairs(rewardsList) do
    if self.finishCount >= value.CollectorCount and not self:IsAlreadyReward(value.CollectorRewardId) then
      ret = true
    end
  end
  local tipsRecordServer = Server.TipsRecordServer
  local bHaveChecked = tipsRecordServer:GetBoolean(tipsRecordServer.keys.QuestCollectorChecked)
  if self.refreshRemaindCount > 0 and not bHaveChecked then
    ret = true
  end
  return ret
end

return QuestCollectorStruct
