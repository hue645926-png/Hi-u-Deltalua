-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReputationModule.Data.BasicDataViewModel
-- Debug sources: @BasicDataViewModel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BasicDataViewModel = {}

-- Original source @BasicDataViewModel.lua, lines 10-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReputationModule.Data.BasicDataViewModel][string:Ctor]
BasicDataViewModel.Ctor = function(self)
  self.mBasicData = {}
  self.mRatingConfigData = {}
  self.mRewardConfigData = {}
  self.mRatingTargetData = {}
  self:AddLuaEvent(Server.ReputationServer.Events.evtBasicDataReqSucceed, self.OnBasicDataReqSucceed, self)
  self:AddLuaEvent(Server.ReputationServer.Events.evtRatingDataReqSucceed, self.OnRatingDataReqSucceed, self)
end

-- Original source @BasicDataViewModel.lua, lines 21-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReputationModule.Data.BasicDataViewModel][string:OnBasicDataReqSucceed]
BasicDataViewModel.OnBasicDataReqSucceed = function(self, newData)
  self.mBasicData = newData
  Module.Reputation.Config.Events.evtReputationBasicDataGet:Invoke()
end

-- Original source @BasicDataViewModel.lua, lines 27-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReputationModule.Data.BasicDataViewModel][string:OnRatingDataReqSucceed]
BasicDataViewModel.OnRatingDataReqSucceed = function(self, reputationData, rewardData)
  self.mRatingConfigData = reputationData
  self.mRewardConfigData = rewardData
  Module.Reputation.Config.Events.evtRatingDataReqSucceed:Invoke()
end

-- Original source @BasicDataViewModel.lua, lines 37-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReputationModule.Data.BasicDataViewModel][string:GetScoreProgressList]
BasicDataViewModel.GetScoreProgressList = function(self)
  return self:ScoreProgressDataFilter()
end

-- Original source @BasicDataViewModel.lua, lines 42-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReputationModule.Data.BasicDataViewModel][string:GetCurScoreAndLimit]
BasicDataViewModel.GetCurScoreAndLimit = function(self)
  local score, limitScore = self.mBasicData.score, self.mBasicData.scoreLimit
  if score and limitScore then
    return score, limitScore
  end
  return 0, 0
end

-- Original source @BasicDataViewModel.lua, lines 52-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReputationModule.Data.BasicDataViewModel][string:GetDailyScoreAndLimit]
BasicDataViewModel.GetDailyScoreAndLimit = function(self)
  local dailyScore, limitScore = self.mBasicData.dailyScore, self.mBasicData.dailyScoreLimit
  if dailyScore and limitScore then
    return dailyScore, limitScore
  end
  return 0, 10
end

-- Original source @BasicDataViewModel.lua, lines 62-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReputationModule.Data.BasicDataViewModel][string:GetRewardScoreProgressList]
BasicDataViewModel.GetRewardScoreProgressList = function(self)
  return self:RewardProgressDataFilter()
end

-- Original source @BasicDataViewModel.lua, lines 67-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReputationModule.Data.BasicDataViewModel][string:GetRewardItemDetailList]
BasicDataViewModel.GetRewardItemDetailList = function(self)
  return self:RewardItemDetailDataFilter()
end

-- Original source @BasicDataViewModel.lua, lines 72-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReputationModule.Data.BasicDataViewModel][string:GetCurRewardAndLimit]
BasicDataViewModel.GetCurRewardAndLimit = function(self)
  local rewardScore, rewardScoreLimit = self.mBasicData.rewardScore, self.mBasicData.rewardScoreLimit
  if rewardScore and rewardScoreLimit then
    return rewardScore, rewardScoreLimit
  end
  return 82, 100
end

-- Original source @BasicDataViewModel.lua, lines 82-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReputationModule.Data.BasicDataViewModel][string:GetDailyRewardScoreAndLimit]
BasicDataViewModel.GetDailyRewardScoreAndLimit = function(self)
  local dailyRewardScore, dailyRewardScoreLimit = self.mBasicData.dailyRewardScore, self.mBasicData.dailyRewardScoreLimit
  if dailyRewardScore and dailyRewardScoreLimit then
    return dailyRewardScore, dailyRewardScoreLimit
  end
  return 0, 10
end

-- Original source @BasicDataViewModel.lua, lines 92-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReputationModule.Data.BasicDataViewModel][string:RewardListIsUnlock]
BasicDataViewModel.RewardListIsUnlock = function(self)
  return self:GetCurScoreLevel() == self:GetRewardUnlockLevel()
end

-- Original source @BasicDataViewModel.lua, lines 97-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReputationModule.Data.BasicDataViewModel][string:GetAllRatingData]
BasicDataViewModel.GetAllRatingData = function(self)
  if self.mRatingTargetData == nil or #self.mRatingTargetData == 0 then
    for _, value in ipairs(self.mRatingConfigData) do
      local tmpValue = {
        levelIcon = value.resourcePath,
        reputationName = value.reputationName,
        scoreDesc = value.upText,
        level = value.level,
        descriptionFirst = value.descriptionFirst,
        descriptionScond = value.descriptionScond
      }
      if value.level ~= self:GetRewardUnlockLevel() then
        table.insert(self.mRatingTargetData, tmpValue)
      end
    end
    for _, value in ipairs(self.mRewardConfigData) do
      local tmpValue = {
        level = 5,
        levelIcon = value.resourcePath,
        reputationName = value.starName,
        scoreDesc = value.upText,
        rewardLevel = value.starLevel,
        descriptionFirst = value.descriptionFirst,
        descriptionScond = value.descriptionScond
      }
      table.insert(self.mRatingTargetData, tmpValue)
    end
    return self.mRatingTargetData
  end
  return self.mRatingTargetData
end

-- Original source @BasicDataViewModel.lua, lines 136-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReputationModule.Data.BasicDataViewModel][string:GetCurRatingData]
BasicDataViewModel.GetCurRatingData = function(self)
  local scoreLevel = self.mBasicData.level or 1
  local rewardLevel = self.mBasicData.rewardLevel or 0
  local actutalLevel = 0 < rewardLevel and scoreLevel + rewardLevel - 1 or scoreLevel + rewardLevel
  actutalLevel = actutalLevel or 1
  if actutalLevel then
    local dataList = self:GetAllRatingData()
    local singleData = {}
    singleData.itemTitle = dataList[actutalLevel].reputationName or "信誉较低"
    singleData.itemDescFirst = dataList[actutalLevel].descriptionFirst
    singleData.itemDescSecond = dataList[actutalLevel].descriptionScond
    return singleData
  end
  local singleData = {}
  singleData.itemTitle = "信誉较低"
  singleData.itemDescFirst = "无法参与烽火地带排位赛与全面战场积分赛。"
  singleData.itemDescSecond = "请避免消极的对局行为，恢复信誉等级解除限制！"
  return singleData
end

-- Original source @BasicDataViewModel.lua, lines 165-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReputationModule.Data.BasicDataViewModel][string:GetRewardUnlockLevel]
BasicDataViewModel.GetRewardUnlockLevel = function(self)
  if #self.mRatingConfigData > 0 then
    return #self.mRatingConfigData
  end
  return 5
end

-- Original source @BasicDataViewModel.lua, lines 173-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReputationModule.Data.BasicDataViewModel][string:GetCurScoreLevel]
BasicDataViewModel.GetCurScoreLevel = function(self)
  return self.mBasicData.level or 0
end

-- Original source @BasicDataViewModel.lua, lines 177-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReputationModule.Data.BasicDataViewModel][string:GetCurRewardLevel]
BasicDataViewModel.GetCurRewardLevel = function(self)
  return self.mBasicData.rewardLevel or 0
end

-- Original source @BasicDataViewModel.lua, lines 184-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReputationModule.Data.BasicDataViewModel][string:IsActiveByRatingData]
BasicDataViewModel.IsActiveByRatingData = function(self, singleRatingData)
  if not singleRatingData then
    return false
  end
  return false
end

-- Original source @BasicDataViewModel.lua, lines 192-227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReputationModule.Data.BasicDataViewModel][string:RewardProgressDataFilter]
BasicDataViewModel.RewardProgressDataFilter = function(self)
  local scoreEdges = {
    {0, 24},
    {25, 49},
    {50, 74},
    {75, 99},
    {100, 100}
  }
  local constListCount = 5
  if self.mRewardConfigData and #self.mRewardConfigData == constListCount then
    scoreEdges = {}
    for i = 1, constListCount do
      local lowerBound = self.mRewardConfigData[i].lowerBound
      local upperBound = self.mRewardConfigData[i].upperBound
      local element = {lowerBound, upperBound}
      table.insert(scoreEdges, element)
    end
  end
  local testScore = self.mBasicData.rewardScore or 0
  local curScrore = testScore
  local targetList = {}
  for _, value in ipairs(scoreEdges) do
    local lowEdge, highEdge = value[1], value[2]
    if curScrore >= highEdge then
      table.insert(targetList, 1.0)
    elseif curScrore < lowEdge then
      table.insert(targetList, 0.0)
    elseif curScrore and lowEdge and highEdge then
      table.insert(targetList, (curScrore - lowEdge) / (highEdge - lowEdge))
    else
      table.insert(targetList, 0.0)
    end
  end
  return targetList
end

-- Original source @BasicDataViewModel.lua, lines 229-265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReputationModule.Data.BasicDataViewModel][string:ScoreProgressDataFilter]
BasicDataViewModel.ScoreProgressDataFilter = function(self)
  local scoreEdges = {
    {0, 59},
    {60, 74},
    {75, 89},
    {90, 99},
    {100, 100}
  }
  local constListCount = 5
  if self.mRatingConfigData and #self.mRatingConfigData == constListCount then
    scoreEdges = {}
    for i = 1, constListCount do
      local lowerBound = self.mRatingConfigData[i].lowerBound
      local upperBound = self.mRatingConfigData[i].upperBound
      local element = {lowerBound, upperBound}
      table.insert(scoreEdges, element)
    end
  end
  local testScore = self.mBasicData.score or 0
  local curScrore = testScore
  local targetList = {}
  for _, value in ipairs(scoreEdges) do
    local lowEdge, highEdge = value[1], value[2]
    if curScrore >= highEdge then
      table.insert(targetList, 1.0)
    elseif curScrore < lowEdge then
      table.insert(targetList, 0.0)
    elseif curScrore and lowEdge and highEdge then
      table.insert(targetList, (curScrore - lowEdge) / (highEdge - lowEdge))
    else
      table.insert(targetList, 0.0)
    end
  end
  return targetList
end

-- Original source @BasicDataViewModel.lua, lines 267-314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReputationModule.Data.BasicDataViewModel][string:RewardItemDetailDataFilter]
BasicDataViewModel.RewardItemDetailDataFilter = function(self)
  local curRewardLevel = self.mBasicData.rewardLevel or 0
  local targetList = {}
  local constListCount = 5
  local count = 0
  for i = 1, constListCount do
    count = count + 1
    local itemDict = {}
    local element = self.mRewardConfigData[i]
    if element then
      itemDict = {
        itemId = element.rewardPropID,
        itemNum = 1,
        itemUnlockState = curRewardLevel >= element.starLevel,
        itemAcquireState = false,
        itemScore = element.lowerBound
      }
    else
      itemDict = {
        itemId = "13140000021",
        itemNum = 2,
        itemUnlockState = true,
        itemAcquireState = true,
        itemScore = 50
      }
    end
    table.insert(targetList, itemDict)
    if count == constListCount then
      local extraItemDict = {}
      deepcopy(extraItemDict, itemDict)
      if element then
        extraItemDict.itemId = element.rewardPropID2 or extraItemDict.itemId
      end
      table.insert(targetList, extraItemDict)
    end
  end
  return targetList
end

return BasicDataViewModel
