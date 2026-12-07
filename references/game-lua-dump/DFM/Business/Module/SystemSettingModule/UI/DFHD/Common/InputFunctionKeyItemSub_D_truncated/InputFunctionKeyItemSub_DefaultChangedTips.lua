-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputFunctionKeyItemSub_D<truncated>
-- Debug sources: @InputFunctionKeyItemSub_DefaultChangedTips.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InputFunctionKeyItemSub_D_truncated = {}

-- Original source @InputFunctionKeyItemSub_DefaultChangedTips.lua, lines 8-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputFunctionKeyItemSub_D<truncated>][string:Ctor]
InputFunctionKeyItemSub_D_truncated.Ctor = function(self)
  self:_BindWidget()
  self._wtCloseButton:Event("OnClicked", self._OnClickCloseBtn, self)
end

-- Original source @InputFunctionKeyItemSub_DefaultChangedTips.lua, lines 14-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputFunctionKeyItemSub_D<truncated>][string:_BindWidget]
InputFunctionKeyItemSub_D_truncated.BindWidget = function(self)
  self._wtKeyIconBox = self:Wnd("Box", HDKeyIconBox)
  self._wtConflictTxt = self:Wnd("DFTextBlock_62", UITextBlock)
  self._wtCloseButton = self:Wnd("DFButton_0", UIButton)
end

-- Original source @InputFunctionKeyItemSub_DefaultChangedTips.lua, lines 21-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputFunctionKeyItemSub_D<truncated>][string:InitDefaultChangedTips]
InputFunctionKeyItemSub_D_truncated.InitDefaultChangedTips = function(self, settingTableRow, functionKeyItem, changedTipsContent)
  self.rowInfo = settingTableRow
  self.functionKeyItem = functionKeyItem
  self.changedTipsContent = changedTipsContent
  self._wtKeyIconBox:InitByKeyInfo(changedTipsContent.SelfConflictedKeyInfo, 0)
  self._wtConflictTxt:SetText(string.format(Module.SystemSetting.Config.Loc.HDSetting.KeyConflictWithTxt, changedTipsContent.ConflictFunctionName))
  self.functionKeyItem.InputFunctionKeyItemSub_DefaultChangedTips = self
end

-- Original source @InputFunctionKeyItemSub_DefaultChangedTips.lua, lines 33-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputFunctionKeyItemSub_D<truncated>][string:_OnClickCloseBtn]
InputFunctionKeyItemSub_D_truncated.OnClickCloseBtn = function(self)
  self.functionKeyItem:_OnConfirmedChangedTip()
end

return InputFunctionKeyItemSub_D_truncated
