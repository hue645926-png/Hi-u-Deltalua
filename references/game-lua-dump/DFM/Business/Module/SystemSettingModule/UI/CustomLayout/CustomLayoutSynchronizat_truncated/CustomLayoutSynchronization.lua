-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutSynchronizat<truncated>
-- Debug sources: @CustomLayoutSynchronization.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CustomLayoutSynchronizat_truncated = {}

-- Original source @CustomLayoutSynchronization.lua, lines 12-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutSynchronizat<truncated>][string:Ctor]
CustomLayoutSynchronizat_truncated.Ctor = function(self)
  self._syncNameTable = {
    SOLLayout = "BattleLayout",
    BattleLayout = "SOLLayout"
  }
  self._syncTxtTable = {
    SOLLayout = Module.SystemSetting.Config.Loc.BreakthroughMode,
    BattleLayout = Module.SystemSetting.Config.Loc.SolMode
  }
  self._wtLayoutUseTxt = self:Wnd("wtLayoutUseTxt", UITextBlock)
  self._wtLayoutTipTxt = self:Wnd("DFRichTextBlock", UITextBlock)
  self._wtCommonPopWinV2 = self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows)
  local fCallbackIns = CreateCallBack(self._OnCloseBtnClicked, self)
  self._wtCommonPopWinV2:BindCloseCallBack(fCallbackIns)
  self._wtCommonPopWinV2:SetConfirmBtnType(CommonPopWindows.EConfirmBtnType.CenterConfirm, {
    {
      btnText = Module.SystemSetting.Config.Loc.SyncLondCustom,
      fClickCallback = self._OnSyncClick,
      caller = self
    }
  })
end

-- Original source @CustomLayoutSynchronization.lua, lines 31-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutSynchronizat<truncated>][string:OnInitExtraData]
CustomLayoutSynchronizat_truncated.OnInitExtraData = function(self, layoutName)
  self._layoutName = layoutName
  self._wtLayoutUseTxt:SetText(string.format(Module.SystemSetting.Config.Loc.CustomLayoutSyncTxt, self._syncTxtTable[layoutName]))
  self._wtLayoutTipTxt:SetText(string.format(Module.SystemSetting.Config.Loc.CustomLayoutSyncTipTxt, self._syncTxtTable[self._syncNameTable[layoutName]]))
end

-- Original source @CustomLayoutSynchronization.lua, lines 40-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutSynchronizat<truncated>][string:OnClose]
CustomLayoutSynchronizat_truncated.OnClose = function(self)
end

-- Original source @CustomLayoutSynchronization.lua, lines 43-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutSynchronizat<truncated>][string:_OnSyncClick]
CustomLayoutSynchronizat_truncated.OnSyncClick = function(self)
  Server.SystemSettingServer:LoadSelfCustomLayout(self._syncNameTable[self._layoutName])
end

-- Original source @CustomLayoutSynchronization.lua, lines 47-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutSynchronizat<truncated>][string:_OnCloseBtnClicked]
CustomLayoutSynchronizat_truncated.OnCloseBtnClicked = function(self)
  Facade.UIManager:CloseUI(self)
end

return CustomLayoutSynchronizat_truncated
