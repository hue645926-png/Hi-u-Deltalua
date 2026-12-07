-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingPrivacyHelp
-- Debug sources: @SystemSettingPrivacyHelp.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingPrivacyHelp = {}

-- Original source @SystemSettingPrivacyHelp.lua, lines 12-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingPrivacyHelp][string:Ctor]
SystemSettingPrivacyHelp.Ctor = function(self)
  self._wtCommonPopWinV2 = self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows)
  local fCallbackIns = CreateCallBack(self._OnCloseBtnClicked, self)
  self._wtCommonPopWinV2:BindCloseCallBack(fCallbackIns)
  local dfCommonButtons = self._wtCommonPopWinV2:SetConfirmBtnType(CommonPopWindows.EConfirmBtnType.CenterConfirm, {
    {
      btnText = Module.SystemSetting.Config.Loc.PrivacyHelpConfirmTxt,
      fClickCallback = self._OnCloseBtnClicked,
      caller = self,
      bNeedClose = false
    }
  })
  self._wtConfirmBtn = dfCommonButtons[CommonPopWindows.EHandleBtnType.Confirm]
end

-- Original source @SystemSettingPrivacyHelp.lua, lines 22-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingPrivacyHelp][string:OnClose]
SystemSettingPrivacyHelp.OnClose = function(self)
  self._wtConfirmBtn = nil
end

-- Original source @SystemSettingPrivacyHelp.lua, lines 26-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingPrivacyHelp][string:OnShow]
SystemSettingPrivacyHelp.OnShow = function(self)
end

-- Original source @SystemSettingPrivacyHelp.lua, lines 30-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingPrivacyHelp][string:OnHide]
SystemSettingPrivacyHelp.OnHide = function(self)
  loginfo("SystemSettingPrivacyHelp:OnHide")
end

-- Original source @SystemSettingPrivacyHelp.lua, lines 34-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingPrivacyHelp][string:_OnCloseBtnClicked]
SystemSettingPrivacyHelp.OnCloseBtnClicked = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @SystemSettingPrivacyHelp.lua, lines 38-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingPrivacyHelp][string:OnNavBack]
SystemSettingPrivacyHelp.OnNavBack = function(self)
  Facade.UIManager:CloseUI(self)
  return true
end

return SystemSettingPrivacyHelp
