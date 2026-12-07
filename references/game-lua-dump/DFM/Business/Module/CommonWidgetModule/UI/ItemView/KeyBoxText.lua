-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.KeyBoxText
-- Debug sources: @KeyBoxText.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local KeyBoxText = {}

-- Original source @KeyBoxText.lua, lines 16-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.KeyBoxText][string:Ctor]
KeyBoxText.Ctor = function(self)
  self._wtTopText = self:Wnd("ZoomText1", UITextBlock)
  self._wtBottomText = self:Wnd("ZoomText1", UITextBlock)
end

-- Original source @KeyBoxText.lua, lines 22-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.KeyBoxText][string:ShowPreText]
KeyBoxText.ShowPreText = function(self, bShow, text)
  if bShow then
    self._wtTopText:SelfHitTestInvisible()
    self._wtTopText:SetText(text)
  else
    self._wtTopText:Collapsed()
  end
end

-- Original source @KeyBoxText.lua, lines 31-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.KeyBoxText][string:ShowRightText]
KeyBoxText.ShowRightText = function(self, bShow, text)
  if bShow then
    self._wtBottomText:SelfHitTestInvisible()
    self._wtBottomText:SetText(text)
  else
    self._wtBottomText:Collapsed()
  end
end

-- Original source @KeyBoxText.lua, lines 40-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.KeyBoxText][string:SetWeaponSlotTopLeftText]
KeyBoxText.SetWeaponSlotTopLeftText = function(self, text1, text2)
  self._wtBottomText2 = self:Wnd("ZoomText2", UITextBlock)
  if text1 and not string.isempty(text1) then
    self._wtBottomText:SelfHitTestInvisible()
    self._wtBottomText:SetText(text1)
  else
    self._wtBottomText:Collapsed()
  end
  if text2 and not string.isempty(text2) then
    self._wtBottomText2:SelfHitTestInvisible()
    self._wtBottomText2:SetText(text2)
  else
    self._wtBottomText2:Collapsed()
  end
end

return KeyBoxText
