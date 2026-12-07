-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutLoadLayout
-- Debug sources: @CustomLayoutLoadLayout.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CustomLayoutLoadLayout = {}

-- Original source @CustomLayoutLoadLayout.lua, lines 12-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutLoadLayout][string:Ctor]
CustomLayoutLoadLayout.Ctor = function(self)
  self._wtTextshareCode = self:Wnd("EditableTextBox_232", UITextBlock)
  self._wtCommonPopWinV2 = self:Wnd("WBP_CommonPopWindowsV2", UIWidgetBase)
  local fCallbackIns = CreateCallBack(self._OnCancelBtnClick, self)
  self._wtCommonPopWinV2:BindCloseCallBack(fCallbackIns)
  self._wtCommonPopWinV2:SetConfirmBtnType(CommonPopWindows.EConfirmBtnType.CenterCancelConfirm, {
    {
      btnText = Module.SystemSetting.Config.Load,
      fClickCallback = self._OnCancelBtnClick,
      caller = self,
      bNeedClose = false
    },
    {
      btnText = Module.SystemSetting.Config.Cancel,
      fClickCallback = self._OnConfirmBtnClick,
      caller = self,
      bNeedClose = false
    }
  })
  self._shareCode = ""
end

-- Original source @CustomLayoutLoadLayout.lua, lines 33-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutLoadLayout][string:OnOpen]
CustomLayoutLoadLayout.OnOpen = function(self)
end

-- Original source @CustomLayoutLoadLayout.lua, lines 36-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutLoadLayout][string:_OnConfirmBtnClick]
CustomLayoutLoadLayout.OnConfirmBtnClick = function(self)
  self._shareCode = self._wtTextshareCode:GetText()
  if string.len(self._shareCode) ~= 24 then
    Module.CommonTips:ShowSimpleTip(Module.SystemSetting.Config.Loc.checkShareCode)
    return
  end
  Server.SystemSettingServer:SendSearchGUID(self._shareCode)
  Facade.UIManager:CloseUI(self)
end

-- Original source @CustomLayoutLoadLayout.lua, lines 46-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutLoadLayout][string:_OnCancelBtnClick]
CustomLayoutLoadLayout.OnCancelBtnClick = function(self)
  Facade.UIManager:CloseUI(self)
end

return CustomLayoutLoadLayout
