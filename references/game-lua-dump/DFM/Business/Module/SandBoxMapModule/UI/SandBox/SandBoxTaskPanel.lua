-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxTaskPanel
-- Debug sources: @SandBoxTaskPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SandBoxTaskPanel = {}

-- Original source @SandBoxTaskPanel.lua, lines 12-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxTaskPanel][string:Ctor]
SandBoxTaskPanel.Ctor = function(self)
  self._wtBGCanvas = self:Wnd("DFCanvasPanel_2", UIWidgetBase)
  self._wtBGCanvas:Visible()
  self._wtTaskTitle = self:Wnd("wQuestNameText", UITextBlock)
  self._wtTaskScrollBox = self:Wnd("wTaskScrollBox", UIScrollBox)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtTaskScrollBox)
  self._wtTaskFocusKey = self:Wnd("WBP_CommonKeyIconBox_110", HDKeyIconBox)
  if self._wtTaskFocusKey then
    self._wtTaskFocusKey:InitByDisplayInputActionName("FocusSandBoxTask", true, 0, false)
  end
  self._mapId = 0
  self.itemList = {}
  self._bShowTask = false
  self._bFocus = false
end

-- Original source @SandBoxTaskPanel.lua, lines 29-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxTaskPanel][string:SetMapId]
SandBoxTaskPanel.SetMapId = function(self, mapId)
  self._mapId = mapId
end

-- Original source @SandBoxTaskPanel.lua, lines 33-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxTaskPanel][string:RefreshQuests]
SandBoxTaskPanel.RefreshQuests = function(self, questList, mapId, bIsBoss, weeklyList)
  loginfo(string.format("[SandBoxTaskPanel] questList count=%d,mapId:%s,bIsBoss:%s", #questList, tostring(mapId), bIsBoss))
  if self:IsAnimationPlaying(self.WBP_StrategicSelectionTask_out) then
    self:StopAnimation(self.WBP_StrategicSelectionTask_out)
  end
  if bIsBoss then
    self._wtTaskTitle:SetText(Module.SandBoxMap.Config.Loc.BossTaskTitleText)
  else
    self._wtTaskTitle:SetText(Module.SandBoxMap.Config.Loc.TaskTitleText)
  end
  self.itemList = {}
  Facade.UIManager:RemoveSubUIByParent(self, self._wtTaskScrollBox)
  Facade.LuaFramingManager:CancelAllFrameTasks(self)
  local questsNum = #questList
  local tasksNum = 0
  if weeklyList then
    tasksNum = #weeklyList
  end
  if bIsBoss and weeklyList then
    for idx, taskInfo in pairs(weeklyList) do
      local function fAddTask(self)
        local itemIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.QuestTraceMapItem, self._wtTaskScrollBox, nil, nil, mapId, idx ~= questsNum or #questList == 0, taskInfo)
        
        itemIns = getfromweak(itemIns)
        table.insert(self.itemList, instanceId)
        loginfo("[SandBoxTaskPanel] addsubui", instanceId)
        if #self.itemList == questsNum + tasksNum and self._bFocus then
          self:FocusTask(false)
          self:FocusTask(true)
        end
      end
      
      loginfo("[SandBoxTaskPanel] addtask", idx)
      Facade.LuaFramingManager:RegisterFrameTask(fAddTask, self)
    end
  end
  if questsNum ~= 0 then
    for idx, questInfo in ipairs(questList) do
      local function fAddTask(self)
        local itemIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.QuestTraceMapItem, self._wtTaskScrollBox, nil, questInfo, mapId, idx ~= questsNum)
        
        itemIns = getfromweak(itemIns)
        table.insert(self.itemList, instanceId)
        loginfo("[SandBoxTaskPanel] addsubui", instanceId)
        if #self.itemList == questsNum + tasksNum and self._bFocus then
          self:FocusTask(false)
          self:FocusTask(true)
        end
      end
      
      loginfo("[SandBoxTaskPanel] addtask", idx)
      Facade.LuaFramingManager:RegisterFrameTask(fAddTask, self)
    end
  end
end

-- Original source @SandBoxTaskPanel.lua, lines 91-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxTaskPanel][string:PlayInAnim]
SandBoxTaskPanel.PlayInAnim = function(self)
  loginfo("[SandBoxTaskPanel] PlayInAnim")
  self:SetShowTask(true)
  self:Show()
  self:PlayAnimation(self.WBP_StrategicSelectionTask_in, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
end

-- Original source @SandBoxTaskPanel.lua, lines 98-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxTaskPanel][string:PlayOutAnim]
SandBoxTaskPanel.PlayOutAnim = function(self)
  loginfo("[SandBoxTaskPanel] PlayOutAnim")
  self:SetShowTask(false)
  self:PlayAnimation(self.WBP_StrategicSelectionTask_out, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  self:FocusTask(false)
end

-- Original source @SandBoxTaskPanel.lua, lines 105-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxTaskPanel][string:OnAnimFinished]
SandBoxTaskPanel.OnAnimFinished = function(self, anim)
  if self.WBP_StrategicSelectionTask_out == anim then
    self:Hide()
    loginfo("[SandBoxTaskPanel] OnAnimFinished:Collapsed")
  end
end

-- Original source @SandBoxTaskPanel.lua, lines 112-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxTaskPanel][string:OnClose]
SandBoxTaskPanel.OnClose = function(self)
  loginfo("[SandBoxTaskPanel] OnClose")
  if self.delayHandler then
    Timer.CancelDelay(self.delayHandler)
    self.delayHandler = nil
  end
  Facade.UIManager:RemoveSubUIByParent(self, self._wtTaskScrollBox)
end

-- Original source @SandBoxTaskPanel.lua, lines 121-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxTaskPanel][string:SetShowTask]
SandBoxTaskPanel.SetShowTask = function(self, bShow)
  loginfo("[SandBoxTaskPanel] SetShowTask:" .. tostring(bShow))
  self._bShowTask = bShow
end

-- Original source @SandBoxTaskPanel.lua, lines 126-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxTaskPanel][string:CheckIsShowTask]
SandBoxTaskPanel.CheckIsShowTask = function(self)
  loginfo("[SandBoxTaskPanel] CheckIsShowTask:" .. tostring(self._bShowTask))
  return self._bShowTask
end

-- Original source @SandBoxTaskPanel.lua, lines 131-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxTaskPanel][string:OnShow]
SandBoxTaskPanel.OnShow = function(self)
  loginfo("[SandBoxTaskPanel] OnShow")
end

-- Original source @SandBoxTaskPanel.lua, lines 135-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxTaskPanel][string:OnHide]
SandBoxTaskPanel.OnHide = function(self)
  loginfo("[SandBoxTaskPanel] OnHide")
  Facade.LuaFramingManager:CancelAllFrameTasks(self)
  self:FocusTask(false)
end

-- Original source @SandBoxTaskPanel.lua, lines 142-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxTaskPanel][string:FocusTask]
SandBoxTaskPanel.FocusTask = function(self, bFocus)
  if not IsHD() then
    return
  end
  self._bFocus = bFocus
  loginfo("[SandBoxTaskPanel] FocusTask", bFocus)
  if bFocus then
    if not self._wtNavGroup then
      self._wtNavGroup = WidgetUtil.RegisterNavigationGroup(self._wtTaskScrollBox, self, "Hittest")
      self._wtNavGroup:AddNavWidgetToArray(self._wtTaskScrollBox)
      self._wtNavGroup:SetScrollRecipient(self._wtTaskScrollBox)
      self._wtNavGroup:SetNavSelectorWidgetVisibility(true)
      self._wtNavGroup:MarkIsStackControlGroup()
    end
    local itemIns, instanceId = Facade.UIManager:GetSubUI(self, UIName2ID.QuestTraceMapItem, self.itemList[1])
    local item = getfromweak(itemIns)
    if item then
      if not item:CheckIdSelected() then
        item:_OnItemClick()
      end
      WidgetUtil.SetUserFocusToWidget(item, true)
    end
  elseif self._wtNavGroup then
    WidgetUtil.RemoveOneNavigationGroup(self._wtNavGroup)
    self._wtNavGroup = nil
  end
end

return SandBoxTaskPanel
