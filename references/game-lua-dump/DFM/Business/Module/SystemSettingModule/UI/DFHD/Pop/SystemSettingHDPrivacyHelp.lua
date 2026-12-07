-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDPrivacyHelp
-- Debug sources: @SystemSettingHDPrivacyHelp.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDPrivacyHelp = {}

-- Original source @SystemSettingHDPrivacyHelp.lua, lines 12-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDPrivacyHelp][string:Ctor]
SystemSettingHDPrivacyHelp.Ctor = function(self)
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

-- Original source @SystemSettingHDPrivacyHelp.lua, lines 22-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDPrivacyHelp][string:OnClose]
SystemSettingHDPrivacyHelp.OnClose = function(self)
  self._wtConfirmBtn = nil
end

-- Original source @SystemSettingHDPrivacyHelp.lua, lines 26-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDPrivacyHelp][string:OnShow]
SystemSettingHDPrivacyHelp.OnShow = function(self)
end

-- Original source @SystemSettingHDPrivacyHelp.lua, lines 30-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDPrivacyHelp][string:OnHide]
SystemSettingHDPrivacyHelp.OnHide = function(self)
  loginfo("SystemSettingHDPrivacyHelp:OnHide")
end

-- Original source @SystemSettingHDPrivacyHelp.lua, lines 34-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDPrivacyHelp][string:_OnCloseBtnClicked]
SystemSettingHDPrivacyHelp.OnCloseBtnClicked = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @SystemSettingHDPrivacyHelp.lua, lines 38-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDPrivacyHelp][string:OnNavBack]
SystemSettingHDPrivacyHelp.OnNavBack = function(self)
  Facade.UIManager:CloseUI(self)
  return true
end

return SystemSettingHDPrivacyHelp
