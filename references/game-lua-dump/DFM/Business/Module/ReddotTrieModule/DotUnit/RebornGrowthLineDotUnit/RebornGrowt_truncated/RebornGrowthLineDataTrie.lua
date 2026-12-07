-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.RebornGrowthLineDotUnit.RebornGrowt<truncated>
-- Debug sources: @RebornGrowthLineDataTrie.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RebornGrowt_truncated = {}

-- Original source @RebornGrowthLineDataTrie.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.RebornGrowthLineDotUnit.RebornGrowt<truncated>][string:InitTrie]
RebornGrowt_truncated.InitTrie = function(self)
  self:GenerateSubTrie(RebornGrowthLineManifest)
end

-- Original source @RebornGrowthLineDataTrie.lua, lines 17-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.RebornGrowthLineDotUnit.RebornGrowt<truncated>][string:CheckReward]
RebornGrowt_truncated.CheckReward = function(id)
  local notReceivedLevels = Server.RebornGrowthLineServer:GetAwardNotReceivedLevels()
  if notReceivedLevels and 0 < #notReceivedLevels then
    return true
  end
  return false
end

-- Original source @RebornGrowthLineDataTrie.lua, lines 26-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.RebornGrowthLineDotUnit.RebornGrowt<truncated>][string:CheckQuestPrerequest]
RebornGrowt_truncated.CheckQuestPrerequest = function(id)
  local questLine = Server.RebornGrowthLineServer:FetchRebornQuestLine()
  for k, v in pairs(questLine and questLine:GetSortedPrerequestGroup() or {}) do
    if Server.QuestServer:GetNotifyQuestRebirthPrerequest(v) then
      return true
    end
  end
  return false
end

-- Original source @RebornGrowthLineDataTrie.lua, lines 37-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.RebornGrowthLineDotUnit.RebornGrowt<truncated>][string:CheckQuestChallenge]
RebornGrowt_truncated.CheckQuestChallenge = function(id)
  local questLine = Server.RebornGrowthLineServer:FetchRebornQuestLine()
  if questLine then
    local bossReddot, soldierReddot
    local bossQuestLine = Server.QuestServer:GetQuestLineInfoById(questLine.bossQuestlineId)
    if bossQuestLine then
      bossReddot = Server.QuestServer:GetNotifyQuestRebirthChallenge(bossQuestLine, questLine, true)
    else
      logerror("RebornGrowthLineDataTrie.CheckQuestChallenge, bossQuestLine is nil!!!", questLine.bossQuestlineId)
    end
    local soldierQuestLine = Server.QuestServer:GetQuestLineInfoById(questLine.minionQuestlineId)
    if soldierQuestLine then
      soldierReddot = Server.QuestServer:GetNotifyQuestRebirthChallenge(soldierQuestLine)
    else
      logerror("RebornGrowthLineDataTrie.CheckQuestChallenge, soldierQuestLine is nil!!!", questLine.minionQuestlineId)
    end
    if bossReddot or soldierReddot then
      return true
    end
  else
    logerror("RebornGrowthLineDataTrie.CheckQuestChallenge, questLine is nil!!!")
  end
  return false
end

-- Original source @RebornGrowthLineDataTrie.lua, lines 64-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.RebornGrowthLineDotUnit.RebornGrowt<truncated>][string:CheckQuestWeekly]
RebornGrowt_truncated.CheckQuestWeekly = function(id)
  local questLine = Server.RebornGrowthLineServer:FetchRebornQuestLine()
  local bossReddot = Server.QuestServer:GetNotifyQuestRebirthWeekly(questLine, true)
  local soldierReddot = Server.QuestServer:GetNotifyQuestRebirthWeekly(questLine, false)
  if bossReddot or soldierReddot then
    return true
  end
  return false
end

return RebornGrowt_truncated
