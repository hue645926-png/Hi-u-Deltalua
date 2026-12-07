-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GuideModule.UIHD.GuideHDCommonDescUI
-- Debug sources: @GuideHDCommonDescUI.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideHDCommonDescUI = {}

-- Original source @GuideHDCommonDescUI.lua, lines 17-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDCommonDescUI][string:OnHide].<upvalue:log>
GuideHDCommonDescUI.OnHide = function(...)
  loginfo("[GuideHDCommonDescUI]", ...)
end

-- Original source @GuideHDCommonDescUI.lua, lines 20-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDCommonDescUI][string:Ctor]
GuideHDCommonDescUI.Ctor = function(self)
  self._wtTitle = self:Wnd("wtTitle", UITextBlock)
  self._wtDescItem = self:Wnd("wtDescItem", UIWidgetBase)
  self._wtDescItemTitle = self._wtDescItem:Wnd("wtTitle", UITextBlock)
  self._wtDescItemDesc = self._wtDescItem:Wnd("wtDesc", UITextBlock)
  self._wtInputSpace = self:Wnd("WBP_TopBarHD_InputSummary", InputSummaryItemHD)
  self._wtInputF = self:Wnd("WBP_TopBarHD_InputSummary_1", InputSummaryItemHD)
  self._wtMaskBg = self:Wnd("_wtSwallowImg", UIWidgetBase)
  self._wtMaskBg:Event("OnMouseButtonDownEvent", self._OnMaskClicked, self)
  self._wtPercent = self:Wnd("RadialImage_161", UIWidgetBase)
  self._wtDFScrollBox = self:Wnd("DFScrollBox_117", UIWidgetBase)
  self._wtInputF:EnableAutoSetVisibility(false)
  self._wtInputSpace:EnableAutoSetVisibility(false)
  self._wtInputF:Hidden()
  self._wtInputSpace:Hidden()
  self:Reset()
end

-- Original source @GuideHDCommonDescUI.lua, lines 43-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDCommonDescUI][string:Reset]
GuideHDCommonDescUI.Reset = function(self)
  self._showData = nil
  if self._hActionGuideSkip then
    self:RemoveInputActionBinding(self._hActionGuideSkip)
    self._hActionGuideSkip = nil
  end
  if self._hActionGuideGoToSummary then
    self:RemoveInputActionBinding(self._hActionGuideGoToSummary)
    self._hActionGuideGoToSummary = nil
  end
  self._bSelfActive = false
  self._callbackOnEnd = nil
  self._bSetOnlyUI = false
  self._bPause = false
  self._bAutoTimeEnded = true
  self._beginPercentTime = 0
  self._totalTickTime = 0
end

-- Original source @GuideHDCommonDescUI.lua, lines 63-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDCommonDescUI][string:RecycleSelf]
GuideHDCommonDescUI.RecycleSelf = function(self)
  self:Hide()
  if self._bSelfActive then
    Module.Guide.Field:ReturnCacheSubUI(UIName2ID.GuideHDCommonDescUI, self)
    self._bSelfActive = false
  end
end

-- Original source @GuideHDCommonDescUI.lua, lines 71-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDCommonDescUI][string:OnOpen]
GuideHDCommonDescUI.OnOpen = function(self)
end

-- Original source @GuideHDCommonDescUI.lua, lines 74-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDCommonDescUI][string:OnClose]
GuideHDCommonDescUI.OnClose = function(self)
  self._bClose = true
  log("OnClose, RemoveDisplayActoinBingingForHandle GuideSkip", self._hActionGuideSkip)
  self:_RemoveTickTimer()
  if self._hActionGuideSkip then
    self:RemoveInputActionBinding(self._hActionGuideSkip)
    self._hActionGuideSkip = nil
  end
  if self._hActionGuideGoToSummary then
    self:RemoveInputActionBinding(self._hActionGuideGoToSummary)
    self._hActionGuideGoToSummary = nil
  end
  self._bSetOnlyUI = false
  Module.Guide:SetGuideInputGate("GuideHDCommonDescUI", false)
  Module.Guide:WantInputMode_GameOnly(GetGameInstance(), "GuideHDCommonDescUI", false, false)
  Module.Guide:WantInputMode_UIOnly(GetGameInstance(), "GuideHDCommonDescUI", false, false)
  self:_DisableGamepad()
end

-- Original source @GuideHDCommonDescUI.lua, lines 99-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDCommonDescUI][string:SetData]
GuideHDCommonDescUI.SetData = function(self, showData)
  if not showData then
    return
  end
  self._showData = showData
  self._callbackOnEnd = showData.callbackOnEnd
end

-- Original source @GuideHDCommonDescUI.lua, lines 105-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDCommonDescUI][string:OnShow]
GuideHDCommonDescUI.OnShow = function(self)
  Facade.UIManager:SetZOrderInFrameRoot(self, UILayer2ZOrder[EUILayer.Mask] + 20)
end

-- Original source @GuideHDCommonDescUI.lua, lines 109-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDCommonDescUI][string:OnShowBegin]
GuideHDCommonDescUI.OnShowBegin = function(self)
  if not self._showData then
    return
  end
  self._bSelfActive = true
  self._bAutoTimeEnded = true
  if self:_NeedProgressBar() then
    self._bAutoTimeEnded = false
  end
  self:_UpdateShow()
  self:_AddTickTimer()
  self:_BindInput()
  if not self._showData.bNotMask then
    self._bSetOnlyUI = true
    Module.Guide:SetGuideInputGate("GuideHDCommonDescUI", true)
    Module.Guide:WantInputMode_UIOnly(GetGameInstance(), "GuideHDCommonDescUI", true, false)
  else
    Module.Guide:WantInputMode_GameOnly(GetGameInstance(), "GuideHDCommonDescUI", true, false)
  end
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UI_Tutorial_Popup_Small)
  self:_PlayAudio()
  if IsHD() then
    self._OnNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._handleInputTypeChanged, self))
    self:_handleInputTypeChanged(WidgetUtil.GetCurrentInputType())
  end
end

-- Original source @GuideHDCommonDescUI.lua, lines 145-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDCommonDescUI][string:_BindInput]
GuideHDCommonDescUI.BindInput = function(self)
  if self._showData.bUseBtnSkipGuide then
    local function _OnClick()
      self:_OnSkipBtnClick()
    end
    
    self._wtInputSpace:SetData("GuideSkip", _OnClick)
    log("OnShowBegin, AddDisplayActionBinding GuideSkip", self._hActionGuideSkip)
    if not self._hActionGuideSkip then
      self._hActionGuideSkip = self:AddInputActionBinding("GuideSkip", EInputEvent.IE_Pressed, self._OnSkipBtnClick, self, EDisplayInputActionPriority.UI_Guide)
    end
  end
  if self._showData.bUseBtnGotoSummary then
    self._wtInputF:SetData("GoToGuideSummary")
    if not self._hActionGuideGoToSummary then
      self._hActionGuideGoToSummary = self:AddInputActionBinding("GoToGuideSummary", EInputEvent.IE_Pressed, self._OnGoToBtnClick, self, EDisplayInputActionPriority.UI_Guide)
    end
  end
  self:_UpdateFunctionBtnVisibility()
end

-- Original source @GuideHDCommonDescUI.lua, lines 173-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDCommonDescUI][string:_handleInputTypeChanged]
GuideHDCommonDescUI.handleInputTypeChanged = function(self, inputType)
  if not IsHD() then
    return
  end
  self:_UpdateShow()
  if WidgetUtil.IsGamepad() then
    Module.Guide:SetGuideInputGate("GuideHDCommonDescUI", false)
  else
    if self._bSetOnlyUI then
      Module.Guide:SetGuideInputGate("GuideHDCommonDescUI", true)
    end
    Module.Guide.Config.EGuideEvent.evtGuideNavChanged:Invoke("remove", "GuideHDCommonDescUI")
  end
end

-- Original source @GuideHDCommonDescUI.lua, lines 195-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDCommonDescUI][string:_DisableGamepad]
GuideHDCommonDescUI.DisableGamepad = function(self)
  if not IsHD() then
    return
  end
  if self._OnNotifyInputTypeChangedHandle then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._OnNotifyInputTypeChangedHandle)
    self._OnNotifyInputTypeChangedHandle = nil
  end
  Module.Guide.Config.EGuideEvent.evtGuideNavChanged:Invoke("remove", "GuideHDCommonDescUI")
  WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
end

-- Original source @GuideHDCommonDescUI.lua, lines 215-242.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDCommonDescUI][string:OnHide]
GuideHDCommonDescUI.OnHide__L215_242 = function(self)
  self:_PauseTickTimer()
  self:StopAllAnimations()
  self:RemoveAllLuaEvent()
  log("OnHide, RemoveDisplayActoinBingingForHandle GuideSkip", self._hActionGuideSkip)
  if self._hActionGuideSkip then
    self:RemoveInputActionBinding(self._hActionGuideSkip)
    self._hActionGuideSkip = nil
  end
  if self._hActionGuideGoToSummary then
    self:RemoveInputActionBinding(self._hActionGuideGoToSummary)
    self._hActionGuideGoToSummary = nil
  end
  if self._bSetOnlyUI then
    Module.Guide:SetGuideInputGate("GuideHDCommonDescUI", false)
    Module.Guide:WantInputMode_UIOnly(GetGameInstance(), "GuideHDCommonDescUI", false, false)
    self._bSetOnlyUI = false
  else
    Module.Guide:WantInputMode_GameOnly(GetGameInstance(), "GuideHDCommonDescUI", false, false)
  end
  self:_DisableGamepad()
end

-- Original source @GuideHDCommonDescUI.lua, lines 244-246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDCommonDescUI][string:OnInitExtraData]
GuideHDCommonDescUI.OnInitExtraData = function(self, showData)
  self:SetData(showData)
end

-- Original source @GuideHDCommonDescUI.lua, lines 248-304.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDCommonDescUI][string:_UpdateShow]
GuideHDCommonDescUI.UpdateShow = function(self)
  if not self._showData then
    return
  end
  self._wtTitle:SetText(self._showData.title)
  if not self._showData.descInfo or #self._showData.descInfo == 0 then
    self._wtDescItemTitle:SetText("")
    self._wtDescItemDesc:SetText("")
    return
  end
  local descInfo = self._showData.descInfo[1]
  self._wtDescItemTitle:SetText(descInfo.Title)
  self._wtDescItemDesc:SetText(descInfo.DescText)
  self:SetTipsPosition(self._showData.position)
  self._wtMaskBg:SetVisibility(self._showData.bNotMask and ESlateVisibility.SelfHitTestInvisible or ESlateVisibility.Visible)
  if IsHD() and WidgetUtil.IsGamepad() then
    WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.NoA_Direction, self)
    if self._showData.DescInfoForHDWithGamepad then
      local length = #self._showData.DescInfoForHDWithGamepad
      if 0 < length then
        local descInfoWithGamepad = self._showData.DescInfoForHDWithGamepad[1]
        self._wtDescItemTitle:SetText(descInfoWithGamepad.Title)
        self._wtDescItemDesc:SetText(descInfoWithGamepad.DescText)
      end
      if not WidgetUtil.IsXBoxGamepad() and 1 < length then
        local descInfoWithGamepad = self._showData.DescInfoForHDWithGamepad[2]
        self._wtDescItemTitle:SetText(descInfoWithGamepad.Title)
        self._wtDescItemDesc:SetText(descInfoWithGamepad.DescText)
      end
    end
  end
  self:SetType(self:_CanActiveProgressBar() and 1 or 0)
  if self._bAutoTimeEnded then
    self._wtPercent:SetPercent(0)
  end
  self:_UpdateFunctionBtnVisibility()
end

-- Original source @GuideHDCommonDescUI.lua, lines 306-321.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDCommonDescUI][string:_OnSkipBtnClick]
GuideHDCommonDescUI.OnSkipBtnClick = function(self)
  if self._bPause then
    return
  end
  if self:_CanActiveProgressBar() and not self._bAutoTimeEnded then
    return
  end
  if self._callbackOnEnd then
    self:_callbackOnEnd()
    return
  end
  self:RecycleSelf()
end

-- Original source @GuideHDCommonDescUI.lua, lines 323-336.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDCommonDescUI][string:_UpdateFunctionBtnVisibility]
GuideHDCommonDescUI.UpdateFunctionBtnVisibility = function(self)
  if not self._showData then
    return
  end
  local bVisible1 = self._showData.bUseBtnSkipGuide
  local bVisible2 = self._showData.bUseBtnGotoSummary
  if self:_CanActiveProgressBar() then
    bVisible1 = self._bAutoTimeEnded and self._showData.bUseBtnSkipGuide
    bVisible2 = self._bAutoTimeEnded and self._showData.bUseBtnGotoSummary
  end
  self._wtInputSpace:SetVisibility(bVisible1 and ESlateVisibility.SelfHitTestInvisible or ESlateVisibility.Collapsed)
  self._wtInputF:SetVisibility(bVisible2 and ESlateVisibility.SelfHitTestInvisible or ESlateVisibility.Collapsed)
end

-- Original source @GuideHDCommonDescUI.lua, lines 338-346.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDCommonDescUI][string:OnAnimFinished]
GuideHDCommonDescUI.OnAnimFinished = function(self, anim)
  if anim == self.Anima_in then
    self:PlayWidgetAnim(self.Anima_loop, 0)
  elseif anim == self.WBP_Guide_FirstTimeInSystem_2q0 and self._cbOnAnimFinished_WBP_Guide_FirstTimeInSystem_2q0 then
    self._cbOnAnimFinished_WBP_Guide_FirstTimeInSystem_2q0()
  end
end

-- Original source @GuideHDCommonDescUI.lua, lines 349-352.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDCommonDescUI][string:_OnGoToBtnClick]
GuideHDCommonDescUI.OnGoToBtnClick = function(self)
  log("GuideHDCommonDescUI:_OnGoToBtnClick")
end

-- Original source @GuideHDCommonDescUI.lua, lines 354-357.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDCommonDescUI][string:_OnMaskClicked]
GuideHDCommonDescUI.OnMaskClicked = function(self)
  self:_OnSkipBtnClick()
  return {}
end

-- Original source @GuideHDCommonDescUI.lua, lines 361-365.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDCommonDescUI][string:Pause]
GuideHDCommonDescUI.Pause = function(self)
  log("Pause", self._bPause)
  self._bPause = true
  self:SetVisibility(ESlateVisibility.Collapsed)
end

-- Original source @GuideHDCommonDescUI.lua, lines 367-371.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDCommonDescUI][string:Restart]
GuideHDCommonDescUI.Restart = function(self)
  log("Restart", self._bPause)
  self._bPause = false
  self:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
end

-- Original source @GuideHDCommonDescUI.lua, lines 373-387.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDCommonDescUI][string:_AddTickTimer]
GuideHDCommonDescUI.AddTickTimer = function(self)
  log("_AddTickTimer", self._checkTimerHandle)
  if self._showData and self._showData.autoTime and self._showData.autoTime > 0 then
    self._beginPercentTime = TimeUtil.GetCurrentTimeMillis()
    self._totalTickTime = self._showData.autoTime
    if self._checkTimerHandle then
      self._checkTimerHandle:Start()
      return
    end
    self._bAutoTimeEnded = false
    self._checkTimerHandle = Timer:NewIns(0.01, 0)
    self._checkTimerHandle:AddListener(self._UpdatePercent, self)
    self._checkTimerHandle:Start()
  end
end

-- Original source @GuideHDCommonDescUI.lua, lines 389-394.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDCommonDescUI][string:_PauseTickTimer]
GuideHDCommonDescUI.PauseTickTimer = function(self)
  log("_PauseTickTimer", self._checkTimerHandle)
  if self._checkTimerHandle then
    self._checkTimerHandle:Stop()
  end
end

-- Original source @GuideHDCommonDescUI.lua, lines 396-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDCommonDescUI][string:_RemoveTickTimer]
GuideHDCommonDescUI.RemoveTickTimer = function(self)
  log("_RemoveTickTimer", self._checkTimerHandle)
  if self._checkTimerHandle then
    self._checkTimerHandle:Release()
    self._checkTimerHandle = nil
  end
end

-- Original source @GuideHDCommonDescUI.lua, lines 404-417.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDCommonDescUI][string:_UpdatePercent]
GuideHDCommonDescUI.UpdatePercent = function(self)
  if self._beginPercentTime > 0 then
    local curTime = TimeUtil.GetCurrentTimeMillis()
    if curTime >= self._beginPercentTime + self._totalTickTime then
      self:_OnTimeEnd()
    end
    local percent = (curTime - self._beginPercentTime) / self._totalTickTime
    percent = math.min(1, percent)
    percent = math.max(0, percent)
    percent = 1 - percent
    self._wtPercent:SetPercent(percent)
  end
end

-- Original source @GuideHDCommonDescUI.lua, lines 419-451.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDCommonDescUI][string:_OnTimeEnd]
GuideHDCommonDescUI.OnTimeEnd = function(self)
  self._bAutoTimeEnded = true
  self:_PauseTickTimer()
  self._cbOnAnimFinished_WBP_Guide_FirstTimeInSystem_2q0 = nil
  if self._showData.autoTimeEndMethod == 0 then
    if self:_CanActiveProgressBar() then
      self:SetType(2)
      
      function self._cbOnAnimFinished_WBP_Guide_FirstTimeInSystem_2q0()
        if self:_CanActiveProgressBar() then
          self:_UpdateFunctionBtnVisibility()
        end
      end
      
      self:PlayWidgetAnim(self.WBP_Guide_FirstTimeInSystem_2q0)
    end
  elseif self._showData.autoTimeEndMethod == 1 then
    if self:_CanActiveProgressBar() then
    else
      return
    end
    if self._callbackOnEnd then
      self:_callbackOnEnd()
      return
    end
    self:RecycleSelf()
  end
end

-- Original source @GuideHDCommonDescUI.lua, lines 456-463.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDCommonDescUI][string:_PlayAudio]
GuideHDCommonDescUI.PlayAudio = function(self)
  if not self._showData then
    return
  end
  local audioEvent = self._showData.tipsAudio
  if audioEvent then
    Facade.SoundManager:PlayGuideAudio(audioEvent)
    self._curAudio = audioEvent
  end
end

-- Original source @GuideHDCommonDescUI.lua, lines 465-469.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDCommonDescUI][string:_CanActiveProgressBar]
GuideHDCommonDescUI.CanActiveProgressBar = function(self)
  return self._showData and (self._showData.showType == 1 or self._showData.showType == 2 and WidgetUtil.IsGamepad()) and self._showData.autoTime > 0
end

-- Original source @GuideHDCommonDescUI.lua, lines 471-475.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDCommonDescUI][string:_NeedProgressBar]
GuideHDCommonDescUI.NeedProgressBar = function(self)
  return self._showData and (self._showData.showType == 1 or self._showData.showType == 2) and self._showData.autoTime > 0
end

return GuideHDCommonDescUI
