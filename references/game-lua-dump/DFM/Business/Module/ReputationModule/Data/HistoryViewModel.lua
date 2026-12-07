-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReputationModule.Data.HistoryViewModel
-- Debug sources: @HistoryViewModel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HistoryViewModel = {}

-- Original source @HistoryViewModel.lua, lines 12-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReputationModule.Data.HistoryViewModel][string:Ctor]
HistoryViewModel.Ctor = function(self)
  self.mHistoryData = {}
  self:AddLuaEvent(Server.ReputationServer.Events.evtHistoryDataReqSucceed, self.OnHistiryDataReqSucceed, self)
  self.mReasonMapData = {}
  if ReputationChange then
    for _, rowData in pairs(ReputationChange) do
      local Id = rowData.ID
      local descTxt = rowData.ReasonText
      self.mReasonMapData[Id] = descTxt
    end
  end
end

-- Original source @HistoryViewModel.lua, lines 28-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReputationModule.Data.HistoryViewModel][string:OnHistiryDataReqSucceed]
HistoryViewModel.OnHistiryDataReqSucceed = function(self, newData)
  self.mHistoryData = newData
  local historyRecord = self.mHistoryData.historyRecord
  local rewardHistoryRecord = self.mHistoryData.rewardHistoryRecord
  self.mHistoryData = {}
  self.mHistoryData = {
    historyRecord = self:PackageBatchData(historyRecord),
    rewardHistoryRecord = self:PackageBatchData(rewardHistoryRecord)
  }
  Module.Reputation.Config.Events.evtReputationHistiryDataGet:Invoke()
end

-- Original source @HistoryViewModel.lua, lines 46-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReputationModule.Data.HistoryViewModel][string:GetScoreHistoryData]
HistoryViewModel.GetScoreHistoryData = function(self)
  return self.mHistoryData.historyRecord or {}
end

-- Original source @HistoryViewModel.lua, lines 51-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReputationModule.Data.HistoryViewModel][string:GetRewardHistoryData]
HistoryViewModel.GetRewardHistoryData = function(self)
  return self.mHistoryData.rewardHistoryRecord or {}
end

-- Original source @HistoryViewModel.lua, lines 56-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReputationModule.Data.HistoryViewModel][string:PackageBatchData]
HistoryViewModel.PackageBatchData = function(self, originData)
  local targetData = {}
  if originData == nil or #originData == 0 then
    return targetData
  end
  for _, value in ipairs(originData) do
    local tempValue = {
      occurTime = TimeUtil.TransTimestamp2AYYMMDDStr(value.time, "YY/MM/DD"),
      scoreDelta = value.score_delta or 0,
      curLevel = value.cur_level or 0,
      reasonTxt = self:GetReasonTxtById(value.reason),
      starScore = value.star_score or 0
    }
    table.insert(targetData, tempValue)
  end
  return targetData
end

-- Original source @HistoryViewModel.lua, lines 77-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReputationModule.Data.HistoryViewModel][string:GetReasonTxtById]
HistoryViewModel.GetReasonTxtById = function(self, id)
  id = tostring(id)
  if not id then
    return ""
  end
  local targetTxt = self.mReasonMapData[id] or ""
  return targetTxt
end

return HistoryViewModel
