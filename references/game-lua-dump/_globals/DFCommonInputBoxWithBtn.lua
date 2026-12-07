-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @DFCommonInputBoxWithBtn.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DFCommonInputBoxWithBtn = {}

-- Original source @DFCommonInputBoxWithBtn.lua, lines 13-26.
-- First live path: PRIMARY._G[string:DFCommonInputBoxWithBtn][string:Ctor]
DFCommonInputBoxWithBtn.DFCommonInputBoxWithBtn_Ctor = function(self)
  self._wtDummyFocusTarget = self:Wnd("wtDummyFocusTarget", UIButton)
  self._wtDFEditableTextBox = self:Wnd("wtDFEditableTextBox", UIWidgetBase)
  self.editableState = false
  if IsHD() and not IsConsole() and self._wtDummyFocusTarget then
    self._wtDummyFocusTarget:Visible()
    self._wtDummyFocusTarget:Event("OnClicked", self._OnClicked, self)
    self:Event("OnAddedToFocusPathEvent", self._OnHasFocus, self)
    self:Event("OnRemovedFromFocusPathEvent", self._OnLostFocus, self)
  end
end

-- Original source @DFCommonInputBoxWithBtn.lua, lines 28-34.
-- First live path: PRIMARY._G[string:DFCommonInputBoxWithBtn][string:_OnClicked]
DFCommonInputBoxWithBtn.DFCommonInputBoxWithBtn_OnClicked = function(self)
  loginfo("DFCommonInputBoxWithBtn._OnClicked")
  self:SetEditableState(true)
  if not WidgetUtil.IsGamepad() then
    WidgetUtil.SetUserFocusToWidget(self._wtDFEditableTextBox, false)
  end
end

-- Original source @DFCommonInputBoxWithBtn.lua, lines 36-39.
-- First live path: PRIMARY._G[string:DFCommonInputBoxWithBtn][string:_OnBack]
DFCommonInputBoxWithBtn.DFCommonInputBoxWithBtn_OnBack = function(self)
  loginfo("DFCommonInputBoxWithBtn._OnBack")
  self:SetEditableState(false, false, true)
end

-- Original source @DFCommonInputBoxWithBtn.lua, lines 41-55.
-- First live path: PRIMARY._G[string:DFCommonInputBoxWithBtn][string:_OnHasFocus]
DFCommonInputBoxWithBtn.DFCommonInputBoxWithBtn_OnHasFocus = function(self)
  loginfo("DFCommonInputBoxWithBtn._OnHasFocus")
  Timer.CancelDelay(self._waitForRefocus)
  self._waitForRefocus = nil
  local fCallBack = CreateCallBack(function()
    if self._wtDFEditableTextBox:HasKeyboardFocus() then
      self:SetEditableState(true)
    else
      self:SetEditableState(false)
    end
  end, self)
  Timer.DelayCall(0, fCallBack)
end

-- Original source @DFCommonInputBoxWithBtn.lua, lines 57-68.
-- First live path: PRIMARY._G[string:DFCommonInputBoxWithBtn][string:_OnLostFocus]
DFCommonInputBoxWithBtn.DFCommonInputBoxWithBtn_OnLostFocus = function(self)
  loginfo("DFCommonInputBoxWithBtn._OnLostFocus")
  Timer.CancelDelay(self._waitForRefocus)
  self._waitForRefocus = nil
  local fCallBack = CreateCallBack(function()
    self:SetEditableState(false)
    self._waitForRefocus = nil
  end, self)
  self._waitForRefocus = Timer.DelayCall(0.2, fCallBack)
end

-- Original source @DFCommonInputBoxWithBtn.lua, lines 70-73.
-- First live path: PRIMARY._G[string:DFCommonInputBoxWithBtn][string:BindEditStateChanged]
DFCommonInputBoxWithBtn.DFCommonInputBoxWithBtn_BindEditStateChanged = function(self, fOnEditBegin, fOnEditEnd)
  self._fOnEditBegin = fOnEditBegin
  self._fOnEditEnd = fOnEditEnd
end

-- Original source @DFCommonInputBoxWithBtn.lua, lines 75-103.
-- First live path: PRIMARY._G[string:DFCommonInputBoxWithBtn][string:SetEditableState]
DFCommonInputBoxWithBtn.DFCommonInputBoxWithBtn_SetEditableState = function(self, state, force, back)
  loginfo("SetEditableState", state)
  if not IsHD() or IsConsole() or not force and self.editableState == state then
    return
  end
  self.editableState = state
  if state then
    if self._fOnEditBegin then
      self._fOnEditBegin()
    end
    self._wtDummyFocusTarget:Collapsed()
    if self._onBackHandle == nil then
      self._onBackHandle = self:AddInputActionBinding("Back_Gamepad", EInputEvent.IE_Pressed, self._OnBack, self, EDisplayInputActionPriority.UI_Pop)
    end
    WidgetUtil.SetFreeAnalogCursorIsBlocked(self, true, false)
  else
    self._wtDummyFocusTarget:Visible()
    if self._onBackHandle ~= nil then
      self:RemoveInputActionBinding(self._onBackHandle)
      self._onBackHandle = nil
    end
    if self._fOnEditEnd then
      self._fOnEditEnd(back)
    end
    WidgetUtil.SetFreeAnalogCursorIsBlocked(self, false)
  end
end

-- Original source @DFCommonInputBoxWithBtn.lua, lines 105-111.
-- First live path: PRIMARY._G[string:DFCommonInputBoxWithBtn][string:OnHideBegin]
DFCommonInputBoxWithBtn.DFCommonInputBoxWithBtn_OnHideBegin = function(self)
  if IsHD() then
    WidgetUtil.SetFreeAnalogCursorIsBlocked(self, false)
  end
  Timer.CancelDelay(self._waitForRefocus)
  self._waitForRefocus = nil
end

return DFCommonInputBoxWithBtn
