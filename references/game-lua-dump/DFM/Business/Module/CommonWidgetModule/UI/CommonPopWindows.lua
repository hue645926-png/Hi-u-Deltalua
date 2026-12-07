-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows
-- Debug sources: @CommonPopWindows.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonPopWindows = {}

-- Original source @CommonPopWindows.lua, lines 47-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:Ctor]
CommonPopWindows.Ctor = function(self)
  self._bNeedBlock = true
  self._bOnPopClose = true
  self._wtCloseBtn = self:Wnd("wtCloseBtn", UIButton)
  self._wtCloseBtn:Event("OnClicked", self._OnCloseBtnClick, self)
  self._fCloseCallbackIns = nil
  self._fCloseBeginCallBack = nil
  self._wtTitle = self:Wnd("Text_PopMainTitle_ThemeStyle", UITextBlock)
  self._wtNativeIconImage = self:Wnd("Img_PopIcon_ThemeStyle", UIImage)
  self._wtThemeIconImage = self:Wnd("ThemeImg_PopIcon_ThemeStyle", UIImage)
  self._wtCloseIconImg = self:Wnd("Img_PopCloseIcon_ThemeStyle", UIImage)
  self._wtBgImage = self:Wnd("Img_PopBg_ThemeStyle", UIImage)
  self._wtBgContentImage = self:Wnd("Img_PopContentBg_ThemeStyle", UIImage)
  self._wtBgCenterImage = self:Wnd("Img_PopCenterBG_ThemeStyle", UIImage)
  self._wtForCenterBtnImg = self:Wnd("Img_PopBottomBG_ThemeStyle", UIImage)
  UIThemeUtil.CheckIfAutoApplyTheme(self._wtThemeIconImage)
  UIThemeUtil.CheckIfAutoApplyTheme(self)
  self._wtTabSummary = self:Wnd("WBP_TopBarHD_InputSummary", InputSummaryItemHD)
  self._wtTabSummaryContainer = self:Wnd("DFHorizontalBox_Summaries", UIWidgetBase)
  self._wtTabSummaryConfirm = self:Wnd("WBP_TopBarHD_InputSummary_Confirm", InputSummaryItemHD)
  self._wtCanvasPanel = self:Wnd("CanvasPanel_11", UIWidgetBase)
  self._wtForCenterBtnHb = self:Wnd("wtForCenterBtnHb", UIWidgetBase)
  self._wtForRightBtnSlot = self:Wnd("wtForRightBtnSlot", UIWidgetBase)
  self._curConfirmBtnType = CommonPopWindows.EConfirmBtnType.None
  self._mapHandleType2CallbackIns = {}
  self._mapHandleType2DeCallbackIns = {}
  self._curContainerType = CommonPopWindows.EContainerType.OverAll
  if self.BP_SidebarType then
    if self.BP_SidebarType == 0 then
      self._curContainerType = CommonPopWindows.EContainerType.OverAll
    elseif self.BP_SidebarType == 1 then
      self._curContainerType = CommonPopWindows.EContainerType.LeftRight
    elseif self.BP_SidebarType == 2 then
      self._curContainerType = CommonPopWindows.EContainerType.UpDown
    end
  end
  self:InjectLua()
  if Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Game then
    self:SetIsIgnoreWorldForceGc(true)
  end
  self._ConfirmAction = "CommonBar_Confirm"
  self._CancelAction = "CommonBar_Cancel"
  self._NavDynamicType = WidgetUtil.EUINavDynamicType.NoA_Direction
  self._bIsComfirmLongPress = false
  self._bIsShowComfirmSummary = false
  self._confirmSummaryAction = "Select_Gamepad"
  self._tmpActionRegs = {}
  self._dfCommonButtons = nil
  self._bIsNeedADynamicType = true
  self._bIsRecharge = false
  self._wtAmericanHyperLink = self:Wnd("DFRichTextBlock_PlatformCompliance", UITextBlock)
end

-- Original source @CommonPopWindows.lua, lines 125-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:ActiveDynamicType]
CommonPopWindows.ActiveDynamicType = function(self, need)
  self._bIsNeedADynamicType = need
end

-- Original source @CommonPopWindows.lua, lines 134-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:OnActivate]
CommonPopWindows.OnActivate = function(self)
  self:ProcessOpen()
end

-- Original source @CommonPopWindows.lua, lines 138-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:OnDeactivate]
CommonPopWindows.OnDeactivate = function(self)
  self:PlayWidgetAnimAt(self.WBP_CommonPopWindowsV2_out, 0, 1, EUMGSequencePlayMode.Reverse)
  self:_DisableNavigation()
end

-- Original source @CommonPopWindows.lua, lines 145-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:OnHideBegin]
CommonPopWindows.OnHideBegin = function(self)
  self:_DisableNavigation()
end

-- Original source @CommonPopWindows.lua, lines 151-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:OnClose]
CommonPopWindows.OnClose = function(self)
  if self._bNeedBlock or not Facade.UIManager:IsInputEnable() then
    loginfo("[弹窗交互] 解锁 - 出场 CommonPopWindows:OnClose() 生命周期OnClose")
    Facade.UIManager:EnableInput(EInputChangeReason.BusinessPending)
  end
  self:_DisableNavigation()
end

-- Original source @CommonPopWindows.lua, lines 163-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:_OnCloseBtnClick]
CommonPopWindows.OnCloseBtnClick = function(self)
  self:ProcessClose()
  return {}
end

-- Original source @CommonPopWindows.lua, lines 170-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:OnAnimFinished]
CommonPopWindows.OnAnimFinished = function(self, anim)
  if anim == self.WBP_CommonPopWindowsV2_largein_overall or anim == self.WBP_CommonPopWindowsV2_smalllin_overall or anim == self.WBP_CommonPopWindowsV2_largein_zuoyou or anim == self.WBP_CommonPopWindowsV2_smalllin_zuoyou or anim == self.WBP_CommonPopWindowsV2_largein_shangxia or anim == self.WBP_CommonPopWindowsV2_smalllin_shangxia then
    if self._bNeedBlock or not Facade.UIManager:IsInputEnable() then
      loginfo("[弹窗交互] 解锁 - 入场 CommonPopWindows:OnAnimFinished(anim) 动画自然结束", anim)
      Facade.UIManager:EnableInput(EInputChangeReason.BusinessPending)
    end
    if not IsHD() then
      self._wtBgImage:Event("OnMouseButtonDownEvent", self._OnCloseBtnClick, self)
    end
  elseif anim == self.WBP_CommonPopWindowsV2_out then
    if self._bNeedBlock or not Facade.UIManager:IsInputEnable() then
      loginfo("[弹窗交互] 解锁 - 出场 CommonPopWindows:OnAnimFinished(anim) 动画自然结束", anim)
      Facade.UIManager:EnableInput(EInputChangeReason.BusinessPending)
    end
    if not IsHD() then
      self._wtBgImage:RemoveEvent("OnMouseButtonDownEvent")
    end
  end
end

-- Original source @CommonPopWindows.lua, lines 197-273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:ProcessOpen]
CommonPopWindows.ProcessOpen = function(self)
  self:_EnableNavigation()
  self:StopAllAnimations()
  if self._bNeedBlock then
    loginfo("[弹窗交互] 锁定 - 入场 CommonPopWindows:ProcessOpen() 开始Open流程")
    Facade.UIManager:DisableInput(EInputChangeReason.BusinessPending)
  end
  if self._curContainerType == CommonPopWindows.EContainerType.OverAll then
    if self.BP_SizeType == 0 then
      self:PlayWidgetAnim(self.WBP_CommonPopWindowsV2_largein_overall)
    else
      self:PlayWidgetAnim(self.WBP_CommonPopWindowsV2_smalllin_overall)
    end
  elseif self._curContainerType == CommonPopWindows.EContainerType.LeftRight then
    if self.BP_SizeType == 0 then
      self:PlayWidgetAnim(self.WBP_CommonPopWindowsV2_largein_zuoyou)
    else
      self:PlayWidgetAnim(self.WBP_CommonPopWindowsV2_smalllin_zuoyou)
    end
  elseif self._curContainerType == CommonPopWindows.EContainerType.UpDown then
    if self.BP_SizeType == 0 then
      self:PlayWidgetAnim(self.WBP_CommonPopWindowsV2_largein_shangxia)
    else
      self:PlayWidgetAnim(self.WBP_CommonPopWindowsV2_smalllin_shangxia)
    end
  end
  if self._curConfirmBtnType == CommonPopWindows.EConfirmBtnType.CenterConfirm then
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UI_Second_Confirm_Popup)
  elseif self._curConfirmBtnType == CommonPopWindows.EConfirmBtnType.CenterCancelConfirm then
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UI_Second_Confirm_Popup)
  elseif self._curConfirmBtnType == CommonPopWindows.EConfirmBtnType.RightConfirm then
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UI_Second_Confirm_Popup)
  else
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIPopup)
  end
  if IsHD() then
    local eventProxy = SafeCallBack(self._OnCloseBtnClick, self)
    self._wtTabSummary:SetData("Back", eventProxy)
    self._wtTabSummary:SelfHitTestInvisible()
    if self._wtTabSummaryConfirm then
      self:SetConfirmSummaryState(false)
    end
  elseif self._wtTabSummary then
    self._wtTabSummary:Collapsed()
  end
  local bIsRecharge = self._bIsRecharge or self.BPbIsRecharge
  if rawget(Server, "SDKInfoServer") and Server.SDKInfoServer:IsAnyRegionAmerica() and bIsRecharge then
    self._wtAmericanHyperLink:Visible()
    local decoratorIns = self._wtAmericanHyperLink:GetDecoratorByClass(self.BpTextBlockDecorator)
    if decoratorIns then
      loginfo("decoratorIns.OnClicked:Add")
      decoratorIns.OnClicked:Add(self._OnAmericanHyperLinkClicked, self)
    end
    if IsPS5Family() then
      local link = "You are purchasing the right to use the selected item(s) and any content obtained from them, subject to the terms <dfmrichtext style=\"PlatformCompliance\" link=\"https://www.playdeltaforce.com/sony/terms-of-use.html\">here</>."
      self._wtAmericanHyperLink:SetText(link)
    else
      local link = "You are purchasing the right to use the selected item(s) and any content obtained from them, subject to the terms <dfmrichtext style=\"PlatformCompliance\" link=\"https://www.playdeltaforce.com/terms-of-use.html\">here</>."
      self._wtAmericanHyperLink:SetText(link)
    end
  else
    self._wtAmericanHyperLink:Collapsed()
  end
end

-- Original source @CommonPopWindows.lua, lines 275-278.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:OnNavBack]
CommonPopWindows.OnNavBack = function(self)
  self:_OnCloseBtnClick()
  return true
end

-- Original source @CommonPopWindows.lua, lines 280-282.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:SetPopIsOnClose]
CommonPopWindows.SetPopIsOnClose = function(self, bOnPopClose)
  self._bOnPopClose = setdefault(bOnPopClose, true)
end

-- Original source @CommonPopWindows.lua, lines 284-321.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:ProcessClose]
CommonPopWindows.ProcessClose = function(self)
  if self._bOnPopClose == false then
    return
  end
  if self.bCppOverrideLuaClose then
    if self.OnCommonPopWindowClosed then
      self:OnCommonPopWindowClosed()
    end
    return
  end
  if hasdestroy(self) then
    logerror("CommonPopWindows:ProcessClose() but self hasdestroy!!!")
    return
  end
  if self._fCloseBeginCallBack then
    self._fCloseBeginCallBack()
  end
  self:StopAllAnimations()
  self:PlayWidgetAnim(self.WBP_CommonPopWindowsV2_out)
  if self._bNeedBlock then
    loginfo("[弹窗交互] 锁定 - 出场 CommonPopWindows:ProcessClose() 开始Close流程")
    Facade.UIManager:DisableInput(EInputChangeReason.BusinessPending)
  end
  if self._closeHandle then
    Timer.CancelDelay(self._closeHandle)
    self._closeHandle = nil
  end
  self._closeHandle = Timer.DelayCall(self.WBP_CommonPopWindowsV2_out:GetEndTime(), function()
    loginfo("[弹窗交互] 执行关闭回调 时长到达 CommonPopWindows self._closeHandle")
    if self._fCloseCallbackIns then
      self._fCloseCallbackIns()
    end
  end, self)
end

-- Original source @CommonPopWindows.lua, lines 323-325.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:SetContainerType]
CommonPopWindows.SetContainerType = function(self, curContainerType)
  self._curContainerType = curContainerType
end

-- Original source @CommonPopWindows.lua, lines 327-329.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:SetTitle]
CommonPopWindows.SetTitle = function(self, Title)
  self._wtTitle:SetText(Title)
end

-- Original source @CommonPopWindows.lua, lines 331-333.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:BindCloseCallBack]
CommonPopWindows.BindCloseCallBack = function(self, fCloseCallbackIns)
  self._fCloseCallbackIns = fCloseCallbackIns
end

-- Original source @CommonPopWindows.lua, lines 335-337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:BindCloseBeginCallBack]
CommonPopWindows.BindCloseBeginCallBack = function(self, fCloseBeginCallBack)
  self._fCloseBeginCallBack = fCloseBeginCallBack
end

-- Original source @CommonPopWindows.lua, lines 339-341.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:SetCloseSound]
CommonPopWindows.SetCloseSound = function(self, closeSound)
  self._wtCloseBtn:OverLoadSound(closeSound)
end

-- Original source @CommonPopWindows.lua, lines 343-345.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:CollapseCloseBtn]
CommonPopWindows.CollapseCloseBtn = function(self)
  self._wtCloseBtn:Collapsed()
end

-- Original source @CommonPopWindows.lua, lines 347-351.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:CollapseESCBtn]
CommonPopWindows.CollapseESCBtn = function(self)
  if IsHD() then
    self._wtTabSummary:Collapsed()
  end
end

-- Original source @CommonPopWindows.lua, lines 353-357.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:SetBackgroudClickable]
CommonPopWindows.SetBackgroudClickable = function(self, bClickable)
  if bClickable == false then
    self._wtBgImage:RemoveEvent("OnMouseButtonDownEvent")
  end
end

-- Original source @CommonPopWindows.lua, lines 359-361.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:SetIsNeedBlock]
CommonPopWindows.SetIsNeedBlock = function(self, bNeedBlock)
  self._bNeedBlock = setdefault(bNeedBlock, true)
end

-- Original source @CommonPopWindows.lua, lines 366-406.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:SetConfirmBtnType]
CommonPopWindows.SetConfirmBtnType = function(self, eEConfirmBtnType, mapHandleType2BindData, bNeedBlock)
  self._bNeedBlock = setdefault(bNeedBlock, true)
  self._curConfirmBtnType = eEConfirmBtnType
  local dfCommonButtons
  if self._wtForCenterBtnHb and self._wtForCenterBtnImg and self._wtForRightBtnSlot then
    if self._curConfirmBtnType == CommonPopWindows.EConfirmBtnType.None then
      self._wtForCenterBtnHb:SetVisibility(ESlateVisibility.Hidden)
      self._wtForCenterBtnImg:SetVisibility(ESlateVisibility.Hidden)
      self._wtForRightBtnSlot:SetVisibility(ESlateVisibility.Hidden)
      Facade.UIManager:RemoveSubUIByParent(self, self._wtForRightBtnSlot)
      Facade.UIManager:RemoveSubUIByParent(self, self._wtForCenterBtnHb)
      self._mapHandleType2CallbackIns = {}
      self._mapHandleType2DeCallbackIns = {}
    elseif self._curConfirmBtnType == CommonPopWindows.EConfirmBtnType.CenterConfirm then
      self._wtForCenterBtnHb:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      self._wtForCenterBtnImg:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      self._wtForRightBtnSlot:SetVisibility(ESlateVisibility.Hidden)
      dfCommonButtons = self:_HandleCenterConfirm(mapHandleType2BindData)
    elseif self._curConfirmBtnType == CommonPopWindows.EConfirmBtnType.CenterCancelConfirm then
      self._wtForCenterBtnHb:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      self._wtForCenterBtnImg:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      self._wtForRightBtnSlot:SetVisibility(ESlateVisibility.Hidden)
      dfCommonButtons = self:_HandleCenterCancelConfirm(mapHandleType2BindData)
    elseif self._curConfirmBtnType == CommonPopWindows.EConfirmBtnType.RightConfirm then
      self._wtForCenterBtnHb:SetVisibility(ESlateVisibility.Hidden)
      self._wtForCenterBtnImg:SetVisibility(ESlateVisibility.Hidden)
      self._wtForRightBtnSlot:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      dfCommonButtons = self:_HandleRightBtn(mapHandleType2BindData)
    end
    self._dfCommonButtons = dfCommonButtons
    self:_InitShortcuts()
  end
  return dfCommonButtons
end

-- Original source @CommonPopWindows.lua, lines 408-426.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:_AddBtnByHandleType]
CommonPopWindows.AddBtnByHandleType = function(self, eHandleBtnType, parent)
  local weakUIIns, instanceId, dfCommonButton
  if parent == self._wtForCenterBtnHb then
    if eHandleBtnType == CommonPopWindows.EHandleBtnType.Cancel then
      weakUIIns, instanceId = Module.CommonUILibrary:CreateDFCommonButtonV1S2(self, parent)
    else
      weakUIIns, instanceId = Module.CommonUILibrary:CreateDFCommonButtonV1S1(self, parent)
    end
  elseif parent == self._wtForRightBtnSlot then
    if eHandleBtnType == CommonPopWindows.EHandleBtnType.Cancel then
      weakUIIns, instanceId = Module.CommonUILibrary:CreateDFCommonButtonV1S2(self, parent)
    else
      weakUIIns, instanceId = Module.CommonUILibrary:CreateDFCommonButtonV1S1(self, parent)
    end
  end
  dfCommonButton = getfromweak(weakUIIns)
  return dfCommonButton
end

-- Original source @CommonPopWindows.lua, lines 428-483.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:_HandleRightBtn]
CommonPopWindows.HandleRightBtn = function(self, mapHandleType2BindData)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtForRightBtnSlot)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtForCenterBtnHb)
  self._mapHandleType2CallbackIns = {}
  self._mapHandleType2DeCallbackIns = {}
  local dfCommonButtons = {}
  local eHandleBtnType = CommonPopWindows.EHandleBtnType.Confirm
  local dfCommonButton = self:_AddRightBtnByHandleType(eHandleBtnType)
  local defaultText = Module.CommonWidget.Config.Loc.ConfirmTextDefault
  local confirmBtnBindData
  local bNeedClose = true
  local bNeedDeClose = true
  for _, v in pairs(mapHandleType2BindData) do
    confirmBtnBindData = v
    break
  end
  if confirmBtnBindData then
    if confirmBtnBindData.btnText then
      dfCommonButton:SetMainTitle(confirmBtnBindData.btnText)
    else
      dfCommonButton:SetMainTitle(defaultText)
    end
    if confirmBtnBindData.fClickCallback then
      self._mapHandleType2CallbackIns[eHandleBtnType] = CreateCallBack(confirmBtnBindData.fClickCallback, confirmBtnBindData.caller)
    else
      logwarning("Please check your mapHandleType2BindData if u want to do something when btn clicked")
    end
    if confirmBtnBindData.fDeClickCallback then
      self._mapHandleType2DeCallbackIns[eHandleBtnType] = CreateCallBack(confirmBtnBindData.fDeClickCallback, confirmBtnBindData.caller)
    else
      logwarning("Please check your mapHandleType2BindData if u want to do something when btn de clicked")
    end
    if confirmBtnBindData.bNeedClose ~= nil then
      bNeedClose = confirmBtnBindData.bNeedClose
    end
    if confirmBtnBindData.bNeedDeClose ~= nil then
      bNeedDeClose = confirmBtnBindData.bNeedDeClose
    end
  else
    dfCommonButton:SetMainTitle(defaultText)
  end
  dfCommonButton:RemoveEvent("OnClicked")
  dfCommonButton:RemoveEvent("OnDeClicked")
  dfCommonButton:Event("OnClicked", self.OnRightBtnClicked, self, eHandleBtnType, bNeedClose)
  dfCommonButton:Event("OnDeClicked", self.OnRightBtnDeClicked, self, eHandleBtnType, bNeedDeClose)
  dfCommonButtons[eHandleBtnType] = dfCommonButton
  return dfCommonButtons
end

-- Original source @CommonPopWindows.lua, lines 485-488.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:_AddRightBtnByHandleType]
CommonPopWindows.AddRightBtnByHandleType = function(self, eHandleBtnType)
  local dfCommonButton = self:_AddBtnByHandleType(eHandleBtnType, self._wtForRightBtnSlot)
  return dfCommonButton
end

-- Original source @CommonPopWindows.lua, lines 491-504.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:OnRightBtnClicked]
CommonPopWindows.OnRightBtnClicked = function(self, eHandleBtnType, bNeedClose)
  if eHandleBtnType == CommonPopWindows.EHandleBtnType.Cancel then
    loginfo("CommonPopWindows:OnRightBtnClicked(eHandleBtnType) Cancel")
  else
    loginfo("CommonPopWindows:OnRightBtnClicked(eHandleBtnType) Confirm")
  end
  local callbackIns = self._mapHandleType2CallbackIns[eHandleBtnType]
  if callbackIns then
    callbackIns()
  end
  if bNeedClose then
    self:ProcessClose()
  end
end

-- Original source @CommonPopWindows.lua, lines 507-520.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:OnRightBtnDeClicked]
CommonPopWindows.OnRightBtnDeClicked = function(self, eHandleBtnType, bNeedDeClose)
  if eHandleBtnType == CommonPopWindows.EHandleBtnType.Cancel then
    loginfo("CommonPopWindows:OnRightBtnDeClicked(eHandleBtnType) Cancel")
  else
    loginfo("CommonPopWindows:OnRightBtnDeClicked(eHandleBtnType) Confirm")
  end
  local callbackIns = self._mapHandleType2DeCallbackIns[eHandleBtnType]
  if callbackIns then
    callbackIns()
  end
  if bNeedDeClose then
    self:ProcessClose()
  end
end

-- Original source @CommonPopWindows.lua, lines 523-577.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:_HandleCenterConfirm]
CommonPopWindows.HandleCenterConfirm = function(self, mapHandleType2BindData)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtForRightBtnSlot)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtForCenterBtnHb)
  self._mapHandleType2CallbackIns = {}
  self._mapHandleType2DeCallbackIns = {}
  local dfCommonButtons = {}
  local eHandleBtnType = CommonPopWindows.EHandleBtnType.Confirm
  local dfCommonButton = self:_AddCenterBtnByHandleType(eHandleBtnType)
  self._wtForCenterBtnHb.Slot:SetSize(self.BP_BtnSizeOne)
  local defaultText = Module.CommonWidget.Config.Loc.ConfirmTextDefault
  local bNeedClose = true
  local bNeedDeClose = true
  local confirmBtnBindData
  for _, v in pairs(mapHandleType2BindData) do
    confirmBtnBindData = v
    break
  end
  if confirmBtnBindData then
    if confirmBtnBindData.btnText then
      dfCommonButton:SetMainTitle(confirmBtnBindData.btnText)
    else
      dfCommonButton:SetMainTitle(defaultText)
    end
    if confirmBtnBindData.fClickCallback then
      self._mapHandleType2CallbackIns[eHandleBtnType] = CreateCallBack(confirmBtnBindData.fClickCallback, confirmBtnBindData.caller)
    else
      logwarning("Please check your mapHandleType2BindData if u want to do something when btn clicked")
    end
    if confirmBtnBindData.fDeClickCallback then
      self._mapHandleType2DeCallbackIns[eHandleBtnType] = CreateCallBack(confirmBtnBindData.fDeClickCallback, confirmBtnBindData.caller)
    else
      logwarning("Please check your mapHandleType2BindData if u want to do something when btn de clicked")
    end
    if confirmBtnBindData.bNeedClose ~= nil then
      bNeedClose = confirmBtnBindData.bNeedClose
    end
    if confirmBtnBindData.bNeedDeClose ~= nil then
      bNeedDeClose = confirmBtnBindData.bNeedDeClose
    end
  else
    dfCommonButton:SetMainTitle(defaultText)
  end
  dfCommonButton:RemoveEvent("OnClicked")
  dfCommonButton:RemoveEvent("OnDeClicked")
  dfCommonButton:Event("OnClicked", self.OnCenterBtnClicked, self, eHandleBtnType, bNeedClose)
  dfCommonButton:Event("OnDeClicked", self.OnCenterBtnDeClicked, self, eHandleBtnType, bNeedDeClose)
  dfCommonButtons[eHandleBtnType] = dfCommonButton
  return dfCommonButtons
end

-- Original source @CommonPopWindows.lua, lines 579-634.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:_HandleCenterCancelConfirm]
CommonPopWindows.HandleCenterCancelConfirm = function(self, mapHandleType2BindData)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtForRightBtnSlot)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtForCenterBtnHb)
  self._mapHandleType2CallbackIns = {}
  self._mapHandleType2DeCallbackIns = {}
  local dfCommonButtons = {}
  local config = Module.CommonWidget.Config
  local bNeedClose = true
  local bNeedDeClose = true
  for eHandleBtnType = CommonPopWindows.EHandleBtnType.Cancel, CommonPopWindows.EHandleBtnType.Confirm do
    local dfCommonButton = self:_AddCenterBtnByHandleType(eHandleBtnType)
    self._wtForCenterBtnHb.Slot:SetSize(self.BP_BtnSizeTwo)
    local defaultText = eHandleBtnType == CommonPopWindows.EHandleBtnType.Cancel and config.Loc.CancelTextDefault or config.Loc.ConfirmTextDefault
    local confirmBtnBindData = mapHandleType2BindData[eHandleBtnType]
    if confirmBtnBindData then
      if confirmBtnBindData.btnText then
        dfCommonButton:SetMainTitle(confirmBtnBindData.btnText)
      else
        dfCommonButton:SetMainTitle(defaultText)
      end
      if confirmBtnBindData.fClickCallback then
        self._mapHandleType2CallbackIns[eHandleBtnType] = CreateCallBack(confirmBtnBindData.fClickCallback, confirmBtnBindData.caller)
      else
        logwarning("Please check your mapHandleType2BindData if u want to do something when btn clicked")
      end
      if confirmBtnBindData.fDeClickCallback then
        self._mapHandleType2DeCallbackIns[eHandleBtnType] = CreateCallBack(confirmBtnBindData.fDeClickCallback, confirmBtnBindData.caller)
      else
        logwarning("Please check your mapHandleType2BindData if u want to do something when btn de clicked")
      end
      if confirmBtnBindData.bNeedClose ~= nil then
        bNeedClose = confirmBtnBindData.bNeedClose
      end
      if confirmBtnBindData.bNeedDeClose ~= nil then
        bNeedDeClose = confirmBtnBindData.bNeedDeClose
      end
    else
      dfCommonButton:SetMainTitle(defaultText)
    end
    dfCommonButton:RemoveEvent("OnClicked")
    dfCommonButton:RemoveEvent("OnDeClicked")
    dfCommonButton:Event("OnClicked", self.OnCenterBtnClicked, self, eHandleBtnType, bNeedClose)
    dfCommonButton:Event("OnDeClicked", self.OnCenterBtnDeClicked, self, eHandleBtnType, bNeedDeClose)
    dfCommonButtons[eHandleBtnType] = dfCommonButton
  end
  return dfCommonButtons
end

-- Original source @CommonPopWindows.lua, lines 636-649.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:_AddCenterBtnByHandleType]
CommonPopWindows.AddCenterBtnByHandleType = function(self, eHandleBtnType)
  local dfCommonButton = self:_AddBtnByHandleType(eHandleBtnType, self._wtForCenterBtnHb)
  local hbSlot = UWidgetLayoutLibrary.SlotAsHorizontalBoxSlot(dfCommonButton)
  local fillSize = FSlateChildSize(ESlateSizeRule.Fill)
  if hbSlot then
    hbSlot:SetHorizontalAlignment(EHorizontalAlignment.HAlign_Fill)
    hbSlot:SetVerticalAlignment(EVerticalAlignment.VAlign_Fill)
    hbSlot:SetSize(fillSize)
    if eHandleBtnType == CommonPopWindows.EHandleBtnType.Cancel then
      hbSlot:SetPadding(tabSpaceMargin)
    end
  end
  return dfCommonButton
end

-- Original source @CommonPopWindows.lua, lines 651-664.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:OnCenterBtnClicked]
CommonPopWindows.OnCenterBtnClicked = function(self, eHandleBtnType, bNeedClose)
  if eHandleBtnType == CommonPopWindows.EHandleBtnType.Cancel then
    loginfo("CommonPopWindows:OnCenterBtnClicked(eHandleBtnType) Cancel")
  else
    loginfo("CommonPopWindows:OnCenterBtnClicked(eHandleBtnType) Confirm")
  end
  local callbackIns = self._mapHandleType2CallbackIns[eHandleBtnType]
  if callbackIns then
    callbackIns()
  end
  if bNeedClose then
    self:ProcessClose()
  end
end

-- Original source @CommonPopWindows.lua, lines 666-679.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:OnCenterBtnDeClicked]
CommonPopWindows.OnCenterBtnDeClicked = function(self, eHandleBtnType, bNeedDeClose)
  if eHandleBtnType == CommonPopWindows.EHandleBtnType.Cancel then
    loginfo("CommonPopWindows:OnCenterBtnDeClicked(eHandleBtnType) Cancel")
  else
    loginfo("CommonPopWindows:OnCenterBtnDeClicked(eHandleBtnType) Confirm")
  end
  local callbackIns = self._mapHandleType2DeCallbackIns[eHandleBtnType]
  if callbackIns then
    callbackIns()
  end
  if bNeedDeClose then
    self:ProcessClose()
  end
end

-- Original source @CommonPopWindows.lua, lines 682-685.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:SetRightButtonEnabled]
CommonPopWindows.SetRightButtonEnabled = function(self, bEnabled)
  bEnabled = bEnabled or false
  self._wtForRightBtnSlot:SetIsEnabled(bEnabled)
end

-- Original source @CommonPopWindows.lua, lines 688-697.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:SetCenterBtnBg]
CommonPopWindows.SetCenterBtnBg = function(self, bIsVisible)
  if isinvalid(self._wtForCenterBtnImg) then
    return
  end
  if bIsVisible then
    self._wtForCenterBtnImg:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self._wtForCenterBtnImg:SetVisibility(ESlateVisibility.Hidden)
  end
end

-- Original source @CommonPopWindows.lua, lines 700-711.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:_EnableNavigation]
CommonPopWindows.EnableNavigation = function(self)
  if not IsHD() then
    return
  end
  if self._navGroup == nil then
    self._navGroup = WidgetUtil.RegisterNavigationGroup(self._wtCanvasPanel, self, "Hittest")
    if self._navGroup then
      self._navGroup:MarkIsStackControlGroup()
    end
  end
end

-- Original source @CommonPopWindows.lua, lines 713-726.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:_DisableNavigation]
CommonPopWindows.DisableNavigation = function(self)
  if not IsHD() then
    return
  end
  self:RemoveSummaries()
  self:_RemoveShortcuts()
  if self._navGroup then
    WidgetUtil.RemoveNavigationGroup(self)
    self._navGroup = nil
  end
  self._dfCommonButtons = nil
end

-- Original source @CommonPopWindows.lua, lines 728-799.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:_InitShortcuts]
CommonPopWindows.InitShortcuts = function(self)
  if not IsHD() then
    return
  end
  self:SetConfirmSummaryState(self._bIsShowComfirmSummary, self._confirmSummaryAction)
  self:_RemoveShortcuts()
  if self._bIsNeedADynamicType then
    self._NavConfigHandler = WidgetUtil.EnableDynamicNavConfig(self._NavDynamicType, self, WidgetUtil.ENavConfigPriority.UI_Pop)
  end
  if self._dfCommonButtons == nil then
    return
  end
  if self._dfCommonButtons[CommonPopWindows.EHandleBtnType.Confirm] then
    self._wtConfirmBtn = self._dfCommonButtons[CommonPopWindows.EHandleBtnType.Confirm]
    self._Confirm = self:AddInputActionBinding(self._ConfirmAction, EInputEvent.IE_Pressed, self.CallConfirmClick, self, EDisplayInputActionPriority.UI_Pop)
    loginfo("Set the Confirm Btn Display")
    self._wtConfirmBtn:SetDisplayInputAction(self._ConfirmAction, true, nil, true)
    self._wtConfirmKeyIcon = self:GetKeyIconWidgetForConfimBtn()
    local inputMonitor = Facade.UIManager:GetInputMonitor()
    local mapping = inputMonitor:GetBestKeyMappingForDisplayAction(self._ConfirmAction)
    if mapping.bHold then
      self._bIsComfirmLongPress = true
      self:AddHoldInputActionProgressedBinding(self._Confirm, self.OnConfirmBtnInLongPressing, self)
      self:AddHoldInputActionReleaseBinding(self._Confirm, self.OnConfirmBtnLongPressFinished, self)
    else
      self._bIsComfirmLongPress = false
      self._wtConfirmKeyIcon:BP_ShowHoldProgressBarTips(false)
    end
    self._OnNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._OnInputTypeChanged, self))
    local curInpurtType = UGPInputHelper.GetCurrentInputType(GetGameInstance())
    self:_OnInputTypeChanged(curInpurtType)
  end
  if self._dfCommonButtons[CommonPopWindows.EHandleBtnType.Cancel] then
    self._wtCancelBtn = self._dfCommonButtons[CommonPopWindows.EHandleBtnType.Cancel]
    self._Cancel = self:AddInputActionBinding(self._CancelAction, EInputEvent.IE_Pressed, self.CallCancelClick, self, EDisplayInputActionPriority.UI_Pop)
    self._wtCancelBtn:SetDisplayInputAction(self._CancelAction, true, nil, true)
    loginfo("Set the Cancel Btn Display")
  end
end

-- Original source @CommonPopWindows.lua, lines 801-823.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:_RemoveShortcuts]
CommonPopWindows.RemoveShortcuts = function(self)
  if not IsHD() then
    return
  end
  WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
  self._NavConfigHandler = nil
  if self._Confirm then
    self:RemoveInputActionBinding(self._Confirm)
    self._Confirm = nil
  end
  if self._Cancel then
    self:RemoveInputActionBinding(self._Cancel)
    self._Cancel = nil
  end
  if self._OnNotifyInputTypeChangedHandle then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._OnNotifyInputTypeChangedHandle)
    self._OnNotifyInputTypeChangedHandle = nil
  end
end

-- Original source @CommonPopWindows.lua, lines 826-835.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:RemoveNavGroup]
CommonPopWindows.RemoveNavGroup = function(self)
  if not IsHD() then
    return
  end
  if self._navGroup then
    WidgetUtil.RemoveNavigationGroup(self)
    self._navGroup = nil
  end
end

-- Original source @CommonPopWindows.lua, lines 837-839.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:GetNavGroup]
CommonPopWindows.GetNavGroup = function(self)
  return self._navGroup
end

-- Original source @CommonPopWindows.lua, lines 841-845.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:CallConfirmClick]
CommonPopWindows.CallConfirmClick = function(self)
  if self._wtConfirmBtn then
    self._wtConfirmBtn:ButtonClick()
  end
end

-- Original source @CommonPopWindows.lua, lines 847-851.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:CallCancelClick]
CommonPopWindows.CallCancelClick = function(self)
  if self._wtCancelBtn then
    self._wtCancelBtn:ButtonClick()
  end
end

-- Original source @CommonPopWindows.lua, lines 854-894.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:OverrideGamepadSetting]
CommonPopWindows.OverrideGamepadSetting = function(self, ...)
  if not IsHD() then
    return
  end
  local args = {
    ...
  }
  if args[1] then
    self._ConfirmAction = args[1]
  end
  if args[2] then
    self._CancelAction = args[2]
  end
  if args[3] then
    self._NavDynamicType = args[3]
  end
  if args[4] then
    self._bIsShowComfirmSummary = args[4]
  end
  if args[5] then
    self._confirmSummaryAction = args[5]
  end
  local eEConfirmBtnType = args[6]
  local mapHandleType2BindData = args[7]
  local bNeedBlock = args[8]
  if eEConfirmBtnType ~= nil and mapHandleType2BindData ~= nil and bNeedBlock ~= nil then
    self:SetConfirmBtnType(eEConfirmBtnType, mapHandleType2BindData, bNeedBlock)
  else
    self:_InitShortcuts()
  end
end

-- Original source @CommonPopWindows.lua, lines 897-913.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:SetConfirmSummaryState]
CommonPopWindows.SetConfirmSummaryState = function(self, bIsShow, actionName)
  if not IsHD() then
    return
  end
  if not self._wtTabSummaryConfirm then
    return
  end
  if not bIsShow then
    actionName = ""
  end
  if actionName ~= nil then
    self._wtTabSummaryConfirm:SetData(actionName, nil)
  end
end

-- Original source @CommonPopWindows.lua, lines 915-919.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:OnConfirmBtnInLongPressing]
CommonPopWindows.OnConfirmBtnInLongPressing = function(self, Percent)
  if self._wtConfirmKeyIcon then
    self._wtConfirmKeyIcon:BP_UpdateProgressBar(Percent)
  end
end

-- Original source @CommonPopWindows.lua, lines 921-925.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:OnConfirmBtnLongPressFinished]
CommonPopWindows.OnConfirmBtnLongPressFinished = function(self)
  if self._wtConfirmKeyIcon then
    self._wtConfirmKeyIcon:BP_UpdateProgressBar(0)
  end
end

-- Original source @CommonPopWindows.lua, lines 927-939.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:GetKeyIconWidgetForConfimBtn]
CommonPopWindows.GetKeyIconWidgetForConfimBtn = function(self)
  local _wtKeyIconBox
  if self._wtConfirmBtn then
    local _wtCommonButtonHD = self._wtConfirmBtn:Wnd("DFCommonButton_PCOnly", UIWidgetBase)
    if _wtCommonButtonHD then
      _wtKeyIconBox = _wtCommonButtonHD:Wnd("KeyIcon", UIWidgetBase)
    end
  end
  return _wtKeyIconBox
end

-- Original source @CommonPopWindows.lua, lines 941-952.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:_OnInputTypeChanged]
CommonPopWindows.OnInputTypeChanged = function(self, InputType)
  if InputType == EGPInputType.Gamepad then
    if self._bIsComfirmLongPress and self._wtConfirmKeyIcon then
      self._wtConfirmKeyIcon:BP_ShowHoldProgressBarTips(true)
    end
  elseif self._wtConfirmKeyIcon then
    self._wtConfirmKeyIcon:BP_ShowHoldProgressBarTips(false)
  end
end

-- Original source @CommonPopWindows.lua, lines 955-978.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:AddSummaries]
CommonPopWindows.AddSummaries = function(self, actionNames)
  if not IsHD() then
    return
  end
  self:RemoveSummaries()
  for _, actionName in ipairs(actionNames) do
    local summaryItem, weakUIIns, instanceId
    weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.InputSummaryItemHD, self._wtTabSummaryContainer)
    summaryItem = getfromweak(weakUIIns)
    summaryItem:SetData(actionName, nil, false, false, nil, nil)
    summaryItem:SetPadding(FMargin(0, 0, 30, 0))
    table.insert(self._tmpActionRegs, {
      actionName = actionName,
      summaryItem = summaryItem,
      summaryItemInsId = instanceId
    })
  end
end

-- Original source @CommonPopWindows.lua, lines 981-997.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:RemoveSummaries]
CommonPopWindows.RemoveSummaries = function(self)
  if not IsHD() then
    return
  end
  for _, reg in ipairs(self._tmpActionRegs) do
    if reg.summaryItemInsId then
      local weakUIIns = Facade.UIManager:RemoveSubUI(self, UIName2ID.InputSummaryItemHD, reg.summaryItemInsId)
      local uiIns = getfromweak(weakUIIns)
      if uiIns then
        uiIns:RemoveBindings()
      end
      reg.summaryItemInsId = nil
    end
  end
  table.empty(self._tmpActionRegs)
end

-- Original source @CommonPopWindows.lua, lines 1000-1011.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:UpdateSummaryData]
CommonPopWindows.UpdateSummaryData = function(self, lastActionName, newActionName)
  if not IsHD() then
    return
  end
  for _, reg in ipairs(self._tmpActionRegs) do
    if lastActionName == reg.actionName then
      reg.actionName = newActionName
      reg.summaryItem:SetData(newActionName)
    end
  end
end

-- Original source @CommonPopWindows.lua, lines 1014-1034.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:RemoveSummary]
CommonPopWindows.RemoveSummary = function(self, actionName)
  if not IsHD() then
    return
  end
  local removeItem
  for _, reg in ipairs(self._tmpActionRegs) do
    if actionName == reg.actionName then
      local weakUIIns = Facade.UIManager:RemoveSubUI(self, UIName2ID.InputSummaryItemHD, reg.summaryItemInsId)
      local uiIns = getfromweak(weakUIIns)
      if uiIns then
        uiIns:RemoveBindings()
      end
      reg.summaryItemInsId = nil
      removeItem = reg
      break
    end
  end
  table.remove(self._tmpActionRegs, {removeItem})
end

-- Original source @CommonPopWindows.lua, lines 1039-1041.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:SetIsRecharge]
CommonPopWindows.SetIsRecharge = function(self, bIsRecharge)
  self._bIsRecharge = bIsRecharge or false
end

-- Original source @CommonPopWindows.lua, lines 1044-1057.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows][string:_OnAmericanHyperLinkClicked]
CommonPopWindows.OnAmericanHyperLinkClicked = function(self, metadataStruct)
  loginfo("ConfirmWindows:_OnAmericanHyperLinkClicked()")
  for key, value in pairs(metadataStruct.Metadata) do
    if key == "link" then
      loginfo("link address " .. value)
      if PLATFORM_WINDOWS then
        Module.GCloudSDK:LaunchURL(value)
      else
        Module.GCloudSDK:OpenUrl(value, 3, false, false, "", false)
      end
    end
  end
end

return CommonPopWindows
