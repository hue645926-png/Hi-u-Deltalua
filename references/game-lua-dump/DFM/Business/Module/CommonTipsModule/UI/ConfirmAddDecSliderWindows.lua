-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.UI.ConfirmAddDecSliderWindows
-- Debug sources: @ConfirmAddDecSliderWindows.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ConfirmAddDecSliderWindows = {}

-- Original source @ConfirmAddDecSliderWindows.lua, lines 17-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.ConfirmAddDecSliderWindows][string:Ctor]
ConfirmAddDecSliderWindows.Ctor = function(self)
  self._wtTbLabel = self:Wnd("ShowLabel", UITextBlock)
  self._wtNumTbLabel = self:Wnd("TextBlock_70", UITextBlock)
  self._wtConfirmWindow = self:Wnd("WBP_CommonPopWindowsV3", CommonConfirmWindow)
  self._wtNumSelector = self:Wnd("WBP_AddDecSlider1", CommonAddDecSlider)
  self._curNum = 1
end

-- Original source @ConfirmAddDecSliderWindows.lua, lines 36-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.ConfirmAddDecSliderWindows][string:OnInitExtraData]
ConfirmAddDecSliderWindows.OnInitExtraData = function(self, text, numText, defaultNum, maxNum, onConfirm, onCancel, cancelText, confirmText, confirmSound, cancelSound)
  self.numText = numText or "%s/%s"
  defaultNum = defaultNum or maxNum
  self._wtNumSelector:InitWidget(self._OnNumChanged, self, 1, maxNum, defaultNum)
  if text then
    self._wtTbLabel:SetText(text)
    self._wtTbLabel:SelfHitTestInvisible()
  end
  if onConfirm then
    local fOnConfirmin = CreateCallBack(function(self)
      onConfirm(self._curNum)
    end, self)
    self._wtConfirmWindow:BindConfirmCallBack(fOnConfirmin)
  end
  if onCancel then
    self._wtConfirmWindow:BindCancelCallBack(onCancel)
  end
  self._wtConfirmWindow:SetCancelText(cancelText)
  self._wtConfirmWindow:SetConfirmText(confirmText)
  if confirmSound then
    self._wtConfirmWindow:SetConfirmSound(confirmSound)
  end
  if cancelSound then
    self._wtConfirmWindow:SetCancelSound(cancelSound)
  end
end

-- Original source @ConfirmAddDecSliderWindows.lua, lines 64-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.ConfirmAddDecSliderWindows][string:OnOpen]
ConfirmAddDecSliderWindows.OnOpen = function(self)
end

-- Original source @ConfirmAddDecSliderWindows.lua, lines 68-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.ConfirmAddDecSliderWindows][string:_OnNumChanged]
ConfirmAddDecSliderWindows.OnNumChanged = function(self, curNum, minNum, maxNum)
  self._curNum = curNum
  self._wtNumTbLabel:SetText(string.format(self.numText, curNum, maxNum))
end

return ConfirmAddDecSliderWindows
