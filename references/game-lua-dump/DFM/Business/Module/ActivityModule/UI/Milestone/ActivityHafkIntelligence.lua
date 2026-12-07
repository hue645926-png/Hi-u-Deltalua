-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ActivityModule.UI.Milestone.ActivityHafkIntelligence
-- Debug source: @ActivityHafkIntelligence.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ActivityModule/UI/Milestone/ActivityHafkIntelligence.lua
-- Native chunk: module_bytecode/000163_ActivityHafkIntelligence.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMActivity)
local ActivityHafkIntelligence = ui("ActivityHafkIntelligence")
local ActivityConfig = Module.Activity.Config
local ActivityLogic = require("DFM.Business.Module.ActivityModule.Logic.ActivityLogic")
local UKismetInputLibrary = import("KismetInputLibrary")
local ActivityFinalRewardView = require("DFM.Business.Module.ActivityModule.UI.Moss.ActivityFinalRewardView")
local ActivityClaimAllBtn = require("DFM.Business.Module.ActivityModule.UI.CommonUI.ActivityClaimAllBtn")
local ActivityTaskRefreshTime = require("DFM.Business.Module.ActivityModule.UI.CommonUI.ActivityTaskRefreshTime")
local NavigationAgent = require("DFM.Business.DataStruct.Common.Agent.NavigationAgent")
local InputBindingAgent = require("DFM.Business.DataStruct.Common.Agent.InputBindingAgent")
local ScrollViewLength = 7

function ActivityHafkIntelligence:Ctor()
  self._activityID = 0
  self._milestonesReward = {}
  self._allTask = {}
  self._task = {}
  self._taskSOL = {}
  self._taskMP = {}
  self._navMgr = NavigationAgent.Create(self)
  self._tabIndex = 1
  self._wtTabGroupBox = UIUtil.WndTabGroupBox(self, "WBP_Activity_Tab3", self._OnGroupBoxCount, self._OnGroupBoxWidget, self._OnGroupBoxIndexChanged)
  self._wtTabListReddot = {}
  self._wtMaxRewardPanel = self:Wnd("WBP_Activity_FinalReward_C_0", ActivityFinalRewardView)
  self._wtTaskRefreshTime = self:Wnd("WBP_Activity_TaskTime", ActivityTaskRefreshTime)
  self._wtCurrencyImg = self:Wnd("DFImage_546", UIImage)
  self._wtCurrencyTitle = self:Wnd("DFTextBlock_1", UITextBlock)
  self._wtCurrencytxt = self:Wnd("DFTextBlock_92", UITextBlock)
  self._wtCommonMask = self:Wnd("WBP_Activity_CommonMask", UIWidgetBase)
  self._wtTaskScrollBox = UIUtil.WndScrollGridBox(self, "DFScrollGridBox_59", self._OnGetCurrencyCount, self._OnProcessCurrencyWidget)
  self._wtRewardScrollBox = UIUtil.WndWaterfallScrollBox(self, "DFScrollGridBox_164", self._OnGetRewardCount, self._OnProcessRewardWidget, nil, self._OnCreateItemSize)
  self._oldPosition = 0
  self._leftPosition = 0
  self._rightPosition = 0
  self._rewardScrollBoxIndexBase = 1
  self._wtFinalRewardContainer = self:Wnd("DFCanvasPosReContainer_2", UIWidgetBase)
  self._wtRightContentsPanel = self:Wnd("DFCanvasPanel_84", UIWidgetBase)
  if DFHD_LUA == 1 then
    self._wtLeftbtn = self:Wnd("DFButton_69", UIButton)
    self._wtRightbtn = self:Wnd("DFButton", UIButton)
    self._wtLeftbtn:Event("OnReleased", self._OnLeftbtnClick, self)
    self._wtRightbtn:Event("OnReleased", self._OnRightbtnClick, self)
    self._wtLeftbtn:Event("OnPressed", self._OnLeftbtnPress, self)
    self._wtRightbtn:Event("OnPressed", self._OnRightbtnPress, self)
  end
  self._wtAllClaimBtn = self:Wnd("WBP_Activity_ClaimAllBtn", ActivityClaimAllBtn)
  self._wtTaskPaddingBox = self:Wnd("DFCanvasPosReContainer_3", UIWidgetBase)
  self._wtRewardPaddingBox = self:Wnd("PlatformPaddingBox_0", UIWidgetBase)
  self._wtHotzone = {
    self._wtTaskScrollBox,
    self._wtRewardPaddingBox
  }
  self:InjectLua()
  if IsHD() then
    self._wtTabGroupBox.WBP_GamepadKeyIconBox_Left:SetOnlyDisplayOnGamepad(true)
    self._wtTabGroupBox.WBP_GamepadKeyIconBox_Right:SetOnlyDisplayOnGamepad(true)
    self._wtTabGroupBox.WBP_GamepadKeyIconBox_Left:InitByDisplayInputActionName("Common_SwitchToPrevTab_Trigger", true, 0.0, false)
    self._wtTabGroupBox.WBP_GamepadKeyIconBox_Right:InitByDisplayInputActionName("Common_SwitchToNextTab_Trigger", true, 0.0, false)
    self._wtTabGroupBox.WBP_GamepadKeyIconBox_Left:Visible()
    self._wtTabGroupBox.WBP_GamepadKeyIconBox_Right:Visible()
    self._inputMgr = InputBindingAgent.New(self)
    self._inputMgr:AddSummary("ChooseFinalReward", {
      actionName = "Common_ButtonTop_Gamepad",
      displayName = ActivityConfig.Loc.ChooseFinalReward,
      optionalStr = ActivityConfig.Loc.ChooseFinalReward,
      func = self._OnChooseFinalReward,
      caller = self
    }, true, false)
    self._wtAllClaimBtn._wtAllClaimBtn:SetDisplayInputAction("Common_ButtonLeft_Gamepad", false, nil, true)
  end
end

function ActivityHafkIntelligence:IndexLua2C(idx)
  if self._rewardScrollBoxIndexBase == 0 then
    return idx - 1
  else
    return idx
  end
end

function ActivityHafkIntelligence:OnShowBeginRefresh()
  self._wtTabGroupBox:SetTabIndex(0)
  self:_InitEvent()
  if not self._activityID then
    return
  end
  self:RefreshUI()
  self:_MoveToRewardIndex()
end

function ActivityHafkIntelligence:_InitNavigation()
  if not IsHD() then
    return
  end
  logwarning("[finnywxu] ActivityHafkIntelligence create navgroups")
  self._navMgr:CreateGroup({
    id = "Root",
    rootWidget = self,
    members = {}
  })
  self._navMgr:CreateGroup({
    id = "MilestoneRewards",
    rootWidget = self._wtRewardScrollBox,
    members = {
      self._wtRewardScrollBox
    },
    bStack = false,
    bShowSelector = false,
    scrollRecipient = self._wtRewardScrollBox
  })
  self._navMgr:CreateGroup({
    id = "FinalReward",
    rootWidget = self._wtFinalRewardContainer,
    members = {
      self._wtFinalRewardContainer
    },
    bStack = false,
    bShowSelector = true
  })
  self._navMgr:CreateGroup({
    id = "RightPanel",
    rootWidget = self._wtRightContentsPanel,
    members = {
      self._wtRightContentsPanel
    },
    scrollRecipient = self._wtTaskScrollBox,
    bStack = false,
    bShowSelector = true
  })
  self._navMgr:BuildGroupTree(self)
end

function ActivityHafkIntelligence:_BindGamepadHandles()
  if not IsHD() then
    return
  end
  if not self._claimAllHandle then
    self._claimAllHandle = self:AddInputActionBinding("Common_ButtonLeft_Gamepad", EInputEvent.IE_Pressed, self._wtAllClaimBtn._OnAllClaimBtnClick, self._wtAllClaimBtn, EDisplayInputActionPriority.UI_Stack)
  end
  if not self._tabGamepadHandles then
    self._tabGamepadHandles = {
      self:AddInputActionBinding("Common_SwitchToPrevTab_Trigger", EInputEvent.IE_Pressed, self._wtTabGroupBox.OnPrev, self._wtTabGroupBox, EDisplayInputActionPriority.UI_Stack),
      self:AddInputActionBinding("Common_SwitchToNextTab_Trigger", EInputEvent.IE_Pressed, self._wtTabGroupBox.OnNext, self._wtTabGroupBox, EDisplayInputActionPriority.UI_Stack)
    }
  end
end

function ActivityHafkIntelligence:OnShowBeginSetDefaultFocus()
  local popLayerCtrl = Facade.UIManager:GetLayerControllerByType(EUILayer.Pop)
  if popLayerCtrl and not popLayerCtrl:TryGetLastPopUI() then
    self:SetDefaultFocus()
    logwarning("[finnywxu] ActivityHafkIntelligence try focus")
  end
end

function ActivityHafkIntelligence:OnShowBegin()
  self:OnShowBeginRefresh()
  self:_InitNavigation()
  self:_BindGamepadHandles()
  self:OnShowBeginSetDefaultFocus()
end

function ActivityHafkIntelligence:SetDefaultFocus()
  logwarning("[finnywxu] ActivityHafkIntelligence default focus")
  if not self._activityID then
    return
  end
  local activityInfo = Server.ActivityServer:GetActivityInfoByActivityID(self._activityID)
  if not activityInfo then
    return
  end
  local receivableMilestone = ActivityLogic.GetFirstReward_Milestone(activityInfo)
  local receivableTask = ActivityLogic.GetFirstReward_Tasks(activityInfo)
  if receivableMilestone then
    if receivableMilestone == #activityInfo.milestone_award then
      self._navMgr:FocusGroup("FinalReward")
      Timer.DelayCall(0, CreateCallBack(function()
        self._wtMaxRewardPanel._wtMaxRewardIcon:SetFocus()
      end, self))
    else
      self._navMgr:FocusGroup("MilestoneRewards")
      self._wtRewardScrollBox:ScrollToItem(receivableMilestone, false, true, 15.0, 0.5, true)
      Timer.DelayCall(0, CreateCallBack(function()
        local item = self._wtRewardScrollBox:GetItemByIndex(self:IndexLua2C(receivableMilestone))
        if isvalid(item) then
          item:SetDefaultFocus()
        end
      end, self))
    end
  elseif receivableTask then
    self._navMgr:FocusGroup("RightPanel")
    self._wtTaskScrollBox:ScrollToItem(receivableTask, false, true, 15.0, 0.5, true)
    Timer.DelayCall(0, CreateCallBack(function()
      local item = self._wtTaskScrollBox:GetItemByIndex(self:IndexLua2C(receivableTask))
      if isvalid(item) then
        item._wtRewardIcon:SetFocus()
      end
    end, self))
  else
    local focusIdx = 1
    for milestoneIdx, reward in ipairs(activityInfo.milestone_award) do
      if not reward.prop[1].received then
        focusIdx = milestoneIdx
        break
      end
    end
    self._wtRewardScrollBox:ScrollToItem(self:IndexLua2C(focusIdx), false, true, 15.0, 0.5, true)
    Timer.DelayCall(0, CreateCallBack(function()
      local item = self._wtRewardScrollBox:GetItemByIndex(self:IndexLua2C(focusIdx))
      if isvalid(item) then
        item:SetDefaultFocus()
      end
    end, self))
  end
end

function ActivityHafkIntelligence:OnShow()
end

function ActivityHafkIntelligence:RefreshInputSummary()
  if not IsHD() then
    return
  end
  if self:_AllowChooseFinalReward() then
    self._inputMgr:Activate("ChooseFinalReward", true)
  else
    self._inputMgr:Deactivate("ChooseFinalReward", true)
  end
end

function ActivityHafkIntelligence:_AllowChooseFinalReward()
  if not self._activityID then
    return false
  end
  local activityInfo = Server.ActivityServer:GetActivityInfoByActivityID(self._activityID)
  if not activityInfo then
    return false
  end
  local choiceInfo = Server.ActivityServer:GetMilestoneFinalRewardChoiceInfo(activityInfo.milestone_award)
  if choiceInfo == false then
    return false
  end
  if choiceInfo.received then
    return false
  end
  return true
end

function ActivityHafkIntelligence:_OnChooseFinalReward()
  if not self:_AllowChooseFinalReward() then
    return
  end
  self._wtMaxRewardPanel:OnPickRewardButtonClicked()
end

function ActivityHafkIntelligence:_InitEvent()
  self:AddLuaEvent(Server.ActivityServer.Events.evtActivityTaskChange, self.RefreshUI, self)
  self:AddLuaEvent(Server.ActivityServer.Events.evtActivityInfoUpdate, self.RefreshUI, self)
end

function ActivityHafkIntelligence:_RemoveEvent()
  self:RemoveAllLuaEvent()
end

function ActivityHafkIntelligence:OnInitExtraData(activityID, indexBaseMode)
  self._activityID = activityID
  self._rewardScrollBoxIndexBase = indexBaseMode or 1
  if not indexBaseMode then
    logerror("[finnywxu] ActivityHafkIntelligence indexBaseMode not set, default to 1")
  else
    logwarning("[finnywxu] ActivityHafkIntelligence indexBaseMode: ", indexBaseMode)
  end
end

function ActivityHafkIntelligence:OnHideBegin()
  self:_RemoveEvent()
  if IsHD() then
    self._navMgr:RemoveAllGroups()
    self._inputMgr:DeactivateAll()
    if self._claimAllHandle then
      self:RemoveInputActionBinding(self._claimAllHandle)
      self._claimAllHandle = nil
    end
    if self._tabGamepadHandles then
      for _, handle in pairs(self._tabGamepadHandles) do
        self:RemoveInputActionBinding(handle)
      end
      self._tabGamepadHandles = nil
    end
  end
end

function ActivityHafkIntelligence:OnClose()
  self._wtHotzone = nil
end

function ActivityHafkIntelligence:_MoveToRewardIndex()
  local index = ActivityLogic.MoveToRewardIndex(self._activityID)
  if index then
    self._wtRewardScrollBox:ScrollToItem(index - 1, false, false, 10, 0, false)
  end
end

function ActivityHafkIntelligence:RefreshUI()
  if not self._activityID then
    return
  end
  if self._wtCommonMask then
    self._wtCommonMask:SelfHitTestInvisible()
  end
  self:_InitTaskByModel()
  self._wtTaskScrollBox:RefreshAllItems()
  self._wtRewardScrollBox:RefreshAllItems()
  self:RefreshFinalReward()
  self:RefreshCurrency()
  self:RefreshActivityTime()
  self:_SetClaimBtnType()
  self:RefreshInputSummary()
  Timer.DelayCall(0, CreateCallBack(self.SetDefaultFocus, self))
end

function ActivityHafkIntelligence:_InitTaskByModel()
  self._allTask = {}
  self._task = {}
  self._taskSOL = {}
  self._taskMP = {}
  local taskInfos = Server.ActivityServer:GetTaskInfosByActivityID(self._activityID)
  if taskInfos then
    self._allTask = taskInfos
    for _, taskInfo in ipairs(taskInfos) do
      if taskInfo.mode_tag == 0 or taskInfo.mode_tag == 1 then
        table.insert(self._taskSOL, taskInfo)
      elseif taskInfo.mode_tag == 2 then
        table.insert(self._taskMP, taskInfo)
      end
    end
  end
  if not next(self._taskSOL) then
    self._task = self._taskMP
  elseif not next(self._taskMP) then
    self._task = self._taskSOL
  else
    self._task = self._tabIndex == 1 and self._taskSOL or self._taskMP
  end
  if next(self._taskSOL) and next(self._taskMP) then
    self._wtTabGroupBox:SelfHitTestInvisible()
    self:RefreshTabReddot()
  else
    self._wtTabGroupBox:Collapsed()
  end
end

function ActivityHafkIntelligence:RefreshCurrency()
  self._wtCurrencyTitle:SetText(ActivityConfig.Loc.CurrentCumulative)
  local activityInfo = Server.ActivityServer:GetActivityInfoByActivityID(self._activityID)
  if activityInfo == nil then
    return
  end
  if activityInfo.currency_num then
    self._wtCurrencytxt:SetText(string.format("%d", activityInfo.currency_num))
  end
  if activityInfo.currency_id then
    local itemData = ItemBase:New(activityInfo.currency_id)
    self._wtCurrencyImg:AsyncSetImagePath(itemData.itemIconPath)
  end
end

function ActivityHafkIntelligence:RefreshActivityTime()
  self._wtTaskRefreshTime:ActivateCountDownTimer(self._activityID)
end

function ActivityHafkIntelligence:RefreshFinalReward()
  self._wtMaxRewardPanel:RefreshMaxIcon(self._activityID)
  Server.ActivityServer:CheckMilestoneFinalRewardFallback(self._activityID, CreateCallBack(self.RefreshFinalReward, self))
end

function ActivityHafkIntelligence:RefreshTaskReddot(taskList)
  if not taskList then
    return false
  end
  for index, taskInfo in ipairs(taskList) do
    if taskInfo.state == ActivityTaskState.ActivityTaskStateCompleted then
      return true
    end
  end
  return false
end

function ActivityHafkIntelligence:RefreshTabReddot(taskList)
  if self._wtTabListReddot[1] and self._wtTabListReddot[2] then
    self._wtTabListReddot[1]:SetReddotVisible(self:RefreshTaskReddot(self._taskSOL), EReddotType.Normal)
    self._wtTabListReddot[2]:SetReddotVisible(self:RefreshTaskReddot(self._taskMP), EReddotType.Normal)
  end
end

function ActivityHafkIntelligence:_SetClaimBtnType()
  local bReceive = self:RefreshTaskReddot(self._allTask)
  self._wtAllClaimBtn:SetClaimBtnType(self._activityID, bReceive)
end

function ActivityHafkIntelligence:_OnGroupBoxCount()
  return 2
end

function ActivityHafkIntelligence:_OnGroupBoxWidget(position, itemWidget)
  local index = position + 1
  local redTrie = Module.ReddotTrie:CreateReddotIns(itemWidget)
  self._wtTabListReddot = {}
  table.insert(self._wtTabListReddot, redTrie)
  self:RefreshTabReddot()
end

function ActivityHafkIntelligence:_OnGroupBoxIndexChanged(position)
  self._tabIndex = position + 1
  if self._tabIndex == 1 then
    self._task = self._taskSOL
  elseif self._tabIndex == 2 then
    self._task = self._taskMP
  end
  self._wtTaskScrollBox:RefreshAllItems()
end

function ActivityHafkIntelligence:_OnGetCurrencyCount()
  return #self._task
end

function ActivityHafkIntelligence:_OnProcessCurrencyWidget(position, itemWidget)
  local index = position + 1
  local task = self._task[index]
  if task then
    itemWidget:RefreshItemWidget(index, task, self._activityID, #self._task)
  end
end

function ActivityHafkIntelligence:_OnGetRewardCount()
  self._milestonesReward = Server.ActivityServer:GetMilestonesReward(self._activityID)
  if self._milestonesReward then
    return #self._milestonesReward - 1
  end
end

function ActivityHafkIntelligence:_OnProcessRewardWidget(position, itemWidget)
  if position > self._oldPosition then
    self._rightPosition = position
    if position < ScrollViewLength - 1 then
      self._leftPosition = 0
    else
      self._leftPosition = position - ScrollViewLength + 1
    end
  else
    self._leftPosition = position
    self._rightPosition = self._leftPosition + ScrollViewLength - 1
  end
  self._oldPosition = position
  itemWidget:SetPadding(-4, 0, 0, 0)
  itemWidget:RefreshItemWidget(position, self._activityID)
end

function ActivityHafkIntelligence:_OnCreateItemSize(position)
  local x, y = 256, 256
  if IsHD() then
    x, y = 256, 256
  else
    x, y = 192, 192
  end
  local index = position
  if self._milestonesReward and self._wtRewardScrollBox then
    local props = self._milestonesReward[index] and self._milestonesReward[index].prop
    if props then
      x = x * #props
    end
    local left = 0
    local right = 0
    local contentPadding = self._wtRewardScrollBox.ContentPadding
    if contentPadding then
      left = contentPadding.Left or 0
      right = contentPadding.Right or 0
    end
    if index == 1 then
      x = x + left
    elseif index == #self._milestonesReward - 1 then
      x = x + right
    end
  end
  return FVector2D(x, y)
end

function ActivityHafkIntelligence:_OnFixViewItemCount()
  local scrollViewLength = self._wtRewardScrollBox:GetVisibleItemCount()
  if scrollViewLength ~= 0 and ScrollViewLength ~= scrollViewLength then
    ScrollViewLength = scrollViewLength
    logwarning("[heimuu] ScrollViewLength update: ", ScrollViewLength)
  end
end

function ActivityHafkIntelligence:_OnLeftbtnClick()
  if self._leftPosition == 0 then
    self._wtRewardScrollBox:ScrollToItem(self._leftPosition, true, false, 10, 0, false)
  else
    self._wtRewardScrollBox:ScrollToItem(self._leftPosition - 1, true, false, 10, 0, false)
  end
end

function ActivityHafkIntelligence:_OnRightbtnClick()
  self._wtRewardScrollBox:ScrollToItem(self._leftPosition + 1, true, false, 10, 0, false)
end

function ActivityHafkIntelligence:_OnLeftbtnPress()
  self._wtRewardScrollBox:ScrollToItem(0, true, true, 1, 0, false)
end

function ActivityHafkIntelligence:_OnRightbtnPress()
  self._milestonesReward = Server.ActivityServer:GetMilestonesReward(self._activityID)
  self._wtRewardScrollBox:ScrollToItem(#self._milestonesReward - 1, true, true, 1, 0, false)
end

return ActivityHafkIntelligence
