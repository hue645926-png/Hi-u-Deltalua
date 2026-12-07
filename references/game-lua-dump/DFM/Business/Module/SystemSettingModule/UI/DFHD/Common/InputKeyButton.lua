-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputKeyButton
-- Debug sources: @InputKeyButton.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InputKeyButton = {}

-- Original source @InputKeyButton.lua, lines 15-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputKeyButton][string:Ctor]
InputKeyButton.Ctor = function(self)
  self:_BindWidget()
  self:_BindBtnEvent()
end

-- Original source @InputKeyButton.lua, lines 21-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputKeyButton][string:_BindWidget]
InputKeyButton.BindWidget = function(self)
  self._wtBtn = self:Wnd("Button_94", UIButton)
  self._wtKeyIconBox = self:Wnd("WBP_CommonKeyIconBox", HDKeyIconBox)
  self._wtImgLine1 = self:Wnd("DFImage_Line1", UIImage)
  self._wtImgRed = self:Wnd("DFImage_Red", UIImage)
  self._wtKeyIconBox.ForceInputType = EGPInputType.MouseAndKeyboard
end

-- Original source @InputKeyButton.lua, lines 32-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputKeyButton][string:_BindBtnEvent]
InputKeyButton.BindBtnEvent = function(self)
  self._wtBtn:Event("OnClicked", self._OnClickBtn, self)
  self._wtBtn:Event("OnHovered", self._OnHoverBtn, self)
  self._wtBtn:Event("OnUnhovered", self._OnUnhoverBtn, self)
end

-- Original source @InputKeyButton.lua, lines 43-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputKeyButton][string:OnClose]
InputKeyButton.OnClose = function(self)
end

-- Original source @InputKeyButton.lua, lines 47-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputKeyButton][string:InitKeyBtn]
InputKeyButton.InitKeyBtn = function(self, keyIndex, btnValid, settingTableRow, listItem)
  self.keyIndex = keyIndex
  self.settingTableRow = settingTableRow
  self.listItem = listItem
  if btnValid then
    self:UpdateType(0)
  else
    self:UpdateType(2)
  end
  self:UpdateLine()
  self:SetTipsRed(false)
  self._wtKeyIconBox.InitBySettingTableRow(self._wtKeyIconBox, self.settingTableRow, self.keyIndex, false, 0)
end

-- Original source @InputKeyButton.lua, lines 64-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputKeyButton][string:_OnClickBtn]
InputKeyButton.OnClickBtn = function(self)
  if self.Type == 1 or self.Type == 2 then
    return
  end
  self.listItem:_OnClickKeyButton(self)
end

-- Original source @InputKeyButton.lua, lines 73-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputKeyButton][string:_OnHoverBtn]
InputKeyButton.OnHoverBtn = function(self)
  if self.listItem then
    self.listItem:_OnHoverKeyButton(self)
  end
end

-- Original source @InputKeyButton.lua, lines 79-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputKeyButton][string:_OnUnhoverBtn]
InputKeyButton.OnUnhoverBtn = function(self)
  if self.listItem then
    self.listItem:_OnUnhoverKeyButton(self)
  end
end

-- Original source @InputKeyButton.lua, lines 86-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputKeyButton][string:UpdateLine]
InputKeyButton.UpdateLine = function(self)
  if not self.keyIndex or not self.settingTableRow then
    return
  end
  if self.keyIndex == 1 then
    if self.settingTableRow.KeyInfo.Key.KeyName == "None" then
      self._wtImgLine1:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    else
      self._wtImgLine1:SetVisibility(ESlateVisibility.Collapsed)
    end
  end
  if self.keyIndex == 2 then
    if self.settingTableRow.KeyInfo_Second.Key.KeyName == "None" then
      self._wtImgLine1:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    else
      self._wtImgLine1:SetVisibility(ESlateVisibility.Collapsed)
    end
  end
end

-- Original source @InputKeyButton.lua, lines 106-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputKeyButton][string:SetTipsRed]
InputKeyButton.SetTipsRed = function(self, bShowRed)
  if bShowRed then
    self._wtImgRed:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self._wtImgRed:SetVisibility(ESlateVisibility.Collapsed)
  end
end

return InputKeyButton
