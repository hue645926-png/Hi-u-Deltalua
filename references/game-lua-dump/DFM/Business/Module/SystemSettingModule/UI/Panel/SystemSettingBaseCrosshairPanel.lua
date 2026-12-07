-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseCrosshairPanel
-- Debug sources: @SystemSettingBaseCrosshairPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingBaseCrosshairPanel = {}

-- Original source @SystemSettingBaseCrosshairPanel.lua, lines 23-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseCrosshairPanel][string:Ctor]
SystemSettingBaseCrosshairPanel.Ctor = function(self)
  self._clientCrosshairSetting = ClientCrosshairSetting.Get(GetWorld())
  self:_BindPreset()
  self:_BindCrosshairColor()
  self:_BindCrosshairCategory()
  self._wtBtnUseCustomCrossHairOption = self:Wnd("WBP_SetUpComponent_TwoBtn", UIWidgetBase)
  self._wtDetail = self:Wnd("wtDetail", UIWidgetBase)
  self._wtCustomCrossHairOuterLengthSlider = self:Wnd("WBP_SetUpComponent_SplitBtn", UIWidgetBase)
  self._wtCustomCrossHairOuterThicknessSlider = self:Wnd("WBP_SetUpComponent_SplitBtn_1", UIWidgetBase)
  self._wtCustomCrossHairOuterSpacingSlider = self:Wnd("WBP_SetUpComponent_SplitBtn_2", UIWidgetBase)
  self._wtCustomCrossHairOuterOpacitySlider = self:Wnd("WBP_SetUpComponent_SplitBtn_3", UIWidgetBase)
  self._wtBtnCustomCrossHairOutlineOption = self:Wnd("WBP_SetUpComponent_TwoBtn_1", UIWidgetBase)
  self._wtCustomCrossHairOutlineThicknessSlider = self:Wnd("WBP_SetUpComponent_SplitBtn_7", UIWidgetBase)
  self._wtBtnCustomCrossHairCenterPointOption = self:Wnd("WBP_SetUpComponent_TwoBtn_6", UIWidgetBase)
  self._wtCustomCrossHairCenterPointOpacitySlider = self:Wnd("WBP_SetUpComponent_SplitBtn_4", UIWidgetBase)
  self._wtCustomCrossHairCenterPointThicknessSlider = self:Wnd("WBP_SetUpComponent_SplitBtn_5", UIWidgetBase)
  self._wtBtnHideCustomCrossHairWhenRunningOption = self:Wnd("WBP_SetUpComponent_TwoBtn_7", UIWidgetBase)
  self._wtCustomCrossHairStyleOption = self:Wnd("WBP_SetUpComponent_TwoBtn_2", UIWidgetBase)
  self._wtBtnShowCustomCrossHairMoveDeltaOption = self:Wnd("WBP_SetUpComponent_TwoBtn_3", UIWidgetBase)
  self._wtMoveDeltaCustomCrossHairFactorSlider = self:Wnd("WBP_SetUpComponent_SplitBtn_6", UIWidgetBase)
  self._wtBtnShowCustomCrossHairFireDeltaOption = self:Wnd("WBP_SetUpComponent_TwoBtn_8", UIWidgetBase)
  self._wtFireDeltaCustomCrossHairFactorSlider = self:Wnd("WBP_SetUpComponent_SplitBtn_8", UIWidgetBase)
  self._wtBtnAffectedByWeaponOption = self:Wnd("WBP_SetUpComponent_TwoBtn_4", UIWidgetBase)
  self._wtBtnUseCustomCrossHairForAbilityItemOption = self:Wnd("WBP_SetUpComponent_TwoBtn_5", UIWidgetBase)
  self:BindCrosshairBtnEvent()
end

-- Original source @SystemSettingBaseCrosshairPanel.lua, lines 61-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseCrosshairPanel][string:_BindPreset]
SystemSettingBaseCrosshairPanel.BindPreset = function(self)
  local preset = self:Wnd("WBP_SetUpComponent_CrosshairPreset", UIWidgetBase)
  SystemSettingCrosshairPreset:BindWidgets(preset)
  SystemSettingCrosshairPreset.wtCrosshairPresetAutoSave:Event("OnCheckStateChanged", self._OnAutoSaveChanged, self)
  SystemSettingCrosshairPreset.wtCrosshairPresetChangeNameBtn:Event("OnClicked", self._OnChangeNameBtnClicked, self)
  SystemSettingCrosshairPreset.wtCrosshairPresetManageBtn:Event("OnClicked", self._OnManageBtnClicked, self)
  SystemSettingCrosshairPreset.wtCrosshairPresetSaveBtn:Event("OnClicked", self._OnSaveBtnClicked, self)
end

-- Original source @SystemSettingBaseCrosshairPanel.lua, lines 70-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseCrosshairPanel][string:_BindCrosshairColor]
SystemSettingBaseCrosshairPanel.BindCrosshairColor = function(self)
  local wtColors = {
    {
      wt = self:Wnd("WBP_SetUpComponent_HitColorBtn", UIWidgetBase):Wnd("DFCheckBox_26", UICheckBox),
      color = EHitEffectColor.Default
    },
    {
      wt = self:Wnd("WBP_SetUpComponent_HitColorBtn_1", UIWidgetBase):Wnd("DFCheckBox_26", UICheckBox),
      color = EHitEffectColor.Color1
    },
    {
      wt = self:Wnd("WBP_SetUpComponent_HitColorBtn_2", UIWidgetBase):Wnd("DFCheckBox_26", UICheckBox),
      color = EHitEffectColor.Color2
    },
    {
      wt = self:Wnd("WBP_SetUpComponent_HitColorBtn_3", UIWidgetBase):Wnd("DFCheckBox_26", UICheckBox),
      color = EHitEffectColor.Color3
    },
    {
      wt = self:Wnd("WBP_SetUpComponent_HitColorBtn_4", UIWidgetBase):Wnd("DFCheckBox_26", UICheckBox),
      color = EHitEffectColor.Color4
    },
    {
      wt = self:Wnd("WBP_SetUpComponent_HitColorBtn_5", UIWidgetBase):Wnd("DFCheckBox_26", UICheckBox),
      color = EHitEffectColor.Color5
    }
  }
  local color_table = Facade.TableManager:GetTable("ColorCrosshair")
  self._colorWidgetTable = {}
  for i, v in ipairs(wtColors) do
    wtColors[i].wt:Event("OnCheckStateChanged", self._SetCrosshairColor, self, wtColors[i].color)
    if color_table then
      self._colorWidgetTable[wtColors[i].color] = {
        wtColors[i].wt,
        self:_ConvertColor(color_table[wtColors[i].color].ColorAndOpacity)
      }
      wtColors[i].wt:Wnd("DFImage_49", UIImage):SetColorAndOpacity(self._colorWidgetTable[wtColors[i].color][2])
    end
  end
  self:_RefreshCrosshairColor(self._clientCrosshairSetting.CustomCrossHairColor)
end

-- Original source @SystemSettingBaseCrosshairPanel.lua, lines 91-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseCrosshairPanel][string:_BindCrosshairCategory]
SystemSettingBaseCrosshairPanel.BindCrosshairCategory = function(self)
  self._wtCategorys = {
    self:Wnd("WBP_SetUpComponent_CrosshairTypeBtn", UIWidgetBase):Wnd("DFCheckBox_26", UICheckBox),
    self:Wnd("WBP_SetUpComponent_CrosshairTypeBtn_1", UIWidgetBase):Wnd("DFCheckBox_26", UICheckBox),
    self:Wnd("WBP_SetUpComponent_CrosshairTypeBtn_2", UIWidgetBase):Wnd("DFCheckBox_26", UICheckBox),
    self:Wnd("WBP_SetUpComponent_CrosshairTypeBtn_3", UIWidgetBase):Wnd("DFCheckBox_26", UICheckBox),
    self:Wnd("WBP_SetUpComponent_CrosshairTypeBtn_4", UIWidgetBase):Wnd("DFCheckBox_26", UICheckBox),
    self:Wnd("WBP_SetUpComponent_CrosshairTypeBtn_5", UIWidgetBase):Wnd("DFCheckBox_26", UICheckBox),
    self:Wnd("WBP_SetUpComponent_CrosshairTypeBtn_6", UIWidgetBase):Wnd("DFCheckBox_26", UICheckBox)
  }
  for i, v in ipairs(self._wtCategorys) do
    v:Event("OnCheckStateChanged", self._SetCrosshairCategory, self, i - 1)
  end
  self:_RefreshCrosshairCategory(self._clientCrosshairSetting.CustomCrossHairCategory)
end

-- Original source @SystemSettingBaseCrosshairPanel.lua, lines 109-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseCrosshairPanel][string:OnInitExtraData]
SystemSettingBaseCrosshairPanel.OnInitExtraData = function(self)
end

-- Original source @SystemSettingBaseCrosshairPanel.lua, lines 112-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseCrosshairPanel][string:OnShowBegin]
SystemSettingBaseCrosshairPanel.OnShowBegin = function(self)
  self:AddLuaEvent(Module.SystemSetting.Config.Event.evtCloudCrossHairSettingSlotStateChanged, self._UpdateDisplay, self)
  self:_UpdateDisplay()
  Facade.LuaFramingManager:RegisterFrameTask(self.InitSetting, self)
end

-- Original source @SystemSettingBaseCrosshairPanel.lua, lines 118-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseCrosshairPanel][string:OnHideBegin]
SystemSettingBaseCrosshairPanel.OnHideBegin = function(self)
  self:RemoveLuaEvent(Module.SystemSetting.Config.Event.evtCloudCrossHairSettingSlotStateChanged, SystemSettingCrosshairPreset)
end

-- Original source @SystemSettingBaseCrosshairPanel.lua, lines 122-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseCrosshairPanel][string:OnClose]
SystemSettingBaseCrosshairPanel.OnClose = function(self)
  loginfo("SystemSettingBaseCrosshairPanel OnClose")
end

-- Original source @SystemSettingBaseCrosshairPanel.lua, lines 126-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseCrosshairPanel][string:_OnAutoSaveChanged]
SystemSettingBaseCrosshairPanel.OnAutoSaveChanged = function(self, isBool)
  SystemSettingCrosshairPreset:OnAutoSaveChanged(isBool)
end

-- Original source @SystemSettingBaseCrosshairPanel.lua, lines 129-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseCrosshairPanel][string:_OnChangeNameBtnClicked]
SystemSettingBaseCrosshairPanel.OnChangeNameBtnClicked = function(self)
  SystemSettingCrosshairPreset:OnChangeNameBtnClicked()
end

-- Original source @SystemSettingBaseCrosshairPanel.lua, lines 133-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseCrosshairPanel][string:_OnManageBtnClicked]
SystemSettingBaseCrosshairPanel.OnManageBtnClicked = function(self)
  SystemSettingCrosshairPreset:OnManageBtnClicked()
end

-- Original source @SystemSettingBaseCrosshairPanel.lua, lines 137-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseCrosshairPanel][string:_OnSaveBtnClicked]
SystemSettingBaseCrosshairPanel.OnSaveBtnClicked = function(self)
  SystemSettingCrosshairPreset:OnSaveBtnClicked()
end

-- Original source @SystemSettingBaseCrosshairPanel.lua, lines 142-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseCrosshairPanel][string:BindCrosshairBtnEvent]
SystemSettingBaseCrosshairPanel.BindCrosshairBtnEvent = function(self)
  self._wtBtnUseCustomCrossHairOption:SetBtnClickByIndex(1, function()
    self._wtDetail:Collapsed()
    CrosshairSettingLogic.ProcessUseCustomCrossHair(false)
  end)
  self._wtBtnUseCustomCrossHairOption:SetBtnClickByIndex(2, function()
    self._wtDetail:SelfHitTestInvisible()
    CrosshairSettingLogic.ProcessUseCustomCrossHair(true)
  end)
  self._wtBtnCustomCrossHairOutlineOption:SetBtnClickByIndex(1, function()
    CrosshairSettingLogic.ProcessCustomCrossHairOutline(true)
  end)
  self._wtBtnCustomCrossHairOutlineOption:SetBtnClickByIndex(2, function()
    CrosshairSettingLogic.ProcessCustomCrossHairOutline(false)
  end)
  self._wtBtnCustomCrossHairCenterPointOption:SetBtnClickByIndex(1, function()
    CrosshairSettingLogic.ProcessCustomCrossHairCenterPoint(true)
  end)
  self._wtBtnCustomCrossHairCenterPointOption:SetBtnClickByIndex(2, function()
    CrosshairSettingLogic.ProcessCustomCrossHairCenterPoint(false)
  end)
  self._wtBtnHideCustomCrossHairWhenRunningOption:SetBtnClickByIndex(1, function()
    CrosshairSettingLogic.ProcessHideCustomCrossHairWhenRunning(true)
  end)
  self._wtBtnHideCustomCrossHairWhenRunningOption:SetBtnClickByIndex(2, function()
    CrosshairSettingLogic.ProcessHideCustomCrossHairWhenRunning(false)
  end)
  self._wtCustomCrossHairStyleOption:SetBtnClickByIndex(1, function()
    CrosshairSettingLogic.ProcessCustomCrossHairStyle(0)
  end)
  self._wtCustomCrossHairStyleOption:SetBtnClickByIndex(2, function()
    CrosshairSettingLogic.ProcessCustomCrossHairStyle(1)
  end)
  self._wtBtnShowCustomCrossHairMoveDeltaOption:SetBtnClickByIndex(1, function()
    CrosshairSettingLogic.ProcessShowCustomCrossHairMoveDelta(true)
  end)
  self._wtBtnShowCustomCrossHairMoveDeltaOption:SetBtnClickByIndex(2, function()
    CrosshairSettingLogic.ProcessShowCustomCrossHairMoveDelta(false)
  end)
  self._wtBtnShowCustomCrossHairFireDeltaOption:SetBtnClickByIndex(1, function()
    CrosshairSettingLogic.ProcessShowCustomCrossHairFireDelta(true)
  end)
  self._wtBtnShowCustomCrossHairFireDeltaOption:SetBtnClickByIndex(2, function()
    CrosshairSettingLogic.ProcessShowCustomCrossHairFireDelta(false)
  end)
  self._wtBtnAffectedByWeaponOption:SetBtnClickByIndex(1, function()
    CrosshairSettingLogic.ProcessAffectedByWeapon(true)
  end)
  self._wtBtnAffectedByWeaponOption:SetBtnClickByIndex(2, function()
    CrosshairSettingLogic.ProcessAffectedByWeapon(false)
  end)
  self._wtBtnUseCustomCrossHairForAbilityItemOption:SetBtnClickByIndex(1, function()
    CrosshairSettingLogic.ProcessUseCustomCrossHairForAbilityItem(true)
  end)
  self._wtBtnUseCustomCrossHairForAbilityItemOption:SetBtnClickByIndex(2, function()
    CrosshairSettingLogic.ProcessUseCustomCrossHairForAbilityItem(false)
  end)
end

-- Original source @SystemSettingBaseCrosshairPanel.lua, lines 172-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseCrosshairPanel][string:InitSetting]
SystemSettingBaseCrosshairPanel.InitSetting = function(self)
  self._wtBtnUseCustomCrossHairOption:InitSettingBtnByEume(self._clientCrosshairSetting.bUseCustomCrossHair and 1 or 0)
  self._wtBtnCustomCrossHairOutlineOption:InitSettingBtnByBool(self._clientCrosshairSetting.bCustomCrossHairOutline)
  self._wtBtnCustomCrossHairCenterPointOption:InitSettingBtnByBool(self._clientCrosshairSetting.bCustomCrossHairCenterPoint)
  self._wtBtnHideCustomCrossHairWhenRunningOption:InitSettingBtnByBool(self._clientCrosshairSetting.bHideCustomCrossHairWhenRunning)
  self._wtCustomCrossHairStyleOption:InitSettingBtnByEume(self._clientCrosshairSetting.CustomCrossHairStyle)
  self._wtBtnShowCustomCrossHairMoveDeltaOption:InitSettingBtnByBool(self._clientCrosshairSetting.bShowCustomCrossHairMoveDelta)
  self._wtBtnShowCustomCrossHairFireDeltaOption:InitSettingBtnByBool(self._clientCrosshairSetting.bShowCustomCrossHairFireDelta)
  self._wtBtnAffectedByWeaponOption:InitSettingBtnByBool(self._clientCrosshairSetting.bAffectedByWeapon)
  self._wtBtnUseCustomCrossHairForAbilityItemOption:InitSettingBtnByBool(self._clientCrosshairSetting.bUseCustomCrossHairForAbilityItem)
  self._wtCustomCrossHairOuterLengthSlider:InitFloatSettingSlider(0, 20, self._clientCrosshairSetting.CustomCrossHairOuterLength, CrosshairSettingLogic.ProcessCustomCrossHairOuterLength, nil, false, 1, 10)
  self._wtCustomCrossHairOuterThicknessSlider:InitFloatSettingSlider(0, 10, self._clientCrosshairSetting.CustomCrossHairOuterThickness, CrosshairSettingLogic.ProcessCustomCrossHairOuterThickness, nil, false, 1, 10)
  self._wtCustomCrossHairOuterSpacingSlider:InitFloatSettingSlider(0, 20, self._clientCrosshairSetting.CustomCrossHairOuterSpacing, CrosshairSettingLogic.ProcessCustomCrossHairOuterSpacing, nil, false, 1, 10)
  self._wtCustomCrossHairOuterOpacitySlider:InitSettingSlider(0, 100, self._clientCrosshairSetting.CustomCrossHairOuterOpacity, CrosshairSettingLogic.ProcessCustomCrossHairOuterOpacity)
  self._wtCustomCrossHairOutlineThicknessSlider:InitFloatSettingSlider(0, 10, self._clientCrosshairSetting.CustomCrossHairOutlineThickness, CrosshairSettingLogic.ProcessCustomCrossHairOutlineThickness, nil, false, 1, 10)
  self._wtCustomCrossHairCenterPointOpacitySlider:InitSettingSlider(0, 100, self._clientCrosshairSetting.CustomCrossHairCenterPointOpacity, CrosshairSettingLogic.ProcessCustomCrossHairCenterPointOpacity)
  self._wtCustomCrossHairCenterPointThicknessSlider:InitFloatSettingSlider(0, 10, self._clientCrosshairSetting.CustomCrossHairCenterPointThickness, CrosshairSettingLogic.ProcessCustomCrossHairCenterPointThickness, nil, false, 1, 10)
  self._wtMoveDeltaCustomCrossHairFactorSlider:InitFloatSettingSlider(0, 20, self._clientCrosshairSetting.MoveDeltaCustomCrossHairFactor, CrosshairSettingLogic.ProcessMoveDeltaCustomCrossHairFactor, nil, false, 1, 10)
  self._wtFireDeltaCustomCrossHairFactorSlider:InitFloatSettingSlider(0, 20, self._clientCrosshairSetting.FireDeltaCustomCrossHairFactor, CrosshairSettingLogic.ProcessFireDeltaCustomCrossHairFactor, nil, false, 1, 10)
end

-- Original source @SystemSettingBaseCrosshairPanel.lua, lines 194-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseCrosshairPanel][string:_SetCrosshairColor]
SystemSettingBaseCrosshairPanel.SetCrosshairColor = function(self, value, isCheck)
  CrosshairSettingLogic.ProcessCustomCrossHairColor(value)
  self:_RefreshCrosshairColor(value)
end

-- Original source @SystemSettingBaseCrosshairPanel.lua, lines 199-207.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseCrosshairPanel][string:_RefreshCrosshairColor]
SystemSettingBaseCrosshairPanel.RefreshCrosshairColor = function(self, value)
  for key, info in pairs(self._colorWidgetTable) do
    if key == value then
      info[1]:SetIsChecked(true, false)
    else
      info[1]:SetIsChecked(false, false)
    end
  end
end

-- Original source @SystemSettingBaseCrosshairPanel.lua, lines 209-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseCrosshairPanel][string:_SetCrosshairCategory]
SystemSettingBaseCrosshairPanel.SetCrosshairCategory = function(self, value, isCheck)
  CrosshairSettingLogic.ProcessCustomCrossHairCategory(value)
  self:_RefreshCrosshairCategory(value)
end

-- Original source @SystemSettingBaseCrosshairPanel.lua, lines 214-222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseCrosshairPanel][string:_RefreshCrosshairCategory]
SystemSettingBaseCrosshairPanel.RefreshCrosshairCategory = function(self, value)
  for i, wt in pairs(self._wtCategorys) do
    if i == value + 1 then
      wt:SetIsChecked(true, false)
    else
      wt:SetIsChecked(false, false)
    end
  end
end

-- Original source @SystemSettingBaseCrosshairPanel.lua, lines 224-231.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseCrosshairPanel][string:_ConvertColor]
SystemSettingBaseCrosshairPanel.ConvertColor = function(self, linearColor)
  local hsv_color = UKismetMathLibrary.RGBLinearToHSV(linearColor)
  local h = hsv_color.R
  local s = hsv_color.G
  local v = hsv_color.B
  local a = hsv_color.A
  return UKismetMathLibrary.HSVToRGB(h, s, math.clamp(v, 0, 1), a)
end

-- Original source @SystemSettingBaseCrosshairPanel.lua, lines 233-263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseCrosshairPanel][string:_UpdateDisplay]
SystemSettingBaseCrosshairPanel.UpdateDisplay = function(self)
  if self._clientCrosshairSetting.bUseCustomCrossHair then
    self._wtDetail:SelfHitTestInvisible()
  else
    self._wtDetail:Collapsed()
  end
  SystemSettingCrosshairPreset:UpdateDisplay()
  local crosshairShape = self._clientCrosshairSetting.CustomCrossHairCategory
  if crosshairShape == ECrosshairShape.Point then
    self._wtCustomCrossHairOuterLengthSlider:Collapsed()
    self._wtCustomCrossHairOuterThicknessSlider:Collapsed()
    self._wtCustomCrossHairOuterSpacingSlider:Collapsed()
    self._wtCustomCrossHairOuterOpacitySlider:Collapsed()
  elseif crosshairShape == ECrosshairShape.Cycle then
    self._wtCustomCrossHairOuterLengthSlider:SelfHitTestInvisible()
    self._wtCustomCrossHairOuterThicknessSlider:SelfHitTestInvisible()
    self._wtCustomCrossHairOuterSpacingSlider:Collapsed()
    self._wtCustomCrossHairOuterOpacitySlider:SelfHitTestInvisible()
  else
    self._wtCustomCrossHairOuterLengthSlider:SelfHitTestInvisible()
    self._wtCustomCrossHairOuterThicknessSlider:SelfHitTestInvisible()
    self._wtCustomCrossHairOuterSpacingSlider:SelfHitTestInvisible()
    self._wtCustomCrossHairOuterOpacitySlider:SelfHitTestInvisible()
  end
end

return SystemSettingBaseCrosshairPanel
