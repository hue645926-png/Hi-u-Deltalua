-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutShareLayout
-- Debug sources: @CustomLayoutShareLayout.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CustomLayoutShareLayout = {}

-- Original source @CustomLayoutShareLayout.lua, lines 13-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutShareLayout][string:Ctor]
CustomLayoutShareLayout.Ctor = function(self)
  self._wtTextshareCode = self:Wnd("EditableTextBox_232", UITextBlock)
  self._wtTextLayoutName = self:Wnd("RichTextBlock_29", UITextBlock)
  self._wtCommonPopWinV2 = self:Wnd("WBP_CommonPopWindowsV2", UIWidgetBase)
  local fCallbackIns = CreateCallBack(self._OnCloseBtnClick, self)
  self._wtCommonPopWinV2:BindCloseCallBack(fCallbackIns)
  self._shareCode = ""
  self._wtCommonPopWinV2:SetConfirmBtnType(CommonPopWindows.EConfirmBtnType.CenterConfirm, {
    {
      btnText = Module.SystemSetting.Config.CodeCopy,
      fClickCallback = self._OnCopyBtnClick,
      caller = self,
      bNeedClose = false
    }
  })
end

-- Original source @CustomLayoutShareLayout.lua, lines 32-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutShareLayout][string:OnInitExtraData]
CustomLayoutShareLayout.OnInitExtraData = function(self, shareCode, layoutName, title)
  self._shareCode = shareCode
  self._layoutName = ""
  local CustomLayout = Facade.TableManager:GetTable("CustomLayout")
  self._keyTable = StringUtil.StringSplit(layoutName, "_")
  if title and title ~= "" then
    if SystemsettingConfig.LayoutImageTxtTbl[self._keyTable[1]] then
      self._wtTextLayoutName:SetText(SystemsettingConfig.LayoutImageTxtTbl[self._keyTable[1]] .. SystemsettingConfig.CustomSchemeTitle .. string.format(SystemsettingConfig.ShareLayoutName, title))
    else
      self._wtTextLayoutName:SetText(SystemsettingConfig.CustomSchemeTitle .. string.format(SystemsettingConfig.ShareLayoutName, title))
    end
  elseif SystemsettingConfig.LayoutImageTxtTbl[self._keyTable[1]] then
    self._wtTextLayoutName:SetText(SystemsettingConfig.LayoutImageTxtTbl[self._keyTable[1]] .. string.format(SystemsettingConfig.ShareLayoutName, SystemsettingConfig.LocalCustomTitle))
  else
    self._wtTextLayoutName:SetText(string.format(SystemsettingConfig.ShareLayoutName, SystemsettingConfig.LocalCustomTitle))
  end
end

-- Original source @CustomLayoutShareLayout.lua, lines 52-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutShareLayout][string:OnOpen]
CustomLayoutShareLayout.OnOpen = function(self)
  self._wtTextshareCode:SetText(self._shareCode)
end

-- Original source @CustomLayoutShareLayout.lua, lines 56-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutShareLayout][string:_OnCopyBtnClick]
CustomLayoutShareLayout.OnCopyBtnClick = function(self)
  UDFMMobileCustomLayoutBPLibrary.CopyLayoutGUIDToOS(self._shareCode)
  Module.CommonTips:ShowSimpleTip(SystemsettingConfig.shareCodeCopyComplete)
  Facade.UIManager:CloseUI(self)
end

-- Original source @CustomLayoutShareLayout.lua, lines 62-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutShareLayout][string:_OnCloseBtnClick]
CustomLayoutShareLayout.OnCloseBtnClick = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @CustomLayoutShareLayout.lua, lines 66-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutShareLayout][string:OnClose]
CustomLayoutShareLayout.OnClose = function(self)
end

return CustomLayoutShareLayout
