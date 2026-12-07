-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.HD.HDKeyIconBoxText
-- Debug sources: @HDKeyIconBoxText.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HDKeyIconBoxText = {}

-- Original source @HDKeyIconBoxText.lua, lines 19-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.HD.HDKeyIconBoxText][string:Ctor]
HDKeyIconBoxText.Ctor = function(self)
  self._wtLeftText = self:Wnd("PreTextBlock", UITextBlock)
  self._wtRightText = self:Wnd("ZoomText1", UITextBlock)
  self._wtKeyIcon = self:Wnd("WBP_CommonKeyIconBox", HDKeyIconBox)
end

-- Original source @HDKeyIconBoxText.lua, lines 25-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.HD.HDKeyIconBoxText][string:SetIconByActionName]
HDKeyIconBoxText.SetIconByActionName = function(self, actionName, bForceInit)
  bForceInit = setdefault(bForceInit, false)
  self._wtKeyIcon:InitByDisplayInputActionName(actionName, false, 0.0, false)
end

-- Original source @HDKeyIconBoxText.lua, lines 30-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.HD.HDKeyIconBoxText][string:SetDisplayActionData]
HDKeyIconBoxText.SetDisplayActionData = function(self, actionName, bHideIcon, bHideText, optionalStr)
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  local displayName = inputMonitor:GetDisplayActionDisplayName(actionName)
  if optionalStr then
    if displayName == "" then
      displayName = optionalStr
    else
      displayName = string.format(displayName, optionalStr)
    end
  end
  local mapping = inputMonitor:GetBestKeyMappingForDisplayAction(actionName)
  if bHideText then
    self._wtRightText:Collapsed()
  else
    self._wtRightText:SelfHitTestInvisible()
    self._wtRightText:SetText(displayName)
  end
  if bHideIcon then
    self._wtKeyIcon:Collapsed()
  else
    self._wtKeyIcon:SelfHitTestInvisible()
    self._wtKeyIcon:InitByKeyMapping(mapping, -1, 0)
  end
end

-- Original source @HDKeyIconBoxText.lua, lines 62-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.HD.HDKeyIconBoxText][string:SetInputActionData]
HDKeyIconBoxText.SetInputActionData = function(self, actionOrAxisName, text, bForceInit)
  bForceInit = setdefault(bForceInit, false)
  self._wtKeyIcon:InitByActionOrAxisName(actionOrAxisName, 0.0, true, -1, bForceInit)
  if text then
    self._wtRightText:SelfHitTestInvisible()
    self._wtRightText:SetText(text)
  else
    self._wtRightText:Collapsed()
  end
end

-- Original source @HDKeyIconBoxText.lua, lines 74-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.HD.HDKeyIconBoxText][string:ShowPreText]
HDKeyIconBoxText.ShowPreText = function(self, bShow, text)
  if bShow then
    self._wtLeftText:SelfHitTestInvisible()
    self._wtLeftText:SetText(text)
  else
    self._wtLeftText:Collapsed()
  end
end

-- Original source @HDKeyIconBoxText.lua, lines 83-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.HD.HDKeyIconBoxText][string:ShowRightText]
HDKeyIconBoxText.ShowRightText = function(self, bShow, text)
  if bShow then
    self._wtRightText:SelfHitTestInvisible()
    self._wtRightText:SetText(text)
  else
    self._wtRightText:Collapsed()
  end
end

-- Original source @HDKeyIconBoxText.lua, lines 92-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.HD.HDKeyIconBoxText][string:SetWeaponSlotActionData]
HDKeyIconBoxText.SetWeaponSlotActionData = function(self, actionOrAxisName, text1, text2, bForceInit)
  bForceInit = setdefault(bForceInit, false)
  self._wtKeyIcon:InitByActionOrAxisName(actionOrAxisName, 0.0, true, -1, bForceInit)
  self._wtRightText2 = self:Wnd("ZoomText2", UITextBlock)
  if text1 and not string.isempty(text1) then
    self._wtRightText:SelfHitTestInvisible()
    self._wtRightText:SetText(text1)
  else
    self._wtRightText:Collapsed()
  end
  if text2 and not string.isempty(text2) then
    self._wtRightText2:SelfHitTestInvisible()
    self._wtRightText2:SetText(text2)
  else
    self._wtRightText2:Collapsed()
  end
end

-- Original source @HDKeyIconBoxText.lua, lines 112-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.HD.HDKeyIconBoxText][string:SetWeaponSlotTopLeftText]
HDKeyIconBoxText.SetWeaponSlotTopLeftText = function(self, text1, text2)
  self._wtBottomText2 = self:Wnd("ZoomText2", UITextBlock)
  self._wtKeyIcon:Collapsed()
  if text1 and not string.isempty(text1) then
    self._wtRightText:SelfHitTestInvisible()
    self._wtRightText:SetText(text1)
  else
    self._wtRightText:Collapsed()
  end
  if text2 and not string.isempty(text2) then
    self._wtBottomText2:SelfHitTestInvisible()
    self._wtBottomText2:SetText(text2)
  else
    self._wtBottomText2:Collapsed()
  end
end

-- Original source @HDKeyIconBoxText.lua, lines 134-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.HD.HDKeyIconBoxText][string:SetLongPressBinding]
HDKeyIconBoxText.SetLongPressBinding = function(self, actionHandle, caller, actionName)
  if actionHandle and caller and actionName then
    self._HoldInputHandle = actionHandle
    if self._wtKeyIcon and caller.AddHoldInputActionProgressedBinding and caller.AddHoldInputActionReleaseBinding then
      self._wtKeyIcon:BP_ShowHoldProgressBarTips(true)
      caller:AddHoldInputActionProgressedBinding(self._HoldInputHandle, self._OnConfirmBtnInLongPressing, self)
      caller:AddHoldInputActionReleaseBinding(self._HoldInputHandle, self._OnConfirmBtnLongPressFinished, self)
    end
  end
end

-- Original source @HDKeyIconBoxText.lua, lines 146-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.HD.HDKeyIconBoxText][string:SetLongPressBindingByInputMonitor]
HDKeyIconBoxText.SetLongPressBindingByInputMonitor = function(self, actionHandle)
  if actionHandle then
    self._wtKeyIcon:BP_ShowHoldProgressBarTips(true)
    local inputMonitor = Facade.UIManager:GetInputMonitor()
    inputMonitor:AddHoldDisplayActionProgressedBinding(actionHandle, self._OnConfirmBtnInLongPressing, self)
    inputMonitor:AddHoldDisplayActionReleaseBinding(actionHandle, self._OnConfirmBtnLongPressFinished, self)
  end
end

-- Original source @HDKeyIconBoxText.lua, lines 156-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.HD.HDKeyIconBoxText][string:_OnConfirmBtnInLongPressing]
HDKeyIconBoxText.OnConfirmBtnInLongPressing = function(self, Percent)
  if self._wtKeyIcon then
    self._wtKeyIcon:BP_UpdateProgressBar(Percent)
  end
end

-- Original source @HDKeyIconBoxText.lua, lines 162-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.HD.HDKeyIconBoxText][string:_OnConfirmBtnLongPressFinished]
HDKeyIconBoxText.OnConfirmBtnLongPressFinished = function(self)
  if self._wtKeyIcon then
    self._wtKeyIcon:BP_UpdateProgressBar(0)
  end
end

-- Original source @HDKeyIconBoxText.lua, lines 168-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.HD.HDKeyIconBoxText][string:HideLongPressKeyIconState]
HDKeyIconBoxText.HideLongPressKeyIconState = function(self)
  if self._wtKeyIcon then
    self._wtKeyIcon:BP_ShowHoldProgressBarTips(false)
  end
  if not self._HoldInputHandle then
    self:RemoveHoldInputActionBinding(self._HoldInputHandle)
    self._HoldInputHandle = nil
  end
end

-- Original source @HDKeyIconBoxText.lua, lines 180-207.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.HD.HDKeyIconBoxText][string:SetGamepadDisplayActionData]
HDKeyIconBoxText.SetGamepadDisplayActionData = function(self, actionName, bHideIcon, bHideText, optionalStr)
  local Text
  local DFHDDisplayInputActionMgr = UDFHDDisplayInputActionManager.Get(GetGameInstance())
  local DisplayInputActionBindingRow = DFHDDisplayInputActionMgr:GetDisplayInputActionBindingRow(actionName)
  if WidgetUtil.IsGamepad() and #DisplayInputActionBindingRow.GamepadChords > 0 then
    Text = DisplayInputActionBindingRow.DisplayName
  end
  if Text and Text ~= "" then
    self._wtRightText:SetText(Text)
  end
  if bHideText then
    self._wtRightText:Collapsed()
  else
    self._wtRightText:SelfHitTestInvisible()
  end
  if bHideIcon then
    self._wtKeyIcon:Collapsed()
  else
    self._wtKeyIcon:SelfHitTestInvisible()
    self._wtKeyIcon:InitByDisplayInputActionName(actionName, true, 0, false)
  end
end

return HDKeyIconBoxText
