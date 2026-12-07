-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCreditSystem
-- Debug sources: @SystemSettingHDCreditSystem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDCreditSystem = {}

-- Original source @SystemSettingHDCreditSystem.lua, lines 14-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCreditSystem][string:Ctor]
SystemSettingHDCreditSystem.Ctor = function(self)
  self._wtTextWarning = self:Wnd("Text_Warning", UITextBlock)
  self._textTbl = {
    [Module.SystemSetting.Config.EXinyongType.AddFriendLimit] = Module.SystemSetting.Config.Loc.AddFriendLimitTxt,
    [Module.SystemSetting.Config.EXinyongType.ChatLimit] = Module.SystemSetting.Config.Loc.ChatLimitTxt
  }
  self._wtCommonPopWinV2 = self:Wnd("WBP_CommonPopWindowsV2_1", CommonPopWindows)
  local fCallbackIns = CreateCallBack(self._OnConfirmBtnClicked, self)
  self._wtCommonPopWinV2:BindCloseCallBack(fCallbackIns)
  self._wtCommonPopWinV2:SetConfirmBtnType(CommonPopWindows.EConfirmBtnType.CenterCancelConfirm, {
    {
      btnText = Module.SystemSetting.Config.Loc.Credit.Confirm,
      fClickCallback = self._OnConfirmBtnClicked,
      caller = self,
      bNeedClose = true
    },
    {
      btnText = Module.SystemSetting.Config.Loc.Credit.ViewDetails,
      fClickCallback = self._OnDetailBtnClicked,
      caller = self,
      bNeedClose = true
    }
  })
end

-- Original source @SystemSettingHDCreditSystem.lua, lines 30-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCreditSystem][string:OnShow]
SystemSettingHDCreditSystem.OnShow = function(self)
  UGPInputHelper.WantInputMode_UIOnly(GetGameInstance(), "GuideHDCommonDescUI", true, false)
end

-- Original source @SystemSettingHDCreditSystem.lua, lines 34-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCreditSystem][string:OnHide]
SystemSettingHDCreditSystem.OnHide = function(self)
  UGPInputHelper.WantInputMode_UIOnly(GetGameInstance(), "GuideHDCommonDescUI", false, false)
end

-- Original source @SystemSettingHDCreditSystem.lua, lines 38-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCreditSystem][string:OnInitExtraData]
SystemSettingHDCreditSystem.OnInitExtraData = function(self, limitType)
  self._wtTextWarning:SetText(self._textTbl[limitType])
end

-- Original source @SystemSettingHDCreditSystem.lua, lines 42-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCreditSystem][string:_OnConfirmBtnClicked]
SystemSettingHDCreditSystem.OnConfirmBtnClicked = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @SystemSettingHDCreditSystem.lua, lines 46-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCreditSystem][string:_OnDetailBtnClicked]
SystemSettingHDCreditSystem.OnDetailBtnClicked = function(self)
  local url = "https://gamecredit.qq.com/static/index.htm#/"
  SystemUtil.OpenWeb(url)
end

return SystemSettingHDCreditSystem
