-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RoleInfoModule.RoleInfoField
-- Debug sources: @RoleInfoField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RoleInfoField = {}

-- Original source @RoleInfoField.lua, lines 8-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoField][string:Ctor]
RoleInfoField.Ctor = function(self)
  self.curSeletctCard = nil
  self._simpleTips = nil
  self._achievementListIndex = -1
  self._achievementId = -1
  self._socialBadgeId = -1
  self._evaluationDataId = -1
  self._socialHeroId = -1
  self._socialHeroSyncIds = {}
  self._OpenAchievementList = {}
  self._socialChangeSelectId = {}
  self.dynamicOpen = false
  self.detailRecordInfo = nil
end

-- Original source @RoleInfoField.lua, lines 28-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoField][string:GetSortedListByCardID]
RoleInfoField.GetSortedListByCardID = function(self, list)
  local sortedList = {}
  for _, Row in pairs(list) do
    table.insert(sortedList, Row)
  end
  table.sort(sortedList, function(a, b)
    return a.card_id < b.card_id
  end)
  return sortedList
end

-- Original source @RoleInfoField.lua, lines 42-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoField][string:SetCurSeletctCard]
RoleInfoField.SetCurSeletctCard = function(self, card)
  self.curSeletctCard = card
end

-- Original source @RoleInfoField.lua, lines 46-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoField][string:SortCardByLock]
RoleInfoField.SortCardByLock = function(self, cardList)
  local result = {}
  local UnLockList = {}
  local lockList = {}
  for k, card in pairs(cardList) do
    if card.is_unlock then
      table.insert(UnLockList, card)
    else
      table.insert(lockList, card)
    end
  end
  for k, card in pairs(UnLockList) do
    table.insert(result, card)
  end
  for k, card in pairs(lockList) do
    table.insert(result, card)
  end
  return result
end

-- Original source @RoleInfoField.lua, lines 66-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoField][string:SortCardByTime]
RoleInfoField.SortCardByTime = function(self, cardList)
  local sortedList = {}
  for _, Row in pairs(cardList) do
    table.insert(sortedList, Row)
  end
  table.sort(sortedList, function(a, b)
    return a.unlock_time < b.unlock_time
  end)
  return sortedList
end

-- Original source @RoleInfoField.lua, lines 80-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoField][string:GetCurSeletctCard]
RoleInfoField.GetCurSeletctCard = function(self)
  return self.curSeletctCard
end

-- Original source @RoleInfoField.lua, lines 84-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoField][string:SetSimpleHandle]
RoleInfoField.SetSimpleHandle = function(self, handle)
  if self._simpleTips then
    Facade.UIManager:CloseUIByHandle(self._simpleTips)
  end
  self._simpleTips = handle
end

-- Original source @RoleInfoField.lua, lines 91-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoField][string:SetAcheievementIndex]
RoleInfoField.SetAcheievementIndex = function(self, index)
  if self._achievementListIndex ~= index then
    self._achievementListIndex = index
  end
  Module.RoleInfo.Config.Event.evtAchievementListSelectChange:Invoke()
end

-- Original source @RoleInfoField.lua, lines 98-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoField][string:GetAcheievementIndex]
RoleInfoField.GetAcheievementIndex = function(self)
  return self._achievementListIndex
end

-- Original source @RoleInfoField.lua, lines 102-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoField][string:SetAcheievementId]
RoleInfoField.SetAcheievementId = function(self, id)
  if self._achievementId == id then
    self._achievementId = -1
  else
    self._achievementId = id
  end
  Module.RoleInfo.Config.Event.evtAchievementSelectChange:Invoke()
end

-- Original source @RoleInfoField.lua, lines 111-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoField][string:GetAcheievementId]
RoleInfoField.GetAcheievementId = function(self)
  return self._achievementId
end

-- Original source @RoleInfoField.lua, lines 115-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoField][string:SetSocialBadgeId]
RoleInfoField.SetSocialBadgeId = function(self, id)
  if self._socialBadgeId == id then
    return
  else
    self._socialBadgeId = id
  end
  Module.RoleInfo.Config.Event.evtSocialBadgeSelectChange:Invoke()
end

-- Original source @RoleInfoField.lua, lines 124-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoField][string:GetSocialBadgeId]
RoleInfoField.GetSocialBadgeId = function(self)
  return self._socialBadgeId
end

-- Original source @RoleInfoField.lua, lines 128-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoField][string:SetEvaluationDataId]
RoleInfoField.SetEvaluationDataId = function(self, id)
  if self._evaluationDataId == id then
    return
  else
    self._evaluationDataId = id
  end
  Module.RoleInfo.Config.Event.evtDetailEvaluateChange:Invoke()
end

-- Original source @RoleInfoField.lua, lines 137-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoField][string:GetEvaluationDataId]
RoleInfoField.GetEvaluationDataId = function(self)
  return self._evaluationDataId
end

-- Original source @RoleInfoField.lua, lines 141-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoField][string:SetSocialHeroId]
RoleInfoField.SetSocialHeroId = function(self, id)
  if self._socialHeroId == id then
    return
  else
    self._socialHeroId = id
  end
  Module.RoleInfo.Config.Event.evtSocialBadgeHeroChange:Invoke()
end

-- Original source @RoleInfoField.lua, lines 150-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoField][string:GetSocialHeroId]
RoleInfoField.GetSocialHeroId = function(self)
  return self._socialHeroId
end

-- Original source @RoleInfoField.lua, lines 154-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoField][string:GetSocialHeroSyncIds]
RoleInfoField.GetSocialHeroSyncIds = function(self)
  return self._socialHeroSyncIds
end

-- Original source @RoleInfoField.lua, lines 158-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoField][string:GetOpenAchievementList]
RoleInfoField.GetOpenAchievementList = function(self)
  return self._OpenAchievementList
end

-- Original source @RoleInfoField.lua, lines 163-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoField][string:SetSocialChangeSelectId]
RoleInfoField.SetSocialChangeSelectId = function(self, socialType, id)
  if not self._socialChangeSelectId then
    self._socialChangeSelectId = {}
  end
  self._socialChangeSelectId[socialType] = id
end

-- Original source @RoleInfoField.lua, lines 170-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoField][string:GetSocialChangeSelectId]
RoleInfoField.GetSocialChangeSelectId = function(self, socialType)
  if not self._socialChangeSelectId then
    return nil
  end
  return self._socialChangeSelectId[socialType]
end

return RoleInfoField
