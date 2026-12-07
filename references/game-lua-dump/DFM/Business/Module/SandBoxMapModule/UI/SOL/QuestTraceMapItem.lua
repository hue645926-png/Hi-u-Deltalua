-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SandBoxMapModule.UI.SOL.QuestTraceMapItem
-- Debug sources: @QuestTraceMapItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local QuestTraceMapItem = {}

-- Original source @QuestTraceMapItem.lua, lines 10-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.QuestTraceMapItem][string:Ctor]
QuestTraceMapItem.Ctor = function(self)
  self._wtQuestTitle = self:Wnd("wtStrategicQuestTitleBtn", UIWidgetBase)
  self._wtQuestTitleBtn = self._wtQuestTitle:Wnd("DFButton_QuestItem", UIButton)
  self._wtQuestTitleBtn:Event("OnClicked", self._OnItemClick, self)
  self._wtQuestNameText = self._wtQuestTitle:Wnd("DFTextBlock_QuestName", UITextBlock)
  self._wtQuestType = self._wtQuestTitle:Wnd("WBP_TaskSystemCommonQuestType", UIWidgetBase)
  self._wtSeasonStarPanel = self._wtQuestTitle:Wnd("DFHorizontalBox_77", UIWidgetBase)
  self._wtStarIcon = self._wtQuestTitle:Wnd("DFImage_1", UIWidgetBase)
  self._wtMissionIcon = self._wtQuestTitle:Wnd("DFImage", UIWidgetBase)
  self._wtStarText = self._wtQuestTitle:Wnd("DFTextBlock_182", UITextBlock)
  self._wtQuestContent = self:Wnd("DFVerticalBox_All", UIWidgetBase)
  self._wtQuestConditionBox = self:Wnd("wChallengeItemBox", UIWidgetBase)
  self._wtQuestObjectiveBox = self:Wnd("wMissionBtnBox", UIWidgetBase)
  self._wtQuestConditionBox:ClearChildren()
  self._wtQuestObjectiveBox:ClearChildren()
  self._mapId = nil
  self._bSelected = false
  self._wtQuestTitle:SetSelectedType(self._bSelected)
  self._wtQuestContent:Collapsed()
end

-- Original source @QuestTraceMapItem.lua, lines 39-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.QuestTraceMapItem][string:OnInitExtraData]
QuestTraceMapItem.OnInitExtraData = function(self, questInfo, mapId, bShowUnderLine, taskInfo)
  if questInfo then
    self:_InitByQuest(questInfo, mapId, bShowUnderLine)
  else
    self:_InitByTask(taskInfo, mapId, bShowUnderLine)
  end
end

-- Original source @QuestTraceMapItem.lua, lines 47-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.QuestTraceMapItem][string:OnOpen]
QuestTraceMapItem.OnOpen = function(self)
  self:_AddEventListener()
end

-- Original source @QuestTraceMapItem.lua, lines 51-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.QuestTraceMapItem][string:OnClose]
QuestTraceMapItem.OnClose = function(self)
  self:_RemoveEventListener()
  Facade.UIManager:RemoveSubUIByParent(self, self._wtQuestObjectiveBox)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtQuestConditionBox)
end

-- Original source @QuestTraceMapItem.lua, lines 57-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.QuestTraceMapItem][string:OnShow]
QuestTraceMapItem.OnShow = function(self)
  loginfo("[SandBoxTaskPanel] QuestTraceMapItem OnShow")
end

-- Original source @QuestTraceMapItem.lua, lines 61-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.QuestTraceMapItem][string:OnHide]
QuestTraceMapItem.OnHide = function(self)
  loginfo("[SandBoxTaskPanel] QuestTraceMapItem OnHide")
  Facade.LuaFramingManager:CancelAllFrameTasks(self)
end

-- Original source @QuestTraceMapItem.lua, lines 67-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.QuestTraceMapItem][string:_AddEventListener]
QuestTraceMapItem.AddEventListener = function(self)
end

-- Original source @QuestTraceMapItem.lua, lines 74-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.QuestTraceMapItem][string:_InitByQuest]
QuestTraceMapItem.InitByQuest = function(self, questInfo, mapId, bShowUnderLine)
  if questInfo == nil then
    logwarning(" QuestTraceMapItem OnInitExtraData : questInfo is nil ")
    return
  end
  self._wtSeasonStarPanel:Collapsed()
  self._mapId = mapId
  self._wtQuestNameText:SetText(questInfo.name)
  self._wtQuestType:_UpdateTagByQuest(questInfo)
  if questInfo.type == QuestType.SeasonQuest then
    self:_InitSeasonQuestInfo(questInfo)
  end
  self._wtQuestTitle:SetLineVisible(bShowUnderLine)
  self:_InitQuestCondition(questInfo)
  self:_InitQuestObjective(questInfo)
end

-- Original source @QuestTraceMapItem.lua, lines 93-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.QuestTraceMapItem][string:_InitByTask]
QuestTraceMapItem.InitByTask = function(self, taskInfo, mapId, bShowUnderLine)
  if taskInfo == nil then
    logwarning(" QuestTraceMapItem OnInitExtraData : taskInfo is nil ")
    return
  end
  self._wtSeasonStarPanel:Collapsed()
  self._mapId = mapId
  self._wtQuestNameText:SetText(taskInfo.name)
  local rebithline = Server.QuestServer:GetRebirthlineById(taskInfo._rebirthlineId)
  self._wtQuestType:SetRebirthWeeklyText(rebithline)
  self._wtQuestTitle:SetLineVisible(bShowUnderLine)

  local function fAddSubTask(self)
    local itemIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.QuestTraceMapObjectiveItem, self._wtQuestObjectiveBox, nil, nil, nil)
    itemIns = getfromweak(itemIns)
    itemIns:InitByWeeklyTasks(taskInfo)
  end

  Facade.LuaFramingManager:RegisterFrameTask(fAddSubTask, self)
end

-- Original source @QuestTraceMapItem.lua, lines 116-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.QuestTraceMapItem][string:_OnItemClick]
QuestTraceMapItem.OnItemClick = function(self)
  self._bSelected = not self._bSelected
  self._wtQuestTitle:SetSelectedType(self._bSelected)
  if self._bSelected then
    self._wtQuestContent:SelfHitTestInvisible()
  else
    self._wtQuestContent:Collapsed()
  end
end

-- Original source @QuestTraceMapItem.lua, lines 126-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.QuestTraceMapItem][string:_InitQuestCondition]
QuestTraceMapItem.InitQuestCondition = function(self, questInfo)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtQuestConditionBox)
  local conditions = questInfo:GetAllQusetConditions()
  if 0 < #conditions then
    self._wtQuestConditionBox:SelfHitTestInvisible()
    for idx, conditionInfo in ipairs(conditions) do
      local function fAddSubTask(self)
        Facade.UIManager:AddSubUI(self, UIName2ID.QuestConditionItem, self._wtQuestConditionBox, nil, conditionInfo, idx)
      end
      
      Facade.LuaFramingManager:RegisterFrameTask(fAddSubTask, self)
    end
  else
    self._wtQuestConditionBox:Collapsed()
  end
end

-- Original source @QuestTraceMapItem.lua, lines 142-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.QuestTraceMapItem][string:_InitQuestObjective]
QuestTraceMapItem.InitQuestObjective = function(self, questInfo)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtQuestObjectiveBox)
  for idx, objInfo in ipairs(questInfo:GetQusetObjectives()) do
    if objInfo.bIsFinsih == false then
      for _, id in ipairs(objInfo.mapId) do
        if self._mapId == id then
          local function fAddSubTask(self)
            Facade.UIManager:AddSubUI(self, UIName2ID.QuestTraceMapObjectiveItem, self._wtQuestObjectiveBox, nil, objInfo, idx)
          end
          
          Facade.LuaFramingManager:RegisterFrameTask(fAddSubTask, self)
          break
        end
      end
    end
  end
end

-- Original source @QuestTraceMapItem.lua, lines 159-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.QuestTraceMapItem][string:_InitSeasonQuestInfo]
QuestTraceMapItem.InitSeasonQuestInfo = function(self, questInfo)
  local questlineInfo = Server.QuestServer:GetSeasonLineData(questInfo._seasonLineID)
  if questlineInfo then
    local stageInfo = questlineInfo:GetStageInfoByID(questInfo._seasonStageID)
    local groupInfo = questlineInfo:GetGroupInfo(questInfo._seasonGroupID)
    if stageInfo and groupInfo then
      self._wtSeasonStarPanel:SelfHitTestInvisible()
      if questlineInfo:IsMainGroup(questInfo._seasonStageID, questInfo._seasonGroupID) then
        self._wtStarIcon:Collapsed()
        self._wtMissionIcon:Collapsed()
        self._wtStarText:Collapsed()
      else
        self._wtStarIcon:SelfHitTestInvisible()
        self._wtMissionIcon:Collapsed()
        self._wtStarText:SetText(string.format(Module.Quest.Config.Loc.QuestSeasonStarNum, groupInfo.rewardStar))
        self._wtStarText:SelfHitTestInvisible()
      end
    else
      logerror("QuestTraceMapItem: StageInfo or GroupInfo Invalid")
    end
  else
    logerror("QuestTraceMapItem: Invalid questline Info")
  end
end

-- Original source @QuestTraceMapItem.lua, lines 197-199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.QuestTraceMapItem][string:CheckIdSelected]
QuestTraceMapItem.CheckIdSelected = function(self)
  return self._bSelected
end

return QuestTraceMapItem
