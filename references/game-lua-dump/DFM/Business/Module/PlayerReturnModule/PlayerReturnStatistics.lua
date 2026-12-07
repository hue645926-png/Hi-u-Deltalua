-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PlayerReturnModule.PlayerReturnStatistics
-- Debug sources: @PlayerReturnStatistics.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PlayerReturnStatistics = {}

-- Original source @PlayerReturnStatistics.lua, lines 25-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.PlayerReturnStatistics][string:GetDailyMatchPopupStatID]
PlayerReturnStatistics.GetDailyMatchPopupStatID = function(self, day)
  return statPrefix + PlayerTagUploadAdapter[Module.PlayerReturn:GetPlayerTag()] * 1000 + ReturnActivityType.ReturnActivityTypeFight * 100 + 10 + day
end

-- Original source @PlayerReturnStatistics.lua, lines 30-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.PlayerReturnStatistics][string:GetMainPanelUIStatID]
PlayerReturnStatistics.GetMainPanelUIStatID = function(self, subType)
  return statPrefix + PlayerTagUploadAdapter[Module.PlayerReturn:GetPlayerTag()] * 1000 + subType * 100
end

-- Original source @PlayerReturnStatistics.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.PlayerReturnStatistics][string:GetNewContentDetailsStatID]
PlayerReturnStatistics.GetNewContentDetailsStatID = function(self, taskGroupIdx)
  return statPrefix + PlayerTagUploadAdapter[Module.PlayerReturn:GetPlayerTag()] * 1000 + 400 + taskGroupIdx
end

-- Original source @PlayerReturnStatistics.lua, lines 40-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.PlayerReturnStatistics][string:GetNewContentVideoPlayStatID]
PlayerReturnStatistics.GetNewContentVideoPlayStatID = function(self, taskGroupIdx)
  return statPrefix + PlayerTagUploadAdapter[Module.PlayerReturn:GetPlayerTag()] * 1000 + 410 + taskGroupIdx
end

-- Original source @PlayerReturnStatistics.lua, lines 44-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.PlayerReturnStatistics][string:GetLobbyPopupStatID]
PlayerReturnStatistics.GetLobbyPopupStatID = function(self)
  return statPrefix + PlayerTagUploadAdapter[Module.PlayerReturn:GetPlayerTag()] * 1000
end

-- Original source @PlayerReturnStatistics.lua, lines 48-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.PlayerReturnStatistics][string:LogMilestonePickRewardPopOpened]
PlayerReturnStatistics.LogMilestonePickRewardPopOpened = function(self)
  return self:GetMainPanelUIStatID(3) + 1
end

-- Original source @PlayerReturnStatistics.lua, lines 52-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.PlayerReturnStatistics][string:GetSignInStatID]
PlayerReturnStatistics.GetSignInStatID = function(self, day)
  return self:GetMainPanelUIStatID(ReturnActivityType.ReturnActivityTypeAttend) + 10 + day
end

-- Original source @PlayerReturnStatistics.lua, lines 56-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.PlayerReturnStatistics][string:GetLogOffMilestoneProgressStatID]
PlayerReturnStatistics.GetLogOffMilestoneProgressStatID = function(self, progress)
  local n = progress // 100
  return self:GetMainPanelUIStatID(6) + n
end

-- Original source @PlayerReturnStatistics.lua, lines 61-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.PlayerReturnStatistics][string:GetLogOffMilestoneRewardStatID]
PlayerReturnStatistics.GetLogOffMilestoneRewardStatID = function(self, id)
  return self:GetMainPanelUIStatID(7) + id
end

-- Original source @PlayerReturnStatistics.lua, lines 66-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.PlayerReturnStatistics][string:GetRestartSOLGuideChoiceStatID]
PlayerReturnStatistics.GetRestartSOLGuideChoiceStatID = function(self, choice)
  local suffixId = {
    accept = 1,
    decline = 0,
    ignore = 2
  }
  if suffixId[choice] == nil then
    logerror("PlayerReturnStatistics:GetRestartSOLGuideChoiceStatID invalid choice: ", choice)
    return
  end
  return self:GetMainPanelUIStatID(8) + suffixId[choice]
end

-- Original source @PlayerReturnStatistics.lua, lines 81-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.PlayerReturnStatistics][string:TrackEnteredActivityFromLobbyEntrance]
PlayerReturnStatistics.TrackEnteredActivityFromLobbyEntrance = function(self)
  local tag = PlayerTagUploadAdapter[Module.PlayerReturn:GetPlayerTag()]
  LogAnalysisTool.SignButtonClicked(statPrefix + tag * 1000 + ReturnActivityType.ReturnActivityTypeMainPage * 100 + 1)
end

-- Original source @PlayerReturnStatistics.lua, lines 86-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.PlayerReturnStatistics][string:GetCGTimeStatID]
PlayerReturnStatistics.GetCGTimeStatID = function(self, time)
  return self:GetMainPanelUIStatID(9) + math.floor(time)
end

return PlayerReturnStatistics
