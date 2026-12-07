-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingProgramManage
-- Debug sources: @SystemSettingProgramManage.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingProgramManage = {}

-- Original source @SystemSettingProgramManage.lua, lines 11-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingProgramManage][string:Ctor]
SystemSettingProgramManage.Ctor = function(self)
  self._wtCommonPopWinV2 = self:Wnd("WBP_CommonPopWindowsV2", UIWidgetBase)
  local fCallbackIns = CreateCallBack(self._OnCloseBtnClicked, self)
  self._wtCommonPopWinV2:BindCloseCallBack(fCallbackIns)
  self._wtTitle = self._wtCommonPopWinV2:Wnd("Text_PopMainTitle_ThemeStyle", UITextBlock)
  self._wtSaveBtn = self:Wnd("wtSaveBtn", CommonButton)
  self._wtSaveBtn:Event("OnClicked", self._OnOpenSavePanelClick, self)
  self._wtShareBtn = self:Wnd("wtShareBtn", CommonButton)
  self._wtShareBtn:Event("OnClicked", self._OnOpenSharePanelClick, self)
  self._wtLoadBtn = self:Wnd("wtLoadBtn", CommonButton)
  self._wtLoadBtn:Event("OnClicked", self._OnOpenLoadPanelClick, self)
  self._txtTbl = {
    [SystemConfig.ESystemSettingPanel.BaseSetting] = Module.SystemSetting.Config.Loc.BaseSettingTxt,
    [SystemConfig.ESystemSettingPanel.SensititySetting] = Module.SystemSetting.Config.Loc.SensititySettingTxt
  }
end

-- Original source @SystemSettingProgramManage.lua, lines 32-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingProgramManage][string:OnInitExtraData]
SystemSettingProgramManage.OnInitExtraData = function(self, settingType)
  self._settingType = settingType
end

-- Original source @SystemSettingProgramManage.lua, lines 36-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingProgramManage][string:_OnCloseBtnClicked]
SystemSettingProgramManage.OnCloseBtnClicked = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @SystemSettingProgramManage.lua, lines 40-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingProgramManage][string:OnOpen]
SystemSettingProgramManage.OnOpen = function(self)
  self._wtTitle:SetText(string.format(Module.SystemSetting.Config.Loc.SettingPlan, self._txtTbl[self._settingType]))
end

-- Original source @SystemSettingProgramManage.lua, lines 44-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingProgramManage][string:_OnOpenSavePanelClick]
SystemSettingProgramManage.OnOpenSavePanelClick = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.SystemSettingCloudStorage, nil, nil, self._settingType)
  Facade.UIManager:CloseUI(self)
end

-- Original source @SystemSettingProgramManage.lua, lines 49-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingProgramManage][string:_OnOpenSharePanelClick]
SystemSettingProgramManage.OnOpenSharePanelClick = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.SystemSettingCloudShare, nil, nil, self._settingType)
  Facade.UIManager:CloseUI(self)
end

-- Original source @SystemSettingProgramManage.lua, lines 54-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingProgramManage][string:_OnOpenLoadPanelClick]
SystemSettingProgramManage.OnOpenLoadPanelClick = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.SystemSettingCloudLoad, nil, nil, self._settingType)
  Facade.UIManager:CloseUI(self)
end

return SystemSettingProgramManage
