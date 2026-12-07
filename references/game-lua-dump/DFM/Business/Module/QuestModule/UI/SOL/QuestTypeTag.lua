-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.QuestModule.UI.SOL.QuestTypeTag
-- Debug sources: @QuestTypeTag.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local QuestTypeTag = {}

-- Original source @QuestTypeTag.lua, lines 8-11.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestTypeTag][string:Ctor]
QuestTypeTag.Ctor = function(self)
  self._wtIcon = self:Wnd("DFSizeBox_0", UIWidgetBase)
  self._wtTextBlock = self:Wnd("DFTextBlock_QuestType", UITextBlock)
end

-- Original source @QuestTypeTag.lua, lines 14-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestTypeTag][string:_UpdateTagByQuest]
QuestTypeTag.UpdateTagByQuest = function(self, questInfo)
  self._wtIcon:Collapsed()
  if questInfo.type == QuestType.Mission then
    self._wtTextBlock:SetText(Module.Quest.Config.Loc.QuestTypeLocMission)
    self:SetColorType(2)
  elseif questInfo.type == QuestType.ImportantQuest then
    self._wtTextBlock:SetText(Module.Quest.Config.Loc.QuestTypeLocImportant)
    self:SetColorType(1)
  elseif questInfo.type == QuestType.Branch then
    self._wtTextBlock:SetText(Module.Quest.Config.Loc.QuestTypeLocBranch)
    self:SetColorType(3)
  elseif questInfo.type == QuestType.SeasonQuest then
    local questlineInfo = Server.QuestServer:GetSeasonLineData(questInfo._seasonLineID)
    if questlineInfo then
      if questlineInfo:IsMainGroup(questInfo._seasonStageID, questInfo._seasonGroupID) then
        self:SetColorType(0)
      else
        self:SetColorType(4)
      end
      local groupInfo = questlineInfo:GetGroupInfo(questInfo._seasonGroupID)
      if groupInfo then
        self._wtTextBlock:SetText(groupInfo.titleName)
      end
    end
  elseif questInfo.type == QuestType.FateQuest then
    self._wtTextBlock:SetText(Module.Quest.Config.Loc.QuestSeasonContract)
    self:SetColorType(5)
  elseif questInfo.type == QuestType.BossPrologueQuest then
    local rebirthId = questInfo:GetRebirthlineId()
    local rebirthInfo = Server.QuestServer:GetRebirthlineById(rebirthId)
    if rebirthInfo == nil then
      logerror("[QuestTypeTag] _UpdateTagByQuest invalid rebirthline", rebirthId)
      return
    end
    self._wtTextBlock:SetText(rebirthInfo.textTagPrerequest)
    self:SetColorType(6)
    self._wtIcon:SelfHitTestInvisible()
  elseif questInfo.type == QuestType.BossQuest or questInfo.type == QuestType.SoldierQuest then
    local rebirthId = questInfo:GetRebirthlineId()
    local rebirthInfo = Server.QuestServer:GetRebirthlineById(rebirthId)
    if rebirthInfo == nil then
      logerror("[QuestTypeTag] _UpdateTagByQuest invalid rebirthline", rebirthId)
      return
    end
    self._wtTextBlock:SetText(rebirthInfo.textTagChallenge)
    self:SetColorType(6)
    self._wtIcon:SelfHitTestInvisible()
  end
end

-- Original source @QuestTypeTag.lua, lines 69-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestTypeTag][string:SetRebirthWeeklyText]
QuestTypeTag.SetRebirthWeeklyText = function(self, rebirthLine)
  if rebirthLine then
    self._wtTextBlock:SetText(rebirthLine.textTagWeekly)
  end
  self:SetColorType(6)
  self._wtIcon:SelfHitTestInvisible()
end

return QuestTypeTag
