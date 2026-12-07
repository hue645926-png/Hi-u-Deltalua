-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.TournamentModule.TournamentModule
-- Debug sources: @TournamentModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TournamentModule = {}

-- Original source @TournamentModule.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:Ctor]
TournamentModule.Ctor = function(self)
  loginfo("TournamentModule:Ctor")
end

-- Original source @TournamentModule.lua, lines 24-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:OnInitModule]
TournamentModule.OnInitModule = function(self)
  loginfo("TournamentModule:OnInitModule")
  TournamentEventLogic.AddListeners()
  TournamentLogic.PrintTables()
end

-- Original source @TournamentModule.lua, lines 33-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:OnLoadModule]
TournamentModule.OnLoadModule = function(self)
  loginfo("TournamentModule:OnLoadModule")
end

-- Original source @TournamentModule.lua, lines 40-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:OnUnloadModule]
TournamentModule.OnUnloadModule = function(self)
  loginfo("TournamentModule:OnUnloadModule")
end

-- Original source @TournamentModule.lua, lines 46-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:OnDestroyModule]
TournamentModule.OnDestroyModule = function(self)
  loginfo("TournamentModule:OnDestroyModule")
  self:CloseMainPanel()
  self:RemoveAllLuaEvent()
  TournamentEventLogic.RemoveListeners()
end

-- Original source @TournamentModule.lua, lines 55-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:OnGameFlowChangeLeave]
TournamentModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  loginfo("TournamentModule:OnGameFlowChangeLeave", gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
end

-- Original source @TournamentModule.lua, lines 63-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:OnGameFlowChangeEnter]
TournamentModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  loginfo("TournamentModule:OnGameFlowChangeEnter", gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
end

-- Original source @TournamentModule.lua, lines 76-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:OnLoadingLogin2Frontend]
TournamentModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
  loginfo("TournamentModule:OnLoadingLogin2Frontend", gameFlowType)
  TournamentLoadLogic.OnLoadingLogin2FrontendProcess()
end

-- Original source @TournamentModule.lua, lines 82-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:OnLoadingGame2Frontend]
TournamentModule.OnLoadingGame2Frontend = function(self, gameFlowType)
  loginfo("TournamentModule:OnLoadingGame2Frontend", gameFlowType)
  TournamentLoadLogic.OnLoadingGame2FrontendProcess()
end

-- Original source @TournamentModule.lua, lines 89-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:OnLoadingFrontend2Game]
TournamentModule.OnLoadingFrontend2Game = function(self, gameFlowType)
  loginfo("TournamentModule:OnLoadingFrontend2Game", gameFlowType)
end

-- Original source @TournamentModule.lua, lines 96-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:ShowMainPanel]
TournamentModule.ShowMainPanel = function(self, fCallback, ...)
  return TournamentLogic.ShowMainPanelProcess(fCallback, ...)
end

-- Original source @TournamentModule.lua, lines 100-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:ShowRewardPanel]
TournamentModule.ShowRewardPanel = function(self, selectedMajorLevel, rankMode)
  return TournamentLogic.ShowRewardPanel(selectedMajorLevel, rankMode)
end

-- Original source @TournamentModule.lua, lines 104-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:CloseMainPanel]
TournamentModule.CloseMainPanel = function(self)
  return TournamentLogic.CloseMainPanelProcess()
end

-- Original source @TournamentModule.lua, lines 108-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:IsTournamentUnlocked]
TournamentModule.IsTournamentUnlocked = function(self)
  return TournamentLogic.IsTournamentUnlocked()
end

-- Original source @TournamentModule.lua, lines 112-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:DoSomeThing]
TournamentModule.DoSomeThing = function(self, ...)
  return TournamentLogic.DoSomeThingProcess(...)
end

-- Original source @TournamentModule.lua, lines 116-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:GetRankDataByMinor]
TournamentModule.GetRankDataByMinor = function(self, minorLevel, serial)
  return TournamentLogic.GetRankDataByMinor(minorLevel, serial)
end

-- Original source @TournamentModule.lua, lines 120-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:GetRankDataByMajor]
TournamentModule.GetRankDataByMajor = function(self, majorLevel, serial)
  return TournamentLogic.GetRankDataByMajor(majorLevel, serial)
end

-- Original source @TournamentModule.lua, lines 124-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:GetRankDataByScore]
TournamentModule.GetRankDataByScore = function(self, score, serial)
  return TournamentLogic.GetRankDataByScore(score, serial)
end

-- Original source @TournamentModule.lua, lines 128-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:GetMinorIndexByScore]
TournamentModule.GetMinorIndexByScore = function(self, score, serial)
  return TournamentLogic.GetMinorIndexByScore(score, serial)
end

-- Original source @TournamentModule.lua, lines 132-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:GetMinorIndexByMinor]
TournamentModule.GetMinorIndexByMinor = function(self, minorLevel, serial)
  return TournamentLogic.GetMinorIndexByMinor(minorLevel, serial)
end

-- Original source @TournamentModule.lua, lines 136-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:GetStarNumByScore]
TournamentModule.GetStarNumByScore = function(self, score, serial)
  return TournamentLogic.GetStarNumByScore(score, serial)
end

-- Original source @TournamentModule.lua, lines 140-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:GetLastStarPercentByScore]
TournamentModule.GetLastStarPercentByScore = function(self, score, serial)
  return TournamentLogic.GetLastStarPercentByScore(score, serial)
end

-- Original source @TournamentModule.lua, lines 144-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:GetNextRankDataByScore]
TournamentModule.GetNextRankDataByScore = function(self, score, serial)
  return TournamentLogic.GetNextRankDataByScore(score, serial)
end

-- Original source @TournamentModule.lua, lines 148-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:GetSortedMinorTable]
TournamentModule.GetSortedMinorTable = function(self, serial)
  return TournamentLogic.GetSortedMinorTable(serial)
end

-- Original source @TournamentModule.lua, lines 152-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:GetRankIconByScore]
TournamentModule.GetRankIconByScore = function(self, score, serial)
  return TournamentLogic.GetRankIconByScore(score, serial)
end

-- Original source @TournamentModule.lua, lines 156-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:GetTitleInfoBySubScore]
TournamentModule.GetTitleInfoBySubScore = function(self, subScore)
  return TournamentLogic.GetTitleInfoBySubScore(subScore)
end

-- Original source @TournamentModule.lua, lines 160-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:GetLevelRewardsInfo]
TournamentModule.GetLevelRewardsInfo = function(self, majorLevel)
  return TournamentLogic.GetLevelRewardsInfo(majorLevel)
end

-- Original source @TournamentModule.lua, lines 164-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:GetCurSeasonRewardsTable]
TournamentModule.GetCurSeasonRewardsTable = function(self)
  return TournamentLogic.GetCurSeasonRewardsTable()
end

-- Original source @TournamentModule.lua, lines 168-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:GetSortedRewardsTable]
TournamentModule.GetSortedRewardsTable = function(self)
  return TournamentLogic.GetSortedRewardsTable()
end

-- Original source @TournamentModule.lua, lines 172-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:GetMaxRewardsInfo]
TournamentModule.GetMaxRewardsInfo = function(self)
  return TournamentLogic.GetMaxRewardsInfo()
end

-- Original source @TournamentModule.lua, lines 176-178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:ParseRewardStr]
TournamentModule.ParseRewardStr = function(self, rewardStr)
  return TournamentLogic.ParseRewardStr(rewardStr)
end

-- Original source @TournamentModule.lua, lines 180-182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:GetDefinedMaxMajorLevel]
TournamentModule.GetDefinedMaxMajorLevel = function(self, serial)
  return TournamentLogic.GetDefinedMaxMajorLevel(serial)
end

-- Original source @TournamentModule.lua, lines 184-186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:GetRankConstant]
TournamentModule.GetRankConstant = function(self)
  return TournamentLogic.GetRankConstant()
end

-- Original source @TournamentModule.lua, lines 188-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:GetSeasonConfigBySerial]
TournamentModule.GetSeasonConfigBySerial = function(self, serial)
  return TournamentLogic.GetSeasonConfigBySerial(serial)
end

-- Original source @TournamentModule.lua, lines 192-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:GetCommanderRankDataByMinor]
TournamentModule.GetCommanderRankDataByMinor = function(self, minorLevel, serial)
  return TournamentLogic.GetCommanderRankDataByMinor(minorLevel, serial)
end

-- Original source @TournamentModule.lua, lines 196-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:GetCommanderRankDataByMajor]
TournamentModule.GetCommanderRankDataByMajor = function(self, majorLevel, serial)
  return TournamentLogic.GetCommanderRankDataByMajor(majorLevel, serial)
end

-- Original source @TournamentModule.lua, lines 200-202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:GetCommanderRankDataByScore]
TournamentModule.GetCommanderRankDataByScore = function(self, score, serial)
  return TournamentLogic.GetCommanderRankDataByScore(score, serial)
end

-- Original source @TournamentModule.lua, lines 204-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:GetCommanderMinorIndexByMinor]
TournamentModule.GetCommanderMinorIndexByMinor = function(self, minorLevel, serial)
  return TournamentLogic.GetCommanderMinorIndexByMinor(minorLevel, serial)
end

-- Original source @TournamentModule.lua, lines 208-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:GetCommanderStarNumByScore]
TournamentModule.GetCommanderStarNumByScore = function(self, score, serial)
  return TournamentLogic.GetCommanderStarNumByScore(score, serial)
end

-- Original source @TournamentModule.lua, lines 212-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:GetCommanderLastStarPercentByScore]
TournamentModule.GetCommanderLastStarPercentByScore = function(self, score, serial)
  return TournamentLogic.GetCommanderLastStarPercentByScore(score, serial)
end

-- Original source @TournamentModule.lua, lines 216-218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:GetCommanderNextRankDataByScore]
TournamentModule.GetCommanderNextRankDataByScore = function(self, score, serial)
  return TournamentLogic.GetCommanderNextRankDataByScore(score, serial)
end

-- Original source @TournamentModule.lua, lines 220-222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:GetCommanderSortedMinorTable]
TournamentModule.GetCommanderSortedMinorTable = function(self, serial)
  return TournamentLogic.GetCommanderSortedMinorTable(serial)
end

-- Original source @TournamentModule.lua, lines 224-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:GetCommanderRankIconByScore]
TournamentModule.GetCommanderRankIconByScore = function(self, score, serial)
  return TournamentLogic.GetCommanderRankIconByScore(score, serial)
end

-- Original source @TournamentModule.lua, lines 228-230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:GetCommanderLevelRewardsInfo]
TournamentModule.GetCommanderLevelRewardsInfo = function(self, majorLevel)
  return TournamentLogic.GetCommanderLevelRewardsInfo(majorLevel)
end

-- Original source @TournamentModule.lua, lines 232-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:GetCommanderCurSeasonRewardsTable]
TournamentModule.GetCommanderCurSeasonRewardsTable = function(self)
  return TournamentLogic.GetCommanderCurSeasonRewardsTable()
end

-- Original source @TournamentModule.lua, lines 236-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:GetCommanderSortedRewardsTable]
TournamentModule.GetCommanderSortedRewardsTable = function(self)
  return TournamentLogic.GetCommanderSortedRewardsTable()
end

-- Original source @TournamentModule.lua, lines 240-242.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:GetCommanderDefinedMaxMajorLevel]
TournamentModule.GetCommanderDefinedMaxMajorLevel = function(self, serial)
  return TournamentLogic.GetCommanderDefinedMaxMajorLevel(serial)
end

-- Original source @TournamentModule.lua, lines 244-246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:GetCommanderRankConstant]
TournamentModule.GetCommanderRankConstant = function(self)
  return TournamentLogic.GetCommanderRankConstant()
end

-- Original source @TournamentModule.lua, lines 248-250.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:GetCommanderAbilityLevelParam]
TournamentModule.GetCommanderAbilityLevelParam = function(self)
  return TournamentLogic.GetCommanderAbilityLevelParam()
end

-- Original source @TournamentModule.lua, lines 252-254.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:GetCommanderWordParamByKey]
TournamentModule.GetCommanderWordParamByKey = function(self, paramKey)
  return TournamentLogic.GetCommanderWordParamByKey(paramKey)
end

-- Original source @TournamentModule.lua, lines 256-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:GetCommanderSeasonConfigBySerial]
TournamentModule.GetCommanderSeasonConfigBySerial = function(self, serial)
  return TournamentLogic.GetCommanderSeasonConfigBySerial(serial)
end

-- Original source @TournamentModule.lua, lines 260-262.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:ChecktoShowSeasonRestartWindow]
TournamentModule.ChecktoShowSeasonRestartWindow = function(self, fFinishCallback, isGM)
  return TournamentEventLogic.ChecktoShowSeasonRestartWindow(fFinishCallback, isGM)
end

-- Original source @TournamentModule.lua, lines 264-270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:ChecktoShowSeasonRestartWindowWithPromise]
TournamentModule.ChecktoShowSeasonRestartWindowWithPromise = function(self, fFinishCallback)
  return Promise:NewIns(function(fResolve, fReject)
    TournamentEventLogic.ChecktoShowSeasonRestartWindow(fResolve)
  end)
end

-- Original source @TournamentModule.lua, lines 272-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:IsInSeasonInitProtectTime]
TournamentModule.IsInSeasonInitProtectTime = function(self)
  return TournamentLogic.IsInSeasonInitProtectTime()
end

-- Original source @TournamentModule.lua, lines 276-278.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:GetIsShowingSeasonRestartWindow]
TournamentModule.GetIsShowingSeasonRestartWindow = function(self)
  return TournamentLogic.GetIsShowingSeasonRestartWindow()
end

-- Original source @TournamentModule.lua, lines 280-282.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.TournamentModule][string:SetIsShowingSeasonRestartWindow]
TournamentModule.SetIsShowingSeasonRestartWindow = function(self, isShowingSeasonRestartWindow)
  TournamentLogic.SetIsShowingSeasonRestartWindow(isShowingSeasonRestartWindow)
end

return TournamentModule
