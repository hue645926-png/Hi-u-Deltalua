-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RankingModule.RankingModule
-- Debug sources: @RankingModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RankingModule = {}

-- Original source @RankingModule.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:Ctor]
RankingModule.Ctor = function(self)
  loginfo("RankingModule:Ctor")
end

-- Original source @RankingModule.lua, lines 22-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:OnInitModule]
RankingModule.OnInitModule = function(self)
  loginfo("RankingModule:OnInitModule")
  RankingEventLogic.AddListeners()
  RankingLogic.PrintTables()
end

-- Original source @RankingModule.lua, lines 31-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:OnLoadModule]
RankingModule.OnLoadModule = function(self)
  loginfo("RankingModule:OnLoadModule")
end

-- Original source @RankingModule.lua, lines 38-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:OnUnloadModule]
RankingModule.OnUnloadModule = function(self)
  loginfo("RankingModule:OnUnloadModule")
end

-- Original source @RankingModule.lua, lines 44-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:OnDestroyModule]
RankingModule.OnDestroyModule = function(self)
  loginfo("RankingModule:OnDestroyModule")
  self:CloseMainPanel()
  self:RemoveAllLuaEvent()
  RankingEventLogic.RemoveListeners()
  Timer.CancelDelay(self._reqTournamentInfoDelayHandle)
  Timer.CancelDelay(self._reqSolFriendListDelayHandle)
  Timer.CancelDelay(self._reqSolGlobalListDelayHandle)
  Timer.CancelDelay(self._reqTDMFriendListDelayHandle)
  Timer.CancelDelay(self._reqTDMGlobalListDelayHandle)
end

-- Original source @RankingModule.lua, lines 58-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:OnGameFlowChangeLeave]
RankingModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  loginfo("RankingModule:OnGameFlowChangeLeave", gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
end

-- Original source @RankingModule.lua, lines 66-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:OnGameFlowChangeEnter]
RankingModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  loginfo("RankingModule:OnGameFlowChangeEnter", gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
end

-- Original source @RankingModule.lua, lines 79-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:OnLoadingLogin2Frontend]
RankingModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
  loginfo("RankingModule:OnLoadingLogin2Frontend", gameFlowType)
  self:ReqServerInfo()
end

-- Original source @RankingModule.lua, lines 85-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:OnLoadingGame2Frontend]
RankingModule.OnLoadingGame2Frontend = function(self, gameFlowType)
  loginfo("RankingModule:OnLoadingGame2Frontend", gameFlowType)
  self:ReqServerInfo()
end

-- Original source @RankingModule.lua, lines 91-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:OnLoadingFrontend2Game]
RankingModule.OnLoadingFrontend2Game = function(self, gameFlowType)
  loginfo("RankingModule:OnLoadingFrontend2Game", gameFlowType)
end

-- Original source @RankingModule.lua, lines 98-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:ShowMainPanel]
RankingModule.ShowMainPanel = function(self, fCallback, ...)
  return RankingLogic.ShowMainPanelProcess(fCallback, ...)
end

-- Original source @RankingModule.lua, lines 102-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:CloseMainPanel]
RankingModule.CloseMainPanel = function(self)
  return RankingLogic.CloseMainPanelProcess()
end

-- Original source @RankingModule.lua, lines 106-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:ShowRankRewardPanel]
RankingModule.ShowRankRewardPanel = function(self, majorLevel)
  RankingLogic.ShowRankRewardPanel(majorLevel)
end

-- Original source @RankingModule.lua, lines 110-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:ShowSeasonRestartWindow]
RankingModule.ShowSeasonRestartWindow = function(self, settlementInfo, fCloseCallback)
  RankingLogic.ShowSeasonRestartWindow(settlementInfo, fCloseCallback)
end

-- Original source @RankingModule.lua, lines 114-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:DoSomeThing]
RankingModule.DoSomeThing = function(self, ...)
  return RankingLogic.DoSomeThingProcess(...)
end

-- Original source @RankingModule.lua, lines 118-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:GetMinorRankData]
RankingModule.GetMinorRankData = function(self, minorLevel)
  return RankingLogic.GetMinorRankData(minorLevel)
end

-- Original source @RankingModule.lua, lines 122-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:GetMajorRankData]
RankingModule.GetMajorRankData = function(self, majorLevel)
  return RankingLogic.GetMajorRankData(majorLevel)
end

-- Original source @RankingModule.lua, lines 126-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:GetMinorDataByScore]
RankingModule.GetMinorDataByScore = function(self, score)
  return RankingLogic.GetMinorDataByScore(score)
end

-- Original source @RankingModule.lua, lines 130-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:GetMinorDataByMajor]
RankingModule.GetMinorDataByMajor = function(self, majorLevel)
  return RankingLogic.GetMinorDataByMajor(majorLevel)
end

-- Original source @RankingModule.lua, lines 134-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:GetMinorIndexByScore]
RankingModule.GetMinorIndexByScore = function(self, score)
  return RankingLogic.GetMinorIndexByScore(score)
end

-- Original source @RankingModule.lua, lines 138-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:GetMinorIndexByMinor]
RankingModule.GetMinorIndexByMinor = function(self, minorLevel)
  return RankingLogic.GetMinorIndexByMinor(minorLevel)
end

-- Original source @RankingModule.lua, lines 142-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:GetStarNumByScore]
RankingModule.GetStarNumByScore = function(self, score)
  return RankingLogic.GetStarNumByScore(score)
end

-- Original source @RankingModule.lua, lines 146-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:GetLastStarPercentByScore]
RankingModule.GetLastStarPercentByScore = function(self, score)
  return RankingLogic.GetLastStarPercentByScore(score)
end

-- Original source @RankingModule.lua, lines 150-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:GetRankIconByScore]
RankingModule.GetRankIconByScore = function(self, score)
  return RankingLogic.GetRankIconByScore(score)
end

-- Original source @RankingModule.lua, lines 154-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:GetMajorNormalIconByScore]
RankingModule.GetMajorNormalIconByScore = function(self, score)
  return RankingLogic.GetMajorNormalIconByScore(score)
end

-- Original source @RankingModule.lua, lines 158-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:GetMajorAbbrIconByScore]
RankingModule.GetMajorAbbrIconByScore = function(self, score)
  return RankingLogic.GetMajorAbbrIconByScore(score)
end

-- Original source @RankingModule.lua, lines 162-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:GetMinorNormalIconByScore]
RankingModule.GetMinorNormalIconByScore = function(self, score)
  return RankingLogic.GetMinorNormalIconByScore(score)
end

-- Original source @RankingModule.lua, lines 166-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:GetMinorAbbrIconByScore]
RankingModule.GetMinorAbbrIconByScore = function(self, score)
  return RankingLogic.GetMinorAbbrIconByScore(score)
end

-- Original source @RankingModule.lua, lines 170-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:GetLevelRewardsInfo]
RankingModule.GetLevelRewardsInfo = function(self, majorLevel)
  return RankingLogic.GetLevelRewardsInfo(majorLevel)
end

-- Original source @RankingModule.lua, lines 174-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:GetCurSeasonRewardsTable]
RankingModule.GetCurSeasonRewardsTable = function(self)
  return RankingLogic.GetCurSeasonRewardsTable()
end

-- Original source @RankingModule.lua, lines 178-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:GetSortedRewardsTable]
RankingModule.GetSortedRewardsTable = function(self)
  return RankingLogic.GetSortedRewardsTable()
end

-- Original source @RankingModule.lua, lines 182-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:GetMaxRewardsInfo]
RankingModule.GetMaxRewardsInfo = function(self)
  return RankingLogic.GetMaxRewardsInfo()
end

-- Original source @RankingModule.lua, lines 186-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:GetSeasonalRewardsInfo]
RankingModule.GetSeasonalRewardsInfo = function(self, majorLevel)
  return RankingLogic.GetSeasonalRewardsInfo(majorLevel)
end

-- Original source @RankingModule.lua, lines 190-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:ParseRewardStr]
RankingModule.ParseRewardStr = function(self, rewardStr)
  return RankingLogic.ParseRewardStr(rewardStr)
end

-- Original source @RankingModule.lua, lines 194-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:GetDefinedMaxMajorLevel]
RankingModule.GetDefinedMaxMajorLevel = function(self)
  return RankingLogic.GetDefinedMaxMajorLevel()
end

-- Original source @RankingModule.lua, lines 199-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:GetRankConstant]
RankingModule.GetRankConstant = function(self)
  return RankingLogic.GetRankConstant()
end

-- Original source @RankingModule.lua, lines 203-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:GetRankSeasonConfigBySerial]
RankingModule.GetRankSeasonConfigBySerial = function(self, serial)
  return RankingLogic.GetRankSeasonConfigBySerial(serial)
end

-- Original source @RankingModule.lua, lines 207-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:GetCurRankSeasonID]
RankingModule.GetCurRankSeasonID = function(self)
  return RankingLogic.GetCurRankSeasonID()
end

-- Original source @RankingModule.lua, lines 214-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:GetPeakMinorRankData]
RankingModule.GetPeakMinorRankData = function(self, minorLevel)
  return RankingLogic.GetPeakMinorRankData(minorLevel)
end

-- Original source @RankingModule.lua, lines 218-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:GetPeakMajorRankData]
RankingModule.GetPeakMajorRankData = function(self, majorLevel)
  return RankingLogic.GetPeakMajorRankData(majorLevel)
end

-- Original source @RankingModule.lua, lines 222-224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:GetPeakMinorDataByScore]
RankingModule.GetPeakMinorDataByScore = function(self, score)
  return RankingLogic.GetPeakMinorDataByScore(score)
end

-- Original source @RankingModule.lua, lines 226-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:GetPeakMinorDataByMajor]
RankingModule.GetPeakMinorDataByMajor = function(self, majorLevel)
  return RankingLogic.GetPeakMinorDataByMajor(majorLevel)
end

-- Original source @RankingModule.lua, lines 230-232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:GetPeakMinorIndexByMinor]
RankingModule.GetPeakMinorIndexByMinor = function(self, minorLevel)
  return RankingLogic.GetPeakMinorIndexByMinor(minorLevel)
end

-- Original source @RankingModule.lua, lines 234-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:GetPeakStarNumByScore]
RankingModule.GetPeakStarNumByScore = function(self, score)
  return RankingLogic.GetPeakStarNumByScore(score)
end

-- Original source @RankingModule.lua, lines 238-240.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:GetPeakLastStarPercentByScore]
RankingModule.GetPeakLastStarPercentByScore = function(self, score)
  return RankingLogic.GetPeakLastStarPercentByScore(score)
end

-- Original source @RankingModule.lua, lines 242-244.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:GetPeakRankIconByScore]
RankingModule.GetPeakRankIconByScore = function(self, score)
  return RankingLogic.GetPeakRankIconByScore(score)
end

-- Original source @RankingModule.lua, lines 246-248.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:GetPeakLevelRewardsInfo]
RankingModule.GetPeakLevelRewardsInfo = function(self, majorLevel)
  return RankingLogic.GetPeakLevelRewardsInfo(majorLevel)
end

-- Original source @RankingModule.lua, lines 250-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:GetPeakSortedRewardsTable]
RankingModule.GetPeakSortedRewardsTable = function(self)
  return RankingLogic.GetPeakSortedRewardsTable()
end

-- Original source @RankingModule.lua, lines 254-256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:GetPeakSortedMinorTable]
RankingModule.GetPeakSortedMinorTable = function(self)
  return RankingLogic.GetPeakSortedMinorTable()
end

-- Original source @RankingModule.lua, lines 258-260.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:GetPeakDefinedMaxMajorLevel]
RankingModule.GetPeakDefinedMaxMajorLevel = function(self)
  return RankingLogic.GetPeakDefinedMaxMajorLevel()
end

-- Original source @RankingModule.lua, lines 262-264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:GetPeakRankConstantByKey]
RankingModule.GetPeakRankConstantByKey = function(self, key)
  return RankingLogic.GetPeakRankConstantByKey(key)
end

-- Original source @RankingModule.lua, lines 266-268.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:IsPeakUnlocked]
RankingModule.IsPeakUnlocked = function(self)
  return RankingLogic.IsPeakUnlocked()
end

-- Original source @RankingModule.lua, lines 270-272.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:GetPeakGameplayDescByKey]
RankingModule.GetPeakGameplayDescByKey = function(self, key)
  return RankingLogic.GetPeakGameplayDescByKey(key)
end

-- Original source @RankingModule.lua, lines 274-276.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:ChecktoShowSeasonRestartWindow]
RankingModule.ChecktoShowSeasonRestartWindow = function(self, fCloseCallback, isGM)
  return RankingEventLogic.ChecktoShowSeasonRestartWindow(fCloseCallback, isGM)
end

-- Original source @RankingModule.lua, lines 279-284.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:ChecktoShowSeasonRestartWindowWithPromise]
RankingModule.ChecktoShowSeasonRestartWindowWithPromise = function(self)
  local Promise = require("DFM.Business.DataStruct.Common.Base.Promise")
  return Promise:NewIns(function(fResolve, fReject)
    return RankingEventLogic.ChecktoShowSeasonRestartWindow(fResolve)
  end)
end

-- Original source @RankingModule.lua, lines 286-288.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:SetSeasonRestartGMParam]
RankingModule.SetSeasonRestartGMParam = function(self, seasonRestartGMParam)
  RankingLogic.SetSeasonRestartGMParam(seasonRestartGMParam)
end

-- Original source @RankingModule.lua, lines 290-292.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:GetSeasonRestartGMParam]
RankingModule.GetSeasonRestartGMParam = function(self)
  return RankingLogic.GetSeasonRestartGMParam()
end

-- Original source @RankingModule.lua, lines 294-296.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:IsInSeasonInitProtectTime]
RankingModule.IsInSeasonInitProtectTime = function(self)
  return RankingLogic.IsInSeasonInitProtectTime()
end

-- Original source @RankingModule.lua, lines 298-300.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:GetSeasonRemainTime]
RankingModule.GetSeasonRemainTime = function(self)
  return RankingLogic.GetSeasonRemainTime()
end

-- Original source @RankingModule.lua, lines 302-304.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:GetIsShowingSeasonRestartWindow]
RankingModule.GetIsShowingSeasonRestartWindow = function(self)
  return RankingLogic.GetIsShowingSeasonRestartWindow()
end

-- Original source @RankingModule.lua, lines 306-308.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:SetIsShowingSeasonRestartWindow]
RankingModule.SetIsShowingSeasonRestartWindow = function(self, isShowingSeasonRestartWindow)
  RankingLogic.SetIsShowingSeasonRestartWindow(isShowingSeasonRestartWindow)
end

-- Original source @RankingModule.lua, lines 310-312.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:GetShopRefreshTimeByInterval]
RankingModule.GetShopRefreshTimeByInterval = function(self, refreshInterval)
  return RankingShopLogic.GetShopRefreshTimeByInterval(refreshInterval)
end

-- Original source @RankingModule.lua, lines 315-352.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.RankingModule][string:ReqServerInfo]
RankingModule.ReqServerInfo = function(self)
  loginfo("RankingModule:ReqServerInfo")
  Server.RankingServer:ReqSeasonRankInfo()
  self._reqTournamentInfoDelayHandle = Timer.DelayCall(2, function()
    Server.TournamentServer:ReqSeasonRankInfo()
  end)
  Server.TournamentServer:ReqGetCommanderAbilitiesPercentage()
end

return RankingModule
