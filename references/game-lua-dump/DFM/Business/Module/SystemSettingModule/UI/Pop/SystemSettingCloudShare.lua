-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCloudShare
-- Debug sources: @SystemSettingCloudShare.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingCloudShare = {}

-- Original source @SystemSettingCloudShare.lua, lines 13-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCloudShare][string:Ctor]
SystemSettingCloudShare.Ctor = function(self)
  self._wtShareTxt = self:Wnd("EditableTextBox_157", UITextBlock)
  self._wtCommonPopWinV2 = self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows)
  local fCallbackIns = CreateCallBack(self._OnCloseBtnClicked, self)
  self._wtCommonPopWinV2:BindCloseCallBack(fCallbackIns)
  self._wtCommonPopWinV2:SetConfirmBtnType(CommonPopWindows.EConfirmBtnType.CenterConfirm, {
    {
      btnText = Module.SystemSetting.Config.Loc.CodeCopy,
      fClickCallback = self._OnCopyGUidClick,
      caller = self,
      bNeedClose = true
    }
  })
  self._wtPlayerShareTxt = self:Wnd("DFTextBlock_83", UITextBlock)
  self:AddLuaEvent(Server.SystemSettingServer.Events.evtRecvShareSettingGUID, self._SetShareUGid, self)
  self._txtTbl = {
    [SystemConfig.ESystemSettingPanel.BaseSetting] = Module.SystemSetting.Config.Loc.BaseSettingTxt,
    [SystemConfig.ESystemSettingPanel.SensititySetting] = Module.SystemSetting.Config.Loc.SensititySettingTxt
  }
end

-- Original source @SystemSettingCloudShare.lua, lines 34-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCloudShare][string:OnInitExtraData]
SystemSettingCloudShare.OnInitExtraData = function(self, settingType)
  self._settingType = settingType
  self._wtPlayerShareTxt:SetText(string.format(Module.SystemSetting.Config.Loc.PlayerSettingTxt, Server.SDKInfoServer:GetUserName(), self._txtTbl[settingType]))
  if self._settingType == SystemConfig.ESystemSettingPanel.SensititySetting then
    Server.SystemSettingServer:SendSensityInfo()
  elseif self._settingType == SystemConfig.ESystemSettingPanel.BaseSetting then
    Server.SystemSettingServer:SendBaseInfo()
  end
end

-- Original source @SystemSettingCloudShare.lua, lines 44-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCloudShare][string:_SetShareUGid]
SystemSettingCloudShare.SetShareUGid = function(self, Id)
  self._wtShareTxt:SetText(Id)
end

-- Original source @SystemSettingCloudShare.lua, lines 48-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCloudShare][string:_OnCopyGUidClick]
SystemSettingCloudShare.OnCopyGUidClick = function(self)
  Module.CommonTips:ShowSimpleTip(Module.SystemSetting.Config.Loc.CloudGUIDCopyTxt)
  ULuaExtension.RoleInfoCopy2Clipboard(tostring(self._wtShareTxt:GetText()))
end

-- Original source @SystemSettingCloudShare.lua, lines 53-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCloudShare][string:_OnCloseBtnClicked]
SystemSettingCloudShare.OnCloseBtnClicked = function(self)
  Facade.UIManager:CloseUI(self)
end

return SystemSettingCloudShare
