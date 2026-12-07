-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCloudStorage
-- Debug sources: @SystemSettingCloudStorage.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingCloudStorage = {}

-- Original source @SystemSettingCloudStorage.lua, lines 13-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCloudStorage][string:Ctor]
SystemSettingCloudStorage.Ctor = function(self)
  self._wtCommonPopWinV2 = self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows)
  local fCallbackIns = CreateCallBack(self._OnCloseBtnClicked, self)
  self._wtCommonPopWinV2:BindCloseCallBack(fCallbackIns)
  self._wtCommonPopWinV2:SetConfirmBtnType(CommonPopWindows.EConfirmBtnType.CenterCancelConfirm, {
    {
      btnText = Module.SystemSetting.Config.Loc.Language.Confirm,
      fClickCallback = self._OnSaveCloudClick,
      caller = self,
      bNeedClose = true
    },
    {
      btnText = Module.SystemSetting.Config.Loc.Language.Cancel,
      fClickCallback = self._OnCloseBtnClicked,
      caller = self,
      bNeedClose = true
    }
  })
  self._wtTitle = self._wtCommonPopWinV2:Wnd("Text_PopMainTitle_ThemeStyle", UITextBlock)
  self._wtEnterCloudTxt = self:Wnd("DFRichTextBlock_0", UITextBlock)
  self._wtHistoryCloudTxt = self:Wnd("DFRichTextBlock", UITextBlock)
  self._wtCloudTitle = self:Wnd("wtCloudTitle", UITextBlock)
  self:AddLuaEvent(Server.SystemSettingServer.Events.evtPlayerCloudSetting, self._SetCloudTxt, self)
  self._txtTbl = {
    [SystemConfig.ESystemSettingPanel.BaseSetting] = Module.SystemSetting.Config.Loc.BaseSettingTxt,
    [SystemConfig.ESystemSettingPanel.SensititySetting] = Module.SystemSetting.Config.Loc.SensititySettingTxt
  }
end

-- Original source @SystemSettingCloudStorage.lua, lines 36-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCloudStorage][string:OnInitExtraData]
SystemSettingCloudStorage.OnInitExtraData = function(self, settingType)
  self._settingType = settingType
  self._wtHistoryCloudTxt:SetText(string.format(Module.SystemSetting.Config.Loc.NoCLoud, self._txtTbl[self._settingType]))
end

-- Original source @SystemSettingCloudStorage.lua, lines 41-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCloudStorage][string:OnOpen]
SystemSettingCloudStorage.OnOpen = function(self)
  self._wtEnterCloudTxt:SetText(string.format(Module.SystemSetting.Config.Loc.EnterCloud, self._txtTbl[self._settingType]))
  if self._settingType == SystemConfig.ESystemSettingPanel.SensititySetting then
    Server.SystemSettingServer:GetPlayerSensitityCloud()
  elseif self._settingType == SystemConfig.ESystemSettingPanel.BaseSetting then
    Server.SystemSettingServer:GetPlayerBaseCloud()
  end
end

-- Original source @SystemSettingCloudStorage.lua, lines 50-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCloudStorage][string:_OnCloseBtnClicked]
SystemSettingCloudStorage.OnCloseBtnClicked = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @SystemSettingCloudStorage.lua, lines 54-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCloudStorage][string:_SetCloudTxt]
SystemSettingCloudStorage.SetCloudTxt = function(self, cloudTbl, txt)
  self._wtHistoryCloudTxt:SetText(string.format(Module.SystemSetting.Config.Loc.HistoryCloud, self._txtTbl[self._settingType], txt))
end

-- Original source @SystemSettingCloudStorage.lua, lines 58-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCloudStorage][string:_OnSaveCloudClick]
SystemSettingCloudStorage.OnSaveCloudClick = function(self)
  if self._wtCloudTitle:GetText() ~= "" then
    if self._settingType == SystemConfig.ESystemSettingPanel.SensititySetting then
      Server.SystemSettingServer:SendPlayerSensityInfo(tostring(self._wtCloudTitle:GetText()))
    elseif self._settingType == SystemConfig.ESystemSettingPanel.BaseSetting then
      Server.SystemSettingServer:SendPlayerBaseInfo(tostring(self._wtCloudTitle:GetText()))
    end
    Facade.UIManager:CloseUI(self)
  else
    Module.CommonTips:ShowSimpleTip(Module.SystemSetting.Config.Loc.NotTextCloud)
  end
end

return SystemSettingCloudStorage
