-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.QuestStruct.QuestFactStruct
-- Debug source: @QuestFactStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/QuestStruct/QuestFactStruct.lua
-- Native chunk: module_bytecode/000095_QuestFactStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local QuestFactStruct = class("QuestFactStruct", LuaObject)

function QuestFactStruct:Ctor()
  self.factQuestInfo = {}
  self.questIds = {}
  self.cacheUnlock = {}
end

function QuestFactStruct:InitFact()
  self.factQuestInfo = {}
  self.questIds = {}
  local FateQuestTable = Facade.TableManager:GetTable("FateQuest")
  for key, value in pairs(FateQuestTable) do
    if value.SeasonId == Server.QuestServer.curSeasonId then
      table.insert(self.factQuestInfo, value)
      table.insert(self.questIds, value.Quest)
    end
  end
  table.sort(self.factQuestInfo, function(a, b)
    return a.FateQuestSequence < b.FateQuestSequence
  end)
end

function QuestFactStruct:CalFactCacheUnlock()
  local factUnlockList = Server.TipsRecordServer:GetArray(Server.TipsRecordServer.keys.QuestFactUnlock, 1)
  factUnlockList = factUnlockList or {}
  for index, value in ipairs(self.factQuestInfo) do
    if self:GetRemainToAcceptTime(value.FateQuestId) < 0 then
      if not table.contains(factUnlockList, tostring(value.FateQuestId)) then
        table.insert(factUnlockList, tostring(value.FateQuestId))
        table.insert(self.cacheUnlock, value.FateQuestId)
      end
    else
      table.removeByFunc(factUnlockList, function(v)
        return v == tostring(value.FateQuestId)
      end)
    end
  end
  Server.TipsRecordServer:SetArray(Server.TipsRecordServer.keys.QuestFactUnlock, factUnlockList)
end

function QuestFactStruct:GetFactCacheUnlock()
  return self.cacheUnlock
end

function QuestFactStruct:ResetFactCacheUnlock()
  self.cacheUnlock = {}
end

function QuestFactStruct:GetRemainToAcceptTime(factId)
  local time = -1
  local cfg = Facade.TableManager:GetRowByKey("FateQuest", tostring(factId))
  local preRewardTime = Server.QuestServer:GetCurrentSeasonStartTime()
  local unlockTime = cfg.FateQuestUnlockTime
  if 0 < preRewardTime and 0 < unlockTime then
    local lockMinTime = unlockTime * 60
    local delta = Facade.ClockManager:GetLocalTimestamp() - preRewardTime
    if lockMinTime > delta then
      time = lockMinTime - delta
    end
  end
  return time
end

function QuestFactStruct:GetQuestIdByFactId(factId)
  local questId = 0
  for index, value in ipairs(self.factQuestInfo) do
    if value.FateQuestId == factId then
      questId = value.Quest
      break
    end
  end
  return questId
end

function QuestFactStruct:GetFactQuestIDByQuestID(questId)
  local factId = 0
  for index, value in ipairs(self.factQuestInfo) do
    if value.Quest == questId then
      factId = value.FateQuestId
      break
    end
  end
  return factId
end

function QuestFactStruct:GetFactProgress()
  local count = 0
  local name = ""
  local selectIndex
  for index, value in ipairs(self.factQuestInfo) do
    local questInfo = Server.QuestServer:GetQuestInfoById(value.Quest)
    if questInfo and questInfo.state >= QuestState.Rewarded then
      count = count + 1
    end
    if questInfo and questInfo.state < QuestState.Rewarded and questInfo.state >= QuestState.Accepted then
      name = questInfo.name
      selectIndex = index
    end
  end
  return count, #self.factQuestInfo, name, selectIndex
end

function QuestFactStruct:IsHasFactUnderWay()
  local ret = false
  for index, value in ipairs(self.questIds) do
    local questInfo = Server.QuestServer:GetQuestInfoById(value)
    if questInfo and questInfo.state >= QuestState.Accepted and questInfo.state < QuestState.Rewarded then
      ret = true
      break
    end
  end
  return ret
end

function QuestFactStruct:IsHasUnLockFactQuest()
  local factUnlockList = Server.TipsRecordServer:GetArray(Server.TipsRecordServer.keys.QuestFactUnlock, 1)
  factUnlockList = factUnlockList or {}
  local newUnlock = {}
  local FateQuestTable = Facade.TableManager:GetTable("FateQuest")
  for key, value in pairs(FateQuestTable) do
    if value.SeasonId == Server.QuestServer.curSeasonId then
      local preRewardTime = Server.QuestServer:GetCurrentSeasonStartTime()
      local unlockTime = value.FateQuestUnlockTime
      local time = -1
      if 0 < preRewardTime then
        local lockMinTime = unlockTime * 60
        local delta = Facade.ClockManager:GetLocalTimestamp() - preRewardTime
        if lockMinTime > delta then
          time = lockMinTime - delta
        end
      end
      if time <= 0 and not table.contains(factUnlockList, tostring(value.FateQuestId)) then
        table.insert(newUnlock, value.FateQuestId)
      end
    end
  end
  if 0 < #newUnlock then
    return true
  end
  return false
end

function QuestFactStruct:IsCanGainRewardExist()
  local ret = false
  for index, value in ipairs(self.questIds) do
    local questInfo = Server.QuestServer:GetQuestInfoById(value)
    if questInfo and questInfo.state == QuestState.Completed or self:IsHasUnLockFactQuest() then
      ret = true
      break
    end
  end
  return ret
end

return QuestFactStruct
