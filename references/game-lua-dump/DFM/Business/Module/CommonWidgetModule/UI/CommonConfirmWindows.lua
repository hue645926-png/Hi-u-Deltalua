-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.CommonConfirmWindows
-- Debug sources: @CommonConfirmWindows.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonConfirmWindows = {}

-- Original source @CommonConfirmWindows.lua, lines 15-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonConfirmWindows][string:Ctor]
CommonConfirmWindows.Ctor = function(self)
  self._wtConfirmBtn = self:Wnd("wtConfirmBtn", DFCommonButtonOnly)
  self._wtConfirmBtn:Event("OnClicked", self._OnConfirmBtnClick, self)
  self._wtConfirmBtn:Event("OnDeClicked", self._OnConfirmBtnClick, self)
  self._wtCancelBtn = self:Wnd("wtCancelBtn", DFCommonButtonOnly)
  self._wtCancelBtn:Event("OnClicked", self._OnCancelBtnClick, self)
  self._wtConfirmBtn:SetPressedSoundName(DFMAudioRes.UIConfirm)
  self._wtCancelBtn:SetPressedSoundName(DFMAudioRes.UICancel)
  if Module.CommonWidget.Config and Module.CommonWidget.Config.Loc then
    self._wtConfirmBtn:SetMainTitle(Module.CommonWidget.Config.Loc.ConfirmTextDefault)
    self._wtCancelBtn:SetMainTitle(Module.CommonWidget.Config.Loc.CancelTextDefault)
  end
  self._onConfirm = nil
  self._onCancel = nil
  self._bIsCloseAfterCancelClick = true
  if IsHD() then
    self._ConfirmAction = "CommonBar_Confirm"
    self._CancelAction = "CommonBar_Cancel"
    self._NavDynamicType = WidgetUtil.EUINavDynamicType.NoDpad_NoA
  end
end

-- Original source @CommonConfirmWindows.lua, lines 50-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonConfirmWindows][string:OnInitExtraData]
CommonConfirmWindows.OnInitExtraData = function(self, onConfirm, onCancel, confirmText, cancelText, confirmSound, cancelSound)
  if onConfirm then
    self:BindConfirmCallBack(onConfirm)
  end
  if onCancel then
    self:BindCancelCallBack(onCancel)
  end
  if confirmText then
    self:SetConfirmText(confirmText)
  end
  if cancelText then
    self:SetCancelText(cancelText)
  end
  if confirmSound then
    self:SetConfirmSound(confirmSound)
  end
  if cancelSound then
    self:SetCancelSound(cancelSound)
  end
end

-- Original source @CommonConfirmWindows.lua, lines 71-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonConfirmWindows][string:OnOpen]
CommonConfirmWindows.OnOpen = function(self)
  if self._wtCancelBtn and self._wtCancelBtn.SetIsEnabledStyle then
    self._wtCancelBtn:SetIsEnabledStyle(true)
  end
  if self._wtConfirmBtn and self._wtConfirmBtn.SetIsEnabledStyle then
    self._wtConfirmBtn:SetIsEnabledStyle(true)
  end
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIPopup)
end

-- Original source @CommonConfirmWindows.lua, lines 82-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonConfirmWindows][string:OnShowBegin]
CommonConfirmWindows.OnShowBegin = function(self)
  if IsHD() then
    local InputActionManager = UDFHDDisplayInputActionManager.Get(GetGameInstance())
    if InputActionManager and self._OnClearActionBindingEventCallbackHandle == nil then
      self._OnClearActionBindingEventCallbackHandle = InputActionManager.OnClearActionBindingEvent:Add(CreateCPlusCallBack(self._OnClearActionBindingEventCallback, self))
    end
    self:_EnableGamepadFeature()
  end
end

-- Original source @CommonConfirmWindows.lua, lines 92-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonConfirmWindows][string:_ClearActionBindingEventCallback]
CommonConfirmWindows.ClearActionBindingEventCallback = function(self)
  if IsHD() and self._OnClearActionBindingEventCallbackHandle then
    local InputActionManager = UDFHDDisplayInputActionManager.Get(GetGameInstance())
    if InputActionManager then
      InputActionManager.OnClearActionBindingEvent:Remove(self._OnClearActionBindingEventCallbackHandle)
    end
    self._OnClearActionBindingEventCallbackHandle = nil
  end
end

-- Original source @CommonConfirmWindows.lua, lines 102-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonConfirmWindows][string:_OnClearActionBindingEventCallback]
CommonConfirmWindows.OnClearActionBindingEventCallback = function(self)
  if IsHD() then
    self:_DisableGamepadFeature()
    self:_EnableGamepadFeature()
  end
end

-- Original source @CommonConfirmWindows.lua, lines 109-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonConfirmWindows][string:OnHideBegin]
CommonConfirmWindows.OnHideBegin = function(self)
  if IsHD() then
    self:_DisableGamepadFeature()
    self:_ClearActionBindingEventCallback()
  end
end

-- Original source @CommonConfirmWindows.lua, lines 118-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonConfirmWindows][string:_OnConfirmBtnClick]
CommonConfirmWindows.OnConfirmBtnClick = function(self)
  if self._onConfirm then
    self._onConfirm()
  end
  Facade.UIManager:CloseUI(self)
end

-- Original source @CommonConfirmWindows.lua, lines 125-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonConfirmWindows][string:_OnCancelBtnClick]
CommonConfirmWindows.OnCancelBtnClick = function(self)
  if self._onCancel then
    self._onCancel()
  end
  if self._bIsCloseAfterCancelClick then
    Facade.UIManager:CloseUI(self)
  end
end

-- Original source @CommonConfirmWindows.lua, lines 135-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonConfirmWindows][string:SetCloseAfterCancelClick]
CommonConfirmWindows.SetCloseAfterCancelClick = function(self, bIsClose)
  self._bIsCloseAfterCancelClick = bIsClose
end

-- Original source @CommonConfirmWindows.lua, lines 141-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonConfirmWindows][string:SetConfirmText]
CommonConfirmWindows.SetConfirmText = function(self, confirmText)
  local text = confirmText or Module.CommonWidget.Config.Loc.ConfirmTextDefault
  self._wtConfirmBtn:SetMainTitle(text)
end

-- Original source @CommonConfirmWindows.lua, lines 146-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonConfirmWindows][string:SetCancelText]
CommonConfirmWindows.SetCancelText = function(self, cancelText)
  local text = cancelText or Module.CommonWidget.Config.Loc.CancelTextDefault
  self._wtCancelBtn:SetMainTitle(text)
end

-- Original source @CommonConfirmWindows.lua, lines 151-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonConfirmWindows][string:CollapseCancelText]
CommonConfirmWindows.CollapseCancelText = function(self)
  self._wtCancelBtn:Collapsed()
end

-- Original source @CommonConfirmWindows.lua, lines 155-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonConfirmWindows][string:CollapseEnterText]
CommonConfirmWindows.CollapseEnterText = function(self)
  self._wtConfirmBtn:Collapsed()
end

-- Original source @CommonConfirmWindows.lua, lines 159-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonConfirmWindows][string:BindConfirmCallBack]
CommonConfirmWindows.BindConfirmCallBack = function(self, onConfirm)
  self._onConfirm = onConfirm
end

-- Original source @CommonConfirmWindows.lua, lines 163-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonConfirmWindows][string:BindCancelCallBack]
CommonConfirmWindows.BindCancelCallBack = function(self, onCancel)
  self._onCancel = onCancel
end

-- Original source @CommonConfirmWindows.lua, lines 167-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonConfirmWindows][string:SetConfirmSound]
CommonConfirmWindows.SetConfirmSound = function(self, confirmSound)
  self._wtConfirmBtn:SetPressedSoundName(confirmSound)
end

-- Original source @CommonConfirmWindows.lua, lines 171-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonConfirmWindows][string:SetCancelSound]
CommonConfirmWindows.SetCancelSound = function(self, cancelSound)
  self._wtCancelBtn:SetPressedSoundName(cancelSound)
end

-- Original source @CommonConfirmWindows.lua, lines 175-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonConfirmWindows][string:SetConfirmIsEnabledStyle]
CommonConfirmWindows.SetConfirmIsEnabledStyle = function(self, bEnabled)
  self._wtConfirmBtn:SetIsEnabledStyle(bEnabled)
end

-- Original source @CommonConfirmWindows.lua, lines 179-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonConfirmWindows][string:SetIgnoreGC]
CommonConfirmWindows.SetIgnoreGC = function(self, ignoreGC)
  rawset(self, "_bIgnoreWorldForceGc", ignoreGC)
  rawset(self._wtConfirmBtn, "_bIgnoreWorldForceGc", ignoreGC)
  rawset(self._wtCancelBtn, "_bIgnoreWorldForceGc", ignoreGC)
end

-- Original source @CommonConfirmWindows.lua, lines 185-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonConfirmWindows][string:UseCustomButton]
CommonConfirmWindows.UseCustomButton = function(self, bCustomButton)
  if bCustomButton then
    if self._wtCancelBtn then
      self._wtCancelBtn:SetVisibility(ESlateVisibility.Collapsed)
    end
    if self._wtConfirmBtn then
      self._wtConfirmBtn:SetVisibility(ESlateVisibility.Collapsed)
    end
  end
end

-- Original source @CommonConfirmWindows.lua, lines 197-222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonConfirmWindows][string:_EnableGamepadFeature]
CommonConfirmWindows.EnableGamepadFeature = function(self)
  if not IsHD() then
    return
  end
  if self._navGroup == nil then
    self._navGroup = WidgetUtil.RegisterNavigationGroup(self, self, "Hittest")
    if self._navGroup then
      self._navGroup:MarkIsStackControlGroup()
    end
    self._NavConfigHandler = WidgetUtil.EnableDynamicNavConfig(self._NavDynamicType, self, WidgetUtil.ENavConfigPriority.UI_Pop)
  end
  if self._Confirm == nil and self._onConfirm then
    self._Confirm = self:AddInputActionBinding(self._ConfirmAction, EInputEvent.IE_Pressed, self._OnConfirmBtnClick, self, EDisplayInputActionPriority.Always)
    self._wtConfirmBtn:SetDisplayInputAction(self._ConfirmAction, true, nil, true)
  end
  if self._Cancel == nil and self._onCancel then
    self._Cancel = self:AddInputActionBinding(self._CancelAction, EInputEvent.IE_Pressed, self._OnCancelBtnClick, self, EDisplayInputActionPriority.Always)
    self._wtCancelBtn:SetDisplayInputAction(self._CancelAction, true, nil, true)
  end
end

-- Original source @CommonConfirmWindows.lua, lines 224-247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonConfirmWindows][string:_DisableGamepadFeature]
CommonConfirmWindows.DisableGamepadFeature = function(self)
  if not IsHD() then
    return
  end
  if self._navGroup then
    WidgetUtil.DisableDynamicNavConfig(self._NavConfigHandler)
    self._NavConfigHandler = nil
    WidgetUtil.RemoveNavigationGroup(self)
    self._navGroup = nil
  end
  if self._Confirm then
    self:RemoveInputActionBinding(self._Confirm)
    self._Confirm = nil
  end
  if self._Cancel then
    self:RemoveInputActionBinding(self._Cancel)
    self._Cancel = nil
  end
end

-- Original source @CommonConfirmWindows.lua, lines 250-271.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonConfirmWindows][string:OverrideGamepadSetting]
CommonConfirmWindows.OverrideGamepadSetting = function(self, ...)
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
end

return CommonConfirmWindows
