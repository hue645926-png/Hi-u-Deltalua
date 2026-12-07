-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @DFCommonAddDecInputBox.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DFCommonAddDecInputBox = {}

-- Original source @DFCommonAddDecInputBox.lua, lines 24-77.
-- First live path: PRIMARY._G[string:DFCommonAddDecInputBox][string:Ctor]
DFCommonAddDecInputBox.DFCommonAddDecInputBox_Ctor = function(self)
  self._wtDFCommonAddDecInputBox = self:Wnd("DFCommonAddDecInputBox", UIWidgetBase)
  self._wtDFCommonAddDecHolder = self._wtDFCommonAddDecInputBox:Wnd("DFCommonAddDecHolder", UIWidgetBase)
  self._wtCommonKeyIconDec = self._wtDFCommonAddDecHolder:Wnd("WBP_CommonKeyIconBox", HDKeyIconBox)
  self._wtCommonKeyIconAdd = self._wtDFCommonAddDecHolder:Wnd("WBP_CommonKeyIconBox_1", HDKeyIconBox)
  self._wtDFCanvasPanelDec = self._wtDFCommonAddDecHolder:Wnd("DFCanvasPanel", UIWidgetBase)
  self._wtDFCanvasPanelAdd = self._wtDFCommonAddDecHolder:Wnd("DFCanvasPanel_1", UIWidgetBase)
  self._wtDummyFocusTarget = self._wtDFCommonAddDecInputBox:Wnd("wtDummyFocusTarget", UIButton)
  self._wtAddDecInputBox = self._wtDFCommonAddDecInputBox:Wnd("AddDecInputBox", UIWidgetBase)
  if not IsHD() then
    self._wtAddDecInputBox:UpdateKeyboardType(EVirtualKeyboardType.Number)
  end
  self._eInputType = WidgetUtil.GetCurrentInputType()
  self._bHovered = false
  self._bPersistentAction = false
  if IsHD() then
    self._bAutoEnableNewConfig = true
    self._NewNavConfig = WidgetUtil.EUINavDynamicType.NoLR
    self:BindSelfEvent("OnMouseEnterEvent", self._InitShortcuts, self)
    self:BindSelfEvent("OnMouseLeaveEvent", self._RemoveShortcuts, self)
    self._wtDFCommonAddDecInputBox:Event("OnUpdateInputBoxValueByGamepad", self._UpdateInputBoxValue, self)
    self._interval = 0.05
    self._lastCallTime = os.clock()
    self._allTime = -1
    self._accelerated = 0
    self._bTriggeredOnce = false
    self._bHasAccelerated = false
    self._wtDFCommonAddDecInputBox.DFCommonAddDecHolder.ButtonDec:SetCppValue("IsFocusable", false)
    self._wtDFCommonAddDecInputBox.DFCommonAddDecHolder.ButtonAdd:SetCppValue("IsFocusable", false)
    self:Super().Event(self, "OnMouseEnterEvent", self._OnAddDecHovered, self)
    self:Super().Event(self, "OnMouseLeaveEvent", self._OnAddDecUnhovered, self)
    self:Super().Event(self, "OnFocusReceivedEvent", self._OnAddDecHovered, self)
    self:Super().Event(self, "OnFocusLostEvent", self._OnAddDecUnhovered, self)
    if IsConsole() then
      self._wtDummyFocusTarget:Collapsed()
    else
      self._wtDummyFocusTarget:Event("OnClicked", self._OnDummyFocusTargetClicked, self)
      self:Super().Event(self, "OnRemovedFromFocusPathEvent", self._OnLostFocus, self)
    end
  else
    self._wtDummyFocusTarget:Collapsed()
  end
  UIThemeUtil.CheckIfAutoApplyTheme(self)
end

-- Original source @DFCommonAddDecInputBox.lua, lines 79-89.
-- First live path: PRIMARY._G[string:DFCommonAddDecInputBox][string:OnOpen]
DFCommonAddDecInputBox.DFCommonAddDecInputBox_OnOpen = function(self)
  if not self._OnNotifyInputTypeChangedHandle then
    self._OnNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._OnInputTypeChanged, self))
  end
  self:_OnAddDecKeyIconStateChanged()
  self:_SetEditableState(false)
end

-- Original source @DFCommonAddDecInputBox.lua, lines 91-98.
-- First live path: PRIMARY._G[string:DFCommonAddDecInputBox][string:Event]
DFCommonAddDecInputBox.DFCommonAddDecInputBox_Event = function(self, delegateName, fCallback, caller, ...)
  if self._wtDFCommonAddDecInputBox then
    logframe("Start binding!!! DFCommonAddDecInputBox:Event(delegateName, fCallback, caller, ...)", delegateName, fCallback, caller)
    self._wtDFCommonAddDecInputBox:Event(delegateName, fCallback, caller, ...)
  else
    logerror("Cant find Btn named [DFCommonAddDecInputBox], Failed to DFCommonAddDecInputBox:Event(delegateName, fCallback, caller, ...)")
  end
end

-- Original source @DFCommonAddDecInputBox.lua, lines 100-107.
-- First live path: PRIMARY._G[string:DFCommonAddDecInputBox][string:RemoveEvent]
DFCommonAddDecInputBox.DFCommonAddDecInputBox_RemoveEvent = function(self, delegateName)
  if self._wtDFCommonAddDecInputBox then
    logframe("Start unbinding!!! DFCommonAddDecInputBox:RemoveEvent(delegateName)", delegateName)
    self._wtDFCommonAddDecInputBox:RemoveEvent(delegateName)
  else
    logerror("Cant find Btn named [DFCommonAddDecInputBox], Failed to DFCommonAddDecInputBox:RemoveEvent(delegateName)")
  end
end

-- Original source @DFCommonAddDecInputBox.lua, lines 109-116.
-- First live path: PRIMARY._G[string:DFCommonAddDecInputBox][string:InitNum]
DFCommonAddDecInputBox.DFCommonAddDecInputBox_InitNum = function(self, inCurNum, inStepNum, inMinNum, inMaxNum)
  if self._wtDFCommonAddDecInputBox then
    logframe("Code Init!!! DFCommonAddDecInputBox:InitNum(inCurNum, inStepNum, inMinNum, inMaxNum)", inCurNum, inStepNum, inMinNum, inMaxNum)
    self._wtDFCommonAddDecInputBox:InitNum(inCurNum, inStepNum, inMinNum, inMaxNum)
  else
    logerror("Cant find Widget named [DFCommonAddDecInputBox], Failed to DFCommonAddDecInputBox:InitNum(inCurNum, inStepNum, inMinNum, inMaxNum)")
  end
end

-- Original source @DFCommonAddDecInputBox.lua, lines 118-125.
-- First live path: PRIMARY._G[string:DFCommonAddDecInputBox][string:BindCustomAddOnClicked]
DFCommonAddDecInputBox.DFCommonAddDecInputBox_BindCustomAddOnClicked = function(self, fOnCustomAddClicked, caller)
  if self._wtDFCommonAddDecInputBox then
    logframe("Code Init!!! DFCommonAddDecInputBox:BindCustomAddOnClicked(fOnCustomAddClicked, caller)", fOnCustomAddClicked, caller)
    self._wtDFCommonAddDecInputBox.DFCommonAddDecHolder:Event("OnHandleCustomAddClicked", fOnCustomAddClicked, caller)
  else
    logerror("Cant find Widget named [DFCommonAddDecInputBox], Failed to BindCustomAddOnClicked(fOnCustomAddClicked, caller)")
  end
end

-- Original source @DFCommonAddDecInputBox.lua, lines 127-134.
-- First live path: PRIMARY._G[string:DFCommonAddDecInputBox][string:BindCustomDecOnClicked]
DFCommonAddDecInputBox.DFCommonAddDecInputBox_BindCustomDecOnClicked = function(self, fOnCustomDecClicked, caller)
  if self._wtDFCommonAddDecInputBox then
    logframe("Code Init!!! DFCommonAddDecInputBox:BindCustomAddOnClicked(fOnCustomDecClicked, caller)", fOnCustomDecClicked, caller)
    self._wtDFCommonAddDecInputBox.DFCommonAddDecHolder:Event("OnHandleCustomDecClicked", fOnCustomDecClicked, caller)
  else
    logerror("Cant find Widget named [DFCommonAddDecInputBox], Failed to BindCustomAddOnClicked(fOnCustomAddClicked, caller)")
  end
end

-- Original source @DFCommonAddDecInputBox.lua, lines 136-144.
-- First live path: PRIMARY._G[string:DFCommonAddDecInputBox][string:ChangeCurNumOnly]
DFCommonAddDecInputBox.DFCommonAddDecInputBox_ChangeCurNumOnly = function(self, curNum)
  curNum = tonumber(curNum)
  if self._wtDFCommonAddDecInputBox then
    logframe("Code Init!!! DFCommonAddDecInputBox:ChangeCurNumOnly(curNum)", curNum)
    self._wtDFCommonAddDecInputBox.DFCommonAddDecHolder:ChangeCurNum(curNum)
  else
    logerror("Cant find Widget named [DFCommonAddDecInputBox], Failed to ChangeCurNumOnly(curNum)")
  end
end

-- Original source @DFCommonAddDecInputBox.lua, lines 146-154.
-- First live path: PRIMARY._G[string:DFCommonAddDecInputBox][string:ChangeCurNum]
DFCommonAddDecInputBox.DFCommonAddDecInputBox_ChangeCurNum = function(self, inCurNum, inStepNum)
  inStepNum = setdefault(inStepNum, 1)
  if self._wtDFCommonAddDecInputBox then
    logframe("Code Init!!! DFCommonAddDecInputBox:ChangeCurNum(inCurNum, inStepNum)", inCurNum, inStepNum)
    self._wtDFCommonAddDecInputBox.DFCommonAddDecHolder:ChangeCurNum(inCurNum, inStepNum)
  else
    loginfo("Cant find Widget named [DFCommonAddDecInputBox], Failed to DFCommonAddDecInputBox:ChangeCurNum(inCurNum, inStepNum)")
  end
end

-- Original source @DFCommonAddDecInputBox.lua, lines 156-165.
-- First live path: PRIMARY._G[string:DFCommonAddDecInputBox][string:GetCurNum]
DFCommonAddDecInputBox.DFCommonAddDecInputBox_GetCurNum = function(self)
  if self._wtDFCommonAddDecInputBox then
    local curNum = self._wtDFCommonAddDecInputBox.DFCommonAddDecHolder.CurNum
    logframe("Code Init!!! DFCommonAddDecInputBox:GetCurNum()", curNum)
    return curNum
  else
    logerror("Cant find Widget named [DFCommonAddDecInputBox], Failed to GetCurNum()")
    return 0
  end
end

-- Original source @DFCommonAddDecInputBox.lua, lines 167-178.
-- First live path: PRIMARY._G[string:DFCommonAddDecInputBox][string:SetModuleUnlock]
DFCommonAddDecInputBox.DFCommonAddDecInputBox_SetModuleUnlock = function(self, moduleData, fCallback, callerIns, minNum, maxNum, curNum)
  if not moduleData.moduleID then
    return
  end
  if not moduleData.bIsUnlocked then
    self:InitNum(1, 1, 1, 1)
  else
    self:InitNum(curNum, 1, minNum, maxNum)
    self:Event("OnAddDecInputBoxCurNumChanged", fCallback, callerIns)
  end
end

-- Original source @DFCommonAddDecInputBox.lua, lines 180-187.
-- First live path: PRIMARY._G[string:DFCommonAddDecInputBox][string:OnClose]
DFCommonAddDecInputBox.DFCommonAddDecInputBox_OnClose = function(self)
  if self._OnNotifyInputTypeChangedHandle then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._OnNotifyInputTypeChangedHandle)
    self._OnNotifyInputTypeChangedHandle = nil
  end
  self:_SetEditableState(false)
end

-- Original source @DFCommonAddDecInputBox.lua, lines 190-196.
-- First live path: PRIMARY._G[string:DFCommonAddDecInputBox][string:SetEnableNavConfig]
DFCommonAddDecInputBox.DFCommonAddDecInputBox_SetEnableNavConfig = function(self, bEnable, InNavConfig)
  self._bAutoEnableNewConfig = bEnable
  if InNavConfig then
    self._NewNavConfig = InNavConfig
  end
  self:_EnableNewNavConfig()
end

-- Original source @DFCommonAddDecInputBox.lua, lines 198-203.
-- First live path: PRIMARY._G[string:DFCommonAddDecInputBox][string:_EnableNewNavConfig]
DFCommonAddDecInputBox.DFCommonAddDecInputBox_EnableNewNavConfig = function(self)
  if self._bAutoEnableNewConfig then
    self:_DisableNewNavConfig()
  end
end

-- Original source @DFCommonAddDecInputBox.lua, lines 205-207.
-- First live path: PRIMARY._G[string:DFCommonAddDecInputBox][string:_DisableNewNavConfig]
DFCommonAddDecInputBox.DFCommonAddDecInputBox_DisableNewNavConfig = function(self)
end

-- Original source @DFCommonAddDecInputBox.lua, lines 210-235.
-- First live path: PRIMARY._G[string:DFCommonAddDecInputBox][string:BindSelfEvent]
DFCommonAddDecInputBox.DFCommonAddDecInputBox_BindSelfEvent = function(self, delegateName, callback, widgetIns, ...)
  ensure(type(delegateName) == "string")
  local cppDelegateIns = self[delegateName]
  if not cppDelegateIns and not cppDelegateIns then
    logframe(delegateName .. " not exists")
  end
  self._delegateNames = rawget(self, "_delegateNames") or {}
  self._delegateNames[delegateName] = true
  local fCallBackIns = SafeCallBack(callback, widgetIns, ...)
  if type(cppDelegateIns) == "userdata" then
    if cppDelegateIns.Add then
      return cppDelegateIns:Add(fCallBackIns)
    elseif cppDelegateIns.Bind then
      return cppDelegateIns:Bind(fCallBackIns)
    end
  else
    logframe(tostring(cppDelegateIns) .. "  type is not correct", type(cppDelegateIns))
  end
end

-- Original source @DFCommonAddDecInputBox.lua, lines 239-243.
-- First live path: PRIMARY._G[string:DFCommonAddDecInputBox][string:_InitShortcuts]
DFCommonAddDecInputBox.DFCommonAddDecInputBox_InitShortcuts = function(self)
  self:_RemoveShortcuts()
  self:_EnableNewNavConfig()
end

-- Original source @DFCommonAddDecInputBox.lua, lines 245-251.
-- First live path: PRIMARY._G[string:DFCommonAddDecInputBox][string:_RemoveShortcuts]
DFCommonAddDecInputBox.DFCommonAddDecInputBox_RemoveShortcuts = function(self)
  self:_DisableNewNavConfig()
end

-- Original source @DFCommonAddDecInputBox.lua, lines 253-315.
-- First live path: PRIMARY._G[string:DFCommonAddDecInputBox][string:_UpdateInputBoxValue]
DFCommonAddDecInputBox.DFCommonAddDecInputBox_UpdateInputBoxValue = function(self, inValue)
  if not IsHD() then
    return
  end
  local _deltatime = os.clock() - self._lastCallTime
  self._lastCallTime = os.clock()
  if WidgetUtil.IsGamepad() then
    if WidgetUtil.IsEquipZero(inValue, 0.1) then
      self._allTime = 0
      self._accelerated = 0
      self._bTriggeredOnce = false
      self._bHasAccelerated = false
      return
    end
    if math.abs(inValue) > 0.6 and self._bTriggeredOnce == false then
      if 0 < inValue and self._wtDFCommonAddDecInputBox and self._wtDFCommonAddDecInputBox.DFCommonAddDecHolder then
        self._wtDFCommonAddDecInputBox.DFCommonAddDecHolder:HandleAddClicked()
        Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIClick)
      elseif inValue < 0 and self._wtDFCommonAddDecInputBox and self._wtDFCommonAddDecInputBox.DFCommonAddDecHolder then
        self._wtDFCommonAddDecInputBox.DFCommonAddDecHolder:HandleDecClicked()
        Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIClick)
      end
      self._bTriggeredOnce = true
      self._allTime = 0
      return
    end
    if self._bTriggeredOnce == true then
      self._accelerated = self._accelerated + _deltatime
      if self._accelerated > 0.5 then
        self._bHasAccelerated = true
      end
      if math.abs(inValue) < 0.5 then
        self._accelerated = 0
        self._bTriggeredOnce = false
        self._bHasAccelerated = false
      end
    end
    if self._bHasAccelerated == true then
      self._allTime = self._allTime + _deltatime
      if self._allTime > self._interval then
        if 0.6 < inValue and self._wtDFCommonAddDecInputBox and self._wtDFCommonAddDecInputBox.DFCommonAddDecHolder then
          self._wtDFCommonAddDecInputBox.DFCommonAddDecHolder:HandleAddClicked()
          Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIClick)
        elseif inValue < -0.6 and self._wtDFCommonAddDecInputBox and self._wtDFCommonAddDecInputBox.DFCommonAddDecHolder then
          self._wtDFCommonAddDecInputBox.DFCommonAddDecHolder:HandleDecClicked()
          Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIClick)
        end
        self._allTime = 0
      end
    end
  end
end

-- Original source @DFCommonAddDecInputBox.lua, lines 317-331.
-- First live path: PRIMARY._G[string:DFCommonAddDecInputBox][string:UpdateStateBasedOnInputType]
DFCommonAddDecInputBox.DFCommonAddDecInputBox_UpdateStateBasedOnInputType = function(self, InputType)
  if not IsHD() then
    return
  end
  local bActive = InputType ~= EGPInputType.Gamepad
  if self._wtDFCommonAddDecInputBox and self._wtDFCommonAddDecInputBox.DFCommonAddDecHolder then
    self._wtDFCommonAddDecInputBox.DFCommonAddDecHolder:SetButtonEnabled(bActive)
    self._wtDFCommonAddDecInputBox.DFCommonAddDecHolder:SetSlotContainerEnabled(bActive)
    self._wtDFCommonAddDecInputBox.DFCommonAddDecHolder:NeedRefreshButtonEnable(bActive)
    self._wtDFCommonAddDecInputBox.DFCommonAddDecHolder:EnableGlobalHoveEffect(not bActive)
  end
end

-- Original source @DFCommonAddDecInputBox.lua, lines 333-335.
-- First live path: PRIMARY._G[string:DFCommonAddDecInputBox][string:OnHide]
DFCommonAddDecInputBox.DFCommonAddDecInputBox_OnHide = function(self)
  self:_RemoveShortcuts()
end

-- Original source @DFCommonAddDecInputBox.lua, lines 338-349.
-- First live path: PRIMARY._G[string:DFCommonAddDecInputBox][string:_OnAddDecHovered]
DFCommonAddDecInputBox.DFCommonAddDecInputBox_OnAddDecHovered = function(self)
  if not IsHD() then
    return
  end
  if self._bHovered ~= true then
    self._bHovered = true
    self:_OnAddDecKeyIconStateChanged()
  end
  if not IsConsole() and WidgetUtil.IsGamepad() and self._wtDummyFocusTarget:GetVisibility() ~= ESlateVisibility.Collapsed then
    WidgetUtil.SetUserFocusToWidget(self._wtDummyFocusTarget, true)
  end
end

-- Original source @DFCommonAddDecInputBox.lua, lines 351-360.
-- First live path: PRIMARY._G[string:DFCommonAddDecInputBox][string:_OnAddDecUnhovered]
DFCommonAddDecInputBox.DFCommonAddDecInputBox_OnAddDecUnhovered = function(self)
  if not IsHD() then
    return
  end
  if self._bHovered ~= false then
    self._bHovered = false
    self:_OnAddDecKeyIconStateChanged()
  end
  self:_SetEditableState(false)
end

-- Original source @DFCommonAddDecInputBox.lua, lines 362-368.
-- First live path: PRIMARY._G[string:DFCommonAddDecInputBox][string:_OnInputTypeChanged]
DFCommonAddDecInputBox.DFCommonAddDecInputBox_OnInputTypeChanged = function(self, inputType)
  if not IsHD() then
    return
  end
  self._eInputType = inputType
  self:_OnAddDecKeyIconStateChanged()
end

-- Original source @DFCommonAddDecInputBox.lua, lines 370-417.
-- First live path: PRIMARY._G[string:DFCommonAddDecInputBox][string:_OnAddDecKeyIconStateChanged]
DFCommonAddDecInputBox.DFCommonAddDecInputBox_OnAddDecKeyIconStateChanged = function(self)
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
        logwarning("DFCommonAddDecInputBox [Visible] Dec/Add Input Action -- _OnAddDecKeyIconStateChanged Gamepad self._bHovered == true")
      end
    else
      if self._wtDFCanvasPanelDec then
        self._wtDFCanvasPanelDec:Collapsed()
      end
      if self._wtDFCanvasPanelAdd then
        self._wtDFCanvasPanelAdd:Collapsed()
      end
      if not VersionUtil.IsShipping() then
        logwarning("DFCommonAddDecInputBox [Collapsed] Dec/Add Input Action -- _OnAddDecKeyIconStateChanged Gamepad self._bHovered == false")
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
      logwarning("DFCommonAddDecInputBox [Collapsed] Dec/Add Input Action -- _OnAddDecKeyIconStateChanged MouseAndKeyboard")
    end
  else
    if self._wtDFCanvasPanelDec then
      self._wtDFCanvasPanelDec:Collapsed()
    end
    if self._wtDFCanvasPanelAdd then
      self._wtDFCanvasPanelAdd:Collapsed()
    end
    if not VersionUtil.IsShipping() then
      logwarning("DFCommonAddDecInputBox [Collapsed] Dec/Add Input Action -- _OnAddDecKeyIconStateChanged Others..")
    end
  end
end

-- Original source @DFCommonAddDecInputBox.lua, lines 419-431.
-- First live path: PRIMARY._G[string:DFCommonAddDecInputBox][string:InitDecAddInputActionName]
DFCommonAddDecInputBox.DFCommonAddDecInputBox_InitDecAddInputActionName = function(self, decActionName, addActionName, bPersistentAction)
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

-- Original source @DFCommonAddDecInputBox.lua, lines 433-444.
-- First live path: PRIMARY._G[string:DFCommonAddDecInputBox][string:DisableDecAddInputAction]
DFCommonAddDecInputBox.DFCommonAddDecInputBox_DisableDecAddInputAction = function(self)
  if self._wtDFCanvasPanelDec then
    self._wtDFCanvasPanelDec:Collapsed()
  end
  if self._wtDFCanvasPanelAdd then
    self._wtDFCanvasPanelAdd:Collapsed()
  end
  if not VersionUtil.IsShipping() then
    logwarning("DFCommonAddDecInputBox [Collapsed] Dec/Add Input Action -- DisableDecAddInputAction")
  end
end

-- Original source @DFCommonAddDecInputBox.lua, lines 446-448.
-- First live path: PRIMARY._G[string:DFCommonAddDecInputBox][string:_OnDummyFocusTargetClicked]
DFCommonAddDecInputBox.DFCommonAddDecInputBox_OnDummyFocusTargetClicked = function(self)
  self:_SetEditableState(true)
end

-- Original source @DFCommonAddDecInputBox.lua, lines 450-471.
-- First live path: PRIMARY._G[string:DFCommonAddDecInputBox][string:_SetEditableState]
DFCommonAddDecInputBox.DFCommonAddDecInputBox_SetEditableState = function(self, state)
  loginfo("DFCommonAddDecInputBox._SetEditableState", state)
  if not IsHD() or IsConsole() or self.editableState == state then
    return
  end
  self.editableState = state
  if state then
    self._wtDummyFocusTarget:Collapsed()
    if self._onBackHandle == nil then
      self._onBackHandle = self:AddInputActionBinding("Back_Gamepad", EInputEvent.IE_Pressed, self._OnExitEdit, self, EDisplayInputActionPriority.UI_Pop)
    end
    WidgetUtil.SetUserFocusToWidget(self._wtAddDecInputBox, true)
  else
    self._wtDummyFocusTarget:Visible()
    if self._onBackHandle ~= nil then
      self:RemoveInputActionBinding(self._onBackHandle)
      self._onBackHandle = nil
    end
  end
end

-- Original source @DFCommonAddDecInputBox.lua, lines 473-476.
-- First live path: PRIMARY._G[string:DFCommonAddDecInputBox][string:_OnExitEdit]
DFCommonAddDecInputBox.DFCommonAddDecInputBox_OnExitEdit = function(self)
  self:_SetEditableState(false)
  WidgetUtil.SetUserFocusToWidget(self._wtDummyFocusTarget, true)
end

-- Original source @DFCommonAddDecInputBox.lua, lines 478-480.
-- First live path: PRIMARY._G[string:DFCommonAddDecInputBox][string:_OnLostFocus]
DFCommonAddDecInputBox.DFCommonAddDecInputBox_OnLostFocus = function(self)
  self:_SetEditableState(false)
end

return DFCommonAddDecInputBox
