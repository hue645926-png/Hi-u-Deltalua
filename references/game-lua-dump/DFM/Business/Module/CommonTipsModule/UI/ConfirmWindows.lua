-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.UI.ConfirmWindows
-- Debug sources: @ConfirmWindows.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ConfirmWindows = {}

-- Original source @ConfirmWindows.lua, lines 17-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.ConfirmWindows][string:Ctor]
ConfirmWindows.Ctor = function(self)
  self._wtTbLabel = self:Wnd("ShowLabel", UITextBlock)
  self._wtNoticeTxt = self:Wnd("DFRichTextBlock_62", UITextBlock)
  self._wtConfirmWindow = self:Wnd("WBP_CommonPopWindowsV3", CommonConfirmWindow)
  self._onConfirm = nil
  self._onCancel = nil
  self._stateInGuide = nil
  self._bIsBlock = false
  self._wtCanvas4CheckBox = self:Wnd("CanvasPanel_109", UIWidgetBase)
  self._wtTextBlock4CheckBox = self:Wnd("TextBlock_92", UITextBlock)
  self._wtCheckBox = self:Wnd("CheckBox_89", UICheckBox)
  self._fVerifyCloseCallbackIns = nil
  self._wtTxtDetail = self:Wnd("DFRichTextBlock_62", UITextBlock)
  self._bIsRecharge = false
  self._wtAmericanHyperLink = self:Wnd("DFRichTextBlock_PlatformCompliance", UITextBlock)
  if DFHD_LUA == 1 then
    self._wtHDBkg = self._wtConfirmWindow:Wnd("Image_HDBkg", UIWidgetBase)
    self._wtHDBkg:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._wtBkgBlur = self._wtConfirmWindow:Wnd("BackgroundBlur_123", UIWidgetBase)
    self._wtBkgBlur:SetBlurStrength(30.0)
  end
  self._bConfirmOrCancelExec = false
end

-- Original source @ConfirmWindows.lua, lines 48-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.ConfirmWindows][string:VerifyClose]
ConfirmWindows.VerifyClose = function(self)
  loginfo("ConfirmWindows:VerifyClose")
  if self._fVerifyCloseCallbackIns then
    self._fVerifyCloseCallbackIns()
    return false
  end
  return true
end

-- Original source @ConfirmWindows.lua, lines 57-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.ConfirmWindows][string:BindVerifyCloseCallback]
ConfirmWindows.BindVerifyCloseCallback = function(self, fCallback, caller)
  loginfo("ConfirmWindows:BindVerifyCloseCallback")
  self._fVerifyCloseCallbackIns = CreateCallBack(fCallback, caller)
end

-- Original source @ConfirmWindows.lua, lines 63-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.ConfirmWindows][string:ClearVerifyCloseCallback]
ConfirmWindows.ClearVerifyCloseCallback = function(self)
  loginfo("ConfirmWindows:ClearVerifyCloseCallback")
  self._fVerifyCloseCallbackIns = nil
end

-- Original source @ConfirmWindows.lua, lines 85-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.ConfirmWindows][string:OnInitExtraData]
ConfirmWindows.OnInitExtraData = function(self, text, noticeText, onConfirm, onCancel, cancelText, confirmText, confirmSound, cancelSound, stateInGuide, checkBoxText, ignoreGc, bIsBlock, bIsRecharge, bCloseAfterCancelClick, detailText)
  self._stateInGuide = setdefault(stateInGuide, CommonTipsConfig.EStateInGuide.PauseGuide)
  if text then
    self._wtTbLabel:SetText(text)
    self._wtTbLabel:SelfHitTestInvisible()
  end
  if noticeText then
    self._wtNoticeTxt:SetText(noticeText)
    self._wtNoticeTxt:SelfHitTestInvisible()
  end
  self._onConfirm = onConfirm
  self._onCancel = onCancel
  self._wtConfirmWindow:BindConfirmCallBack(CreateCallBack(self._OnConfirmBtnClicked, self))
  self._wtConfirmWindow:BindCancelCallBack(CreateCallBack(self._OnCancelBtnClicked, self))
  if cancelText == "-1" then
    self._wtConfirmWindow:CollapseCancelText()
  else
    self._wtConfirmWindow:SetCancelText(cancelText)
  end
  if confirmText == "-1" then
    self._wtConfirmWindow:CollapseEnterText()
  else
    self._wtConfirmWindow:SetConfirmText(confirmText)
  end
  if confirmSound then
    self._wtConfirmWindow:SetConfirmSound(confirmSound)
  end
  if cancelSound then
    self._wtConfirmWindow:SetCancelSound(cancelSound)
  end
  if ignoreGc then
    rawset(self, "_bIgnoreWorldForceGc", ignoreGc)
    self._wtConfirmWindow:SetIgnoreGC(ignoreGc)
  end
  logwarning("bIsBlock:", bIsBlock)
  if bIsBlock then
    self._bIsBlock = bIsBlock
  end
  logerror("ConfirmWindows:OnInitExtraData skipExcute:", bSkipExcute)
  if bSkipExcute then
    self._bConfirmOrCancelExec = true
  end
  if bIsRecharge then
    self._bIsRecharge = true
  end
  if bCloseAfterCancelClick == false then
    self._bCloseAfterCancelClick = false
  else
    self._bCloseAfterCancelClick = true
  end
  if detailText then
    self._wtTxtDetail:SetText(detailText)
    self._wtTxtDetail:SelfHitTestInvisible()
  end
  self._wtConfirmWindow:SetCloseAfterCancelClick(self._bCloseAfterCancelClick)
  self:_InternalUpdateCheckBox(checkBoxText)
end

-- Original source @ConfirmWindows.lua, lines 152-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.ConfirmWindows][string:OnOpen]
ConfirmWindows.OnOpen = function(self)
  if Server.SDKInfoServer:IsAnyRegionAmerica() and self._bIsRecharge then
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

-- Original source @ConfirmWindows.lua, lines 178-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.ConfirmWindows][string:OnShowBegin]
ConfirmWindows.OnShowBegin = function(self)
  if self._stateInGuide == CommonTipsConfig.EStateInGuide.PauseGuide then
    CommonTipsConfig.Events.evtCommonWindowOpenNeedPauseGuide:Invoke(EPauseGuideUIKey and EPauseGuideUIKey.ConfirmWindows or "ConfirmWindows")
  end
  if IsHD() and not self._OnToggleTipHandle then
    self._OnToggleTipHandle = self:AddInputActionBinding("Common_ToggleTip", EInputEvent.IE_Pressed, self._ToggleTips, self, EDisplayInputActionPriority.UI_Pop)
  end
end

-- Original source @ConfirmWindows.lua, lines 190-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.ConfirmWindows][string:OnClose]
ConfirmWindows.OnClose = function(self)
  logerror("ConfirmWindows:OnClose self._bConfirmOrCancelExec:", self._bConfirmOrCancelExec)
  if not self._bConfirmOrCancelExec then
    logerror("ConfirmWindows:OnClose default cancelBtn callback")
    self:_OnCancelBtnClicked()
  end
  if self._stateInGuide == CommonTipsConfig.EStateInGuide.PauseGuide then
    CommonTipsConfig.Events.evtCommonWindowCloseNeedPauseGuide:Invoke(EPauseGuideUIKey and EPauseGuideUIKey.ConfirmWindows or "ConfirmWindows")
  end
  self._onCancel = nil
  self._onConfirm = nil
  if IsHD() and self._OnToggleTipHandle then
    self:RemoveInputActionBinding(self._OnToggleTipHandle)
    self._OnToggleTipHandle = nil
  end
end

-- Original source @ConfirmWindows.lua, lines 211-218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.ConfirmWindows][string:_OnConfirmBtnClicked]
ConfirmWindows.OnConfirmBtnClicked = function(self)
  if self._onConfirm then
    local bIsChecked = self:_GetCheckBoxChecked()
    self._onConfirm(bIsChecked)
  end
  self._bConfirmOrCancelExec = true
  Facade.UIManager:CloseUI(self)
end

-- Original source @ConfirmWindows.lua, lines 220-229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.ConfirmWindows][string:_OnCancelBtnClicked]
ConfirmWindows.OnCancelBtnClicked = function(self)
  if self._onCancel then
    self._onCancel()
  end
  self._bConfirmOrCancelExec = true
  if self._bCloseAfterCancelClick then
    Facade.UIManager:CloseUI(self)
  end
end

-- Original source @ConfirmWindows.lua, lines 231-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.ConfirmWindows][string:OnNavBack]
ConfirmWindows.OnNavBack = function(self)
  if self._bIsBlock == false then
    self:_OnCancelBtnClicked()
  end
  return self._bIsBlock == true
end

-- Original source @ConfirmWindows.lua, lines 238-247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.ConfirmWindows][string:_InternalUpdateCheckBox]
ConfirmWindows.InternalUpdateCheckBox = function(self, checkBoxText)
  local bEnableCheckBox = checkBoxText ~= nil
  safesetactive(self._wtCanvas4CheckBox, bEnableCheckBox)
  if not bEnableCheckBox then
    return
  end
  self._wtTextBlock4CheckBox:SetText(checkBoxText)
  self._wtCheckBox:SetIsChecked(false, false)
end

-- Original source @ConfirmWindows.lua, lines 249-262.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.ConfirmWindows][string:_SetCheckBoxChecked]
ConfirmWindows.SetCheckBoxChecked = function(self, bIsChecked, bTriggerCallback)
  if isinvalid(self._wtCanvas4CheckBox) then
    return false
  end
  local bEnableCanvas = self._wtCanvas4CheckBox:IsVisible()
  if not bEnableCanvas then
    return false
  end
  if isinvalid(self._wtCheckBox) then
    return false
  end
  self._wtCheckBox:SetIsChecked(bIsChecked, bTriggerCallback)
end

-- Original source @ConfirmWindows.lua, lines 264-278.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.ConfirmWindows][string:_GetCheckBoxChecked]
ConfirmWindows.GetCheckBoxChecked = function(self)
  if isinvalid(self._wtCanvas4CheckBox) then
    return false
  end
  local bEnableCanvas = self._wtCanvas4CheckBox:IsVisible()
  if not bEnableCanvas then
    return false
  end
  if isinvalid(self._wtCheckBox) then
    return false
  end
  local bChecked = self._wtCheckBox:GetIsChecked()
  return bChecked
end

-- Original source @ConfirmWindows.lua, lines 280-284.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.ConfirmWindows][string:OnAnimFinished]
ConfirmWindows.OnAnimFinished = function(self, anim)
  if anim == self.Ani_in then
    CommonTipsConfig.Events.evtCommonWindowOpenFinish:Invoke()
  end
end

-- Original source @ConfirmWindows.lua, lines 286-288.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.ConfirmWindows][string:SetConfirmIsEnabledStyle]
ConfirmWindows.SetConfirmIsEnabledStyle = function(self, bEnabled)
  self._wtConfirmWindow:SetConfirmIsEnabledStyle(bEnabled)
end

-- Original source @ConfirmWindows.lua, lines 291-304.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.ConfirmWindows][string:_OnAmericanHyperLinkClicked]
ConfirmWindows.OnAmericanHyperLinkClicked = function(self, metadataStruct)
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

-- Original source @ConfirmWindows.lua, lines 306-307.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.ConfirmWindows][string:_ToggleTips]
ConfirmWindows.ToggleTips = function(self)
end

return ConfirmWindows
