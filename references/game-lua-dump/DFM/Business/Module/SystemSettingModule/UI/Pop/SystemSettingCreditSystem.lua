-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCreditSystem
-- Debug sources: @SystemSettingCreditSystem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingCreditSystem = {}

-- Original source @SystemSettingCreditSystem.lua, lines 11-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCreditSystem][string:Ctor]
SystemSettingCreditSystem.Ctor = function(self)
  self._wtTextWarning = self:Wnd("Text_Warning", UITextBlock)
  self._textTbl = {
    [Module.SystemSetting.Config.EXinyongType.AddFriendLimit] = Module.SystemSetting.Config.Loc.AddFriendLimitTxt,
    [Module.SystemSetting.Config.EXinyongType.ChatLimit] = Module.SystemSetting.Config.Loc.ChatLimitTxt
  }
  self._wtCommonPopWinV2 = self:Wnd("WBP_CommonPopWindowsV2_1", CommonPopWindows)
  local fCallbackIns = CreateCallBack(self._OnCloseBtnClicked, self)
  self._wtCommonPopWinV2:BindCloseCallBack(fCallbackIns)
  self._wtCommonPopWinV2:SetConfirmBtnType(CommonPopWindows.EConfirmBtnType.CenterCancelConfirm, {
    {
      btnText = Module.SystemSetting.Config.Loc.Language.Confirm,
      fClickCallback = nil,
      caller = self,
      bNeedClose = true
    },
    {
      btnText = Module.SystemSetting.Config.Loc.Credit.ViewDetails,
      fClickCallback = self._OpenURL,
      caller = self,
      bNeedClose = true
    }
  })
end

-- Original source @SystemSettingCreditSystem.lua, lines 28-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCreditSystem][string:OnInitExtraData]
SystemSettingCreditSystem.OnInitExtraData = function(self, limitType)
  self._wtTextWarning:SetText(self._textTbl[limitType])
end

-- Original source @SystemSettingCreditSystem.lua, lines 32-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCreditSystem][string:_OnCloseBtnClicked]
SystemSettingCreditSystem.OnCloseBtnClicked = function(self)
  Facade.UIManager:CloseUI(self)
  return {}
end

-- Original source @SystemSettingCreditSystem.lua, lines 37-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCreditSystem][string:_OpenURL]
SystemSettingCreditSystem.OpenURL = function(self)
  local H5Str = "https://gamecredit.qq.com/static/games/index.htm?rolename=%s"
  local nickName = string.urlencode(Server.RoleInfoServer.nickName)
  local url = string.format(H5Str, nickName)
  Module.GCloudSDK:SimpleOpenUrl(url)
end

return SystemSettingCreditSystem
