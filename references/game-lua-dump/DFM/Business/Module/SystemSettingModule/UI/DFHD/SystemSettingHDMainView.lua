-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDMainView
-- Debug sources: @SystemSettingHDMainView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDMainView = {}

-- Original source @SystemSettingHDMainView.lua, lines 52-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDMainView][string:_BindSwitchSubUI].<upvalue:_AutoUIIndex>
SystemSettingHDMainView.BindSwitchSubUI = function()
  _uiIndexCount = _uiIndexCount + 1
  return _uiIndexCount
end

-- Original source @SystemSettingHDMainView.lua, lines 57-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDMainView][string:_BindSwitchSubUI].<upvalue:_AutoTabIndex>
SystemSettingHDMainView.BindSwitchSubUI__L57_60 = function()
  _tabIndexCount = _tabIndexCount + 1
  return _tabIndexCount
end

-- Original source @SystemSettingHDMainView.lua, lines 62-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDMainView][string:_BindSwitchSubUI].<upvalue:_AutoSubTabIndex>
SystemSettingHDMainView.BindSwitchSubUI__L62_65 = function()
  _subTabIndexCount = _subTabIndexCount + 1
  return _subTabIndexCount
end

-- Original source @SystemSettingHDMainView.lua, lines 67-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDMainView][string:Ctor]
SystemSettingHDMainView.Ctor = function(self)
  self:_BindWidget()
  self:_BindBtnEvent()
  if not IsConsole() then
    local globalLst = {
      {
        actionName = "SettingManage",
        func = self._OnClickSettingManageBtn,
        caller = self
      },
      {
        actionName = "SettingManage_Gamepad",
        func = self._OnClickSettingManageBtn,
        caller = self
      }
    }
    Module.SystemSetting.Field:SetGlobalSummaryList(globalLst)
  end
end

-- Original source @SystemSettingHDMainView.lua, lines 79-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDMainView][string:_OnClickSettingManageBtn]
SystemSettingHDMainView.OnClickSettingManageBtn = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.SystemSettingHDCloudSettingWindow)
end

-- Original source @SystemSettingHDMainView.lua, lines 83-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDMainView][string:_BindWidget]
SystemSettingHDMainView.BindWidget = function(self)
  self._wtRootMain = self:Wnd("_wtRootMain", UIWidgetBase)
  self._wtCanvasPanel = self:Wnd("CanvasPanel_0", UIWidgetBase)
end

-- Original source @SystemSettingHDMainView.lua, lines 94-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDMainView][string:_BindBtnEvent]
SystemSettingHDMainView.BindBtnEvent = function(self)
end

-- Original source @SystemSettingHDMainView.lua, lines 103-361.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDMainView][string:_BindSwitchSubUI]
SystemSettingHDMainView.BindSwitchSubUI__L103_361 = function(self)
  Facade.UIManager:UnRegSwitchSubUI(self)
  self._wtCloudSettingState = self:Wnd("CloudSave", UIWidgetBase)
  self._wtCloudSettingStateText = self:Wnd("DFTextBlock_149", UITextBlock)
  self._wtUploadStateSwitcher = self:Wnd("DFWidgetSwitcher_1", UIWidgetSwitcher)
  self.uiType2subUIIndexMap = {}
  self.tabIndex2uiTypeMap = {}
  self.subTabUiType2subTabIndexMap = {}
  self.subTabIndex2subTabUiTypeMap = {}
  self.tabTxtTbl = {}
  self.subTabTbl = {}
  self._systemSettingHDPanelUI = {}
  _uiIndexCount = 0
  _tabIndexCount = 0
  self._defaultSelectedTabType = SettingConfig.ESystemSettingHDPanel.GamePlaySetting
  self._defaultSelectedInputTabType = SettingConfig.ESystemSettingHDInputPanel.Sensitivity
  self._defaultSelectedInputTabType_Gamepad = SettingConfig.ESystemSettingHDInputPanel_Gamepad.Sensitivity
  if CrosshairSettingDefine.bDisable then
    self.uiType2subUIIndexMap[ESystemSettingHDPanel.GamePlaySetting] = _AutoUIIndex()
    self.tabIndex2uiTypeMap[_AutoTabIndex()] = ESystemSettingHDPanel.GamePlaySetting
    table.insert(self.tabTxtTbl, SettingConfig.Loc.HDSettingTab.GamePlaySettingTxt)
    table.insert(self._systemSettingHDPanelUI, UIName2ID.SystemSettingHDGamePlayPanel)
  else
    local ESystemSettingHDGamePanel = SettingConfig.ESystemSettingHDGamePanel
    self.uiType2subUIIndexMap[ESystemSettingHDPanel.GamePlaySetting] = {}
    self.subTabUiType2subTabIndexMap[ESystemSettingHDPanel.GamePlaySetting] = {}
    self.subTabIndex2subTabUiTypeMap[ESystemSettingHDPanel.GamePlaySetting] = {}
    local _gamePlaySubTbl = {}
    local _gamePlaySubTblImgList = {}
    self.tabIndex2uiTypeMap[_AutoTabIndex()] = ESystemSettingHDPanel.GamePlaySetting
    table.insert(self.tabTxtTbl, SettingConfig.Loc.HDSettingTab.GamePlaySettingTxt)
    _subTabIndexCount = 0
    self.uiType2subUIIndexMap[ESystemSettingHDPanel.GamePlaySetting][ESystemSettingHDGamePanel.Gameplay] = _AutoUIIndex()
    self.subTabUiType2subTabIndexMap[ESystemSettingHDPanel.GamePlaySetting][ESystemSettingHDGamePanel.Gameplay] = _AutoSubTabIndex()
    self.subTabIndex2subTabUiTypeMap[ESystemSettingHDPanel.GamePlaySetting][self.subTabUiType2subTabIndexMap[ESystemSettingHDPanel.GamePlaySetting][ESystemSettingHDGamePanel.Gameplay]] = ESystemSettingHDGamePanel.Gameplay
    table.insert(_gamePlaySubTbl, SettingConfig.Loc.HDSettingTab.GamePlaySettingSubTxt)
    table.insert(_gamePlaySubTblImgList, "PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_Tips_Icon_0120.Common_Tips_Icon_0120'")
    table.insert(self._systemSettingHDPanelUI, UIName2ID.SystemSettingHDGamePlayPanel)
    self.uiType2subUIIndexMap[ESystemSettingHDPanel.GamePlaySetting][ESystemSettingHDGamePanel.Crosshair] = _AutoUIIndex()
    self.subTabUiType2subTabIndexMap[ESystemSettingHDPanel.GamePlaySetting][ESystemSettingHDGamePanel.Crosshair] = _AutoSubTabIndex()
    self.subTabIndex2subTabUiTypeMap[ESystemSettingHDPanel.GamePlaySetting][self.subTabUiType2subTabIndexMap[ESystemSettingHDPanel.GamePlaySetting][ESystemSettingHDGamePanel.Crosshair]] = ESystemSettingHDGamePanel.Crosshair
    table.insert(_gamePlaySubTbl, SettingConfig.Loc.HDSettingTab.CrosshairSettingTxt)
    table.insert(_gamePlaySubTblImgList, "PaperSprite'/Game/UI/UIAtlas/System/SetUp/BakedSprite/SetUp_Icon_0002.SetUp_Icon_0002'")
    table.insert(self._systemSettingHDPanelUI, UIName2ID.SystemSettingHDCrosshairPanel)
    self.subTabTbl[_tabIndexCount] = {
      tabTxtList = _gamePlaySubTbl,
      fCallbackIns = SafeCallBack(self._OnClickSubTab, self),
      defalutIdx = SettingConfig.ESystemSettingHDGamePanel.Gameplay,
      imgPathList = _gamePlaySubTblImgList
    }
  end
  if self:ShouldShowKMInputSettings() then
    self.uiType2subUIIndexMap[ESystemSettingHDPanel.InputSetting] = {}
    self.subTabUiType2subTabIndexMap[ESystemSettingHDPanel.InputSetting] = {}
    self.subTabIndex2subTabUiTypeMap[ESystemSettingHDPanel.InputSetting] = {}
    self.inputSubTbl = {}
    self.inputSubTblImgList = {}
    self.tabIndex2uiTypeMap[_AutoTabIndex()] = ESystemSettingHDPanel.InputSetting
    table.insert(self.tabTxtTbl, SettingConfig.Loc.HDSettingTab.InputSettingTxt)
    _subTabIndexCount = 0
    self.uiType2subUIIndexMap[ESystemSettingHDPanel.InputSetting][ESystemSettingHDInputPanel.Sensitivity] = _AutoUIIndex()
    self.subTabUiType2subTabIndexMap[ESystemSettingHDPanel.InputSetting][ESystemSettingHDInputPanel.Sensitivity] = _AutoSubTabIndex()
    self.subTabIndex2subTabUiTypeMap[ESystemSettingHDPanel.InputSetting][self.subTabUiType2subTabIndexMap[ESystemSettingHDPanel.InputSetting][ESystemSettingHDInputPanel.Sensitivity]] = ESystemSettingHDInputPanel.Sensitivity
    table.insert(self.inputSubTbl, SettingConfig.Loc.HDSettingTab.InputSettingSensitivityTxt)
    table.insert(self.inputSubTblImgList, "PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_Tips_Icon_0116.Common_Tips_Icon_0116'")
    table.insert(self._systemSettingHDPanelUI, UIName2ID.SystemSettingHDInputSensitivityPanel)
    self.uiType2subUIIndexMap[ESystemSettingHDPanel.InputSetting][ESystemSettingHDInputPanel.CCC] = _AutoUIIndex()
    self.subTabUiType2subTabIndexMap[ESystemSettingHDPanel.InputSetting][ESystemSettingHDInputPanel.CCC] = _AutoSubTabIndex()
    self.subTabIndex2subTabUiTypeMap[ESystemSettingHDPanel.InputSetting][self.subTabUiType2subTabIndexMap[ESystemSettingHDPanel.InputSetting][ESystemSettingHDInputPanel.CCC]] = ESystemSettingHDInputPanel.CCC
    table.insert(self.inputSubTbl, SettingConfig.Loc.HDSettingTab.InputSetting3CTxt)
    table.insert(self.inputSubTblImgList, "PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_Tips_Icon_0117.Common_Tips_Icon_0117'")
    table.insert(self._systemSettingHDPanelUI, UIName2ID.SystemSettingHDInputPanel)
    self.uiType2subUIIndexMap[ESystemSettingHDPanel.InputSetting][ESystemSettingHDInputPanel.UI] = _AutoUIIndex()
    self.subTabUiType2subTabIndexMap[ESystemSettingHDPanel.InputSetting][ESystemSettingHDInputPanel.UI] = _AutoSubTabIndex()
    self.subTabIndex2subTabUiTypeMap[ESystemSettingHDPanel.InputSetting][self.subTabUiType2subTabIndexMap[ESystemSettingHDPanel.InputSetting][ESystemSettingHDInputPanel.UI]] = ESystemSettingHDInputPanel.UI
    table.insert(self.inputSubTbl, SettingConfig.Loc.HDSettingTab.InputSettingUITxt)
    table.insert(self.inputSubTblImgList, "PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_Tips_Icon_0112.Common_Tips_Icon_0112'")
    table.insert(self._systemSettingHDPanelUI, UIName2ID.SystemSettingHDInputPanel)
    self.uiType2subUIIndexMap[ESystemSettingHDPanel.InputSetting][ESystemSettingHDInputPanel.Vehicle] = _AutoUIIndex()
    self.subTabUiType2subTabIndexMap[ESystemSettingHDPanel.InputSetting][ESystemSettingHDInputPanel.Vehicle] = _AutoSubTabIndex()
    self.subTabIndex2subTabUiTypeMap[ESystemSettingHDPanel.InputSetting][self.subTabUiType2subTabIndexMap[ESystemSettingHDPanel.InputSetting][ESystemSettingHDInputPanel.Vehicle]] = ESystemSettingHDInputPanel.Vehicle
    table.insert(self.inputSubTbl, SettingConfig.Loc.HDSettingTab.InputSettingVehicleTxt)
    table.insert(self.inputSubTblImgList, "PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_Tips_Icon_0118.Common_Tips_Icon_0118'")
    table.insert(self._systemSettingHDPanelUI, UIName2ID.SystemSettingHDInputPanel)
    if not VersionUtil.IsShipping() then
      self.uiType2subUIIndexMap[ESystemSettingHDPanel.InputSetting][ESystemSettingHDInputPanel.GM] = _AutoUIIndex()
      self.subTabUiType2subTabIndexMap[ESystemSettingHDPanel.InputSetting][ESystemSettingHDInputPanel.GM] = _AutoSubTabIndex()
      self.subTabIndex2subTabUiTypeMap[ESystemSettingHDPanel.InputSetting][self.subTabUiType2subTabIndexMap[ESystemSettingHDPanel.InputSetting][ESystemSettingHDInputPanel.GM]] = ESystemSettingHDInputPanel.GM
      table.insert(self.inputSubTbl, "GM")
      table.insert(self.inputSubTblImgList, "PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_Tips_Icon_0105.Common_Tips_Icon_0105'")
      table.insert(self._systemSettingHDPanelUI, UIName2ID.SystemSettingHDInputPanel)
    end
    self.subTabTbl[_tabIndexCount] = {
      tabTxtList = self.inputSubTbl,
      fCallbackIns = SafeCallBack(self._OnClickSubTab, self),
      defalutIdx = self._defaultSelectedInputTabType,
      imgPathList = self.inputSubTblImgList
    }
  end
  if WidgetUtil.IsGamepadEnable() then
    self.inputSubTbl_Gamepad = {}
    self.inputSubTblImgList_Gamepad = {}
    self.uiType2subUIIndexMap[ESystemSettingHDPanel.InputSetting_Gamepad] = {}
    self.tabIndex2uiTypeMap[_AutoTabIndex()] = ESystemSettingHDPanel.InputSetting_Gamepad
    self.subTabUiType2subTabIndexMap[ESystemSettingHDPanel.InputSetting_Gamepad] = {}
    self.subTabIndex2subTabUiTypeMap[ESystemSettingHDPanel.InputSetting_Gamepad] = {}
    if IsConsole() and IsPS5Family() then
      table.insert(self.tabTxtTbl, SettingConfig.Loc.HDSettingTab.InputSettingTxt_Gamepad_Sony)
    else
      table.insert(self.tabTxtTbl, SettingConfig.Loc.HDSettingTab.InputSettingTxt_Gamepad)
    end
    _subTabIndexCount = 0
    self.uiType2subUIIndexMap[ESystemSettingHDPanel.InputSetting_Gamepad][ESystemSettingHDInputPanel_Gamepad.Sensitivity] = _AutoUIIndex()
    self.subTabUiType2subTabIndexMap[ESystemSettingHDPanel.InputSetting_Gamepad][ESystemSettingHDInputPanel_Gamepad.Sensitivity] = _AutoSubTabIndex()
    self.subTabIndex2subTabUiTypeMap[ESystemSettingHDPanel.InputSetting_Gamepad][ESystemSettingHDInputPanel_Gamepad.Sensitivity] = self.subTabUiType2subTabIndexMap[ESystemSettingHDPanel.InputSetting_Gamepad][ESystemSettingHDInputPanel_Gamepad.Sensitivity]
    if IsConsole() and IsPS5Family() then
      table.insert(self.inputSubTbl_Gamepad, SettingConfig.Loc.HDSettingTab.InputSettingGamepadSensitivityTxt_Sony)
    else
      table.insert(self.inputSubTbl_Gamepad, SettingConfig.Loc.HDSettingTab.InputSettingGamepadSensitivityTxt)
    end
    table.insert(self.inputSubTblImgList_Gamepad, "PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_Tips_Icon_0120.Common_Tips_Icon_0120'")
    table.insert(self._systemSettingHDPanelUI, UIName2ID.SystemSettingHDInputSensitivityPanelGamepad)
    self.uiType2subUIIndexMap[ESystemSettingHDPanel.InputSetting_Gamepad][ESystemSettingHDInputPanel_Gamepad.Control] = _AutoUIIndex()
    self.subTabUiType2subTabIndexMap[ESystemSettingHDPanel.InputSetting_Gamepad][ESystemSettingHDInputPanel_Gamepad.Control] = _AutoSubTabIndex()
    self.subTabIndex2subTabUiTypeMap[ESystemSettingHDPanel.InputSetting_Gamepad][self.subTabUiType2subTabIndexMap[ESystemSettingHDPanel.InputSetting_Gamepad][ESystemSettingHDInputPanel_Gamepad.Control]] = ESystemSettingHDInputPanel_Gamepad.Control
    table.insert(self.inputSubTbl_Gamepad, SettingConfig.Loc.HDSettingTab.InputSettingControlTxt_Gamepad)
    table.insert(self.inputSubTblImgList_Gamepad, "PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_Tips_Icon_0119.Common_Tips_Icon_0119'")
    table.insert(self._systemSettingHDPanelUI, UIName2ID.SystemSettingHDInputControlPanel_Gamepad)
    self.uiType2subUIIndexMap[ESystemSettingHDPanel.InputSetting_Gamepad][ESystemSettingHDInputPanel_Gamepad.CCC] = _AutoUIIndex()
    self.subTabUiType2subTabIndexMap[ESystemSettingHDPanel.InputSetting_Gamepad][ESystemSettingHDInputPanel_Gamepad.CCC] = _AutoSubTabIndex()
    self.subTabIndex2subTabUiTypeMap[ESystemSettingHDPanel.InputSetting_Gamepad][self.subTabUiType2subTabIndexMap[ESystemSettingHDPanel.InputSetting_Gamepad][ESystemSettingHDInputPanel_Gamepad.CCC]] = ESystemSettingHDInputPanel_Gamepad.CCC
    table.insert(self.inputSubTbl_Gamepad, SettingConfig.Loc.HDSettingTab.InputSetting3CTxt)
    table.insert(self.inputSubTblImgList_Gamepad, "PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_Tips_Icon_0117.Common_Tips_Icon_0117'")
    table.insert(self._systemSettingHDPanelUI, UIName2ID.SystemSettingHDInputPanel_Gamepad)
    self.uiType2subUIIndexMap[ESystemSettingHDPanel.InputSetting_Gamepad][ESystemSettingHDInputPanel_Gamepad.Aiming] = _AutoUIIndex()
    self.subTabUiType2subTabIndexMap[ESystemSettingHDPanel.InputSetting_Gamepad][ESystemSettingHDInputPanel_Gamepad.Aiming] = _AutoSubTabIndex()
    self.subTabIndex2subTabUiTypeMap[ESystemSettingHDPanel.InputSetting_Gamepad][self.subTabUiType2subTabIndexMap[ESystemSettingHDPanel.InputSetting_Gamepad][ESystemSettingHDInputPanel_Gamepad.Aiming]] = ESystemSettingHDInputPanel_Gamepad.Aiming
    table.insert(self.inputSubTbl_Gamepad, SettingConfig.Loc.HDSettingTab.InputSettingAimingTxt)
    table.insert(self.inputSubTblImgList_Gamepad, "PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_Tips_Icon_0106.Common_Tips_Icon_0106'")
    table.insert(self._systemSettingHDPanelUI, UIName2ID.SystemSettingHDInputPanel_Gamepad)
    self.uiType2subUIIndexMap[ESystemSettingHDPanel.InputSetting_Gamepad][ESystemSettingHDInputPanel_Gamepad.Vehicle] = _AutoUIIndex()
    self.subTabUiType2subTabIndexMap[ESystemSettingHDPanel.InputSetting_Gamepad][ESystemSettingHDInputPanel_Gamepad.Vehicle] = _AutoSubTabIndex()
    self.subTabIndex2subTabUiTypeMap[ESystemSettingHDPanel.InputSetting_Gamepad][self.subTabUiType2subTabIndexMap[ESystemSettingHDPanel.InputSetting_Gamepad][ESystemSettingHDInputPanel_Gamepad.Vehicle]] = ESystemSettingHDInputPanel_Gamepad.Vehicle
    table.insert(self.inputSubTbl_Gamepad, SettingConfig.Loc.HDSettingTab.InputSettingVehicleTxt)
    table.insert(self.inputSubTblImgList_Gamepad, "PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_Tips_Icon_0118.Common_Tips_Icon_0118'")
    table.insert(self._systemSettingHDPanelUI, UIName2ID.SystemSettingHDInputPanel_Gamepad)
    self.subTabTbl[_tabIndexCount] = {
      tabTxtList = self.inputSubTbl_Gamepad,
      fCallbackIns = SafeCallBack(self._OnClickSubTab, self),
      defalutIdx = self._defaultSelectedInputTabType_Gamepad,
      imgPathList = self.inputSubTblImgList_Gamepad
    }
  end
  self.uiType2subUIIndexMap[ESystemSettingHDPanel.HeroPreference] = _AutoUIIndex()
  self.tabIndex2uiTypeMap[_AutoTabIndex()] = ESystemSettingHDPanel.HeroPreference
  table.insert(self.tabTxtTbl, SettingConfig.Loc.HDSettingTab.HeroPreferenceTxt)
  table.insert(self._systemSettingHDPanelUI, UIName2ID.SystemSettingHDHeroPanel)
  self.uiType2subUIIndexMap[ESystemSettingHDPanel.UISetting] = _AutoUIIndex()
  self.tabIndex2uiTypeMap[_AutoTabIndex()] = ESystemSettingHDPanel.UISetting
  table.insert(self.tabTxtTbl, SettingConfig.Loc.HDSettingTab.UISettingTxt)
  table.insert(self._systemSettingHDPanelUI, UIName2ID.SystemSettingHDUIPanel)
  self.uiType2subUIIndexMap[ESystemSettingHDPanel.VideoSetting] = _AutoUIIndex()
  self.tabIndex2uiTypeMap[_AutoTabIndex()] = ESystemSettingHDPanel.VideoSetting
  table.insert(self.tabTxtTbl, SettingConfig.Loc.HDSettingTab.VideoSettingTxt)
  table.insert(self._systemSettingHDPanelUI, UIName2ID.SystemSettingHDVideoPanel)
  self.uiType2subUIIndexMap[ESystemSettingHDPanel.RadioSetting] = _AutoUIIndex()
  self.tabIndex2uiTypeMap[_AutoTabIndex()] = ESystemSettingHDPanel.RadioSetting
  table.insert(self.tabTxtTbl, SettingConfig.Loc.HDSettingTab.RadioSettingTxt)
  table.insert(self._systemSettingHDPanelUI, UIName2ID.SystemSettingHDRadioPanel)
  if Facade.GameFlowManager:CheckIsInFrontEnd() then
    self.uiType2subUIIndexMap[ESystemSettingHDPanel.PrivacySetting] = _AutoUIIndex()
    self.tabIndex2uiTypeMap[_AutoTabIndex()] = ESystemSettingHDPanel.PrivacySetting
    table.insert(self.tabTxtTbl, SettingConfig.Loc.HDSettingTab.PrivacySettingTxt)
    table.insert(self._systemSettingHDPanelUI, UIName2ID.SystemSettingHDPrivacyPanel)
  end
  if not IsConsole() and PLATFORM_WINDOWS and Module.ExpansionPackCoordinator:IsSupportLitePackage() then
    self.uiType2subUIIndexMap[ESystemSettingHDPanel.DownloadCenter] = _AutoUIIndex()
    self.tabIndex2uiTypeMap[_AutoTabIndex()] = ESystemSettingHDPanel.DownloadCenter
    table.insert(self.tabTxtTbl, SettingConfig.Loc.HDSettingTab.DownloadCenterTxt)
    table.insert(self._systemSettingHDPanelUI, UIName2ID.SystemSettingHDDownloadCenterPanel)
  end
  Module.CommonBar:RegStackUITopBarTitle(self, SettingConfig.Loc.HDSetting.HDSettingTxt)
  local ETopBarStyleFlag = Module.CommonBar.Config.ETopBarStyleFlag
  Module.CommonBar:RegStackUITopBarStyle(self, ETopBarStyleFlag.Title)
  Module.CommonBar:RegStackUITopBarTabGroupRegInfo(self, {
    tabTxtList = self.tabTxtTbl,
    fCallbackIns = SafeCallBack(self._OnClickTab, self),
    defalutIdx = self._defaultSelectedTabType,
    tertiaryTabs = self.subTabTbl
  })
  Facade.UIManager:RegSwitchSubUI(self, self._systemSettingHDPanelUI)
  self._bPendingSwitch = false
  local defaultTab = Module.SystemSetting.Field:GetHDDefaultTab()
  loginfo("SystemSettingHDMainView:_BindSwitchSubUI() " .. tostring(defaultTab))
  if defaultTab then
    Module.SystemSetting.Field:SetCurrentTabTypeHD(defaultTab)
    Module.SystemSetting.Field:SetHDDefaultTab(nil)
  else
    Module.SystemSetting.Field:SetCurrentTabTypeHD(self._defaultSelectedTabType)
  end
end

-- Original source @SystemSettingHDMainView.lua, lines 363-373.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDMainView][string:ShouldShowKMInputSettings]
SystemSettingHDMainView.ShouldShowKMInputSettings = function(self)
  if IsConsole() then
    local localCtrl = UGameplayStatics.GetPlayerController(GetWorld(), 0)
    if localCtrl then
      local bShould = localCtrl:IsAllowedUsingKM()
      return bShould
    end
  end
  return true
end

-- Original source @SystemSettingHDMainView.lua, lines 375-384.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDMainView][string:OnOpen]
SystemSettingHDMainView.OnOpen = function(self)
  Module.SystemSetting.Field:SetRootPanel(self._wtRootMain)
  Module.SystemSetting.Field:SetIsInBHDSetting(false)
  Module.SystemSetting.Field:SetLIUIRoot(self._wtCanvasPanel)
  self:_BindSwitchSubUI()
end

-- Original source @SystemSettingHDMainView.lua, lines 390-396.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDMainView][string:OnShowBegin]
SystemSettingHDMainView.OnShowBegin = function(self)
  Module.SystemSetting.Config.Event.evtSettingMainShowBeginHD:Invoke()
  WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.Default, self)
end

-- Original source @SystemSettingHDMainView.lua, lines 398-418.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDMainView][string:OnShow]
SystemSettingHDMainView.OnShow = function(self)
  UDFMGameGPM.BeginExtTag("EXCLUDE_SystemSettingHDMainView")
  UDFMGameGPM.BeginExclude()
  local baseHud = ABaseHUD.GetHUD(GetWorld(), 0)
  if baseHud and baseHud:IsUseNewHudFramework() then
    baseHud:AddHudOrState("GHS_EscPanel", nil, false)
  else
    local hudStateManager = UE.HUDStateManager.Get(GetWorld())
    if hudStateManager then
      hudStateManager:AddState(UE.GameHUDSate.GHS_EscPanel, true)
    end
  end
  Module.SystemSetting.Field:SetCurrentHero(nil)
  self:_SetCloudSettingCommand(_cloudSettingCommand.Init)
  local DFHDKeySettingMgr = UDFHDKeySettingManager.Get(GetGameInstance())
  if isvalid(DFHDKeySettingMgr) then
    DFHDKeySettingMgr:OnEnterSettingPanel()
  end
end

-- Original source @SystemSettingHDMainView.lua, lines 420-425.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDMainView][string:OnHideBegin]
SystemSettingHDMainView.OnHideBegin = function(self)
  WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
  Module.SystemSetting.Field:SetCurrentHero(nil)
end

-- Original source @SystemSettingHDMainView.lua, lines 427-429.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDMainView][string:OnActivate]
SystemSettingHDMainView.OnActivate = function(self)
  Facade.UIManager:RegSwitchSubUI(self, self._systemSettingHDPanelUI)
end

-- Original source @SystemSettingHDMainView.lua, lines 431-433.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDMainView][string:OnDeactivate]
SystemSettingHDMainView.OnDeactivate = function(self)
  Facade.UIManager:UnRegSwitchSubUI(self)
end

-- Original source @SystemSettingHDMainView.lua, lines 435-463.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDMainView][string:OnHide]
SystemSettingHDMainView.OnHide = function(self)
  local DFHDKeySettingMgr = UDFHDKeySettingManager.Get(GetGameInstance())
  if isvalid(DFHDKeySettingMgr) then
    DFHDKeySettingMgr:OnLeaveSettingPanel()
  end
  SettingRegLogicHD.FlushPendingSaveObjs()
  UDFMGameGPM.EndExtTag("EXCLUDE_SystemSettingHDMainView")
  UDFMGameGPM.EndExclude()
  local baseHud = ABaseHUD.GetHUD(GetWorld(), 0)
  if baseHud and baseHud:IsUseNewHudFramework() then
    baseHud:RemoveHudOrState("GHS_EscPanel", false, false)
  else
    local hudStateManager = UE.HUDStateManager.Get(GetWorld())
    if hudStateManager then
      hudStateManager:RemoveState(UE.GameHUDSate.GHS_EscPanel, true)
    end
  end
  Module.SystemSetting:ClientAddTgLog_HDSetting()
  Module.SystemSetting.Config.Event.evtSettingMainHideHD:Invoke()
  Module.SystemSetting.Field:SetCurrentTabTypeHD(self._defaultSelectedTabType)
  self:_SetCloudSettingCommand(_cloudSettingCommand.Uninit)
  self._curSelectedSubTabType = nil
  self._curSelectedTabType = nil
  ClientGameSettingHD:NotifyCloseSystemSetting()
end

-- Original source @SystemSettingHDMainView.lua, lines 465-474.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDMainView][string:OnClose]
SystemSettingHDMainView.OnClose = function(self)
  CommonSettingLogicHD.RemoveDesc()
  SettingRegLogicHD.FlushPendingSaveObjs()
  Facade.UIManager:UnRegSwitchSubUI(self)
  Module.SystemSetting.Config.Event.evtSettingMainHideHD:Invoke()
  Facade.UIManager:RemoveAllSubUI(self)
  Module.SystemSetting.Field:ClearMainViewBelongings()
  Module.SystemSetting.Field:SetLIUIRoot(nil)
end

-- Original source @SystemSettingHDMainView.lua, lines 476-479.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDMainView][string:_OnResetAll]
SystemSettingHDMainView.OnResetAll = function(self)
  SettingLogicHD.ResetCurrentSettings()
end

-- Original source @SystemSettingHDMainView.lua, lines 481-528.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDMainView][string:_DoSwitchPanel]
SystemSettingHDMainView.DoSwitchPanel = function(self)
  if self._bPendingSwitch then
    return
  end
  if self.curPanelUIIns and self.curPanelUIIns.OnMainViewSwitchLeave then
    self.curPanelUIIns:OnMainViewSwitchLeave()
  end
  Module.SystemSetting.Field:SetCurrentTabTypeHD(self._curSelectedTabType)
  Module.SystemSetting.Field:SetCurrentSubTabTypeHD(self._curSelectedSubTabType)
  local uiIndex = self.uiType2subUIIndexMap[self._curSelectedTabType]
  if type(uiIndex) == "table" then
    uiIndex = uiIndex[self._curSelectedSubTabType]
  end
  local subWeakUIIns, instanceID = Facade.UIManager:SwitchSubUIByIndex(self, uiIndex, self._wtRootMain)
  local subUIIns = getfromweak(subWeakUIIns)
  if isvalid(subUIIns) then
    self.curPanelUIIns = subUIIns
    if subUIIns._NotifySubTabType then
      subUIIns:_NotifySubTabType(self, self._curSelectedSubTabType)
    end
    if subUIIns.OnMainViewSwitchEnter then
      subUIIns:OnMainViewSwitchEnter()
    end
  else
    logerror("_DoSwitchPanel(), subUIIns is nil! self._curSelectedTabType", self._curSelectedTabType, "self._curSelectedSubTabType", self._curSelectedSubTabType)
  end
  local HeroDesc = Module.SystemSetting.Field:GetHeroDesc()
  if HeroDesc then
    Facade.UIManager:CloseUIByHandle(HeroDesc._HeroListWidgetHandle)
  end
  if self._curSelectedTabType == ESystemSettingHDPanel.DownloadCenter then
    LogAnalysisTool.SignButtonClicked(ButtonIdEnum.SystemDownloadCenter)
  end
end

-- Original source @SystemSettingHDMainView.lua, lines 530-540.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDMainView][string:_OnClickSubTab]
SystemSettingHDMainView.OnClickSubTab = function(self, subTabIndex, lastSubTabIndex)
  loginfo("[george] _OnClickSubTab( " .. subTabIndex .. " )")
  if not (self._curSelectedTabType and self.subTabIndex2subTabUiTypeMap[self._curSelectedTabType]) or self._curSelectedSubTabType == self.subTabIndex2subTabUiTypeMap[self._curSelectedTabType][subTabIndex] then
  else
    self._curSelectedSubTabType = self.subTabIndex2subTabUiTypeMap[self._curSelectedTabType][subTabIndex]
    self:_DoSwitchPanel()
  end
end

-- Original source @SystemSettingHDMainView.lua, lines 542-586.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDMainView][string:_OnClickTab]
SystemSettingHDMainView.OnClickTab = function(self, tabIndex)
  loginfo("[george] _OnClickTab( " .. tabIndex .. " )")
  local lastSelectedTabType = self._curSelectedTabType
  if self._curSelectedTabType == self.tabIndex2uiTypeMap[tabIndex] then
  else
    self._curSelectedSubTabType = nil
    self._curSelectedTabType = self.tabIndex2uiTypeMap[tabIndex]
    
    local function SwitchPanel(bForceSwitch)
      if type(self.uiType2subUIIndexMap[self._curSelectedTabType]) == "table" and not bForceSwitch then
      else
        self:_DoSwitchPanel()
      end
      Module.Guide:SendMsg(EGuideMsgSig.SystemSettingMainSwitchTab, tabIndex, lastSelectedTabType)
    end
    
    local function OnCancel()
      local bForceSwitch = self._bPendingSwitch
      self._bPendingSwitch = false
      CommonSettingLogicHD.ClearPendingSettings()
      SettingRegLogicHD.FlushPendingSaveObjs()
      SwitchPanel(bForceSwitch)
    end
    
    if CommonSettingLogicHD.AnyPendingSetting() and lastSelectedTabType == ESystemSettingHDPanel.VideoSetting then
      local function OnConfirm()
        local bForceSwitch = self._bPendingSwitch
        
        self._bPendingSwitch = false
        VideoSettingLogicHD.StartConfirmDisplayModes()
        VideoSettingLogicHD.ApplyPendingSettings()
        VideoSettingLogicHD.EndConfirmDisplayModes()
        SwitchPanel(bForceSwitch)
      end
      
      self._bPendingSwitch = true
      VideoSettingLogicHD.ConfirmVideoSettingsBeforeLeave(OnConfirm, OnCancel, self)
    else
      OnCancel()
    end
  end
end

-- Original source @SystemSettingHDMainView.lua, lines 588-591.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDMainView][string:_OnClickBtnCredit]
SystemSettingHDMainView.OnClickBtnCredit = function(self)
  local H5Url = "https://gamecredit.qq.com/static/index.htm#/"
  SystemUtil.OpenWeb(H5Url)
end

-- Original source @SystemSettingHDMainView.lua, lines 593-611.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDMainView][string:_OnUploadStateChanged]
SystemSettingHDMainView.OnUploadStateChanged = function(self, state)
  if state == "start" then
    self:_SetCloudSettingState(_cloudSaveState.Uploading)
    self._uploadCount = self._uploadCount + 1
    loginfo("Start _uploadCount", self._uploadCount)
  elseif state == "success" then
    self._uploadCount = self._uploadCount - 1
    if self._uploadCount == 0 then
      self:_SetCloudSettingState(_cloudSaveState.UploadSuccess)
    end
    loginfo("Success _uploadCount", self._uploadCount)
  elseif state == "fail" then
    self._uploadCount = 0
    self:_SetCloudSettingState(_cloudSaveState.UploadFail)
    loginfo("Fail _uploadCount", self._uploadCount)
  end
end

-- Original source @SystemSettingHDMainView.lua, lines 613-618.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDMainView][string:_OnKeySettingChanged]
SystemSettingHDMainView.OnKeySettingChanged = function(self)
  if WidgetUtil.GetCurrentInputType() == EGPInputType.MouseAndKeyboard then
    self._keySettingChanged = true
    self:_SetCloudSettingCommand(_cloudSettingCommand.ChangeSetting)
  end
end

-- Original source @SystemSettingHDMainView.lua, lines 620-623.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDMainView][string:_OnGamepadKeySettingChanged]
SystemSettingHDMainView.OnGamepadKeySettingChanged = function(self)
  self._gamepadKeySettingChanged = true
  self:_SetCloudSettingCommand(_cloudSettingCommand.ChangeSetting)
end

-- Original source @SystemSettingHDMainView.lua, lines 625-646.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDMainView][string:_OnModifiedSetting]
SystemSettingHDMainView.OnModifiedSetting = function(self, id, value)
  if table.contains(Module.SystemSetting.Config.SimpleCloudSettingIDs, id) then
    if not self._commonSettingChanged then
      self._commonSettingChanged = {
        CloudIds = {},
        CrosshairIds = {}
      }
    end
    self._commonSettingChanged.CloudIds[id] = true
    self:_SetCloudSettingCommand(_cloudSettingCommand.ChangeSetting)
  end
  if table.contains(Module.SystemSetting.Config.CrossHairCloudSettingIDs, id) then
    if not self._commonSettingChanged then
      self._commonSettingChanged = {
        CloudIds = {},
        CrosshairIds = {}
      }
    end
    self._commonSettingChanged.CrosshairIds[id] = true
    self:_SetCloudSettingCommand(_cloudSettingCommand.ChangeSetting)
  end
end

-- Original source @SystemSettingHDMainView.lua, lines 648-651.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDMainView][string:_OnModifiedADSSetting]
SystemSettingHDMainView.OnModifiedADSSetting = function(self)
  self._ADSSettingChanged = true
  self:_SetCloudSettingCommand(_cloudSettingCommand.ChangeSetting)
end

-- Original source @SystemSettingHDMainView.lua, lines 653-656.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDMainView][string:_OnModifiedMDVSetting]
SystemSettingHDMainView.OnModifiedMDVSetting = function(self)
  self._MDVSettingChanged = true
  self:_SetCloudSettingCommand(_cloudSettingCommand.ChangeSetting)
end

-- Original source @SystemSettingHDMainView.lua, lines 658-661.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDMainView][string:_OnModifiedRouletteSetting]
SystemSettingHDMainView.OnModifiedRouletteSetting = function(self)
  self._rouletteChanged = true
  self:_SetCloudSettingCommand(_cloudSettingCommand.ChangeSetting)
end

-- Original source @SystemSettingHDMainView.lua, lines 663-742.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDMainView][string:_SetCloudSettingCommand]
SystemSettingHDMainView.SetCloudSettingCommand = function(self, command)
  loginfo("_SetCloudSettingCommand", command)
  local fSaveFunc

  function fSaveFunc()
    if self._uploadCount and self._uploadCount > 0 then
      Timer.DelayCall(0.2, fSaveFunc, self)
    else
      loginfo("_SetCloudSettingCommand fSaveFunc")
      self._saveDelayHandle = nil
      self._uploadCount = 0
      local changedIds
      if self._commonSettingChanged then
        changedIds = {
          CloudIds = table.keys(self._commonSettingChanged.CloudIds),
          CrosshairIds = table.keys(self._commonSettingChanged.CrosshairIds)
        }
      end
      CloudSettingLogicHD.CheckAndSendSetting(changedIds, self._keySettingChanged, self._gamepadKeySettingChanged, self._ADSSettingChanged, self._MDVSettingChanged, self._rouletteChanged)
      self._commonSettingChanged = nil
      self._keySettingChanged = false
      self._gamepadKeySettingChanged = false
      self._ADSSettingChanged = false
      self._MDVSettingChanged = false
      self._rouletteChanged = false
    end
  end

  if command == _cloudSettingCommand.Init then
    self:AddLuaEvent(Module.SystemSetting.Config.Event.evtCloudSettingUploadStateChanged, self._OnUploadStateChanged, self)
    self:AddLuaEvent(Module.SystemSetting.Config.Event.evtCloudSettingKeySettingChanged, self._OnKeySettingChanged, self)
    self:AddLuaEvent(Module.SystemSetting.Config.Event.evtCloudSettingGamepadKeySettingChanged, self._OnGamepadKeySettingChanged, self)
    self:AddLuaEvent(Module.SystemSetting.Config.Event.evtSettingValueChangedHD, self._OnModifiedSetting, self)
    self:AddLuaEvent(Module.SystemSetting.Config.Event.evtADSSettingValueChangedHD, self._OnModifiedADSSetting, self)
    self:AddLuaEvent(Module.SystemSetting.Config.Event.evtMDVSettingValueChangedHD, self._OnModifiedMDVSetting, self)
    self:AddLuaEvent(Module.SystemSetting.Config.Event.evtRouletteSettingValueChangedHD, self._OnModifiedRouletteSetting, self)
    self:_SetCloudSettingState(_cloudSaveState.None)
    self._cloudSavePendingCommand = nil
    self._uploadCount = 0
    Module.SystemSetting.Field:SetCloudSettingAutoUploadJustClosed(false)
    local config = Server.SDKInfoServer:GetPlayerNameConf()
    if config == nil then
      NameValidationLogic.ReqAccountUnicodeConf()
    end
  elseif command == _cloudSettingCommand.ChangeSetting then
    if self._lastCloudSettingState == _cloudSaveState.Uploading then
      self._cloudSavePendingCommand = _cloudSettingCommand.ChangeSetting
      loginfo("_SetCloudSettingCommand PendingCommand", _cloudSettingCommand.ChangeSetting)
    else
      self._cloudSavePendingCommand = nil
      Timer.CancelDelay(self._saveDelayHandle)
      loginfo("_SetCloudSettingCommand DelaySave")
      if CloudSettingLogicHD.IsLocal(CloudSettingLogicHD.GetAppliedCloudSettingIndex()) then
        self._saveDelayHandle = Timer.DelayCall(0.2, fSaveFunc, self)
      else
        self._saveDelayHandle = Timer.DelayCall(cloudSettingUploadStateDisplayDelayTime, fSaveFunc, self)
      end
    end
  elseif command == _cloudSettingCommand.Uninit then
    self:RemoveLuaEvent(Module.SystemSetting.Config.Event.evtCloudSettingUploadStateChanged, self)
    self:RemoveLuaEvent(Module.SystemSetting.Config.Event.evtCloudSettingKeySettingChanged, self)
    self:RemoveLuaEvent(Module.SystemSetting.Config.Event.evtSettingValueChangedHD, self)
    self:RemoveLuaEvent(Module.SystemSetting.Config.Event.evtADSSettingValueChangedHD, self)
    self:RemoveLuaEvent(Module.SystemSetting.Config.Event.evtMDVSettingValueChangedHD, self)
    self:RemoveLuaEvent(Module.SystemSetting.Config.Event.evtRouletteSettingValueChangedHD, self)
    self:_SetCloudSettingState(_cloudSaveState.None)
    self._cloudSavePendingCommand = nil
    if self._saveDelayHandle then
      Timer.CancelDelay(self._saveDelayHandle)
      self._saveDelayHandle = nil
      fSaveFunc()
    else
      CloudSettingLogicHD.CheckAndSendSetting({
        CloudIds = Module.SystemSetting.Config.SimpleCloudSettingIDs,
        CrosshairIds = Module.SystemSetting.Config.CrossHairCloudSettingIDs
      }, true, true, true, true)
    end
  end
end

-- Original source @SystemSettingHDMainView.lua, lines 744-820.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDMainView][string:_SetCloudSettingState]
SystemSettingHDMainView.SetCloudSettingState = function(self, state)
  loginfo("_SetCloudSettingState", state)

  local function fHideFunc()
    loginfo("_SetCloudSettingState fHideFunc", _cloudSaveState.Uploading)
    if self._lastCloudSettingState ~= _cloudSaveState.Uploading then
      self._wtCloudSettingState:Collapsed()
      self._hideDelayHandle = nil
      self._lastCloudSettingState = _cloudSaveState.None
      self._cloudSaveResult = nil
    end
  end

  local bUploadHasResult = false
  if _cloudSaveState.None == state then
    Timer.CancelDelay(self._hideDelayHandle)
    fHideFunc()
  elseif _cloudSaveState.Uploading == state then
    if self._lastCloudSettingState ~= _cloudSaveState.Uploading then
      self._wtCloudSettingStateText:SetText(Module.SystemSetting.Config.Loc.HDSetting.CloudSettingTxt.Uploading)
      self._wtUploadStateSwitcher:SetActiveWidgetIndex(0)
      self._wtCloudSettingState:SelfHitTestInvisible()
      self._lastCloudSettingState = _cloudSaveState.Uploading
      self._holdingUploadingHandle = Timer.DelayCall(cloudSettingUploadStateAutoDisappearTime, function()
        loginfo("_SetCloudSettingState holdingUploading _cloudSaveResult=", self._cloudSaveResult)
        self._holdingUploadingHandle = nil
        if self._cloudSaveResult then
          self:_SetCloudSettingState(self._cloudSaveResult)
        end
      end, self)
    end
  elseif _cloudSaveState.UploadSuccess == state then
    if self._lastCloudSettingState == _cloudSaveState.Uploading then
      if self._holdingUploadingHandle then
        self._cloudSaveResult = _cloudSaveState.UploadSuccess
        loginfo("_SetCloudSettingState store _cloudSaveResult", self._cloudSaveResult)
      else
        loginfo("_SetCloudSettingState show success")
        self._wtCloudSettingStateText:SetText(Module.SystemSetting.Config.Loc.HDSetting.CloudSettingTxt.UploadSuccess)
        self._wtUploadStateSwitcher:SetActiveWidgetIndex(1)
        self._cloudSaveResult = nil
        self._lastCloudSettingState = state
        Timer.CancelDelay(self._hideDelayHandle)
        self._hideDelayHandle = Timer.DelayCall(cloudSettingUploadStateAutoDisappearTime, fHideFunc, self)
        bUploadHasResult = true
      end
    end
  elseif _cloudSaveState.UploadFail == state and self._lastCloudSettingState == _cloudSaveState.Uploading then
    if self._holdingUploadingHandle then
      self._cloudSaveResult = _cloudSaveState.UploadFail
      loginfo("_SetCloudSettingState store _cloudSaveResult", self._cloudSaveResult)
    else
      loginfo("_SetCloudSettingState show fail")
      self._wtCloudSettingStateText:SetText(Module.SystemSetting.Config.Loc.HDSetting.CloudSettingTxt.UploadFail)
      self._wtUploadStateSwitcher:SetActiveWidgetIndex(2)
      self._cloudSaveResult = nil
      self._lastCloudSettingState = state
      Timer.CancelDelay(self._hideDelayHandle)
      self._hideDelayHandle = Timer.DelayCall(cloudSettingUploadStateAutoDisappearTime, fHideFunc, self)
      bUploadHasResult = true
    end
  end
  if bUploadHasResult and self._cloudSavePendingCommand then
    loginfo("_SetCloudSettingState exe pending cmd", self._cloudSavePendingCommand)
    self:_SetCloudSettingCommand(self._cloudSavePendingCommand)
  end
end

return SystemSettingHDMainView
