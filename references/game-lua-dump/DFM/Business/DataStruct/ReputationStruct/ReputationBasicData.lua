-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.ReputationStruct.ReputationBasicData
-- Debug source: @ReputationBasicData.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/ReputationStruct/ReputationBasicData.lua
-- Native chunk: module_bytecode/000102_ReputationBasicData.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local ReputationBasicData = class("ReputationBasicData", LuaObject)
local ReputationParam = Facade.TableManager:GetTable("Reputation")
local ReputationStar = Facade.TableManager:GetTable("ReputationStar")

function ReputationBasicData:Ctor()
  self._basicDataStruct = {}
  self._historyDataStruct = {}
  self._ratingStruct = {}
  self.mReputationDataTable = {}
end

function ReputationBasicData:InitReputationBasicData(resData)
  self._basicDataStruct = {
    score = resData.score,
    scoreLimit = resData.score_limit,
    dailyScore = resData.daily_award_score,
    dailyScoreLimit = resData.award_score_limit,
    level = resData.level,
    rewardScore = resData.star_score,
    rewardScoreLimit = resData.star_score_limit,
    dailyRewardScore = resData.daily_award_star_score,
    dailyRewardScoreLimit = resData.award_star_score_limit,
    rewardLevel = resData.star_level,
    rewardBP = resData.star_level_award_bp
  }
end

function ReputationBasicData:InitHistoryData(resData)
  self._historyDataStruct = {
    historyRecord = resData.reputation_history_record,
    rewardHistoryRecord = resData.reputation_star_history_record
  }
end

function ReputationBasicData:InitRatingData()
end

function ReputationBasicData:ReadReputationDataTable()
  local readData = {}
  if ReputationParam then
    for _, rowData in ipairs(ReputationParam) do
      local curRowData = {
        level = rowData.Level,
        reputationName = rowData.ReputationName,
        lowerBound = rowData.LowerBound,
        upperBound = rowData.UpperBound,
        isMatchLimit = rowData.IsMatchLimit,
        isTeamLimit = rowData.IsTeamLimit,
        resourcePath = rowData.ResourcePath,
        descriptionFirst = rowData.DescriptionFirst,
        descriptionScond = rowData.DescriptionSecond,
        upText = rowData.UpText
      }
      table.insert(readData, curRowData)
    end
  end
  return readData
end

function ReputationBasicData:ReadReputationStarDataTable()
  local readData = {}
  if ReputationStar then
    for _, rowData in ipairs(ReputationStar) do
      local curRowData = {
        starLevel = rowData.StarLevel,
        starName = rowData.StarName,
        lowerBound = rowData.LowerBound,
        upperBound = rowData.UpperBound,
        rewardPropID = rowData.RewardPropID,
        rewardPropID2 = rowData.RewardPropID2,
        rewardRank = rowData.RewardRank,
        resourcePath = rowData.ResourcePath,
        descriptionFirst = rowData.DescriptionFirst,
        descriptionScond = rowData.DescriptionSecond,
        upText = rowData.UpText
      }
      if rowData.RewardPropID == 0 then
        curRowData.rewardPropID = rowData.DisplayPropId
      end
      table.insert(readData, curRowData)
    end
  end
  return readData
end

function ReputationBasicData:GetScoreContent()
  local getData = {
    score = self._basicDataStruct.score,
    scoreLimit = self._basicDataStruct.scoreLimit,
    dailyScore = self._basicDataStruct.dailyScore,
    dailyScoreLimit = self._basicDataStruct.dailyScoreLimit,
    level = self._basicDataStruct.level
  }
  return getData
end

function ReputationBasicData:GetRewardScoreContent()
  local getData = {
    rewardScore = self._basicDataStruct.rewardScore,
    rewardScoreLimit = self._basicDataStruct.rewardScoreLimit,
    dailyRewardScore = self._basicDataStruct.dailyRewardScore,
    dailyRewardScoreLimit = self._basicDataStruct.dailyRewardScoreLimit,
    rewardLevel = self._basicDataStruct.rewardLevel,
    rewardBP = self._basicDataStruct.rewardBP
  }
  return getData
end

function ReputationBasicData:GetAllBasicData()
  local getData = {
    score = self._basicDataStruct.score,
    scoreLimit = self._basicDataStruct.scoreLimit,
    dailyScore = self._basicDataStruct.dailyScore,
    dailyScoreLimit = self._basicDataStruct.dailyScoreLimit,
    level = self._basicDataStruct.level,
    rewardScore = self._basicDataStruct.rewardScore,
    rewardScoreLimit = self._basicDataStruct.rewardScoreLimit,
    dailyRewardScore = self._basicDataStruct.dailyRewardScore,
    dailyRewardScoreLimit = self._basicDataStruct.dailyRewardScoreLimit,
    rewardLevel = self._basicDataStruct.rewardLevel,
    rewardBP = self._basicDataStruct.rewardBP
  }
  return getData
end

function ReputationBasicData:GetScoreAndLimit()
  return self._basicDataStruct.score, self._basicDataStruct.scoreLimit
end

function ReputationBasicData:GetDailyScoreAndLimit()
  return self._basicDataStruct.dailyScore, self._basicDataStruct.dailyScoreLimit
end

function ReputationBasicData:GetLevel()
  return self._basicDataStruct.level
end

function ReputationBasicData:GetRewardScoreAndLimit()
  return self._basicDataStruct.rewardScore, self._basicDataStruct.rewardScoreLimit
end

function ReputationBasicData:GetRewardDailyScoreAndLimit()
  return self._basicDataStruct.dailyRewardScore, self._basicDataStruct.dailyRewardScoreLimit
end

function ReputationBasicData:GetRewardLevel()
  return self._basicDataStruct.rewardLevel
end

function ReputationBasicData:GetRewardItemList()
  return self._basicDataStruct.rewardBP
end

function ReputationBasicData:GetHistoryData()
  return self._historyDataStruct
end

function ReputationBasicData:GetRatingData()
  return self:ReadReputationDataTable(), self:ReadReputationStarDataTable()
end

return ReputationBasicData
