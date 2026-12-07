-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PlayerReturnModule.UI.MainPanel.Tasks.PlayerReturnMilestoneP<truncated>
-- Debug sources: @PlayerReturnMilestonePanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PlayerReturnMilestoneP_truncated = {}

-- Original source @PlayerReturnMilestonePanel.lua, lines 23-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.MainPanel.Tasks.PlayerReturnMilestoneP<truncated>][string:Ctor]
PlayerReturnMilestoneP_truncated.Ctor = function(self)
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
  self._wtMaxRewardPanel:SetPostReceiveCallback(CreateCallBack(self._OnFinalRewardReceived, self))
  self._wtTaskRefreshTime = self:Wnd("WBP_Activity_TaskTime", ActivityTaskRefreshTime)
  self._wtTaskRefreshTime:Collapsed()
  self._wtCurrencyImg = self:Wnd("DFImage_546", UIImage)
  self._wtCurrencyTitle = self:Wnd("DFTextBlock_1", UITextBlock)
  self._wtCurrencytxt = self:Wnd("DFTextBlock_92", UITextBlock)
  self._wtTaskScrollBox = UIUtil.WndScrollGridBox(self, "DFScrollGridBox_59", self._OnGetCurrencyCount, self._OnProcessCurrencyWidget)
  self._wtRewardScrollBox = UIUtil.WndScrollGridBox(self, "DFScrollGridBox_164", self._OnGetRewardCount, self._OnProcessRewardWidget)
  self._oldPosition = 0
  self._leftPosition = 0
  self._rightPosition = 0
  self._wtFinalRewardContainer = self:Wnd("DFCanvasPosReContainer_2", UIWidgetBase)
  self._wtRightContentsPanel = self:Wnd("DFCanvasPanel_84", UIWidgetBase)
  self._wtAllClaimBtn = self:Wnd("WBP_Activity_ClaimAllBtn", ActivityClaimAllBtn)
  self._wtTaskPaddingBox = self:Wnd("DFCanvasPosReContainer_3", UIWidgetBase)
  self._wtRewardPaddingBox = self:Wnd("PlatformPaddingBox_0", UIWidgetBase)
  self._wtHotzone = {
    self._wtTaskScrollBox,
    self._wtRewardPaddingBox
  }
  self:InjectLua()
  if IsHD() then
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

-- Original source @PlayerReturnMilestonePanel.lua, lines 95-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.MainPanel.Tasks.PlayerReturnMilestoneP<truncated>][string:_OnFinalRewardReceived]
PlayerReturnMilestoneP_truncated.OnFinalRewardReceived = function(self, res)
  if not res or res.result ~= 0 then
    return
  end
  LogAnalysisTool.SignButtonClicked(PlayerReturnStatistics:GetLogOffMilestoneRewardStatID(self._wtMaxRewardPanel._choiceIdx or 0))
end

-- Original source @PlayerReturnMilestonePanel.lua, lines 101-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.MainPanel.Tasks.PlayerReturnMilestoneP<truncated>][string:_OnProcessRewardWidget]
PlayerReturnMilestoneP_truncated.OnProcessRewardWidget = function(self, position, itemWidget)
  position = position + 1
  ActivityHafkIntelligence._OnProcessRewardWidget(self, position, itemWidget)
  local activityInfo = Server.ActivityServer:GetActivityInfoByActivityID(self._activityID)
  if not activityInfo then
    return
  end
  if #activityInfo.milestone_award - 1 == position then
    itemWidget:SetLastLength(1)
  else
    itemWidget:SetLastLength(0)
  end
end

-- Original source @PlayerReturnMilestonePanel.lua, lines 117-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.MainPanel.Tasks.PlayerReturnMilestoneP<truncated>][string:_OnProcessCurrencyWidget].<upvalue:ReportMilestoneProgress>
PlayerReturnMilestoneP_truncated.OnProcessCurrencyWidget = function(actvityID)
  local activityInfo = Server.ActivityServer:GetActivityInfoByActivityID(actvityID)
  if not activityInfo then
    return
  end
  local reportId = PlayerReturnStatistics:GetLogOffMilestoneProgressStatID(activityInfo.currency_num)
  LogAnalysisTool.SignButtonClicked(reportId)
end

-- Original source @PlayerReturnMilestonePanel.lua, lines 126-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.MainPanel.Tasks.PlayerReturnMilestoneP<truncated>][string:_OnProcessCurrencyWidget]
PlayerReturnMilestoneP_truncated.OnProcessCurrencyWidget__L126_140 = function(self, idx, widget)
  ActivityHafkIntelligence._OnProcessCurrencyWidget(self, idx, widget)
  widget._wtRewardIcon:SetAdditionalClickCallback(CreateCallBack(function(taskWidget, bClicked)
    if not bClicked then
      return
    end
    if taskWidget.taskInfo.state ~= ActivityTaskState.ActivityTaskStateCompleted then
      return
    end
    Server.ActivityServer:SendActivityTaskReceiveAwardReq(taskWidget.activityID, taskWidget.taskID, function()
      ReportMilestoneProgress(taskWidget.activityID)
    end)
  end, widget))
end

-- Original source @PlayerReturnMilestonePanel.lua, lines 143-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.MainPanel.Tasks.PlayerReturnMilestoneP<truncated>][string:_SetClaimBtnType]
PlayerReturnMilestoneP_truncated.SetClaimBtnType = function(self)
  local bReceive = self:RefreshTaskReddot(self._allTask)
  self._wtAllClaimBtn:SetClaimBtnType(self._activityID, bReceive)
  self._wtAllClaimBtn:SetCallBack(CreateCallBack(function()
    Server.ActivityServer:SendOneClickRewardClaimReq(self._activityID, nil, function()
      ReportMilestoneProgress(self._activityID)
    end)
  end, self))
end

-- Original source @PlayerReturnMilestonePanel.lua, lines 155-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.MainPanel.Tasks.PlayerReturnMilestoneP<truncated>][string:OnPlayerReturnEnter]
PlayerReturnMilestoneP_truncated.OnPlayerReturnEnter = function(self, from)
  IPlayerReturnSubActivityPanel.OnPlayerReturnEnter(self, from)
  self:RefreshUI()
end

-- Original source @PlayerReturnMilestonePanel.lua, lines 165-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.MainPanel.Tasks.PlayerReturnMilestoneP<truncated>][string:OnShowBegin]
PlayerReturnMilestoneP_truncated.OnShowBegin = function(self)
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  local actv = IPlayerReturnSubActivity.Get(ReturnActivityType.ReturnActivityTypeNormalTask, armedForceMode)
  local activityInfo = actv:GetActivityInfo()
  if activityInfo then
    self._activityID = activityInfo.actv_id
  else
    self._activityID = nil
    return
  end
  self._wtTitle:SetText(activityInfo.name)
  if not self:IsUIActive() and self._inputMgr then
    self._inputMgr:DeactivateAll()
  end
  self:OnShowBeginRefresh()
  self:_InitNavigation()
  Timer.DelayCall(0.5, self.OnShowBeginSetDefaultFocus, self)
  if IsHD() and not self._claimAllHandle then
    self._claimAllHandle = self:AddInputActionBinding("Common_ButtonLeft_Gamepad", EInputEvent.IE_Pressed, self._wtAllClaimBtn._OnAllClaimBtnClick, self._wtAllClaimBtn, EDisplayInputActionPriority.UI_Stack)
  end
end

-- Original source @PlayerReturnMilestonePanel.lua, lines 196-199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.MainPanel.Tasks.PlayerReturnMilestoneP<truncated>][string:OnInitExtraData]
PlayerReturnMilestoneP_truncated.OnInitExtraData = function(self, activityId)
  ActivityHafkIntelligence.OnInitExtraData(self, activityId, 0)
end

return PlayerReturnMilestoneP_truncated
