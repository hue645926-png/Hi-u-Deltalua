-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.UI.ConfirmBasicWindows
-- Debug sources: @ConfirmBasicWindows.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ConfirmBasicWindows = {}

-- Original source @ConfirmBasicWindows.lua, lines 14-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.ConfirmBasicWindows][string:Ctor]
ConfirmBasicWindows.Ctor = function(self)
  self._wtTbLabel = self:Wnd("ShowLabel", UITextBlock)
  self._wtConfirmWindow = self:Wnd("WBP_CommonPopWindowsV3", UIWidgetBase)
  self._wtConfirmBtn = self._wtConfirmWindow:Wnd("wtConfirmBtn", UIWidgetBase):Wnd("Button_Common", UIButton)
  self._wtConfirmBtn:Event("OnClicked", self._OnConfirmBtnClick, self)
  self._wtCancelBtn = self._wtConfirmWindow:Wnd("wtCancelBtn", UIWidgetBase):Wnd("Button_Common", UIButton)
  self._wtCancelBtn:Event("OnClicked", self._OnCancelBtnClick, self)
  self._wtTbCancel = self._wtConfirmWindow:Wnd("wtCancelBtn", UIWidgetBase):Wnd("RichTextBlock_Common", UITextBlock)
  self._wtTbConfirm = self._wtConfirmWindow:Wnd("wtConfirmBtn", UIWidgetBase):Wnd("RichTextBlock_Common", UITextBlock)
  self._wtCancelPanel = self._wtConfirmWindow:Wnd("CanvasPanel_2", UIWidgetBase)
  self._onConfirm = nil
  self._onCancel = nil
end

-- Original source @ConfirmBasicWindows.lua, lines 45-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.ConfirmBasicWindows][string:OnInitExtraData]
ConfirmBasicWindows.OnInitExtraData = function(self, text, onConfirm, onCancel, cancelText, confirmText, onlyConfirmBtn)
  if text then
    self._wtTbLabel:SetText(text)
    self._wtTbLabel:SelfHitTestInvisible()
  end
  if onConfirm then
    self._onConfirm = onConfirm
  end
  if onCancel then
    self._onCancel = onCancel
  end
  if cancelText then
    if self._wtTbCancel then
      self._wtTbCancel:SetText(cancelText)
    else
      loginfo("ConfirmBasicWindows _wtTbCancel isnt valid")
    end
  end
  if confirmText then
    if self._wtTbConfirm then
      self._wtTbConfirm:SetText(confirmText)
    else
      loginfo("ConfirmBasicWindows _wtTbConfirm isnt valid")
    end
  end
  if onlyConfirmBtn then
    self._wtCancelPanel:Collapsed()
  end
end

-- Original source @ConfirmBasicWindows.lua, lines 76-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.ConfirmBasicWindows][string:OnOpen]
ConfirmBasicWindows.OnOpen = function(self)
end

-- Original source @ConfirmBasicWindows.lua, lines 85-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.ConfirmBasicWindows][string:_OnConfirmBtnClick]
ConfirmBasicWindows.OnConfirmBtnClick = function(self)
  if self._onConfirm then
    self._onConfirm()
  end
  Facade.UIManager:CloseUI(self)
end

-- Original source @ConfirmBasicWindows.lua, lines 92-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.ConfirmBasicWindows][string:_OnCancelBtnClick]
ConfirmBasicWindows.OnCancelBtnClick = function(self)
  if self._onCancel then
    self._onCancel()
  end
  Facade.UIManager:CloseUI(self)
end

-- Original source @ConfirmBasicWindows.lua, lines 99-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.ConfirmBasicWindows][string:OnNavBack]
ConfirmBasicWindows.OnNavBack = function(self)
  Facade.UIManager:CloseUI(self)
  return true
end

return ConfirmBasicWindows
