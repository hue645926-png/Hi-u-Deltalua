-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutApplyLayout
-- Debug sources: @CustomLayoutApplyLayout.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CustomLayoutApplyLayout = {}

-- Original source @CustomLayoutApplyLayout.lua, lines 12-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutApplyLayout][string:Ctor]
CustomLayoutApplyLayout.Ctor = function(self)
  self._wtTitle = self:Wnd("wtUsePlayCustomTxt", UITextBlock)
  self._wtCommonPopWinV2 = self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows)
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
end

-- Original source @CustomLayoutApplyLayout.lua, lines 32-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutApplyLayout][string:OnInitExtraData]
CustomLayoutApplyLayout.OnInitExtraData = function(self, fConfirmCallBack, Caller, shareName, LayoutName)
  self._fConfirmCallBack = fConfirmCallBack
  self._Caller = Caller
  self._shareName = shareName
  self._LayoutName = LayoutName
end

-- Original source @CustomLayoutApplyLayout.lua, lines 39-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutApplyLayout][string:OnOpen]
CustomLayoutApplyLayout.OnOpen = function(self)
  self._wtTitle:SetText(string.format(Module.SystemSetting.Config.Loc.ApplyOtherLayout, self._shareName) .. Module.SystemSetting.Config.Loc.LayoutImageTxtTbl[self._LayoutName] .. Module.SystemSetting.Config.Loc.LocalCustomTitle)
end

-- Original source @CustomLayoutApplyLayout.lua, lines 43-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutApplyLayout][string:_OnCancelBtnClick]
CustomLayoutApplyLayout.OnCancelBtnClick = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @CustomLayoutApplyLayout.lua, lines 47-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutApplyLayout][string:_OnConfirmBtnClick]
CustomLayoutApplyLayout.OnConfirmBtnClick = function(self)
  self._fConfirmCallBack(self._Caller)
  Facade.UIManager:CloseUI(self)
end

return CustomLayoutApplyLayout
