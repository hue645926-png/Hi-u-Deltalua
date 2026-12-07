-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.SystemSettingSensitityPanel
-- Debug sources: @SystemSettingSensitityPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingSensitityPanel = {}

-- Original source @SystemSettingSensitityPanel.lua, lines 29-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSensitityPanel][string:Ctor]
SystemSettingSensitityPanel.Ctor = function(self)
  self._clientSensitivitySetting = ClientSensitivitySetting.Get(GetWorld())
  self._bIsGyro = false
  self._ItemNormalCount = table.nums(self._clientSensitivitySetting.NormalSetting.SensitivitySetting.RotationSensitivityArray_Custom) + 1
  self._ItemFireCount = table.nums(self._clientSensitivitySetting.FireSetting.SensitivitySetting.RotationSensitivityArray_Custom) + 1
  self._SensitityValue = self:_GetSliderValueFromConfig()
  self._GlobalNormalSensitivity = self._clientSensitivitySetting.NormalSetting.SensitivitySetting
  self._GlobalFireSensitivity = self._clientSensitivitySetting.FireSetting.SensitivitySetting
  self._GlobalGyroNormalSensitivity = self._clientSensitivitySetting.NormalSetting.GyroSensitivitySetting
  self._GlobalGyroFireSensitivity = self._clientSensitivitySetting.FireSetting.GyroSensitivitySetting
  self._GlobalSensitivityList = {}
  self._GlobalSensitityValues = self:_GetGlobalSliderValue()
  self:_BindBtnEvent()
  self:_InitData()
  self:_Init()
  self._panelType = EPanelType.SensitityType
  self.onClickBtn = nil
  self._wtScrollBox = self:Wnd("ScrollBox_206", UIWidgetBase)
  self._index = 0
end

-- Original source @SystemSettingSensitityPanel.lua, lines 54-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSensitityPanel][string:_InitData]
SystemSettingSensitityPanel.InitData = function(self)
  self._globalUIinsList = {}
  self._normalUIinsList = {}
  self._fireUIinsList = {}
  self._lastSensitityLevel = nil
  self._sliderMinValue = 1.0
  self._sliderStepSize = 1.0
  self._sliderMaxValue = {
    [ESensitivityMode.FixedSpeed] = {},
    [ESensitivityMode.SpeedAcc] = {}
  }
  self._shouldSave = false
end

-- Original source @SystemSettingSensitityPanel.lua, lines 76-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSensitityPanel][string:_Init]
SystemSettingSensitityPanel.Init = function(self)
  local normalSetting = self._clientSensitivitySetting.NormalSetting
  local fireSetting = self._clientSensitivitySetting.FireSetting
  self._sliderMaxValue[ESensitivityMode.FixedSpeed] = {
    [ESliderType.NormailAcc] = normalSetting.SpeedAccSensitivitySetting.SpeedAccParamDivideSetting.FactorDivideNumber,
    [ESliderType.FireAcc] = fireSetting.SpeedAccSensitivitySetting.SpeedAccParamDivideSetting.FactorDivideNumber,
    [ESliderType.NormalSensitity] = normalSetting.FixedSpeedSensitivitySetting.SensitivityDivideSetting.FactorDivideNumber,
    [ESliderType.FireSensitity] = normalSetting.FixedSpeedSensitivitySetting.SensitivityDivideSetting.FactorDivideNumber
  }
  self._sliderMaxValue[ESensitivityMode.SpeedAcc] = {
    [ESliderType.NormailAcc] = normalSetting.SpeedAccSensitivitySetting.SpeedAccParamDivideSetting.FactorDivideNumber,
    [ESliderType.FireAcc] = fireSetting.SpeedAccSensitivitySetting.SpeedAccParamDivideSetting.FactorDivideNumber,
    [ESliderType.NormalSensitity] = fireSetting.FixedSpeedSensitivitySetting.SensitivityDivideSetting.FactorDivideNumber,
    [ESliderType.FireSensitity] = fireSetting.FixedSpeedSensitivitySetting.SensitivityDivideSetting.FactorDivideNumber
  }
end

-- Original source @SystemSettingSensitityPanel.lua, lines 96-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSensitityPanel][string:OnOpen]
SystemSettingSensitityPanel.OnOpen = function(self)
  self:_InitAccSliders()
  self:AddLuaEvent(Module.SystemSetting.Config.Event.evtSliderValueChange, self._OnSensitityValueChange, self)
  self:AddLuaEvent(Server.SystemSettingServer.Events.evtRecvSearchShareSensitity, self._UpdateSensitityPanel, self)
  self:AddLuaEvent(Module.SystemSetting.Config.Event.evtSensitityValueChange, self._SetShouldSave, self)
  self:AddLuaEvent(Module.SystemSetting.Config.Event.evtGlobalSensitivitySliderValueChange, self._OnGlobalSliderSensitityValueChange, self)
  self:_UpdateSensitityModeBtnView(self._clientSensitivitySetting.RotationSensitivityMode)
end

-- Original source @SystemSettingSensitityPanel.lua, lines 112-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSensitityPanel][string:OnShowBegin]
SystemSettingSensitityPanel.OnShowBegin = function(self)
  self:_GroupClick(self._index)
  self._wtNormalScrollBox:RefreshAllItems()
  self._wtFireScrollBox:RefreshAllItems()
  if not self._timerHandle then
    self._timerHandle = Timer:NewIns(1, 0)
    self._timerHandle:AddListener(self._AutoSaveSensitity, self)
    self._timerHandle:Start()
  end
end

-- Original source @SystemSettingSensitityPanel.lua, lines 124-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSensitityPanel][string:OnHide]
SystemSettingSensitityPanel.OnHide = function(self)
  if self._timerHandle then
    self._timerHandle:Release()
    self._timerHandle = nil
  end
end

-- Original source @SystemSettingSensitityPanel.lua, lines 131-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSensitityPanel][string:_SetShouldSave]
SystemSettingSensitityPanel.SetShouldSave = function(self)
  self._shouldSave = true
end

-- Original source @SystemSettingSensitityPanel.lua, lines 135-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSensitityPanel][string:_AutoSaveSensitity]
SystemSettingSensitityPanel.AutoSaveSensitity = function(self)
  if self._shouldSave then
    Server.SystemSettingServer:AutoSaveSensityInfo()
    self._shouldSave = false
  end
end

-- Original source @SystemSettingSensitityPanel.lua, lines 142-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSensitityPanel][string:_BindBtnEvent]
SystemSettingSensitityPanel.BindBtnEvent = function(self)
  self._wtBtnFixedSpeed = self:Wnd("FixedSpeed", UIWidgetBase)
  self._wtBtnSpeedAcc = self:Wnd("SpeedAcc", UIWidgetBase)
  self._wtBtnFixedSpeed:Wnd("Button_231", UIButton):Event("OnClicked", self._OnSensitityModeClick, self, ESensitivityMode.FixedSpeed)
  self._wtBtnSpeedAcc:Wnd("Button_231", UIButton):Event("OnClicked", self._OnSensitityModeClick, self, ESensitivityMode.SpeedAcc)
  self._wtTurnSettingPanel1 = self:Wnd("WBP_SetUp_BtnListTitle", UIWidgetBase)
  self._wtTurnSettingPanel2 = self:Wnd("CanvasPanel_171", UIWidgetBase)
  self._wtTurnUpSliderPanel = self:Wnd("CanvasPanel_1", UIWidgetBase)
  self._wtAccSliderNormal = self:Wnd("AccSlider_Normal", SettingSlider)
  self._wtAccSliderFire = self:Wnd("AccSlider_Fire", SettingSlider)
  self._wtGlobalScrollBox = UIUtil.WndScrollGridBox(self, "DFScrollGridBox_Full", self.OnGetGlobalItemCount, self.OnPrecessGlobalItemWidget)
  self._wtNormalScrollBox = UIUtil.WndScrollGridBox(self, "DFScrollGridBox_Normal", self.OnGetNormalItemCount, self.OnPrecessNormalItemWidget)
  self._wtFireScrollBox = UIUtil.WndScrollGridBox(self, "DFScrollGridBox_Fire", self.OnGetFireItemCount, self.OnPrecessFireItemWidget)
  self._wtModuleTxt = self:Wnd("WBP_SetUp_BtnListTitle", UIWidgetBase):Wnd("wtDFTextBlockTitle", UITextBlock)
  self._wtSensitityTxt = self:Wnd("WBP_SetUp_BtnListTitle_1", UIWidgetBase):Wnd("wtDFTextBlockTitle", UITextBlock)
  self._wtGroupTab = self:Wnd("wtGroupBox", UIWidgetBase)
  self._wtGroupTab:Event("OnTabIndexChanged", self._GroupClick, self)
end

-- Original source @SystemSettingSensitityPanel.lua, lines 171-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSensitityPanel][string:_GroupClick]
SystemSettingSensitityPanel.GroupClick = function(self, index)
  self._index = index
  self._SensitityValue = self:_GetSliderValueFromConfig()
  if index == 0 then
    self:_SensityCheckChange()
    self:_UpdateGLobalSliderValue()
    self._bIsGyro = false
  else
    self:_GroyCheckChange()
    self:_UpdateGyroGLobalSliderValue()
    self._bIsGyro = true
  end
  self:PlayAnimation(self.WBP_SetUp_Sensitivity_in, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
end

-- Original source @SystemSettingSensitityPanel.lua, lines 187-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSensitityPanel][string:_OnInstructionsPanelClick]
SystemSettingSensitityPanel.OnInstructionsPanelClick = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.SystemSettingProgramManage, nil, nil, Module.SystemSetting.Config.ESystemSettingPanel.SensititySetting)
end

-- Original source @SystemSettingSensitityPanel.lua, lines 191-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSensitityPanel][string:_SensityCheckChange]
SystemSettingSensitityPanel.SensityCheckChange = function(self)
  self._panelType = EPanelType.SensitityType
  self:_UpdateSliderValueWithConfig()
  self._wtModuleTxt:SetText(Module.SystemSetting.Config.Loc.TurnModuleTxt)
  self._wtSensitityTxt:SetText(Module.SystemSetting.Config.Loc.GlobalSensitityTxt)
  self._wtScrollBox:ScrollToStart()
  self._wtScrollBox:EndInertialscrolling()
  self._wtTurnUpSliderPanel:Visible()
  self._wtTurnSettingPanel1:Visible()
  self._wtTurnSettingPanel2:Visible()
  self:_UpdateSensitityModeBtnView(self._clientSensitivitySetting.RotationSensitivityMode)
end

-- Original source @SystemSettingSensitityPanel.lua, lines 206-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSensitityPanel][string:_GroyCheckChange]
SystemSettingSensitityPanel.GroyCheckChange = function(self)
  self._panelType = EPanelType.GroyType
  self:_UpdateGroySliderValueWithConfig()
  self._wtModuleTxt:SetText(Module.SystemSetting.Config.Loc.GroySettingTxt)
  self._wtSensitityTxt:SetText(Module.SystemSetting.Config.Loc.GroySensitityTxt)
  self._wtScrollBox:ScrollToStart()
  self._wtScrollBox:EndInertialscrolling()
  self._wtTurnUpSliderPanel:Collapsed()
  self._wtTurnSettingPanel1:Collapsed()
  self._wtTurnSettingPanel2:Collapsed()
end

-- Original source @SystemSettingSensitityPanel.lua, lines 220-222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSensitityPanel][string:Reset]
SystemSettingSensitityPanel.Reset = function(self)
end

-- Original source @SystemSettingSensitityPanel.lua, lines 226-237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSensitityPanel][string:_GetGlobalSliderValue]
SystemSettingSensitityPanel.GetGlobalSliderValue = function(self)
  local tab_SliderValue = {}
  table.insert(tab_SliderValue, {
    val = math.ceil(self._GlobalNormalSensitivity.CustomSensitivityFactor * 100 - 0.5),
    min = 1,
    max = 300,
    addNum = 1,
    magnifyRate = 1
  })
  table.insert(tab_SliderValue, {
    val = self._GlobalNormalSensitivity.CustomZoomratedMDVFactor:Num() > 0 and math.ceil(self._GlobalNormalSensitivity.CustomZoomratedMDVFactor:Get(0) * 100 - 0.5) or 133,
    min = 0,
    max = 1000,
    addNum = 1,
    magnifyRate = 100,
    descrStr = "BaseMDVtips"
  })
  table.insert(tab_SliderValue, {
    val = math.ceil(self._GlobalNormalSensitivity.CustomVerticalSensitivityFactor * 100 - 0.5),
    min = 1,
    max = 300,
    addNum = 1,
    magnifyRate = 1
  })
  table.insert(tab_SliderValue, {
    val = math.ceil(self._GlobalNormalSensitivity.CustomHorizontalSensitivityFactor * 100 - 0.5),
    min = 1,
    max = 300,
    addNum = 1,
    magnifyRate = 1
  })
  table.insert(tab_SliderValue, {
    val = math.ceil(self._GlobalFireSensitivity.CustomSensitivityFactor * 100 - 0.5),
    min = 1,
    max = 300,
    addNum = 1,
    magnifyRate = 1
  })
  table.insert(tab_SliderValue, {
    val = 0 < self._GlobalFireSensitivity.CustomZoomratedMDVFactor:Num() and math.ceil(self._GlobalFireSensitivity.CustomZoomratedMDVFactor:Get(0) * 100 - 0.5) or 133,
    min = 0,
    max = 1000,
    addNum = 1,
    magnifyRate = 100,
    descrStr = "BasefireMDVtips"
  })
  table.insert(tab_SliderValue, {
    val = math.ceil(self._GlobalFireSensitivity.CustomVerticalSensitivityFactor * 100 - 0.5),
    min = 1,
    max = 300,
    addNum = 1,
    magnifyRate = 1
  })
  table.insert(tab_SliderValue, {
    val = math.ceil(self._GlobalFireSensitivity.CustomHorizontalSensitivityFactor * 100 - 0.5),
    min = 1,
    max = 300,
    addNum = 1,
    magnifyRate = 1
  })
  return tab_SliderValue
end

-- Original source @SystemSettingSensitityPanel.lua, lines 239-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSensitityPanel][string:OnGetGlobalItemCount]
SystemSettingSensitityPanel.OnGetGlobalItemCount = function(self)
  return #self._GlobalSensitityValues
end

-- Original source @SystemSettingSensitityPanel.lua, lines 245-264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSensitityPanel][string:OnPrecessGlobalItemWidget]
SystemSettingSensitityPanel.OnPrecessGlobalItemWidget = function(self, index, widget)
  local normalMaxValue = self._sliderMaxValue[ESensitivityMode.FixedSpeed][ESliderType.NormalSensitity]
  local globalSensTxt = Module.SystemSetting.Config.Loc.GlobalSensititySlider
  if self._bIsGyro then
    globalSensTxt = Module.SystemSetting.Config.Loc.GlobalGyroSensititySlider
  end
  widget:SetIsGroy(self._bIsGyro)
  widget:InitGlobalSensitivitySlider(globalSensTxt[index + 1], self._GlobalSensitityValues[index + 1].min, self._GlobalSensitityValues[index + 1].max, self._GlobalSensitityValues[index + 1].val, self._GlobalSensitityValues[index + 1].addNum, self._GlobalSensitityValues[index + 1].magnifyRate, index + 1, nil, self._GlobalSensitityValues[index + 1].descrStr, SensitivitySettingLogic.ProcessGlobalSensitityLevel)
  self._globalUIinsList[index + 1] = widget
end

-- Original source @SystemSettingSensitityPanel.lua, lines 267-270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSensitityPanel][string:_UpdateGLobalSliderValue]
SystemSettingSensitityPanel.UpdateGLobalSliderValue = function(self)
  self._GlobalSensitityValues = self:_GetGlobalSliderValue()
  self._wtGlobalScrollBox:RefreshAllItems()
end

-- Original source @SystemSettingSensitityPanel.lua, lines 273-284.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSensitityPanel][string:_GetGyroGlobalSliderValue]
SystemSettingSensitityPanel.GetGyroGlobalSliderValue = function(self)
  local tab_SliderValue = {}
  table.insert(tab_SliderValue, {
    val = math.ceil(self._GlobalGyroNormalSensitivity.CustomSensitivityFactor * 100 - 0.5),
    min = 1,
    max = 300,
    addNum = 1,
    magnifyRate = 1
  })
  table.insert(tab_SliderValue, {
    val = self._GlobalGyroNormalSensitivity.CustomZoomratedMDVFactor:Num() > 0 and math.ceil(self._GlobalGyroNormalSensitivity.CustomZoomratedMDVFactor:Get(0) * 100 - 0.5) or 133,
    min = 0,
    max = 1000,
    addNum = 1,
    magnifyRate = 100,
    descrStr = "BaseMDVtips"
  })
  table.insert(tab_SliderValue, {
    val = math.ceil(self._GlobalGyroNormalSensitivity.CustomVerticalSensitivityFactor * 100 - 0.5),
    min = 1,
    max = 300,
    addNum = 1,
    magnifyRate = 1
  })
  table.insert(tab_SliderValue, {
    val = math.ceil(self._GlobalGyroNormalSensitivity.CustomHorizontalSensitivityFactor * 100 - 0.5),
    min = 1,
    max = 300,
    addNum = 1,
    magnifyRate = 1
  })
  table.insert(tab_SliderValue, {
    val = math.ceil(self._GlobalGyroFireSensitivity.CustomSensitivityFactor * 100 - 0.5),
    min = 1,
    max = 300,
    addNum = 1,
    magnifyRate = 1
  })
  table.insert(tab_SliderValue, {
    val = 0 < self._GlobalGyroFireSensitivity.CustomZoomratedMDVFactor:Num() and math.ceil(self._GlobalGyroFireSensitivity.CustomZoomratedMDVFactor:Get(0) * 100 - 0.5) or 133,
    min = 0,
    max = 1000,
    addNum = 1,
    magnifyRate = 100,
    descrStr = "BaseMDVtips"
  })
  table.insert(tab_SliderValue, {
    val = math.ceil(self._GlobalGyroFireSensitivity.CustomVerticalSensitivityFactor * 100 - 0.5),
    min = 1,
    max = 300,
    addNum = 1,
    magnifyRate = 1
  })
  table.insert(tab_SliderValue, {
    val = math.ceil(self._GlobalGyroFireSensitivity.CustomHorizontalSensitivityFactor * 100 - 0.5),
    min = 1,
    max = 300,
    addNum = 1,
    magnifyRate = 1
  })
  return tab_SliderValue
end

-- Original source @SystemSettingSensitityPanel.lua, lines 286-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSensitityPanel][string:_UpdateGyroGLobalSliderValue]
SystemSettingSensitityPanel.UpdateGyroGLobalSliderValue = function(self)
  self._GlobalSensitityValues = self:_GetGyroGlobalSliderValue()
  self._wtGlobalScrollBox:RefreshAllItems()
end

-- Original source @SystemSettingSensitityPanel.lua, lines 295-297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSensitityPanel][string:OnGetNormalItemCount]
SystemSettingSensitityPanel.OnGetNormalItemCount = function(self)
  return self._ItemNormalCount
end

-- Original source @SystemSettingSensitityPanel.lua, lines 299-319.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSensitityPanel][string:OnPrecessNormalItemWidget]
SystemSettingSensitityPanel.OnPrecessNormalItemWidget = function(self, index, widget)
  loginfo(index)
  local normalMaxValue = self._sliderMaxValue[ESensitivityMode.FixedSpeed][ESliderType.NormalSensitity]
  if index == 0 then
    local defaultDesc = Module.SystemSetting.Config.Loc.Sensitity.defaultDesc
    if self._bIsGyro then
      widget:InitSlider(defaultDesc, self._sliderMinValue, normalMaxValue, true, self._SensitityValue.normalGroyValue, false, true, 0)
    else
      widget:InitSlider(defaultDesc, self._sliderMinValue, normalMaxValue, true, self._SensitityValue.normalDefaultValue, false, true, 0)
    end
  else
    local txtTable = Module.SystemSetting.Config.Loc.SensitityTxtTbl
    if self._bIsGyro then
      widget:InitSlider(txtTable[index - 1], self._sliderMinValue, normalMaxValue, true, self._SensitityValue.normalGroyList:Get(index - 1), false, true, index)
    else
      widget:InitSlider(txtTable[index - 1], self._sliderMinValue, normalMaxValue, true, self._SensitityValue.normalValueList:Get(index - 1), false, true, index)
    end
  end
  widget:SetIsGroy(self._bIsGyro)
  self._normalUIinsList[index] = widget
end

-- Original source @SystemSettingSensitityPanel.lua, lines 321-323.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSensitityPanel][string:OnGetFireItemCount]
SystemSettingSensitityPanel.OnGetFireItemCount = function(self)
  return self._ItemFireCount
end

-- Original source @SystemSettingSensitityPanel.lua, lines 325-345.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSensitityPanel][string:OnPrecessFireItemWidget]
SystemSettingSensitityPanel.OnPrecessFireItemWidget = function(self, index, widget)
  local fireMaxValue = self._sliderMaxValue[ESensitivityMode.FixedSpeed][ESliderType.FireSensitity]
  if index == 0 then
    local defaultDesc = Module.SystemSetting.Config.Loc.Sensitity.defaultDesc
    if self._bIsGyro then
      widget:InitSlider(defaultDesc, self._sliderMinValue, fireMaxValue, false, self._SensitityValue.fireGroyValue, false, false, 0)
    else
      widget:InitSlider(defaultDesc, self._sliderMinValue, fireMaxValue, false, self._SensitityValue.fireDefaultValue, false, false, 0)
    end
  else
    local txtTable = Module.SystemSetting.Config.Loc.SensitityTxtTbl
    if self._bIsGyro then
      widget:InitSlider(txtTable[index - 1], self._sliderMinValue, fireMaxValue, false, self._SensitityValue.fireGroyList:Get(index - 1), false, false, index)
    else
      widget:InitSlider(txtTable[index - 1], self._sliderMinValue, fireMaxValue, false, self._SensitityValue.fireValueList:Get(index - 1), false, false, index)
    end
  end
  widget:SetIsGroy(self._bIsGyro)
  self._fireUIinsList[index] = widget
end

-- Original source @SystemSettingSensitityPanel.lua, lines 347-356.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSensitityPanel][string:_InitAccSliders]
SystemSettingSensitityPanel.InitAccSliders = function(self)
  local tab_SliderValue = self:_GetSliderValueFromConfig()
  local normalDesc = Module.SystemSetting.Config.Loc.Sensitity.normalAcc
  local fireDesc = Module.SystemSetting.Config.Loc.Sensitity.fireAcc
  local nomalSliderMaxValue = self._sliderMaxValue[self._clientSensitivitySetting.RotationSensitivityMode][ESliderType.NormailAcc]
  local fireSliderMaxValue = self._sliderMaxValue[self._clientSensitivitySetting.RotationSensitivityMode][ESliderType.FireAcc]
  self._wtAccSliderNormal:InitSlider(normalDesc, self._sliderMinValue, nomalSliderMaxValue, true, tab_SliderValue.accValue_Normal, true, true)
  self._wtAccSliderFire:InitSlider(fireDesc, self._sliderMinValue, fireSliderMaxValue, true, tab_SliderValue.accValue_Fire, true, false)
end

-- Original source @SystemSettingSensitityPanel.lua, lines 358-372.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSensitityPanel][string:_GetLevelEnumByConfig]
SystemSettingSensitityPanel.GetLevelEnumByConfig = function(self, catagoryLevel)
  local sensitityLevel = ERotationSensitityLevel.Middle
  if catagoryLevel == 0 then
    sensitityLevel = ERotationSensitityLevel.Low
  elseif catagoryLevel == 1 then
    sensitityLevel = ERotationSensitityLevel.Middle
  elseif catagoryLevel == 2 then
    sensitityLevel = ERotationSensitityLevel.High
  elseif catagoryLevel == 3 then
    sensitityLevel = ERotationSensitityLevel.Custom
  end
  return sensitityLevel
end

-- Original source @SystemSettingSensitityPanel.lua, lines 374-398.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSensitityPanel][string:_GetSliderValueFromConfig]
SystemSettingSensitityPanel.GetSliderValueFromConfig = function(self)
  local tab_SliderValue = {}
  tab_SliderValue.fireValueList = self._clientSensitivitySetting:GetCurrentCustomSensitivityArray(true)
  tab_SliderValue.normalValueList = self._clientSensitivitySetting:GetCurrentCustomSensitivityArray(false)
  tab_SliderValue.normalDefaultValue = self._clientSensitivitySetting:GetCurrentCustomDefaultSensitivity(false)
  tab_SliderValue.fireDefaultValue = self._clientSensitivitySetting:GetCurrentCustomDefaultSensitivity(true)
  tab_SliderValue.normalGroyList = self._clientSensitivitySetting:GetCurrentGyroCustomSensitivityArray(false)
  tab_SliderValue.fireGroyList = self._clientSensitivitySetting:GetCurrentGyroCustomSensitivityArray(true)
  tab_SliderValue.normalGroyValue = self._clientSensitivitySetting:GetCurrentGyroCustomDefaultSensitivity(false)
  tab_SliderValue.fireGroyValue = self._clientSensitivitySetting:GetCurrentGyroCustomDefaultSensitivity(true)
  tab_SliderValue.accValue_Normal = self._clientSensitivitySetting:GetCustomSpeedAccExtraAngle(false)
  tab_SliderValue.accValue_Fire = self._clientSensitivitySetting:GetCustomSpeedAccExtraAngle(true)
  local sensitivityMode = self._clientSensitivitySetting.RotationSensitivityMode
  return tab_SliderValue
end

-- Original source @SystemSettingSensitityPanel.lua, lines 400-410.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSensitityPanel][string:_UpdateSliderValueWithConfig]
SystemSettingSensitityPanel.UpdateSliderValueWithConfig = function(self)
  local tab_SliderValue = self:_GetSliderValueFromConfig()
  self:_UpdateSliderView(tab_SliderValue.accValue_Normal, tab_SliderValue.accValue_Fire, tab_SliderValue.normalDefaultValue, tab_SliderValue.normalValueList, tab_SliderValue.fireDefaultValue, tab_SliderValue.fireValueList, false)
end

-- Original source @SystemSettingSensitityPanel.lua, lines 412-422.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSensitityPanel][string:_UpdateGroySliderValueWithConfig]
SystemSettingSensitityPanel.UpdateGroySliderValueWithConfig = function(self)
  local tab_SliderValue = self:_GetSliderValueFromConfig()
  self:_UpdateSliderView(tab_SliderValue.accValue_Normal, tab_SliderValue.accValue_Fire, tab_SliderValue.normalGroyValue, tab_SliderValue.normalGroyList, tab_SliderValue.fireGroyValue, tab_SliderValue.fireGroyList, true)
end

-- Original source @SystemSettingSensitityPanel.lua, lines 424-463.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSensitityPanel][string:_UpdateSliderView]
SystemSettingSensitityPanel.UpdateSliderView = function(self, accValue_Normal, accValue_Fire, normalDefaultValue, normalValueList, fireDefaultValue, fireValueList, bIsGroy)
  bIsGroy = setdefault(bIsGroy, false)
  self._bIsGyro = bIsGroy
  local sensitivityMode = self._clientSensitivitySetting.RotationSensitivityMode
  local normalAccMaxValue = self._sliderMaxValue[sensitivityMode][ESliderType.NormailAcc]
  local fireAccMaxValue = self._sliderMaxValue[sensitivityMode][ESliderType.FireAcc]
  local normalSensitityMaxValue = self._sliderMaxValue[sensitivityMode][ESliderType.NormalSensitity]
  local fireSensitityMaxValue = self._sliderMaxValue[sensitivityMode][ESliderType.FireSensitity]
  if not bIsGroy then
    self._wtAccSliderNormal:UpdateNum(accValue_Normal, normalAccMaxValue)
    self._wtAccSliderFire:UpdateNum(accValue_Fire, fireAccMaxValue)
  end
  if self._normalUIinsList[0] then
    self._normalUIinsList[0]:SetIsGroy(bIsGroy)
    self._normalUIinsList[0]:UpdateNum(normalDefaultValue, normalSensitityMaxValue)
  end
  if self._fireUIinsList[0] then
    self._fireUIinsList[0]:SetIsGroy(bIsGroy)
    self._fireUIinsList[0]:UpdateNum(fireDefaultValue, fireSensitityMaxValue)
  end
  for i = 0, table.nums(normalValueList) - 1 do
    if self._normalUIinsList[i + 1] then
      self._normalUIinsList[i + 1]:SetIsGroy(bIsGroy)
      self._normalUIinsList[i + 1]:UpdateNum(normalValueList:Get(i), normalSensitityMaxValue)
    end
    if self._fireUIinsList[i + 1] then
      self._fireUIinsList[i + 1]:SetIsGroy(bIsGroy)
      self._fireUIinsList[i + 1]:UpdateNum(fireValueList:Get(i), fireSensitityMaxValue)
    end
  end
end

-- Original source @SystemSettingSensitityPanel.lua, lines 466-476.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSensitityPanel][string:_UpdateSensitityModeBtnView]
SystemSettingSensitityPanel.UpdateSensitityModeBtnView = function(self, sensitivityMode)
  if sensitivityMode == ESensitivityMode.FixedSpeed then
    self._wtBtnFixedSpeed:SetSelectedView(true)
    self._wtBtnSpeedAcc:SetSelectedView(false)
    self._wtTurnUpSliderPanel:Collapsed()
  else
    self._wtBtnFixedSpeed:SetSelectedView(false)
    self._wtBtnSpeedAcc:SetSelectedView(true)
    self._wtTurnUpSliderPanel:Visible()
  end
end

-- Original source @SystemSettingSensitityPanel.lua, lines 483-485.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSensitityPanel][string:_OnGlobalSliderSensitityValueChange]
SystemSettingSensitityPanel.OnGlobalSliderSensitityValueChange = function(self, value, index, bIsGyro)
  SensitivitySettingLogic.ProcessGlobalSensitityLevel(value, index, bIsGyro)
end

-- Original source @SystemSettingSensitityPanel.lua, lines 492-497.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSensitityPanel][string:_OnSensitityModeClick]
SystemSettingSensitityPanel.OnSensitityModeClick = function(self, sensitivityMode)
  self._shouldSave = true
  self:_UpdateSensitityModeBtnView(sensitivityMode)
  SensitivitySettingLogic.ProcessRotationSensitityMode(sensitivityMode)
  self:_InitAccSliders()
end

-- Original source @SystemSettingSensitityPanel.lua, lines 500-510.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSensitityPanel][string:_OnSensitityLevelClick]
SystemSettingSensitityPanel.OnSensitityLevelClick = function(self, sensitivitylevel)
  self._shouldSave = true
  if self._panelType == EPanelType.SensitityType then
    SensitivitySettingLogic.ProcessSensitityLevel(sensitivitylevel)
    self:_UpdateSliderValueWithConfig()
  else
    SensitivitySettingLogic.ProcessGroyLevel(sensitivitylevel)
    self:_UpdateGroySliderValueWithConfig()
  end
end

-- Original source @SystemSettingSensitityPanel.lua, lines 514-516.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSensitityPanel][string:_OnLoadSensityClick]
SystemSettingSensitityPanel.OnLoadSensityClick = function(self)
  Server.SystemSettingServer:SendSensityInfo()
end

-- Original source @SystemSettingSensitityPanel.lua, lines 518-520.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSensitityPanel][string:_OnShareSensitityClick]
SystemSettingSensitityPanel.OnShareSensitityClick = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.SystemSettingCloudLoad, nil, nil)
end

-- Original source @SystemSettingSensitityPanel.lua, lines 522-548.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSensitityPanel][string:_UpdateSensitityPanel]
SystemSettingSensitityPanel.UpdateSensitityPanel = function(self, sensitityInfo)
  SensitivitySettingLogic.ProcessRotationSensitityMode(sensitityInfo[1])
  SensitivitySettingLogic.ProcessSensitityLevel(sensitityInfo[2])
  SensitivitySettingLogic.ProcessGroyLevel(sensitityInfo[3])
  if sensitityInfo[2] == 3 then
    for i = 1, table.nums(sensitityInfo[4]) - 1 do
      SensitivitySettingLogic.Process_SenslibilityValueChanged(sensitityInfo[4][i], i - 1, false)
      SensitivitySettingLogic.Process_SenslibilityValueChanged(sensitityInfo[5][i], i - 1, true)
    end
  end
  if sensitityInfo[3] == 3 then
    for i = 1, table.nums(sensitityInfo[6]) - 1 do
      SensitivitySettingLogic.Process_GroySenslibilityValueChanged(sensitityInfo[6][i], i - 1, false)
      SensitivitySettingLogic.Process_GroySenslibilityValueChanged(sensitityInfo[7][i], i - 1, true)
    end
  end
  if sensitityInfo[1] == ESensitivityMode.SpeedAcc then
    SensitivitySettingLogic.Process_AccValueChanged(sensitityInfo[8], true)
    SensitivitySettingLogic.Process_AccValueChanged(sensitityInfo[9], false)
  end
  SystemSettingLogic.ResetCurrentPanel()
  Module.CommonTips:ShowSimpleTip(Module.SystemSetting.Config.Loc.LoadSuccess)
end

-- Original source @SystemSettingSensitityPanel.lua, lines 554-556.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSensitityPanel][string:OnClose]
SystemSettingSensitityPanel.OnClose = function(self)
  self:RemoveAllLuaEvent()
end

return SystemSettingSensitityPanel
