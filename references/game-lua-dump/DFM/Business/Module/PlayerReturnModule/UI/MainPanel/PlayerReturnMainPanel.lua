-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PlayerReturnModule.UI.MainPanel.PlayerReturnMainPanel
-- Debug sources: @PlayerReturnMainPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PlayerReturnMainPanel = {}

-- Original source @PlayerReturnMainPanel.lua, lines 41-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.MainPanel.PlayerReturnMainPanel][string:Ctor].<upvalue:_origCtor>
PlayerReturnMainPanel.Ctor = function(self)
  Module.CommonBar:RegStackUITopBarStyle(self, Module.CommonBar.Config.TopBarStyle.HideInfo)
  AnimManager.Create(self)
  self._navMgr = NavigationAgent:NewIns(self, nil, self)
  self._inputMgr = InputBindingAgent.New(self)
  self._armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  VisibilityHelper.Create(self)
  self._slotByType = {}
  self._subPanelByType = {}
  self._visibilityAnimHelpers = {}
  self._monitorBtnCallback = nil
  self._availableSlots = {
    self:Wnd("SubSlot1", UIWidgetBase),
    self:Wnd("SubSlot2", UIWidgetBase),
    self:Wnd("SubSlot3", UIWidgetBase),
    self:Wnd("SubSlot4", UIWidgetBase),
    self:Wnd("SubSlot5", UIWidgetBase)
  }
  self._imageButtonByType = {
    [ReturnActivityType.ReturnActivityTypeAttend] = self:Wnd("DFButton", UIButton),
    [ReturnActivityType.ReturnActivityTypeFight] = self:Wnd("DFButton_1", UIButton),
    [ReturnActivityType.ReturnActivityTypeNormalTask] = self:Wnd("DFButton_2", UIButton),
    [ReturnActivityType.ReturnActivityTypeNewContent] = self:Wnd("DFButton_150", UIButton)
  }
  self._imageButtonHoverImg = {
    [ReturnActivityType.ReturnActivityTypeAttend] = self:Wnd("DFButton_Hover", UIImage),
    [ReturnActivityType.ReturnActivityTypeFight] = self:Wnd("DFButton_1_Hover", UIButton),
    [ReturnActivityType.ReturnActivityTypeNormalTask] = self:Wnd("DFButton_2_Hover", UIImage),
    [ReturnActivityType.ReturnActivityTypeNewContent] = self:Wnd("DFButton_150_Hover", UIImage)
  }
  self._buttonTextByType = {
    [ReturnActivityType.ReturnActivityTypeAttend] = self:Wnd("DFTextBlock_115", UITextBlock),
    [ReturnActivityType.ReturnActivityTypeFight] = self:Wnd("DFTextBlock_2", UITextBlock),
    [ReturnActivityType.ReturnActivityTypeNormalTask] = self:Wnd("DFTextBlock", UITextBlock),
    [ReturnActivityType.ReturnActivityTypeNewContent] = self:Wnd("DFTextBlock_1", UITextBlock)
  }
  self._redDotAttachmentByType = {
    [ReturnActivityType.ReturnActivityTypeAttend] = self:Wnd("DFCanvasPanel_386", UIWidgetBase),
    [ReturnActivityType.ReturnActivityTypeFight] = self:Wnd("DFCanvasPanel_2", UIWidgetBase),
    [ReturnActivityType.ReturnActivityTypeNormalTask] = self:Wnd("DFCanvasPanel", UIWidgetBase),
    [ReturnActivityType.ReturnActivityTypeNewContent] = self:Wnd("DFCanvasPanel_1", UIWidgetBase)
  }
  self._hoverLinkCtrlByType = {}
  self._wtModeTag = self:Wnd("WBP_Activity_ModeTag", UIWidgetBase)
  self._wtCountdownText = self:Wnd("DFTextBlock_213", UITextBlock)
  self._wtTitle = self:Wnd("DFTextBlock_Title", UITextBlock)
  self._wtMessage = self:Wnd("DFMTextBlock_129", UITextBlock)
  self._wtAltBackground = self:Wnd("DFImage_Bg_1", UIImage)
  self._rewardEventListener1 = nil
  self._rewardEventListener2 = nil
  self._wtModeTag:SetStyle(self._armedForceMode)
  self:CreateSubPanels()
  self:EnablePanelSwitchButtons()
  self:_RegisterInputBindings()
  local subActivity = IPlayerReturnSubActivity.Get(ReturnActivityType.ReturnActivityTypeMainPage, self._armedForceMode)
  self._wtTitle:SetText(subActivity:GetName())
  self._wtMessage:SetText("")
  self._wtTitle:PlayAnim_ComputeTextBlock()
  for subType, attachWidget in pairs(self._redDotAttachmentByType) do
    local actv = IPlayerReturnSubActivity.Get(subType, self._armedForceMode)
    Module.ReddotTrie:RegisterStaticReddotDotWithConfig(attachWidget, {
      {
        obType = EReddotTrieObserverType.PlayerReturn,
        key = actv:GetRedDotKey(),
        reddotStyle = {
          placeOffset = FVector2D(40, 23)
        }
      }
    })
  end
end

-- Original source @PlayerReturnMainPanel.lua, lines 130-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.MainPanel.PlayerReturnMainPanel][string:OnOpen].<upvalue:_origOnOpen>
PlayerReturnMainPanel.OnOpen = function(self)
  self:AddLuaEvent(Module.BattlefieldEntry.Config.evtModeItemClicked, CreateCallBack(function()
    Facade.UIManager:CloseUI(self)
  end, self))
  self:AddLuaEvent(Module.PlayerReturn.Config.Events.CloseMainPanel, CreateCallBack(function()
    Facade.UIManager:CloseUI(self)
  end, self))
end

-- Original source @PlayerReturnMainPanel.lua, lines 141-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.MainPanel.PlayerReturnMainPanel][string:_RegisterInputBindings]
PlayerReturnMainPanel.RegisterInputBindings = function(self)
  self._inputMgr:AddBinding("MonitorKeyIcon", {
    actionName = "Common_LeftStickClick_Gamepad",
    callback = self._OnMonitorKeyIcon,
    caller = self
  }, true)
  self._inputMgr:AddBinding("LT_PrevSection", {
    actionName = "Common_SwitchToPrevTab_Trigger",
    callback = CreateCallBack(self._PrevOrNextSection, self, -1),
    caller = self
  }, true)
  self._inputMgr:AddBinding("RT_NextSection", {
    actionName = "Common_SwitchToNextTab_Trigger",
    callback = CreateCallBack(self._PrevOrNextSection, self, 1),
    caller = self
  }, true)
end

-- Original source @PlayerReturnMainPanel.lua, lines 173-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.MainPanel.PlayerReturnMainPanel][string:_PrevOrNextSection]
PlayerReturnMainPanel.PrevOrNextSection = function(self, delta)
  local rotateOrder = {
    ReturnActivityType.ReturnActivityTypeAttend,
    ReturnActivityType.ReturnActivityTypeFight,
    ReturnActivityType.ReturnActivityTypeNormalTask,
    ReturnActivityType.ReturnActivityTypeNewContent
  }
  local currOrder
  for order, subType in pairs(rotateOrder) do
    if subType == self._currPanelSubType then
      currOrder = order
      break
    end
  end
  if currOrder == nil then
    return
  end
  local target = rotateOrder[(currOrder - 1 + delta) % 4 + 1]
  self:SwitchPanel(target, true)
end

-- Original source @PlayerReturnMainPanel.lua, lines 199-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.MainPanel.PlayerReturnMainPanel][string:OnInitExtraData].<upvalue:_origOnInitExtraData>
PlayerReturnMainPanel.OnInitExtraData = function(self, enterPanelSubType, bIsFromLobbyEntrance)
  self._enterPanelSubType = enterPanelSubType or ReturnActivityType.ReturnActivityTypeMainPage
end

-- Original source @PlayerReturnMainPanel.lua, lines 203-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.MainPanel.PlayerReturnMainPanel][string:SetMonitorKeyIconCallback]
PlayerReturnMainPanel.SetMonitorKeyIconCallback = function(self, fMonitorKeyIconCallback)
  if not IsHD() then
    return
  end
  self._fMonitorKeyIconCallback = fMonitorKeyIconCallback
  if fMonitorKeyIconCallback then
    self._wtMonitorKeyIcon_HD:SetOnlyDisplayOnGamepad(true)
    self._wtMonitorKeyIcon_HD:InitByDisplayInputActionName("Common_LeftStickClick_Gamepad", true, 0, false)
    self._wtMonitorKeyIcon_HD:Visible()
    self._inputMgr:Activate("MonitorKeyIcon")
  else
    self._wtMonitorKeyIcon_HD:Collapsed()
    self._inputMgr:Deactivate("MonitorKeyIcon")
  end
end

-- Original source @PlayerReturnMainPanel.lua, lines 218-222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.MainPanel.PlayerReturnMainPanel][string:_OnMonitorKeyIcon]
PlayerReturnMainPanel.OnMonitorKeyIcon = function(self)
  if self._fMonitorKeyIconCallback then
    self._fMonitorKeyIconCallback()
  end
end

-- Original source @PlayerReturnMainPanel.lua, lines 224-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.MainPanel.PlayerReturnMainPanel][string:OnShow]
PlayerReturnMainPanel.OnShow = function(self)
  self:PlayAnimThen(self.WBP_Reflow_Main_loop, {loopCnt = 0})
end

-- Original source @PlayerReturnMainPanel.lua, lines 228-293.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.MainPanel.PlayerReturnMainPanel][string:OnShowBegin].<upvalue:_origOnShowBegin>
PlayerReturnMainPanel.OnShowBegin = function(self)
  if self._enterPanelSubType then
    self:SwitchPanel(self._enterPanelSubType, false)
    self._enterPanelSubType = nil
  elseif self._currPanelSubType then
    if self._currPanelSubType ~= ReturnActivityType.ReturnActivityTypeMainPage then
      self._subPanelByType[self._currPanelSubType]:OnPlayerReturnEnter(self._currPanelSubType)
    else
      self:EnablePanelSwitchButtons(true)
    end
  end
  Module.CommonBar:BindPersistentBackHandler(self.OnBack, self)
  local actv = IPlayerReturnSubActivity.Get(ReturnActivityType.ReturnActivityTypeMainPage, self._armedForceMode)
  Module.CommonBar:ChangeBackBtnText(actv:GetName())
  Module.CommonBar:RegStackUITopBarTitle(self, actv:GetName())
  self._minuteTicker = ChronoTimer:New("minute", nil, self._UpdateCountDownText, self)
  self:_UpdateCountDownText()
  self._rewardEventListener1 = Server.ActivityServer.Events.evtActivityTaskReward:AddListener(self._ShowRewardPop, self)
  self._rewardEventListener2 = Server.ActivityServer.Events.evtActivityMilestoneAward:AddListener(self._ShowRewardPop, self)
  self._inputMgr:Activate("LT_PrevSection")
  self._inputMgr:Activate("RT_NextSection", true)
  if self._currPanelSubType == ReturnActivityType.ReturnActivityTypeMainPage then
    Timer.DelayCall(0, CreateCallBack(function()
      local popLayerCtrl = Facade.UIManager:GetLayerControllerByType(EUILayer.Pop)
      if not popLayerCtrl or popLayerCtrl:TryGetLastPopUI() or not self:IsVisible() then
        return
      end
      logwarning("[finnywxu] PlayerReturnMainPanel try focus")
      local displayOrder = {
        ReturnActivityType.ReturnActivityTypeAttend,
        ReturnActivityType.ReturnActivityTypeFight,
        ReturnActivityType.ReturnActivityTypeNormalTask,
        ReturnActivityType.ReturnActivityTypeNewContent
      }
      for idx, subType in ipairs(displayOrder) do
        local actv = IPlayerReturnSubActivity.Get(subType, self._armedForceMode)
        local progress, total = actv:GetDisplayedProgress()
        if progress < total then
          self._navMgr:FocusWidget(self._imageButtonByType[subType], false)
          return
        end
      end
      self._navMgr:FocusWidget(self._imageButtonByType[displayOrder[1]], false)
    end, self))
  end
end

-- Original source @PlayerReturnMainPanel.lua, lines 295-304.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.MainPanel.PlayerReturnMainPanel][string:_ShowRewardPop]
PlayerReturnMainPanel.ShowRewardPop = function(self, dataChange, expandInfo)
  local actv = IPlayerReturnSubActivity.Get(self._currPanelSubType, self._armedForceMode)
  local activityInfo = actv:GetActivityInfo()
  local activityID
  if activityInfo then
    activityID = activityInfo.actv_id
  end
  Module.Activity:ShowErrorTipIfNeeded(expandInfo)
  Module.Activity:ShowDataChangeAwards(dataChange, activityID)
end

-- Original source @PlayerReturnMainPanel.lua, lines 306-314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.MainPanel.PlayerReturnMainPanel][string:OnHideBegin].<upvalue:_origOnHideBegin>
PlayerReturnMainPanel.OnHideBegin = function(self)
  ChronoTimer:Cancel(self._minuteTicker)
  Server.ActivityServer.Events.evtActivityTaskReward:RemoveListenerByHandle(self._rewardEventListener1)
  Server.ActivityServer.Events.evtActivityMilestoneAward:RemoveListenerByHandle(self._rewardEventListener2)
  self._navMgr:RemoveAllGroups()
  self._inputMgr:DeactivateAll()
  self._inputMgr:BindInputTypeChangeCallback(nil)
  self:StopWidgetAnim(self.WBP_Reflow_Main_loop)
end

-- Original source @PlayerReturnMainPanel.lua, lines 316-318.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.MainPanel.PlayerReturnMainPanel][string:_UpdateCountDownText]
PlayerReturnMainPanel.UpdateCountDownText = function(self)
  self._wtCountdownText:SetText(Module.PlayerReturn:GetCountdownText(false))
end

-- Original source @PlayerReturnMainPanel.lua, lines 320-324.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.MainPanel.PlayerReturnMainPanel][string:OnClose].<upvalue:_origOnClose>
PlayerReturnMainPanel.OnClose = function(self)
  self:RemoveAllLuaEvent()
  Facade.UIManager:RemoveAllSubUI(self)
  self._inputMgr:ClearAll()
end

-- Original source @PlayerReturnMainPanel.lua, lines 326-340.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.MainPanel.PlayerReturnMainPanel][string:CreateSubPanels]
PlayerReturnMainPanel.CreateSubPanels = function(self)
  for subType in pairs(IPlayerReturnSubActivity:GetRegisteredTypes()) do
    local impl = IPlayerReturnSubActivity.Get(subType, self._armedForceMode)
    if impl:GetType() ~= ReturnActivityType.ReturnActivityTypeMainPage then
      local slot = table.remove(self._availableSlots, 1)
      local uiIns = getfromweak(Facade.UIManager:AddSubUI(self, impl:GetSubPanelNavID(), slot))
      uiIns:SetParent(self)
      self._slotByType[subType] = slot
      self._subPanelByType[subType] = uiIns
    end
  end
  self._userSwitchPanel = Functional.HighFrequencyFilter(self.SwitchPanel, 0.5)
end

-- Original source @PlayerReturnMainPanel.lua, lines 342-405.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.MainPanel.PlayerReturnMainPanel][string:EnablePanelSwitchButtons]
PlayerReturnMainPanel.EnablePanelSwitchButtons = function(self, bEnable)
  if bEnable == nil then
    bEnable = true
  end
  if bEnable then
    if self._navMgr:Get("PanelSwitchButtons") == nil then
      local EUINavigation = import("EUINavigation")
      local navGroup = self._navMgr:CreateGroup({
        id = "PanelSwitchButtons",
        rootWidget = self,
        members = self._imageButtonByType,
        bStack = true,
        bShowSelector = false,
        wrapDirections = {
          EUINavigation.Left,
          EUINavigation.Right
        }
      })
    end
    for subType, imageButton in pairs(self._imageButtonByType) do
      local hoverImg = self._imageButtonHoverImg[subType]
      imageButton:Visible()
      imageButton:RemoveEvent("OnHovered")
      imageButton:Event("OnHovered", CreateCallBack(function()
        hoverImg:SelfHitTestInvisible()
      end, self))
      imageButton:RemoveEvent("OnUnhovered")
      imageButton:Event("OnUnhovered", CreateCallBack(function()
        hoverImg:Collapsed()
      end, self))
      imageButton:RemoveEvent("OnClicked")
      imageButton:Event("OnClicked", CreateCallBack(function()
        self:_userSwitchPanel(subType, true)
      end, self))
      local mousePos = UWidgetLayoutLibrary.GetMousePositionOnPlatform()
      local bInside = UIUtil.CheckAbsolutePointInsideWidget(imageButton, mousePos)
      if bInside then
        hoverImg:SelfHitTestInvisible()
      else
        hoverImg:Collapsed()
      end
      if not IsHD() then
        hoverImg:Collapsed()
      end
      local actv = IPlayerReturnSubActivity.Get(subType, self._armedForceMode)
      local textBlock = self._buttonTextByType[subType]
      local progress, total = actv:GetDisplayedProgress()
      local progressText = string.format("(%d/%d)", progress, total)
      textBlock:SetText(progressText .. actv:GetName())
      actv:UpdateMainPageButton(self)
    end
  else
    for subType, imageButton in pairs(self._imageButtonByType) do
      imageButton:RemoveEvent("OnHovered")
      imageButton:RemoveEvent("OnUnhovered")
      imageButton:RemoveEvent("OnClicked")
    end
  end
end

-- Original source @PlayerReturnMainPanel.lua, lines 407-469.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.MainPanel.PlayerReturnMainPanel][string:SwitchPanel].<upvalue:_origSwitchPanel>
PlayerReturnMainPanel.SwitchPanel = function(self, targetSubType, bWithAnim)
  if targetSubType then
    local actv = IPlayerReturnSubActivity.Get(targetSubType, self._armedForceMode)
    if not actv:GetActivityInfo() then
      Module.CommonTips:ShowSimpleTip(Module.Activity.Config.Loc.NetworkFailure)
      return
    end
  end
  if self._currPanelSubType == targetSubType then
    return
  end
  local panelTypeBeforeSwitch = self._currPanelSubType
  if self._currPanelSubType and self._subPanelByType[self._currPanelSubType] then
    self._subPanelByType[self._currPanelSubType]:OnPlayerReturnLeave(targetSubType)
  end
  for subType, subPanel in pairs(self._subPanelByType) do
    if subType == targetSubType then
      subPanel:Show(true, not bWithAnim)
    else
      subPanel:Hide(true, true)
    end
  end
  if targetSubType ~= ReturnActivityType.ReturnActivityTypeMainPage then
    self._subPanelByType[targetSubType]:OnPlayerReturnEnter(self._currPanelSubType)
    LogAnalysisTool.SignButtonClicked(PlayerReturnStatistics:GetMainPanelUIStatID(targetSubType))
    self:EnablePanelSwitchButtons(false)
  else
    self:EnablePanelSwitchButtons(true)
    local wtRestoreFocus = self._imageButtonByType[panelTypeBeforeSwitch]
    if wtRestoreFocus then
      Timer.DelayCall(0, function()
        self._navMgr:FocusWidget(wtRestoreFocus)
      end, self)
    end
  end
  self._currPanelSubType = targetSubType
  local bgSwitchAnim = bWithAnim and not self:IsAnimationPlaying(self.WBP_Reflow_Sub_to_Main) and not self:IsAnimationPlaying(self.WBP_Reflow_Main_to_Sub) and panelTypeBeforeSwitch
  if not bgSwitchAnim then
    if targetSubType == ReturnActivityType.ReturnActivityTypeMainPage then
      self:SkipAnimation(self.WBP_Reflow_Sub_to_Main)
    else
      self:SkipAnimation(self.WBP_Reflow_Main_to_Sub)
    end
  end
  if panelTypeBeforeSwitch ~= ReturnActivityType.ReturnActivityTypeMainPage and targetSubType == ReturnActivityType.ReturnActivityTypeMainPage then
    self:PlayAnimThen(self.WBP_Reflow_Sub_to_Main)
  elseif panelTypeBeforeSwitch == ReturnActivityType.ReturnActivityTypeMainPage and targetSubType ~= ReturnActivityType.ReturnActivityTypeMainPage then
    self:PlayAnimThen(self.WBP_Reflow_Main_to_Sub)
  end
end

return PlayerReturnMainPanel
