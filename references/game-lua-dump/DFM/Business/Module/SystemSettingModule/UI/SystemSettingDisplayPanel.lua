-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.SystemSettingDisplayPanel
-- Debug sources: @SystemSettingDisplayPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingDisplayPanel = {}

-- Original source @SystemSettingDisplayPanel.lua, lines 50-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingDisplayPanel][string:Ctor]
SystemSettingDisplayPanel.Ctor = function(self)
  self._clientDisplaySetting = UClientDisplaySetting.Get(GetWorld())
  self._clientVolumeSetting = ClientVolumeSetting.Get(GetWorld())
  self._wtScrollBox = self:Wnd("ScrollBox", UIWidgetBase)
  DisplaySettingLogic.InitSafeZoneValue()
  self._wtPicture = self:Wnd("SetUp_Picture", UIWidgetBase)
  self._wtSound = self:Wnd("SetUp_Sound", UIWidgetBase)
  self._tabIndexFunc = {
    [0] = self._OpenPicturePanel,
    [1] = self._OpenSoundPanel
  }
  self._wtGroupTab = self:Wnd("wtGroupBox", UIWidgetBase)
  self._wtGroupTab:Event("OnTabIndexChanged", self._SetCheckByIndex, self)
  self._wtSafeZone = self:Wnd("wtSafeZone", UIWidgetBase)
  self._wtAutoOptimize = self:Wnd("AutoOptimize", UIWidgetBase)
  self._wtBloomQuality = self:Wnd("BloomQuality", UIWidgetBase)
  self._wtDOF = self:Wnd("DOF", UIWidgetBase)
  self._wtMSAANumSample = self:Wnd("MSAANumSample", UIWidgetBase)
  self._wtShadowQuality = self:Wnd("ShadowQuality", UIWidgetBase)
  self._wtScreenVibrates = self:Wnd("wtScreenVibrates", UIWidgetBase)
  self._wtEnableLightShaft = self:Wnd("EnableLightShaft", UIWidgetBase)
  self._wtWaterReflection = self:Wnd("WaterReflection", UIWidgetBase)
  self._wtRayTrace = self:Wnd("RayTrace", UIWidgetBase)
  self._wtEyeProtection = self:Wnd("EyeProtection", UIWidgetBase)
  self._wtBtnCopyrightMusicPlayback = self:Wnd("CopyrightMusicPlayback", UIWidgetBase)
  self._wtBtnSOLImmersion = self:Wnd("SOLMode", UIWidgetBase)
  self._wtBtn3DBeHitAudio = self:Wnd("3DBeHitAudio", UIWidgetBase)
  self._wtDisplayName = self:Wnd("LocalNicknameDisplay", UIWidgetBase)
  self._wtRouletteType = self:Wnd("RouletteType", UIWidgetBase)
  self._wtAutoMargin = self:Wnd("Auto", UIWidgetBase)
  self._wtAutoMargin:Wnd("Button_231", UIButton):Event("OnClicked", self.CheckDefaultMarginBtn, self, true)
  self._wtCustomMargin = self:Wnd("Custom", UIWidgetBase)
  self._wtCustomMargin:Wnd("Button_231", UIButton):Event("OnClicked", self.CheckDefaultMarginBtn, self, false)
  self._wt3DAudio = self:Wnd("3DAudio", UIWidgetBase)
  self._wtHRTFAudio = self:Wnd("HRTFAudio", UIWidgetBase)
  self._wtAudioTipPanel = self:Wnd("DFCanvasPanel_45", UIWidgetBase)
  self._wtAudioTipTxt = self._wtAudioTipPanel:wnd("DFTextBlock_157", UITextBlock)
  self:BindBtnEvent()
  DisplaySettingLogic.UpdateLevel()
  self._maxQuality = EPerfGearQualityLevel.EQuality_VeryHigh
  self._maxFPS = EPerfGearQualityLevel.EQuality_VeryHigh
  self:_OpenPicturePanel()
  self:_BindSwitchStatusEvent()
  self._wtGreen = self:Wnd("wtGreen", UIWidgetBase):Wnd("DFCheckBox_26", UICheckBox)
  self._wtPink = self:Wnd("wtPink", UIWidgetBase):Wnd("DFCheckBox_26", UICheckBox)
  self._wtBlue = self:Wnd("wtBlue", UIWidgetBase):Wnd("DFCheckBox_26", UICheckBox)
  self._wtYellow = self:Wnd("wtYellow", UIWidgetBase):Wnd("DFCheckBox_26", UICheckBox)
  self._wtRed = self:Wnd("wtRed", UIWidgetBase):Wnd("DFCheckBox_26", UICheckBox)
  self._wtGreen:Event("OnCheckStateChanged", self._SetHitEffectColor, self, EHitEffectColor.Default)
  self._wtPink:Event("OnCheckStateChanged", self._SetHitEffectColor, self, EHitEffectColor.Color1)
  self._wtBlue:Event("OnCheckStateChanged", self._SetHitEffectColor, self, EHitEffectColor.Color2)
  self._wtYellow:Event("OnCheckStateChanged", self._SetHitEffectColor, self, EHitEffectColor.Color3)
  self._wtRed:Event("OnCheckStateChanged", self._SetHitEffectColor, self, EHitEffectColor.Color4)
  self._showColorWidgetTbl = {}
  for index = 1, 3 do
    table.insert(self._showColorWidgetTbl, self:Wnd("wtHitColor_" .. index, UIWidgetBase):Wnd("DFImage_257", UIImage))
  end
  if color_table then
    self._colorWidgetTable = {
      [EHitEffectColor.Default] = {
        self._wtGreen,
        self:ConvertColor(color_table[EHitEffectColor.Default].ColorAndOpacity)
      },
      [EHitEffectColor.Color1] = {
        self._wtPink,
        self:ConvertColor(color_table[EHitEffectColor.Color1].ColorAndOpacity)
      },
      [EHitEffectColor.Color2] = {
        self._wtBlue,
        self:ConvertColor(color_table[EHitEffectColor.Color2].ColorAndOpacity)
      },
      [EHitEffectColor.Color3] = {
        self._wtYellow,
        self:ConvertColor(color_table[EHitEffectColor.Color3].ColorAndOpacity)
      },
      [EHitEffectColor.Color4] = {
        self._wtRed,
        self:ConvertColor(color_table[EHitEffectColor.Color4].ColorAndOpacity)
      }
    }
    for _, info in pairs(self._colorWidgetTable) do
      info[1]:Wnd("DFImage_49", UIImage):SetColorAndOpacity(info[2])
    end
    self._selectWidget = self._colorWidgetTable[self._clientDisplaySetting.HitEffectColor][1]
    self:_SetColorEffectImage(self._clientDisplaySetting.HitEffectColor)
    self._selectWidget:SetIsChecked(true, false)
  end
end

-- Original source @SystemSettingDisplayPanel.lua, lines 145-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingDisplayPanel][string:_SetHitEffectColor]
SystemSettingDisplayPanel.SetHitEffectColor = function(self, value, isCheck)
  if value == self._clientDisplaySetting.HitEffectColor then
    self._selectWidget:SetIsChecked(true, false)
  else
    self._selectWidget:SetIsChecked(false, false)
    self._selectWidget = self._colorWidgetTable[value][1]
    self:_SetColorEffectImage(value)
  end
  DisplaySettingLogic.SetHitEffectColor(value)
  self:_RefreshEffectColor(value)
end

-- Original source @SystemSettingDisplayPanel.lua, lines 157-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingDisplayPanel][string:_SetColorEffectImage]
SystemSettingDisplayPanel.SetColorEffectImage = function(self, value)
  for index = 1, 3 do
    self._showColorWidgetTbl[index]:SetColorAndOpacity(self._colorWidgetTable[value][2])
  end
end

-- Original source @SystemSettingDisplayPanel.lua, lines 163-178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingDisplayPanel][string:OnShowBegin]
SystemSettingDisplayPanel.OnShowBegin = function(self)
  self:_InitSwitchStatus()
  self:InitSliderVal()
  self:_SetMarginBtnCheck(DisplaySettingLogic.GetIsUseDefaultMargin())
  DisplaySettingLogic.UpdateLevel()
  self:Init()
  self:VnHitEffectTweak()
  self._wtScrollBox:ScrollToStart()
  self._wtScrollBox:EndInertialscrolling()
  self:_RefreshEffectColor(self._clientDisplaySetting.HitEffectColor)
  if not LiteDownloadManager:IsHDDownloadStatus() and perfGearPipeline:GetQualityLevel() > 3 then
    Module.CommonTips:ShowSimpleTip(Module.SystemSetting.Config.Loc.DownloadHDTip)
  end
end

-- Original source @SystemSettingDisplayPanel.lua, lines 180-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingDisplayPanel][string:_RefreshEffectColor]
SystemSettingDisplayPanel.RefreshEffectColor = function(self, value)
  for key, info in pairs(self._colorWidgetTable) do
    if key == value then
      info[1]:SetIsChecked(true, false)
    else
      info[1]:SetIsChecked(false, false)
    end
  end
end

-- Original source @SystemSettingDisplayPanel.lua, lines 191-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingDisplayPanel][string:_SetCheckByIndex]
SystemSettingDisplayPanel.SetCheckByIndex = function(self, index)
  self._wtScrollBox:ScrollToStart()
  self._wtScrollBox:EndInertialscrolling()
  self._tabIndexFunc[index](self)
  self:PlayAnimation(self.WBP_SetUp_SoundPicture_in, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
end

-- Original source @SystemSettingDisplayPanel.lua, lines 198-259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingDisplayPanel][string:_BindSwitchStatusEvent]
SystemSettingDisplayPanel.BindSwitchStatusEvent = function(self)
  self._wtAutoOptimize:SetBtnClickByIndex(1, self._SetSwitchStatus, self, "AutoPowerOpt", true)
  self._wtAutoOptimize:SetBtnClickByIndex(2, self._SetSwitchStatus, self, "AutoPowerOpt", false)
  self._wtBloomQuality:SetBtnClickByIndex(1, self._SetSwitchStatus, self, "BloomQuality", true)
  self._wtBloomQuality:SetBtnClickByIndex(2, self._SetSwitchStatus, self, "BloomQuality", false)
  self._wtDOF:SetBtnClickByIndex(1, self._SetSwitchStatus, self, "DOF", true)
  self._wtDOF:SetBtnClickByIndex(2, self._SetSwitchStatus, self, "DOF", false)
  self._wtMSAANumSample:SetBtnClickByIndex(1, self._SetSwitchStatus, self, "MSAANumSample", true)
  self._wtMSAANumSample:SetBtnClickByIndex(2, self._SetSwitchStatus, self, "MSAANumSample", false)
  self._wtShadowQuality:SetBtnClickByIndex(1, self._SetSwitchStatus, self, "ShadowQuality", true)
  self._wtShadowQuality:SetBtnClickByIndex(2, self._SetSwitchStatus, self, "ShadowQuality", false)
  self._wtEnableLightShaft:SetBtnClickByIndex(1, self._SetSwitchStatus, self, "LightShaft", true)
  self._wtEnableLightShaft:SetBtnClickByIndex(2, self._SetSwitchStatus, self, "LightShaft", false)
  self._wtWaterReflection:SetBtnClickByIndex(1, self._SetSwitchStatus, self, "WaterReflection", true)
  self._wtWaterReflection:SetBtnClickByIndex(2, self._SetSwitchStatus, self, "WaterReflection", false)
  self._wtRayTrace:SetBtnClickByIndex(1, self._SetSwitchStatus, self, "RayTrace", true)
  self._wtRayTrace:SetBtnClickByIndex(2, self._SetSwitchStatus, self, "RayTrace", false)
  self._wtEyeProtection:SetBtnClickByIndex(1, function()
    DisplaySettingLogic.ProcessEyesProtection(true)
  end)
  self._wtEyeProtection:SetBtnClickByIndex(2, function()
    DisplaySettingLogic.ProcessEyesProtection(false)
  end)
  self._wtBtnCopyrightMusicPlayback:SetBtnClickByIndex(1, function()
    VolumeSettingLogic.ProcessCopyRightPlay(true)
  end)
  self._wtBtnCopyrightMusicPlayback:SetBtnClickByIndex(2, function()
    VolumeSettingLogic.ProcessCopyRightPlay(false)
  end)
  self._wtBtnSOLImmersion:SetBtnClickByIndex(1, function()
    VolumeSettingLogic.ProcessSOLImmersion(true)
  end)
  self._wtBtnSOLImmersion:SetBtnClickByIndex(2, function()
    VolumeSettingLogic.ProcessSOLImmersion(false)
  end)
  self._wtBtn3DBeHitAudio:SetBtnClickByIndex(1, function()
    VolumeSettingLogic.Process3DBeHitAudio(false)
  end)
  self._wtBtn3DBeHitAudio:SetBtnClickByIndex(2, function()
    VolumeSettingLogic.Process3DBeHitAudio(true)
  end)
  self._wt3DAudio:SetBtnClickByIndex(1, function()
    VolumeSettingLogic.Process3DAudioType(Module.SystemSetting.Config.E3DAudioType.DolbyAtoms, true)
  end)
  self._wt3DAudio:SetBtnClickByIndex(2, function()
    VolumeSettingLogic.Process3DAudioType(Module.SystemSetting.Config.E3DAudioType.Stereo, true)
  end)
  self._wtHRTFAudio:SetBtnClickByIndex(1, function()
    VolumeSettingLogic.ProcessHRTF(true)
    self:_CheckDolby()
  end)
  self._wtHRTFAudio:SetBtnClickByIndex(2, function()
    VolumeSettingLogic.ProcessHRTF(false)
    self:_CheckDolby()
  end)
  self._wtDisplayName:SetBtnClickByIndex(1, function()
    DisplaySettingLogic.SetShowNickName(true)
  end)
  self._wtDisplayName:SetBtnClickByIndex(2, function()
    DisplaySettingLogic.SetShowNickName(false)
  end)
  self._wtRouletteType:SetBtnClickByIndex(1, function()
    DisplaySettingLogic.SetRouletteType(ERoletteStyle.Normal)
  end)
  self._wtRouletteType:SetBtnClickByIndex(2, function()
    DisplaySettingLogic.SetRouletteType(ERoletteStyle.TransParent)
  end)
end

-- Original source @SystemSettingDisplayPanel.lua, lines 261-299.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingDisplayPanel][string:_InitSwitchStatus]
SystemSettingDisplayPanel.InitSwitchStatus = function(self)
  self._wtAutoOptimize:InitSettingBtnByBool(DisplaySettingLogic.GetSwitchStatus("AutoPowerOpt"))
  self._wtBloomQuality:InitSettingBtnByBool(DisplaySettingLogic.GetSwitchStatus("BloomQuality"))
  self._wtDOF:InitSettingBtnByBool(DisplaySettingLogic.GetSwitchStatus("DOF"))
  self._wtMSAANumSample:InitSettingBtnByBool(DisplaySettingLogic.GetSwitchStatus("MSAANumSample"))
  self._wtShadowQuality:InitSettingBtnByBool(DisplaySettingLogic.GetSwitchStatus("ShadowQuality"))
  self._wtEnableLightShaft:InitSettingBtnByBool(DisplaySettingLogic.GetSwitchStatus("LightShaft"))
  self._wtWaterReflection:InitSettingBtnByBool(DisplaySettingLogic.GetSwitchStatus("WaterReflection"))
  self._wtRayTrace:InitSettingBtnByBool(false)
  self._wtEyeProtection:InitSettingBtnByBool(self._clientDisplaySetting.bEyesProtection)
  local levelTbl = {
    [ELODLevel.Low] = 0,
    [ELODLevel.High] = 1,
    [ELODLevel.Superhigh] = 2
  }
  if 1 < self._clientVolumeSetting.ThreeDAudioType then
    self._clientVolumeSetting.ThreeDAudioType = 0
  end
  self:_CheckDolby()
  self._wtHRTFAudio:InitSettingBtnByBool(self._clientVolumeSetting.bHRTFAudio)
  self._wtAutoOptimize:SetIsEnabled(DisplaySettingLogic.GetSwitchMinLevel("AutoPowerOpt") <= perfGearPipeline:GetQualityLevel())
  self._wtBloomQuality:SetIsEnabled(DisplaySettingLogic.GetSwitchMinLevel("BloomQuality") <= perfGearPipeline:GetQualityLevel())
  self._wtDOF:SetIsEnabled(DisplaySettingLogic.GetSwitchMinLevel("DOF") <= perfGearPipeline:GetQualityLevel())
  self._wtMSAANumSample:SetIsEnabled(DisplaySettingLogic.GetSwitchMinLevel("MSAANumSample") <= perfGearPipeline:GetQualityLevel())
  self._wtShadowQuality:SetIsEnabled(DisplaySettingLogic.GetSwitchMinLevel("ShadowQuality") <= perfGearPipeline:GetQualityLevel())
  self._wtEnableLightShaft:SetIsEnabled(DisplaySettingLogic.GetSwitchMinLevel("LightShaft") <= perfGearPipeline:GetQualityLevel())
  self._wtWaterReflection:SetIsEnabled(DisplaySettingLogic.GetSwitchMinLevel("WaterReflection") <= perfGearPipeline:GetQualityLevel())
  self._wtRayTrace:SetIsEnabled(false)
  self._wtBtnCopyrightMusicPlayback:InitSettingBtnByBool(self._clientVolumeSetting.bCopyrightMusicPlayback)
  self._wtBtnSOLImmersion:InitSettingBtnByBool(self._clientVolumeSetting.bSOLImmersion)
  self._wtBtn3DBeHitAudio:InitSettingBtnByBool(not self._clientVolumeSetting.b3DBeHitAudio)
  self._wtDisplayName:InitSettingBtnByBool(self._clientDisplaySetting.bShowNickName)
  self._wtRouletteType:InitSettingBtnByEume(self._clientDisplaySetting.SOLMarkingRouletteStyle)
end

-- Original source @SystemSettingDisplayPanel.lua, lines 301-304.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingDisplayPanel][string:_SetSwitchStatus]
SystemSettingDisplayPanel.SetSwitchStatus = function(self, param, isOpen)
  DisplaySettingLogic.SetSwitchStatus(param, isOpen)
  self:_InitSwitchStatus()
end

-- Original source @SystemSettingDisplayPanel.lua, lines 306-309.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingDisplayPanel][string:_OpenPicturePanel]
SystemSettingDisplayPanel.OpenPicturePanel = function(self)
  self._wtPicture:Visible()
  self._wtSound:Collapsed()
end

-- Original source @SystemSettingDisplayPanel.lua, lines 311-316.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingDisplayPanel][string:_OpenSoundPanel]
SystemSettingDisplayPanel.OpenSoundPanel = function(self)
  self._wtPicture:Collapsed()
  self._wtSound:Visible()
  self._wt3DAudio:Wnd("wtDescBtn", UICheckBox):Visible()
  self:SetAudioTip()
end

-- Original source @SystemSettingDisplayPanel.lua, lines 318-331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingDisplayPanel][string:_CheckDolby]
SystemSettingDisplayPanel.CheckDolby = function(self)
  if self._clientVolumeSetting.bHRTFAudio == false then
    if UGPAudioStatics:IsDolbyAtmosSupported() then
      self._wt3DAudio:InitSettingBtnByEume(_3DAudioTbl[self._clientVolumeSetting.ThreeDAudioType], true)
      self._wt3DAudio:SetIsEnabled(true)
    else
      self._wt3DAudio:InitSettingBtnByEume(_3DAudioTbl[E3DAudioType.Stereo], true)
      self._wt3DAudio:SetIsEnabled(false, Module.SystemSetting.Config.Loc.DolbySupport)
    end
  else
    self._wt3DAudio:InitSettingBtnByEume(_3DAudioTbl[E3DAudioType.Stereo], true)
    self._wt3DAudio:SetIsEnabled(false)
  end
end

-- Original source @SystemSettingDisplayPanel.lua, lines 333-431.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingDisplayPanel][string:BindBtnEvent]
SystemSettingDisplayPanel.BindBtnEvent = function(self)
  self._wtQualityBg = self:Wnd("QualityBg", UIWidgetBase)
  self._wtFrameBg = self:Wnd("FrameBg", UIWidgetBase)
  self._wtStyleBg = self:Wnd("StyleBg", UIWidgetBase)
  self._wtSmooth = self:Wnd("Smooth", UIWidgetBase)
  self._wtBalance = self:Wnd("Balance", UIWidgetBase)
  self._wtHD = self:Wnd("HD", UIWidgetBase)
  self._wtUltraClear = self:Wnd("UltraClear", UIWidgetBase)
  self._wtUltraHD = self:Wnd("UltraHD", UIWidgetBase)
  self._wtUltraHD_Ultimate = self:Wnd("UltraHD_Ultimate", UIWidgetBase)
  self._wtSmooth:Wnd("Button_231", UIButton):Event("OnClicked", self._OnDisplayQuityClick, self, EPerfGearQualityLevel.EQuality_VeryLow)
  self._wtBalance:Wnd("Button_231", UIButton):Event("OnClicked", self._OnDisplayQuityClick, self, EPerfGearQualityLevel.EQuality_Low)
  self._wtHD:Wnd("Button_231", UIButton):Event("OnClicked", self._OnDisplayQuityClick, self, EPerfGearQualityLevel.EQuality_Medium)
  self._wtUltraClear:Wnd("Button_231", UIButton):Event("OnClicked", self._OnDisplayQuityClick, self, EPerfGearQualityLevel.EQuality_High)
  self._wtUltraHD:Wnd("Button_231", UIButton):Event("OnClicked", self._OnDisplayQuityClick, self, EPerfGearQualityLevel.EQuality_VeryHigh)
  self._wtUltraHD_Ultimate:Wnd("Button_231", UIButton):Event("OnClicked", self._OnDisplayQuityClick, self, EPerfGearQualityLevel.EQuality_CustomQuality1)
  self._wtLow = self:Wnd("Low", UIWidgetBase)
  self._wtMiddle = self:Wnd("Middle", UIWidgetBase)
  self._wtHigh = self:Wnd("High", UIWidgetBase)
  self._wtUltraHigh = self:Wnd("UltraHigh", UIWidgetBase)
  self._wtUltimate = self:Wnd("Ultimate", UIWidgetBase)
  self._wtUltimate_90 = self:Wnd("Ultimate_90", UIWidgetBase)
  self._wtUltimate_120 = self:Wnd("Ultimate_120", UIWidgetBase)
  self._wtUltimate_144 = self:Wnd("Ultimate_144", UIWidgetBase)
  self._wtUltimate_165 = self:Wnd("Ultimate_165", UIWidgetBase)
  self._wtLow:Wnd("Button_231", UIButton):Event("OnClicked", self._OnFrameQuityClick, self, EPerfGearQualityLevel.EQuality_VeryLow)
  self._wtMiddle:Wnd("Button_231", UIButton):Event("OnClicked", self._OnFrameQuityClick, self, EPerfGearQualityLevel.EQuality_Low)
  self._wtHigh:Wnd("Button_231", UIButton):Event("OnClicked", self._OnFrameQuityClick, self, EPerfGearQualityLevel.EQuality_Medium)
  self._wtUltraHigh:Wnd("Button_231", UIButton):Event("OnClicked", self._OnFrameQuityClick, self, EPerfGearQualityLevel.EQuality_High)
  self._wtUltimate:Wnd("Button_231", UIButton):Event("OnClicked", self._OnFrameQuityClick, self, EPerfGearQualityLevel.EQuality_VeryHigh)
  self._wtUltimate_90:Wnd("Button_231", UIButton):Event("OnClicked", self._OnFrameQuityClick, self, EPerfGearQualityLevel.EQuality_Custom90)
  self._wtUltimate_120:Wnd("Button_231", UIButton):Event("OnClicked", self._OnFrameQuityClick, self, EPerfGearQualityLevel.EQuality_Custom120)
  self._wtUltimate_144:Wnd("Button_231", UIButton):Event("OnClicked", self._OnFrameQuityClick, self, EPerfGearQualityLevel.EQuality_Custom144)
  self._wtUltimate_165:Wnd("Button_231", UIButton):Event("OnClicked", self._OnFrameQuityClick, self, EPerfGearQualityLevel.EQuality_Custom165)
  self._wtRealistic = self:Wnd("Realistic", UIWidgetBase)
  self._wtFilm = self:Wnd("Film", UIWidgetBase)
  self._wtSoft = self:Wnd("Soft", UIWidgetBase)
  self._wtColorful = self:Wnd("ColorFul", UIWidgetBase)
  self._wtRealistic:Wnd("Button_231", UIButton):Event("OnClicked", self._OnDisplayStyle, self, "Realistic")
  self._wtFilm:Wnd("Button_231", UIButton):Event("OnClicked", self._OnDisplayStyle, self, "Film")
  self._wtSoft:Wnd("Button_231", UIButton):Event("OnClicked", self._OnDisplayStyle, self, "Soft")
  self._wtColorful:Wnd("Button_231", UIButton):Event("OnClicked", self._OnDisplayStyle, self, "Colorful")
  self._wtSafeZone:BindMouseEndCallBack(self.FlushConfig, self)
  self._wtVolumeAll = self:Wnd("VolumeAll", UIWidgetBase)
  self._wtVolumeMusic = self:Wnd("VolumeMusic", UIWidgetBase)
  self._wtVolumeSFX = self:Wnd("VolumeSFX", UIWidgetBase)
  self._wtVolumeUI = self:Wnd("VolumeUI", UIWidgetBase)
  self._wtVolumeCG = self:Wnd("VolumeVideo", UIWidgetBase)
  self._wtVolumeVO = self:Wnd("VolumeVO", UIWidgetBase)
  self._wtEarpieceVolume = self:Wnd("EarpieceVolume", UIWidgetBase)
  self._wtMicrophoneVolume = self:Wnd("MicrophoneVolume", UIWidgetBase)
end

-- Original source @SystemSettingDisplayPanel.lua, lines 433-444.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingDisplayPanel][string:InitSliderVal]
SystemSettingDisplayPanel.InitSliderVal = function(self)
  self._wtScreenVibrates:InitSettingSlider(20, 100, self._clientDisplaySetting.ScreenVibrates, nil, DisplaySettingLogic.ProcessScreenVibrates)
  self._wtSafeZone:InitSettingSlider(0, 100, self._clientDisplaySetting.HudSafeZone, nil, DisplaySettingLogic.ProcessHudSafeZoneValue)
  self._wtVolumeAll:InitVolumeSlider(self._clientVolumeSetting.VolumeAll, VolumeSettingLogic.ProcessVolumeAll)
  self._wtVolumeMusic:InitVolumeSlider(self._clientVolumeSetting.VolumeMusic, VolumeSettingLogic.ProcessVolumeMusic)
  self._wtVolumeSFX:InitVolumeSlider(self._clientVolumeSetting.VolumeSFX, VolumeSettingLogic.ProcessVolumeSFX)
  self._wtVolumeUI:InitVolumeSlider(self._clientVolumeSetting.VolumeUI, VolumeSettingLogic.ProcessVolumeUI)
  self._wtVolumeCG:InitVolumeSlider(self._clientVolumeSetting.Volume_CG, VolumeSettingLogic.ProcessVolumeCG)
  self._wtVolumeVO:InitVolumeSlider(self._clientVolumeSetting.VolumeVO, VolumeSettingLogic.ProcessVolumeVO)
  self._wtEarpieceVolume:InitVolumeSlider(self._clientVolumeSetting.EarpieceVolume, VolumeSettingLogic.ProcessEarpieceVolume)
  self._wtMicrophoneVolume:InitVolumeSlider(self._clientVolumeSetting.MicrophoneVolume, VolumeSettingLogic.ProcessMicrophoneVolume)
end

-- Original source @SystemSettingDisplayPanel.lua, lines 446-509.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingDisplayPanel][string:_InitData]
SystemSettingDisplayPanel.InitData = function(self)
  self._shieldDisplayQuity = {}
  self._displayQuity2Btn = {
    [EPerfGearQualityLevel.EQuality_VeryLow] = self._wtSmooth,
    [EPerfGearQualityLevel.EQuality_Low] = self._wtBalance,
    [EPerfGearQualityLevel.EQuality_Medium] = self._wtHD,
    [EPerfGearQualityLevel.EQuality_High] = self._wtUltraClear,
    [EPerfGearQualityLevel.EQuality_VeryHigh] = self._wtUltraHD,
    [EPerfGearQualityLevel.EQuality_CustomQuality1] = self._wtUltraHD_Ultimate
  }
  self._frameQuity2Btn = {
    [EPerfGearQualityLevel.EQuality_VeryLow] = self._wtLow,
    [EPerfGearQualityLevel.EQuality_Low] = self._wtMiddle,
    [EPerfGearQualityLevel.EQuality_Medium] = self._wtHigh,
    [EPerfGearQualityLevel.EQuality_High] = self._wtUltraHigh,
    [EPerfGearQualityLevel.EQuality_VeryHigh] = self._wtUltimate,
    [EPerfGearQualityLevel.EQuality_Custom90] = self._wtUltimate_90,
    [EPerfGearQualityLevel.EQuality_Custom120] = self._wtUltimate_120,
    [EPerfGearQualityLevel.EQuality_Custom144] = self._wtUltimate_144,
    [EPerfGearQualityLevel.EQuality_Custom165] = self._wtUltimate_165
  }
  local unSupportQualityTbl = DisplaySettingLogic.GetDeviceUnSupportQualityLevel()
  local unSupportFPSTbl = DisplaySettingLogic.GetDeviceUnSupportFPSLevel()
  for _, value in pairs(unSupportQualityTbl) do
    self._displayQuity2Btn[value]:SetIsEnabled(false)
  end
  for _, value in pairs(unSupportFPSTbl) do
    self._frameQuity2Btn[value]:SetIsEnabled(false)
  end
  if unSupportQualityTbl[0] then
    self._maxQuality = unSupportQualityTbl[0] - 1
  end
  if unSupportFPSTbl[0] then
    self._maxFPS = unSupportFPSTbl[0] - 1
  end
  self._displayStyle2Btn = {
    Realistic = self._wtRealistic,
    Film = self._wtFilm,
    Soft = self._wtSoft,
    Colorful = self._wtColorful
  }
  self._lastSelected = {
    [EDisplayType.Quality] = nil,
    [EDisplayType.Frame] = nil,
    [EDisplayType.Style] = nil
  }
  for _, level in ipairs(self._shieldDisplayQuity) do
    self._displayQuity2Btn[level]:SetIsEnabled(false)
  end
end

-- Original source @SystemSettingDisplayPanel.lua, lines 511-513.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingDisplayPanel][string:OnOpen]
SystemSettingDisplayPanel.OnOpen = function(self)
  self:_InitData()
end

-- Original source @SystemSettingDisplayPanel.lua, lines 515-538.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingDisplayPanel][string:OnClose]
SystemSettingDisplayPanel.OnClose = function(self)
  self._displayQuity2Btn = {
    [EPerfGearQualityLevel.EQuality_VeryLow] = nil,
    [EPerfGearQualityLevel.EQuality_Low] = nil,
    [EPerfGearQualityLevel.EQuality_Medium] = nil,
    [EPerfGearQualityLevel.EQuality_High] = nil,
    [EPerfGearQualityLevel.EQuality_VeryHigh] = nil,
    [EPerfGearQualityLevel.EQuality_CustomQuality1] = nil
  }
  self._frameQuity2Btn = {
    [EPerfGearQualityLevel.EQuality_VeryLow] = nil,
    [EPerfGearQualityLevel.EQuality_Low] = nil,
    [EPerfGearQualityLevel.EQuality_Medium] = nil,
    [EPerfGearQualityLevel.EQuality_High] = nil,
    [EPerfGearQualityLevel.EQuality_VeryHigh] = nil,
    [EPerfGearQualityLevel.EQuality_Custom90] = nil,
    [EPerfGearQualityLevel.EQuality_Custom120] = nil,
    [EPerfGearQualityLevel.EQuality_Custom144] = nil,
    [EPerfGearQualityLevel.EQuality_Custom165] = nil
  }
end

-- Original source @SystemSettingDisplayPanel.lua, lines 540-543.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingDisplayPanel][string:FlushConfig]
SystemSettingDisplayPanel.FlushConfig = function(self)
  DisplaySettingLogic.SaveFlushConfig()
  Module.CommonTips:ShowSimpleTip(Module.SystemSetting.Config.Loc.RemakeGameConfig)
end

-- Original source @SystemSettingDisplayPanel.lua, lines 546-551.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingDisplayPanel][string:Init]
SystemSettingDisplayPanel.Init = function(self)
  self:CheckQuality()
  self:_UpdateDisplayQualitySelected(self._displayQuity2Btn[perfGearPipeline:GetQualityLevel()], EDisplayType.Quality)
  self:_UpdateDisplayQualitySelected(self._frameQuity2Btn[perfGearPipeline:GetFPSLevel()], EDisplayType.Frame)
  self:_UpdateDisplayQualitySelected(self._displayStyle2Btn[self._clientDisplaySetting.DisplayStyle], EDisplayType.Style)
end

-- Original source @SystemSettingDisplayPanel.lua, lines 554-556.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingDisplayPanel][string:Reset]
SystemSettingDisplayPanel.Reset = function(self)
end

-- Original source @SystemSettingDisplayPanel.lua, lines 558-565.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingDisplayPanel][string:ConvertColor]
SystemSettingDisplayPanel.ConvertColor = function(self, linearColor)
  local hsv_color = UKismetMathLibrary.RGBLinearToHSV(linearColor)
  local h = hsv_color.R
  local s = hsv_color.G
  local v = hsv_color.B
  local a = hsv_color.A
  return UKismetMathLibrary.HSVToRGB(h, s, math.clamp(v, 0, 1), a)
end

-- Original source @SystemSettingDisplayPanel.lua, lines 567-575.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingDisplayPanel][string:CheckQuality]
SystemSettingDisplayPanel.CheckQuality = function(self)
  if not LiteDownloadManager:IsHDDownloadStatus() and perfGearPipeline:GetQualityLevel() >= EPerfGearQualityLevel.EQuality_VeryHigh then
    Module.CommonTips:ShowSimpleTip(Module.SystemSetting.Config.Loc.NeedDownloadHDpack)
    self:_OnDisplayQuityChanged(EPerfGearQualityLevel.EQuality_High)
    return
  end
end

-- Original source @SystemSettingDisplayPanel.lua, lines 577-585.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingDisplayPanel][string:_SetMarginBtnCheck]
SystemSettingDisplayPanel.SetMarginBtnCheck = function(self, bUseDefaultMargin)
  if bUseDefaultMargin then
    self._wtAutoMargin:SetSelectedView(true)
    self._wtCustomMargin:SetSelectedView(false)
  else
    self._wtAutoMargin:SetSelectedView(false)
    self._wtCustomMargin:SetSelectedView(true)
  end
end

-- Original source @SystemSettingDisplayPanel.lua, lines 587-597.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingDisplayPanel][string:CheckDefaultMarginBtn]
SystemSettingDisplayPanel.CheckDefaultMarginBtn = function(self, bUseDefaultMargin)
  DisplaySettingLogic.ProcessUseDefaultMargin(bUseDefaultMargin)
  if not bUseDefaultMargin then
    if DisplaySettingLogic.CanUseSafeZoneAdjust() then
      Facade.UIManager:AsyncShowUI(UIName2ID.CustomSafezoneMain, nil, nil)
    else
      Module.CommonTips:ShowSimpleTip(Module.SystemSetting.Config.Loc.ForbidSafeZoneAdjust)
    end
  end
  self:_SetMarginBtnCheck(bUseDefaultMargin)
end

-- Original source @SystemSettingDisplayPanel.lua, lines 605-615.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingDisplayPanel][string:_UpdateDisplayQualitySelected]
SystemSettingDisplayPanel.UpdateDisplayQualitySelected = function(self, item, displayType)
  if self._lastSelected[displayType] then
    self._lastSelected[displayType]:SetSelectedView(false)
  end
  if not item then
    return
  end
  self._lastSelected[displayType] = item
  item:SetSelectedView(true)
end

-- Original source @SystemSettingDisplayPanel.lua, lines 618-657.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingDisplayPanel][string:_OnDisplayQuityClick]
SystemSettingDisplayPanel.OnDisplayQuityClick = function(self, perfGearQualityLevel)
  if not LiteDownloadManager:IsHDDownloadStatus() and perfGearQualityLevel >= EPerfGearQualityLevel.EQuality_VeryHigh then
    Module.CommonTips:ShowSimpleTip(Module.SystemSetting.Config.Loc.NeedDownloadHDpack)
    if self._lastSelectedQuality then
      perfGearQualityLevel = self._lastSelectedQuality
    else
      perfGearQualityLevel = DisplaySettingLogic.InitDisplayQuality
    end
    self:_OnDisplayQuityChanged(perfGearQualityLevel)
    return
  end
  local cvar = DFMSystemSettingHelper:GetCVarDiscardUnusedQualityLevels()
  local maxQuality = DisplaySettingLogic.GetMaxQualityLevelByFPS(DisplaySettingLogic.InitFrameQuality)
  if perfGearQualityLevel > maxQuality then
    local function confirmHandle()
      local maxFPS = DisplaySettingLogic.GetMaxFPSLevelByQulaity(perfGearQualityLevel)
      
      self:_OnFrameQuityClick(maxFPS)
      Module.CommonTips:ShowSimpleTip(Module.SystemSetting.Config.Loc.fPSChangeSucess)
      self:_OnDisplayQuityChanged(perfGearQualityLevel)
    end
    
    local function cancelHandle()
      if self._lastSelectedQuality then
        perfGearQualityLevel = self._lastSelectedQuality
      else
        perfGearQualityLevel = DisplaySettingLogic.InitDisplayQuality
      end
      self:_OnDisplayQuityChanged(perfGearQualityLevel)
    end
    
    Module.CommonTips:ShowConfirmWindow(Module.SystemSetting.Config.Loc.inSufficientFPS, confirmHandle, cancelHandle, Module.SystemSetting.Config.Loc.cancelBtnText, Module.SystemSetting.Config.Loc.confirmBtnText)
  else
    self:_OnDisplayQuityChanged(perfGearQualityLevel)
  end
end

-- Original source @SystemSettingDisplayPanel.lua, lines 659-673.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingDisplayPanel][string:_OnDisplayQuityChanged]
SystemSettingDisplayPanel.OnDisplayQuityChanged = function(self, perfGearQualityLevel)
  if self._displayQuity2Btn[perfGearQualityLevel] ~= self._lastSelected[EDisplayType.Quality] then
    if DFMSystemSettingHelper and DFMSystemSettingHelper:GetCVarDiscardUnusedQualityLevels() == 1 then
      Module.CommonTips:ShowSimpleTip(Module.SystemSetting.Config.Loc.Display.quityNeedReset)
    else
      Module.CommonTips:ShowSimpleTip(Module.SystemSetting.Config.Loc.Display.quity)
    end
  end
  Facade.ResourceManager:SetUILodLevel(perfGearQualityLevel)
  DisplaySettingLogic.ProcessDisplayQuity(perfGearQualityLevel)
  self:_UpdateDisplayQualitySelected(self._displayQuity2Btn[perfGearQualityLevel], EDisplayType.Quality)
  self:_InitSwitchStatus()
  self._lastSelectedQuality = perfGearQualityLevel
end

-- Original source @SystemSettingDisplayPanel.lua, lines 677-700.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingDisplayPanel][string:_OnFrameQuityClick]
SystemSettingDisplayPanel.OnFrameQuityClick = function(self, perfGearQualityLevel)
  if self._frameQuity2Btn[perfGearQualityLevel] ~= self._lastSelected[EDisplayType.Frame] then
    Module.CommonTips:ShowSimpleTip(Module.SystemSetting.Config.Loc.Display.frame)
  end
  self:_UpdateDisplayQualitySelected(self._frameQuity2Btn[perfGearQualityLevel], EDisplayType.Frame)
  DisplaySettingLogic.ProcessFrameQuity(perfGearQualityLevel)
  local maxFPS = DisplaySettingLogic.GetMaxFPSLevelByQulaity(DisplaySettingLogic.InitDisplayQuality)
  if perfGearQualityLevel > maxFPS then
    local maxQuality = DisplaySettingLogic.GetMaxQualityLevelByFPS(perfGearQualityLevel)
    self:_OnDisplayQuityClick(maxQuality)
    Module.CommonTips:ShowSimpleTip(Module.SystemSetting.Config.Loc.checkMaxFPS)
  end
end

-- Original source @SystemSettingDisplayPanel.lua, lines 703-717.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingDisplayPanel][string:SetAudioTip]
SystemSettingDisplayPanel.SetAudioTip = function(self)
  if UGPAudioStatics:IsAudioMuted() then
    self._wtAudioTipTxt:SetText(Module.SystemSetting.Config.Loc.AudioTipTxt_Mute)
    if UGPAudioStatics:IsMonoAudioEnabled_Mobile() then
      self._wtAudioTipTxt:SetText(Module.SystemSetting.Config.Loc.AudioTipTxt_Multi)
    end
    self._wtAudioTipPanel:SelfHitTestInvisible()
  elseif UGPAudioStatics:IsMonoAudioEnabled_Mobile() then
    self._wtAudioTipTxt:SetText(Module.SystemSetting.Config.Loc.AudioTipTxt_Single)
    self._wtAudioTipPanel:SelfHitTestInvisible()
  else
    self._wtAudioTipPanel:Collapsed()
  end
end

-- Original source @SystemSettingDisplayPanel.lua, lines 720-726.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingDisplayPanel][string:_OnDisplayStyle]
SystemSettingDisplayPanel.OnDisplayStyle = function(self, displayStyleType)
  if self._displayStyle2Btn[displayStyleType] ~= self._lastSelected[EDisplayType.Style] then
    Module.CommonTips:ShowSimpleTip(Module.SystemSetting.Config.Loc.Display.style)
  end
  self:_UpdateDisplayQualitySelected(self._displayStyle2Btn[displayStyleType], EDisplayType.Style)
  DisplaySettingLogic.ProcessDisplayStyle(displayStyleType)
end

-- Original source @SystemSettingDisplayPanel.lua, lines 729-739.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingDisplayPanel][string:VnHitEffectTweak]
SystemSettingDisplayPanel.VnHitEffectTweak = function(self)
  if Server.SDKInfoServer:IsRegionVietnam() then
    self._wtGreen:Collapsed()
    if self._clientDisplaySetting.HitEffectColor == EHitEffectColor.Default then
      self:_SetHitEffectColor(EHitEffectColor.Color4)
      self._selectWidget:SetIsChecked(true, false)
    end
  end
end

return SystemSettingDisplayPanel
