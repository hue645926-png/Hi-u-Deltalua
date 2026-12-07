-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.QuestModule.QuestField
-- Debug sources: @QuestField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local QuestField = {}

-- Original source @QuestField.lua, lines 11-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:Ctor]
QuestField.Ctor = function(self)
  self.traceViewHandle = nil
  self.submitQuestId = nil
  self._questMainPanel = nil
  self._detailPanelHandle = nil
  self._linePanelHandle = nil
  self.questUpdateTipsHandle = nil
  self.cacheQuestObjUpdateTips = {}
  self.cacheQuestUpdateTipsData = {}
  self.questUpdateTipsTimeHandle = nil
  self._questLineContentSize = {
    X = 0,
    upY = -1000,
    downY = 1000
  }
  self._questReawrdItemInfo = nil
  self._curQuestLineItemPos = {}
  self._trackingObjective = {}
  self._cacheNewlyOpenLines = {}
  self._cacheNewlyQuestItems = {}
  self.bwSelectedQuestType = QuestType.Mission
  self.submitObjectiveId = nil
  self.jumpToQuestInfo = nil
  self.lineItemInstanceId = {}
  self.toDetailViewFromChapter = 0
  self._questSeasonMainPanel = nil
  self._questSeasonListPanel = nil
  self._questSeasonGuide = nil
  self._bIsUnlockConditionFulfilled = false
  self._questSeasonBgList = nil
  self._cachedRewardInfo = {}
  self._isShowSeasonOvertime = false
  self._isPlayingSeasonMusic = false
  self._isPlayingRebirthMusic = false
  self._bRebirthIsShowBoss = false
  self._bRebirthWeeklyIsShowBoss = false
  self._completeQuestNumBylineId = {}
  self._rebirthChallengePanel = nil
  self._cachelastOpenRebirthId = nil
end

-- Original source @QuestField.lua, lines 67-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:OnClearField]
QuestField.OnClearField = function(self)
  self.submitQuestId = nil
  self._questMainPanel = nil
  self._detailPanelHandle = nil
  self._linePanelHandle = nil
  self._questReawrdItemInfo = nil
  self.submitObjectiveId = nil
  self.jumpToQuestInfo = nil
  self._curQuestLineItemPos = {}
  self._trackingObjective = {}
  self._cacheNewlyOpenLines = {}
  self._cacheNewlyQuestItems = {}
  self.questUpdateTipsHandle = nil
  self.questUpdateTipsTimeHandle = nil
  self.lineItemInstanceId = {}
  self:ResetQuestLineContentSize()
  self.toDetailViewFromChapter = 0
  self._questSeasonMainPanel = nil
  self._questSeasonListPanel = nil
  self._questSeasonGuide = nil
  self._bIsUnlockConditionFulfilled = false
  self._questSeasonBgList = nil
  self._cachedRewardInfo = {}
  self._isShowSeasonOvertime = false
  self._isPlayingSeasonMusic = false
  self._isPlayingRebirthMusic = false
  self._bRebirthIsShowBoss = false
  self._bRebirthWeeklyIsShowBoss = false
  self._completeQuestNumBylineId = {}
  self._rebirthChallengePanel = nil
  self._cachelastOpenRebirthId = nil
end

-- Original source @QuestField.lua, lines 102-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:OnDestroyField]
QuestField.OnDestroyField = function(self)
  self.cacheQuestObjUpdateTips = {}
  self.cacheQuestUpdateTipsData = {}
end

-- Original source @QuestField.lua, lines 107-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:ResetQuestUpdateTipsHandle]
QuestField.ResetQuestUpdateTipsHandle = function(self)
  if Module.Quest.Field.questUpdateTipsHandle then
    Facade.UIManager:CloseUIByHandle(Module.Quest.Field.questUpdateTipsHandle)
    Module.Quest.Field.questUpdateTipsHandle = nil
  end
end

-- Original source @QuestField.lua, lines 116-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:UpdateQuestLineContentSize]
QuestField.UpdateQuestLineContentSize = function(self, pos)
  if self._questLineContentSize.X < pos.X + 290 then
    self._questLineContentSize.X = pos.X + 290
  end
  if pos.Y > 0 and self._questLineContentSize.downY < pos.Y + 290 then
    self._questLineContentSize.downY = pos.Y + 290
  elseif pos.Y < 0 and self._questLineContentSize.upY > pos.Y - 290 then
    self._questLineContentSize.upY = pos.Y - 290
  end
end

-- Original source @QuestField.lua, lines 127-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:ResetQuestLineContentSize]
QuestField.ResetQuestLineContentSize = function(self)
  self._questLineContentSize = {
    X = 0,
    upY = -1200,
    downY = 1200
  }
end

-- Original source @QuestField.lua, lines 131-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:GetQuestLineContentSize]
QuestField.GetQuestLineContentSize = function(self)
  return self._questLineContentSize
end

-- Original source @QuestField.lua, lines 135-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:SetSubmitObjId]
QuestField.SetSubmitObjId = function(self, submitObjId)
  self.submitObjectiveId = submitObjId
end

-- Original source @QuestField.lua, lines 139-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:GetSubmitObjId]
QuestField.GetSubmitObjId = function(self)
  return self.submitObjectiveId
end

-- Original source @QuestField.lua, lines 143-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:SetSubmitQuestId]
QuestField.SetSubmitQuestId = function(self, questId)
  self.submitQuestId = questId
end

-- Original source @QuestField.lua, lines 147-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:GetSubmitQuestId]
QuestField.GetSubmitQuestId = function(self)
  return self.submitQuestId
end

-- Original source @QuestField.lua, lines 152-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:SetRewardItemInfo]
QuestField.SetRewardItemInfo = function(self, questId, pos)
  if self._questReawrdItemInfo == nil or self._questReawrdItemInfo.pos.X > pos.X and math.abs(self._questReawrdItemInfo.pos.Y) > math.abs(pos.Y) then
    self._questReawrdItemInfo = {questId = questId, pos = pos}
    Module.Quest.Config.evtQuestRewardPrewiewStateUpdate:Invoke()
  end
end

-- Original source @QuestField.lua, lines 160-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:GetRewardItemInfo]
QuestField.GetRewardItemInfo = function(self)
  return self._questReawrdItemInfo
end

-- Original source @QuestField.lua, lines 164-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:ResetRewardItemInfo]
QuestField.ResetRewardItemInfo = function(self, questId)
  if questId == nil or self._questReawrdItemInfo and self._questReawrdItemInfo.questId == questId then
    self._questReawrdItemInfo = nil
    Module.Quest.Config.evtQuestRewardPrewiewStateUpdate:Invoke()
  end
end

-- Original source @QuestField.lua, lines 172-178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:CanTrackingObjective]
QuestField.CanTrackingObjective = function(self, mapId)
  if self._trackingObjective[mapId] ~= nil then
    return table.nums(self._trackingObjective[mapId]) < MAX_TRACKING_OBJECTIVES
  else
    return true
  end
end

-- Original source @QuestField.lua, lines 180-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:CachingTrackingObjective]
QuestField.CachingTrackingObjective = function(self, mapId, objectiveId, bTracking)
  if self._trackingObjective[mapId] == nil then
    self._trackingObjective[mapId] = {}
  end
  self._trackingObjective[mapId][objectiveId] = bTracking or nil
end

-- Original source @QuestField.lua, lines 188-191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:CachingNewlyOpenQuestLine]
QuestField.CachingNewlyOpenQuestLine = function(self, questLine)
  table.insert(self._cacheNewlyOpenLines, questLine)
end

-- Original source @QuestField.lua, lines 193-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:PopNewlyOpenQuestLine]
QuestField.PopNewlyOpenQuestLine = function(self)
  return self._cacheNewlyOpenLines
end

-- Original source @QuestField.lua, lines 197-199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:ResetNewlyOpenQuestLine]
QuestField.ResetNewlyOpenQuestLine = function(self)
  self._cacheNewlyOpenLines = {}
end

-- Original source @QuestField.lua, lines 202-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:CachingNewlyOpenQuestItem]
QuestField.CachingNewlyOpenQuestItem = function(self, questInfo)
  self._cacheNewlyQuestItems[questInfo.id] = questInfo
end

-- Original source @QuestField.lua, lines 206-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:PopNewlyOpenQuestItem]
QuestField.PopNewlyOpenQuestItem = function(self, questInfo)
  local hasExit = false
  if self._cacheNewlyQuestItems[questInfo.id] then
    self._cacheNewlyQuestItems[questInfo.id] = nil
    hasExit = true
  end
  return hasExit
end

-- Original source @QuestField.lua, lines 216-218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:SetQuestDetailViewHandle]
QuestField.SetQuestDetailViewHandle = function(self, detailPanelHandle)
  self._detailPanelHandle = detailPanelHandle
end

-- Original source @QuestField.lua, lines 220-222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:GetQuestDetailViewHandle]
QuestField.GetQuestDetailViewHandle = function(self)
  return self._detailPanelHandle
end

-- Original source @QuestField.lua, lines 225-227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:SetQuestLinePanelHandle]
QuestField.SetQuestLinePanelHandle = function(self, linePanelHandle)
  self._linePanelHandle = linePanelHandle
end

-- Original source @QuestField.lua, lines 229-231.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:GetQuestLinePanelHandle]
QuestField.GetQuestLinePanelHandle = function(self)
  return self._linePanelHandle
end

-- Original source @QuestField.lua, lines 233-235.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:SetQuestLinePanelItemObject]
QuestField.SetQuestLinePanelItemObject = function(self, object)
  self._linePanelObject = object
end

-- Original source @QuestField.lua, lines 237-239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:GetQuestLinePanelItemObject]
QuestField.GetQuestLinePanelItemObject = function(self)
  return self._linePanelObject
end

-- Original source @QuestField.lua, lines 241-243.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:SetQuestMainPanelHandle]
QuestField.SetQuestMainPanelHandle = function(self, mainHandle)
  self._questMainPanel = mainHandle
end

-- Original source @QuestField.lua, lines 245-247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:GetQuestMainPanelHandle]
QuestField.GetQuestMainPanelHandle = function(self)
  return self._questMainPanel
end

-- Original source @QuestField.lua, lines 249-251.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:SetToDetailFromSource]
QuestField.SetToDetailFromSource = function(self, type)
  self.toDetailViewFromChapter = type
end

-- Original source @QuestField.lua, lines 253-255.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:GetToDetailFromSource]
QuestField.GetToDetailFromSource = function(self)
  return self.toDetailViewFromChapter
end

-- Original source @QuestField.lua, lines 267-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:SetCurQuestLineItemPos]
QuestField.SetCurQuestLineItemPos = function(self, questId, pos)
  self._curQuestLineItemPos[questId] = pos
end

-- Original source @QuestField.lua, lines 271-273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:GetCurQuestLineItemPos]
QuestField.GetCurQuestLineItemPos = function(self, questId)
  return self._curQuestLineItemPos[questId]
end

-- Original source @QuestField.lua, lines 275-277.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:ResetQuestLineItemPos]
QuestField.ResetQuestLineItemPos = function(self)
  self._curQuestLineItemPos = {}
end

-- Original source @QuestField.lua, lines 279-281.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:SetQuestSeasonMainPanelHandle]
QuestField.SetQuestSeasonMainPanelHandle = function(self, mainHandle)
  self._questSeasonMainPanel = mainHandle
end

-- Original source @QuestField.lua, lines 283-285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:GetQuestSeasonMainPanelHandle]
QuestField.GetQuestSeasonMainPanelHandle = function(self)
  return self._questSeasonMainPanel
end

-- Original source @QuestField.lua, lines 287-289.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:SetQuestSeasonListPanelHandle]
QuestField.SetQuestSeasonListPanelHandle = function(self, mainHandle)
  self._questSeasonListPanel = mainHandle
end

-- Original source @QuestField.lua, lines 291-293.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:GetQuestSeasonListPanelHandle]
QuestField.GetQuestSeasonListPanelHandle = function(self)
  return self._questSeasonListPanel
end

-- Original source @QuestField.lua, lines 295-300.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:GetQuestSeasonGuideByType]
QuestField.GetQuestSeasonGuideByType = function(self, type)
  if self._questSeasonGuide == nil then
    self:_InitQuestSeasonGuide()
  end
  return self._questSeasonGuide[type]
end

-- Original source @QuestField.lua, lines 302-325.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:_InitQuestSeasonGuide]
QuestField.InitQuestSeasonGuide = function(self)
  self._questSeasonGuide = {}
  local questGuideInfo = Facade.TableManager:GetTable("SeasonQuestGuide")
  for index, value in pairs(questGuideInfo) do
    if not self._questSeasonGuide[value.GuideType] then
      self._questSeasonGuide[value.GuideType] = {}
    end
    local guidePage = {
      bpPath = value.GuideImg,
      Title = value.GuideTitle,
      Text = value.GuideDesc,
      GuideOrder = value.GuideOrder
    }
    table.insert(self._questSeasonGuide[value.GuideType], guidePage)
  end
  for guideType, guideList in pairs(self._questSeasonGuide) do
    table.sort(guideList, function(a, b)
      return a.GuideOrder < b.GuideOrder
    end)
  end
end

-- Original source @QuestField.lua, lines 327-339.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:IsUnlockConditionFulfilled]
QuestField.IsUnlockConditionFulfilled = function(self)
  local lineinfo = Server.QuestServer:GetCurrentSeasonLine()
  if lineinfo == nil then
    logerror("Invalid Current Season Questline")
    return
  end
  if self._bIsUnlockConditionFulfilled == false then
    self._bIsUnlockConditionFulfilled = Server.QuestServer:IsAllConditionCompeleted(lineinfo._unLockConditionList)
  end
  return self._bIsUnlockConditionFulfilled
end

-- Original source @QuestField.lua, lines 341-343.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:SetIsShowSeasonOvertime]
QuestField.SetIsShowSeasonOvertime = function(self, bIsShow)
  self._isShowSeasonOvertime = bIsShow
end

-- Original source @QuestField.lua, lines 345-347.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:GetIsShowSeasonOvertime]
QuestField.GetIsShowSeasonOvertime = function(self)
  return self._isShowSeasonOvertime
end

-- Original source @QuestField.lua, lines 349-370.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:GetRewardInfoById]
QuestField.GetRewardInfoById = function(self, rewardId)
  local res = self._cachedRewardInfo[rewardId]
  if res == nil then
    local rewardTable = Facade.TableManager:GetRowByKey("QuestRewards", tostring(rewardId))
    if rewardTable == nil then
      logerror("[QuestField] GetRewardInfoById: Invalid rewardId", rewardId)
      return
    end
    local rewardInfo = {
      id = rewardTable.ItemID,
      type = rewardTable.Type,
      num = rewardTable.Number,
      bindType = rewardTable.bindType,
      important = rewardTable.ImportantReward
    }
    self._cachedRewardInfo[rewardId] = rewardInfo
    res = rewardInfo
  end
  return res
end

-- Original source @QuestField.lua, lines 372-374.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:GetIsPlayingSeasonMusic]
QuestField.GetIsPlayingSeasonMusic = function(self)
  return self._isPlayingSeasonMusic
end

-- Original source @QuestField.lua, lines 376-378.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:SetIsPlayingSeasonMusic]
QuestField.SetIsPlayingSeasonMusic = function(self, bIsPlay)
  self._isPlayingSeasonMusic = bIsPlay
end

-- Original source @QuestField.lua, lines 380-382.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:GetIsPlayingRebirthMusic]
QuestField.GetIsPlayingRebirthMusic = function(self)
  return self._isPlayingRebirthMusic
end

-- Original source @QuestField.lua, lines 384-386.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:SetIsPlayingRebirthMusic]
QuestField.SetIsPlayingRebirthMusic = function(self, bIsPlay)
  self._isPlayingRebirthMusic = bIsPlay
end

-- Original source @QuestField.lua, lines 390-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:SetRebirthChanllengeHandle]
QuestField.SetRebirthChanllengeHandle = function(self, mainHandle)
  self._rebirthChallengePanel = mainHandle
end

-- Original source @QuestField.lua, lines 394-396.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:GetRebirthChanllengeHandle]
QuestField.GetRebirthChanllengeHandle = function(self)
  return self._rebirthChallengePanel
end

-- Original source @QuestField.lua, lines 398-400.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:GetRebirthIsShowBoss]
QuestField.GetRebirthIsShowBoss = function(self)
  return self._bRebirthIsShowBoss
end

-- Original source @QuestField.lua, lines 402-404.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:SetRebirthIsShowBoss]
QuestField.SetRebirthIsShowBoss = function(self, bIsShowBoss)
  self._bRebirthIsShowBoss = bIsShowBoss
end

-- Original source @QuestField.lua, lines 406-408.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:GetRebirthWeeklyIsShowBoss]
QuestField.GetRebirthWeeklyIsShowBoss = function(self)
  return self._bRebirthWeeklyIsShowBoss
end

-- Original source @QuestField.lua, lines 410-412.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:SetRebirthWeeklyIsShowBoss]
QuestField.SetRebirthWeeklyIsShowBoss = function(self, bIsShowBoss)
  self._bRebirthWeeklyIsShowBoss = bIsShowBoss
end

-- Original source @QuestField.lua, lines 414-426.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:CalCompletedQuestByQuestlineId]
QuestField.CalCompletedQuestByQuestlineId = function(self, lineId)
  local res = self._completeQuestNumBylineId[lineId]
  if res == nil then
    local lineInfo = Server.QuestServer:GetQuestLineInfoById(lineId)
    if lineInfo then
      self._completeQuestNumBylineId[lineId] = lineInfo:GetCompletedQuestNum()
      res = self._completeQuestNumBylineId[lineId]
    else
      logerror("QuestField CalCompletedQuestByQuestlineId Invalid lineId", lineId)
    end
  end
  return res
end

-- Original source @QuestField.lua, lines 428-432.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestField][string:IncCompletedQuestByQuestlineId]
QuestField.IncCompletedQuestByQuestlineId = function(self, lineId)
  local num = self:CalCompletedQuestByQuestlineId(lineId)
  self._completeQuestNumBylineId[lineId] = num + 1
  Module.Quest.Config.evtQuestlineRewardedAdded:Invoke(lineId)
end

return QuestField
