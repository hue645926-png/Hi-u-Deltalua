-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.QuestModule.UI.Season.QuestSeasonConditionItem
-- Debug sources: @QuestSeasonConditionItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local QuestSeasonConditionItem = {}

-- Original source @QuestSeasonConditionItem.lua, lines 12-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonConditionItem][string:Ctor]
QuestSeasonConditionItem.Ctor = function(self)
  self._descText = self:Wnd("wDescRichText", UITextBlock)
  self._decoLine = self:Wnd("DFImage", UIWidgetBase)
  self._desc = ""
  self._progressNum = 0
  self._goal = 0
end

-- Original source @QuestSeasonConditionItem.lua, lines 21-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonConditionItem][string:OnInitExtraData]
QuestSeasonConditionItem.OnInitExtraData = function(self, description)
  self._desc = description
end

-- Original source @QuestSeasonConditionItem.lua, lines 25-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonConditionItem][string:SetProgress]
QuestSeasonConditionItem.SetProgress = function(self, progressNum, goal)
  self._progressNum = progressNum
  self._goal = goal
  self:_UpdateView()
end

-- Original source @QuestSeasonConditionItem.lua, lines 32-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonConditionItem][string:SetProgressByType]
QuestSeasonConditionItem.SetProgressByType = function(self, type, value)
  self._progressNum = Server.QuestServer:GetConditionProgress(type, value)
  self._goal = Server.QuestServer:GetConditionGoal(type, value)
  self:_UpdateView()
end

-- Original source @QuestSeasonConditionItem.lua, lines 38-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonConditionItem][string:_UpdateView]
QuestSeasonConditionItem.UpdateView = function(self)
  if self._progressNum == nil or self._goal == nil then
    logerror("Invalid progress or goal")
    return
  end
  local str = string.format(Module.Quest.Config.Loc.QuestSeasonConditionProgress, self._progressNum, self._goal)
  self._descText:SetText(str .. self._desc)
  if self._progressNum >= self._goal then
    self:SetType(1)
  else
    self:SetType(0)
  end
end

-- Original source @QuestSeasonConditionItem.lua, lines 52-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonConditionItem][string:SetHideDecoLine]
QuestSeasonConditionItem.SetHideDecoLine = function(self, bShouldHide)
  if bShouldHide == true then
    self._decoLine:Collapsed()
  else
    self._decoLine:SelfHitTestInvisible()
  end
end

-- Original source @QuestSeasonConditionItem.lua, lines 60-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonConditionItem][string:OnHide]
QuestSeasonConditionItem.OnHide = function(self)
  self._desc = ""
  self._progressNum = 0
  self._goal = 0
end

return QuestSeasonConditionItem
