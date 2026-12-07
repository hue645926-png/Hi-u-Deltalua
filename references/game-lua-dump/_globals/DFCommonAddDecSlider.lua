-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @DFCommonAddDecSlider.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DFCommonAddDecSlider = {}

-- Original source @DFCommonAddDecSlider.lua, lines 20-33.
-- First live path: PRIMARY._G[string:DFCommonAddDecSlider][string:Ctor]
DFCommonAddDecSlider.DFCommonAddDecSlider_Ctor = function(self)
  self._pendingEvt = {}
  self._bEnableGamePadLeftX = false
  self._bEnableAllGamePad = true
  self._eInputType = WidgetUtil.GetCurrentInputType()
  self._bHovered = false
  self._bPersistentAction = false
  self._bShowBubble = false
  self._bIsInit = true
  UIThemeUtil.CheckIfAutoApplyTheme(self)
end

-- Original source @DFCommonAddDecSlider.lua, lines 35-64.
-- First live path: PRIMARY._G[string:DFCommonAddDecSlider][string:OnOpen]
DFCommonAddDecSlider.DFCommonAddDecSlider_OnOpen = function(self)
  self.wtDFCommonAddDecSlider = self.DFCommonAddDecSlider
  if self.wtDFCommonAddDecSlider then
    self._wtCommonKeyIconDec = self.wtDFCommonAddDecSlider.DFCommonAddDecHolder.WBP_CommonKeyIconBox
    self._wtCommonKeyIconAdd = self.wtDFCommonAddDecSlider.DFCommonAddDecHolder.WBP_CommonKeyIconBox_1
    self._wtDFCanvasPanelDec = self.wtDFCommonAddDecSlider.DFCommonAddDecHolder.DFCanvasPanel
    self._wtDFCanvasPanelAdd = self.wtDFCommonAddDecSlider.DFCommonAddDecHolder.DFCanvasPanel_1
    self._wtDFCommonAddDecHolder = self.wtDFCommonAddDecSlider.DFCommonAddDecHolder
    self.wtDFCommonBubble = self.wtDFCommonAddDecSlider.WBP_DFCommon_Bubble
  end
  for delegateName, callbackDelegate in pairs(self._pendingEvt) do
    self:Event(delegateName, callbackDelegate.callback, getfromweak(callbackDelegate.callerWeak), callbackDelegate:GetParams())
  end
  self._pendingEvt = {}
  self:BindBubbleEvent()
  if IsHD() then
    self:SetRequireControllerLock(false)
    self.wtDFCommonAddDecSlider.DFCommonAddDecHolder.ButtonDec:SetCppValue("IsFocusable", false)
    self.wtDFCommonAddDecSlider.DFCommonAddDecHolder.ButtonAdd:SetCppValue("IsFocusable", false)
    self:Super().Event(self, "OnAddedToFocusPathEvent", self._OnAddDecHovered, self)
    self:Super().Event(self, "OnRemovedFromFocusPathEvent", self._OnAddDecUnhovered, self)
  end
  if not self._OnNotifyInputTypeChangedHandle then
    self._OnNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._OnInputTypeChanged, self))
  end
  self:_OnAddDecKeyIconStateChanged()
end

-- Original source @DFCommonAddDecSlider.lua, lines 66-75.
-- First live path: PRIMARY._G[string:DFCommonAddDecSlider][string:Event]
DFCommonAddDecSlider.DFCommonAddDecSlider_Event = function(self, delegateName, fCallback, caller, ...)
  if self.wtDFCommonAddDecSlider then
    logframe("Start binding!!! DFCommonAddDecSlider:Event(delegateName, fCallback, caller, ...)", delegateName, fCallback, caller)
    self.wtDFCommonAddDecSlider:Event(delegateName, fCallback, caller, ...)
  else
    local callbackIns
    callbackIns, self._pendingEvt[delegateName] = CreateCallBack(fCallback, caller, ...)
    logwarning("Cant find Widget named [DFCommonAddDecSlider], Failed to DFCommonAddDecSlider:Event(delegateName, fCallback, caller, ...)")
  end
end

-- Original source @DFCommonAddDecSlider.lua, lines 77-84.
-- First live path: PRIMARY._G[string:DFCommonAddDecSlider][string:RemoveEvent]
DFCommonAddDecSlider.DFCommonAddDecSlider_RemoveEvent = function(self, delegateName)
  if not hasdestroy(self.wtDFCommonAddDecSlider) then
    logframe("Start unbinding!!! DFCommonAddDecSlider:RemoveEvent(delegateName)", delegateName)
    self.wtDFCommonAddDecSlider:RemoveEvent(delegateName)
  else
    logerror("Cant find Btn named [DFCommonAddDecSlider], Failed to DFCommonAddDecSlider:RemoveEvent(delegateName)")
  end
end

-- Original source @DFCommonAddDecSlider.lua, lines 86-93.
-- First live path: PRIMARY._G[string:DFCommonAddDecSlider][string:SetBandMinValue]
DFCommonAddDecSlider.DFCommonAddDecSlider_SetBandMinValue = function(self, inBandMinValue, bInBandMinValue)
  if self.wtDFCommonAddDecSlider then
    logframe("Code Init!!! DFCommonAddDecSlider:SetBandMinValue(inBandMinValue, bInBandMinValue)", inBandMinValue, bInBandMinValue)
    self.wtDFCommonAddDecSlider:SetBandMinValue(inBandMinValue, bInBandMinValue)
  else
    logwarning("Cant find Widget named [DFCommonAddDecSlider], Failed to DFCommonAddDecSlider:SetBandMinValue(inBandMinValue, bInBandMinValue)")
  end
end

-- Original source @DFCommonAddDecSlider.lua, lines 95-102.
-- First live path: PRIMARY._G[string:DFCommonAddDecSlider][string:InitNum]
DFCommonAddDecSlider.DFCommonAddDecSlider_InitNum = function(self, inCurNum, inStepNum, inMinNum, inMaxNum)
  if self.wtDFCommonAddDecSlider then
    logframe("Code Init!!! DFCommonAddDecSlider:InitNum(inCurNum, inStepNum, inMinNum, inMaxNum)", inCurNum, inStepNum, inMinNum, inMaxNum)
    self.wtDFCommonAddDecSlider:InitNum(inCurNum, inStepNum, inMinNum, inMaxNum)
  else
    logwarning("Cant find Widget named [DFCommonAddDecSlider], Failed to DFCommonAddDecSlider:InitNum(inCurNum, inStepNum, inMinNum, inMaxNum)")
  end
end

-- Original source @DFCommonAddDecSlider.lua, lines 104-112.
-- First live path: PRIMARY._G[string:DFCommonAddDecSlider][string:ChangeCurNum]
DFCommonAddDecSlider.DFCommonAddDecSlider_ChangeCurNum = function(self, inCurNum, inStepNum)
  inStepNum = setdefault(inStepNum, 1)
  if self.wtDFCommonAddDecSlider then
    logframe("Code Init!!! DFCommonAddDecSlider:ChangeCurNum(inCurNum, inStepNum, inMinNum, inMaxNum)", inCurNum, inStepNum)
    self.wtDFCommonAddDecSlider.DFCommonAddDecHolder:ChangeCurNum(inCurNum, inStepNum)
  else
    loginfo("Cant find Widget named [DFCommonAddDecSlider], Failed to DFCommonAddDecSlider:ChangeCurNum(inCurNum, inStepNum, inMinNum, inMaxNum)")
  end
end

-- Original source @DFCommonAddDecSlider.lua, lines 114-118.
-- First live path: PRIMARY._G[string:DFCommonAddDecSlider][string:GetCurNum]
DFCommonAddDecSlider.DFCommonAddDecSlider_GetCurNum = function(self)
  if self.wtDFCommonAddDecSlider then
    return self.wtDFCommonAddDecSlider.DFCommonAddDecHolder.CurNum
  end
end

-- Original source @DFCommonAddDecSlider.lua, lines 120-124.
-- First live path: PRIMARY._G[string:DFCommonAddDecSlider][string:GetCurMinNum]
DFCommonAddDecSlider.DFCommonAddDecSlider_GetCurMinNum = function(self)
  if self.wtDFCommonAddDecSlider then
    return self.wtDFCommonAddDecSlider.DFCommonAddDecHolder.MinNum
  end
end

-- Original source @DFCommonAddDecSlider.lua, lines 126-130.
-- First live path: PRIMARY._G[string:DFCommonAddDecSlider][string:GetCurMaxNum]
DFCommonAddDecSlider.DFCommonAddDecSlider_GetCurMaxNum = function(self)
  if self.wtDFCommonAddDecSlider then
    return self.wtDFCommonAddDecSlider.DFCommonAddDecHolder.MaxNum
  end
end

-- Original source @DFCommonAddDecSlider.lua, lines 132-136.
-- First live path: PRIMARY._G[string:DFCommonAddDecSlider][string:SetDecButtonSytle]
DFCommonAddDecSlider.DFCommonAddDecSlider_SetDecButtonSytle = function(self, enable)
  if self.wtDFCommonAddDecSlider then
    return self.wtDFCommonAddDecSlider.DFCommonAddDecHolder.ButtonDec:SetIsEnabled(enable)
  end
end

-- Original source @DFCommonAddDecSlider.lua, lines 138-145.
-- First live path: PRIMARY._G[string:DFCommonAddDecSlider][string:BindCustomAddOnClicked]
DFCommonAddDecSlider.DFCommonAddDecSlider_BindCustomAddOnClicked = function(self, fOnCustomAddClicked, caller)
  if self.wtDFCommonAddDecSlider then
    logframe("Code Init!!! DFCommonAddDecSlider:BindCustomAddOnClicked(fOnCustomAddClicked, caller)", fOnCustomAddClicked, caller)
    self.wtDFCommonAddDecSlider.DFCommonAddDecHolder:Event("OnHandleCustomAddClicked", fOnCustomAddClicked, caller)
  else
    loginfo("Cant find Widget named [DFCommonAddDecSlider], Failed to BindCustomAddOnClicked(fOnCustomAddClicked, caller)")
  end
end

-- Original source @DFCommonAddDecSlider.lua, lines 147-154.
-- First live path: PRIMARY._G[string:DFCommonAddDecSlider][string:BindCustomDecOnClicked]
DFCommonAddDecSlider.DFCommonAddDecSlider_BindCustomDecOnClicked = function(self, fOnCustomDecClicked, caller)
  if self.wtDFCommonAddDecSlider then
    logframe("Code Init!!! DFCommonAddDecSlider:BindCustomAddOnClicked(fOnCustomDecClicked, caller)", fOnCustomDecClicked, caller)
    self.wtDFCommonAddDecSlider.DFCommonAddDecHolder:Event("OnHandleCustomDecClicked", fOnCustomDecClicked, caller)
  else
    loginfo("Cant find Widget named [DFCommonAddDecSlider], Failed to BindCustomAddOnClicked(fOnCustomAddClicked, caller)")
  end
end

-- Original source @DFCommonAddDecSlider.lua, lines 156-167.
-- First live path: PRIMARY._G[string:DFCommonAddDecSlider][string:SetModuleUnlock]
DFCommonAddDecSlider.DFCommonAddDecSlider_SetModuleUnlock = function(self, moduleData, fCallback, callerIns, minNum, maxNum, curNum)
  if not moduleData.moduleID then
    return
  end
  if not moduleData.bIsUnlocked then
    self:InitNum(1, 1, 1, 1)
  else
    self:InitNum(curNum, 1, minNum, maxNum)
    self:Event("OnAddDecSliderCurNumChanged", fCallback, callerIns)
  end
end

-- Original source @DFCommonAddDecSlider.lua, lines 169-174.
-- First live path: PRIMARY._G[string:DFCommonAddDecSlider][string:OnShowBegin]
DFCommonAddDecSlider.DFCommonAddDecSlider_OnShowBegin = function(self)
  if IsHD() then
    self:ActiveGamePad()
  end
  self._bIsInit = true
end

-- Original source @DFCommonAddDecSlider.lua, lines 175-201.
-- First live path: PRIMARY._G[string:DFCommonAddDecSlider][string:ActiveGamePad]
DFCommonAddDecSlider.DFCommonAddDecSlider_ActiveGamePad = function(self)
  if not IsHD() then
    return
  end
  if self.wtDFCommonAddDecSlider and self.wtDFCommonAddDecSlider.DFCommonAddDecHolder then
    if self._bEnableAllGamePad then
      self.wtDFCommonAddDecSlider.DFCommonAddDecHolder:SetButtonEnabled(true)
      self.wtDFCommonAddDecSlider.DFCommonAddDecHolder:SetSlotContainerEnabled(true)
      self.wtDFCommonAddDecSlider.DFCommonAddDecHolder:NeedRefreshButtonEnable(true)
    elseif self._bEnableGamePadLeftX then
      self.wtDFCommonAddDecSlider.DFCommonAddDecHolder:SetButtonEnabled(false)
      self.wtDFCommonAddDecSlider.DFCommonAddDecHolder:SetSlotContainerEnabled(true)
      self.wtDFCommonAddDecSlider.DFCommonAddDecHolder:NeedRefreshButtonEnable(false)
      self.wtDFCommonAddDecSlider.DFCommonAddDecHolder:EnableGlobalHoveEffect(true)
    else
      self.wtDFCommonAddDecSlider.DFCommonAddDecHolder:SetButtonEnabled(true)
      self.wtDFCommonAddDecSlider.DFCommonAddDecHolder:SetSlotContainerEnabled(true)
      self.wtDFCommonAddDecSlider.DFCommonAddDecHolder:NeedRefreshButtonEnable(true)
      self.wtDFCommonAddDecSlider.DFCommonAddDecHolder:EnableGlobalHoveEffect(true)
    end
  end
end

-- Original source @DFCommonAddDecSlider.lua, lines 202-208.
-- First live path: PRIMARY._G[string:DFCommonAddDecSlider][string:EnableGamePadLeftX]
DFCommonAddDecSlider.DFCommonAddDecSlider_EnableGamePadLeftX = function(self, bEnable)
  if not IsHD() then
    return
  end
  self._bEnableAllGamePad = false
  self._bEnableGamePadLeftX = bEnable
end

-- Original source @DFCommonAddDecSlider.lua, lines 211-217.
-- First live path: PRIMARY._G[string:DFCommonAddDecSlider][string:OnClose]
DFCommonAddDecSlider.DFCommonAddDecSlider_OnClose = function(self)
  if self._OnNotifyInputTypeChangedHandle then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._OnNotifyInputTypeChangedHandle)
    self._OnNotifyInputTypeChangedHandle = nil
  end
  self:HideBubble()
end

-- Original source @DFCommonAddDecSlider.lua, lines 219-221.
-- First live path: PRIMARY._G[string:DFCommonAddDecSlider][string:OnHide]
DFCommonAddDecSlider.DFCommonAddDecSlider_OnHide = function(self)
  self:HideBubble()
end

-- Original source @DFCommonAddDecSlider.lua, lines 224-235.
-- First live path: PRIMARY._G[string:DFCommonAddDecSlider][string:SetRequireControllerLock]
DFCommonAddDecSlider.DFCommonAddDecSlider_SetRequireControllerLock = function(self, require)
  if not IsHD() then
    return
  end
  if self.wtDFCommonAddDecSlider and self.wtDFCommonAddDecSlider.DFCommonAddDecHolder and self.wtDFCommonAddDecSlider.DFCommonAddDecHolder.SlotContainer then
    local DFSlider = self.wtDFCommonAddDecSlider.DFCommonAddDecHolder.SlotContainer:Wnd("AddDecSlider", UIWidgetBase)
    if DFSlider then
      DFSlider:SetRequiresControllerLock(require)
    end
  end
end

-- Original source @DFCommonAddDecSlider.lua, lines 238-246.
-- First live path: PRIMARY._G[string:DFCommonAddDecSlider][string:_OnAddDecHovered]
DFCommonAddDecSlider.DFCommonAddDecSlider_OnAddDecHovered = function(self)
  if not IsHD() then
    return
  end
  if self._bHovered ~= true then
    self._bHovered = true
    self:_OnAddDecKeyIconStateChanged()
  end
end

-- Original source @DFCommonAddDecSlider.lua, lines 248-256.
-- First live path: PRIMARY._G[string:DFCommonAddDecSlider][string:_OnAddDecUnhovered]
DFCommonAddDecSlider.DFCommonAddDecSlider_OnAddDecUnhovered = function(self)
  if not IsHD() then
    return
  end
  if self._bHovered ~= false then
    self._bHovered = false
    self:_OnAddDecKeyIconStateChanged()
  end
end

-- Original source @DFCommonAddDecSlider.lua, lines 258-264.
-- First live path: PRIMARY._G[string:DFCommonAddDecSlider][string:_OnInputTypeChanged]
DFCommonAddDecSlider.DFCommonAddDecSlider_OnInputTypeChanged = function(self, inputType)
  if not IsHD() then
    return
  end
  self._eInputType = inputType
  self:_OnAddDecKeyIconStateChanged()
end

-- Original source @DFCommonAddDecSlider.lua, lines 266-329.
-- First live path: PRIMARY._G[string:DFCommonAddDecSlider][string:_OnAddDecKeyIconStateChanged]
DFCommonAddDecSlider.DFCommonAddDecSlider_OnAddDecKeyIconStateChanged = function(self)
  if not IsHD() then
    return
  end
  if self._eInputType == EGPInputType.Gamepad then
    if self._bHovered == true or self._bPersistentAction == true then
      if self._wtDFCanvasPanelDec then
        self._wtDFCanvasPanelDec:Visible()
      end
      if self._wtDFCanvasPanelAdd then
        self._wtDFCanvasPanelAdd:Visible()
      end
      if not VersionUtil.IsShipping() then
        logwarning("DFCommonAddDecSlider [Visible] Dec/Add Input Action -- _OnAddDecKeyIconStateChanged Gamepad self._bHovered == true")
      end
    else
      if self._wtDFCanvasPanelDec then
        self._wtDFCanvasPanelDec:Collapsed()
      end
      if self._wtDFCanvasPanelAdd then
        self._wtDFCanvasPanelAdd:Collapsed()
      end
      if not VersionUtil.IsShipping() then
        logwarning("DFCommonAddDecSlider [Collapsed] Dec/Add Input Action -- _OnAddDecKeyIconStateChanged Gamepad self._bHovered == false")
      end
    end
  elseif self._eInputType == EGPInputType.MouseAndKeyboard then
    if self._wtDFCanvasPanelDec then
      self._wtDFCanvasPanelDec:Collapsed()
    end
    if self._wtDFCanvasPanelAdd then
      self._wtDFCanvasPanelAdd:Collapsed()
    end
    if not VersionUtil.IsShipping() then
      logwarning("DFCommonAddDecSlider [Collapsed] Dec/Add Input Action -- _OnAddDecKeyIconStateChanged MouseAndKeyboard")
    end
  else
    if self._wtDFCanvasPanelDec then
      self._wtDFCanvasPanelDec:Collapsed()
    end
    if self._wtDFCanvasPanelAdd then
      self._wtDFCanvasPanelAdd:Collapsed()
    end
    if not VersionUtil.IsShipping() then
      logwarning("DFCommonAddDecSlider [Collapsed] Dec/Add Input Action -- _OnAddDecKeyIconStateChanged Others..")
    end
  end
end

-- Original source @DFCommonAddDecSlider.lua, lines 331-343.
-- First live path: PRIMARY._G[string:DFCommonAddDecSlider][string:InitDecAddInputActionName]
DFCommonAddDecSlider.DFCommonAddDecSlider_InitDecAddInputActionName = function(self, decActionName, addActionName, bPersistentAction)
  if not IsHD() then
    return
  end
  self._bPersistentAction = setdefault(bPersistentAction, true)
  if self._wtCommonKeyIconDec then
    self._wtCommonKeyIconDec:InitByDisplayInputActionName(decActionName, true, 0.0, false)
  end
  if self._wtCommonKeyIconAdd then
    self._wtCommonKeyIconAdd:InitByDisplayInputActionName(addActionName, true, 0.0, false)
  end
  self:_OnAddDecKeyIconStateChanged()
end

-- Original source @DFCommonAddDecSlider.lua, lines 345-356.
-- First live path: PRIMARY._G[string:DFCommonAddDecSlider][string:DisableDecAddInputAction]
DFCommonAddDecSlider.DFCommonAddDecSlider_DisableDecAddInputAction = function(self)
  if self._wtDFCanvasPanelDec then
    self._wtDFCanvasPanelDec:Collapsed()
  end
  if self._wtDFCanvasPanelAdd then
    self._wtDFCanvasPanelAdd:Collapsed()
  end
  if not VersionUtil.IsShipping() then
    logwarning("DFCommonAddDecSlider [Collapsed] Dec/Add Input Action -- DisableDecAddInputAction")
  end
end

-- Original source @DFCommonAddDecSlider.lua, lines 359-364.
-- First live path: PRIMARY._G[string:DFCommonAddDecSlider][string:BindBubbleEvent]
DFCommonAddDecSlider.DFCommonAddDecSlider_BindBubbleEvent = function(self)
  if IsHD() then
    return
  end
  self:Event("OnAddDecSliderMouseCaptureEnd", self.HideBubble, self)
end

-- Original source @DFCommonAddDecSlider.lua, lines 366-371.
-- First live path: PRIMARY._G[string:DFCommonAddDecSlider][string:EnableShowBubble]
DFCommonAddDecSlider.DFCommonAddDecSlider_EnableShowBubble = function(self)
  if IsHD() then
    return
  end
  self._bShowBubble = true
end

-- Original source @DFCommonAddDecSlider.lua, lines 373-398.
-- First live path: PRIMARY._G[string:DFCommonAddDecSlider][string:ShowBubbleWithTxt]
DFCommonAddDecSlider.DFCommonAddDecSlider_ShowBubbleWithTxt = function(self, txt)
  if not self._bShowBubble then
    return
  end
  if self._bIsInit then
    self._bIsInit = false
    return
  end
  if self.wtDFCommonBubble then
    self.wtDFCommonBubble:SelfHitTestInvisible()
    self.wtDFCommonBubble:SetTxt(txt)
    local sliderGeometry = self.wtDFCommonAddDecSlider.AddDecSlider:GetCachedGeometry()
    local position = sliderGeometry:GetLocalSize().X * (self:GetCurNum() - self:GetCurMinNum()) / (self:GetCurMaxNum() - self:GetCurMinNum())
    if sliderGeometry then
      self.wtDFCommonBubble:SetPosition(FVector2D(position - sliderGeometry:GetLocalSize().X * 0.5, -36))
    end
    if self._bubbleHideTimer then
      Timer.CancelDelay(self._bubbleHideTimer)
      self._bubbleHideTimer = nil
    end
    self._bubbleHideTimer = Timer.DelayCall(3, self.HideBubble, self)
  end
end

-- Original source @DFCommonAddDecSlider.lua, lines 401-412.
-- First live path: PRIMARY._G[string:DFCommonAddDecSlider][string:HideBubble]
DFCommonAddDecSlider.DFCommonAddDecSlider_HideBubble = function(self, value)
  if IsHD() then
    return
  end
  if self._bubbleHideTimer then
    Timer.CancelDelay(self._bubbleHideTimer)
    self._bubbleHideTimer = nil
  end
  if iscppvalid(self.wtDFCommonBubble) then
    self.wtDFCommonBubble:Collapsed()
  end
end

return DFCommonAddDecSlider
