-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.SystemSettingVolumePanel
-- Debug sources: @SystemSettingVolumePanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingVolumePanel = {}

-- Original source @SystemSettingVolumePanel.lua, lines 26-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingVolumePanel][string:Ctor]
SystemSettingVolumePanel.Ctor = function(self)
  self._lastSelectedItem = nil
  self._lastBtnInitFunc = nil
  self._clientVolumeSetting = ClientVolumeSetting.Get(GetWorld())
  self._maxValue = self._clientVolumeSetting.VolumeMax
  self._minValue = self._clientVolumeSetting.VolumeMin
  self:BindBtnEvent()
  self.onClickBtn = nil
end

-- Original source @SystemSettingVolumePanel.lua, lines 37-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingVolumePanel][string:BindBtnEvent]
SystemSettingVolumePanel.BindBtnEvent = function(self)
  self._wtVolumeAll = self:Wnd("VolumeAll", SettingSlider)
  self._wtVolumeAll:InitVolumeSlider(self._clientVolumeSetting.VolumeAll, VolumeSettingLogic.ProcessVolumeAll, self)
  self._wtVolumeMusic = self:Wnd("VolumeMusic", SettingSlider)
  self._wtVolumeMusic:InitVolumeSlider(self._clientVolumeSetting.VolumeMusic, VolumeSettingLogic.ProcessVolumeMusic, self)
  self._wtVolumeSFX = self:Wnd("VolumeSFX", SettingSlider)
  self._wtVolumeSFX:InitVolumeSlider(self._clientVolumeSetting.VolumeSFX, VolumeSettingLogic.ProcessVolumeSFX, self)
  self._wtVolumeUI = self:Wnd("VolumeUI", SettingSlider)
  self._wtVolumeUI:InitVolumeSlider(self._clientVolumeSetting.VolumeUI, VolumeSettingLogic.ProcessVolumeUI, self)
  self._wtVolumeVO = self:Wnd("VolumeVO", SettingSlider)
  self._wtVolumeVO:InitVolumeSlider(self._clientVolumeSetting.VolumeVO, VolumeSettingLogic.ProcessVolumeVO, self)
  self._wtEarpieceVolume = self:Wnd("EarpieceVolume", SettingSlider)
  self._wtEarpieceVolume:InitVolumeSlider(self._clientVolumeSetting.EarpieceVolume, VolumeSettingLogic.ProcessEarpieceVolume, self)
  self._wtMicrophoneVolume = self:Wnd("MicrophoneVolume", SettingSlider)
  self._wtMicrophoneVolume:InitVolumeSlider(self._clientVolumeSetting.MicrophoneVolume, VolumeSettingLogic.ProcessMicrophoneVolume, self)
  self._wtBtnVolumeLevel = self:Wnd("VolumeLevel", UIWidgetBase)
  self._wtBtnVolumeLevelLow = self._wtBtnVolumeLevel:Wnd("One", UIWidgetBase)
  self._wtBtnVolumeLevelHigh = self._wtBtnVolumeLevel:Wnd("Two", UIWidgetBase)
  self._wtBtnVolumeLevelSuperhigh = self._wtBtnVolumeLevel:Wnd("Three", UIWidgetBase)
  self._wtBtnVolumeLevelLow:Wnd("Button_231", UIButton):Event("OnClicked", self._OnVolumeLevel, self, ELODLevel.Low, ECallerType.Button)
  self._wtBtnVolumeLevelHigh:Wnd("Button_231", UIButton):Event("OnClicked", self._OnVolumeLevel, self, ELODLevel.High, ECallerType.Button)
  self._wtBtnVolumeLevelSuperhigh:Wnd("Button_231", UIButton):Event("OnClicked", self._OnVolumeLevel, self, ELODLevel.Superhigh, ECallerType.Button)
  self:BindPCAudioPreset()
end

-- Original source @SystemSettingVolumePanel.lua, lines 75-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingVolumePanel][string:OnOpen]
SystemSettingVolumePanel.OnOpen = function(self)
  self:Init()
  self:_OnVolumeLevel()
  self:_OnAudioPrestPC()
end

-- Original source @SystemSettingVolumePanel.lua, lines 81-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingVolumePanel][string:_OnVolumeLevel]
SystemSettingVolumePanel.OnVolumeLevel = function(self, level, CallerType)
  level = setdefault(level, self._clientVolumeSetting.LODLevel)
  self.VolumeLevel.One:SetSelectedView(false)
  self.VolumeLevel.Two:SetSelectedView(false)
  self.VolumeLevel.Three:SetSelectedView(false)
  if level == ELODLevel.Low then
    self.VolumeLevel.One:SetSelectedView(true)
  elseif level == ELODLevel.High then
    self.VolumeLevel.Two:SetSelectedView(true)
  elseif level == ELODLevel.Superhigh then
    self.VolumeLevel.Three:SetSelectedView(true)
  end
  if CallerType == ECallerType.Button then
    VolumeSettingLogic.ProcessLODLevel(level)
  end
end

-- Original source @SystemSettingVolumePanel.lua, lines 108-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingVolumePanel][string:OnClose]
SystemSettingVolumePanel.OnClose = function(self)
end

-- Original source @SystemSettingVolumePanel.lua, lines 114-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingVolumePanel][string:BindPCAudioPreset]
SystemSettingVolumePanel.BindPCAudioPreset = function(self)
  logerror("SystemSettingVolumePanel:BindPCAudioPreset")
  self._wtBtnAudioPrestPC = self:Wnd("AudioPresetPC", UIWidgetBase)
  self._wtBtnAudioPrestPCLoudspeaker = self._wtBtnAudioPrestPC:Wnd("One", UIWidgetBase)
  self._wtBtnAudioPrestPCEarphoneStereo = self._wtBtnAudioPrestPC:Wnd("Two", UIWidgetBase)
  self._wtBtnAudioPrestPCEarphoneDolbyAtmos = self._wtBtnAudioPrestPC:Wnd("Three", UIWidgetBase)
  self._wtBtnAudioPrestPCLoudspeaker:Wnd("Button_231", UIButton):Event("OnClicked", self._OnAudioPrestPC, self, EAudioMasteringPCType.HomeCinema, ECallerType.Button)
  self._wtBtnAudioPrestPCEarphoneStereo:Wnd("Button_231", UIButton):Event("OnClicked", self._OnAudioPrestPC, self, EAudioMasteringPCType.Headphones, ECallerType.Button)
  self._wtBtnAudioPrestPCEarphoneDolbyAtmos:Wnd("Button_231", UIButton):Event("OnClicked", self._OnAudioPrestPC, self, EAudioMasteringPCType.NightMode, ECallerType.Button)
end

-- Original source @SystemSettingVolumePanel.lua, lines 125-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingVolumePanel][string:_OnAudioPrestPC]
SystemSettingVolumePanel.OnAudioPrestPC = function(self, presetType, CallerType)
  logerror("SystemSettingVolumePanel:_OnAudioPrestPC")
  presetType = setdefault(presetType, self._clientVolumeSetting.PCAudioPreset)
  self._wtBtnAudioPrestPC.One:SetSelectedView(false)
  self._wtBtnAudioPrestPC.Two:SetSelectedView(false)
  self._wtBtnAudioPrestPC.Three:SetSelectedView(false)
  if UDFMAudioMastering ~= nil then
    if presetType == EAudioMasteringPCType.HomeCinema then
      self._wtBtnAudioPrestPC.One:SetSelectedView(true)
      UDFMAudioMastering.SetPCHomeCinema()
    elseif presetType == EAudioMasteringPCType.Headphones then
      self._wtBtnAudioPrestPC.Two:SetSelectedView(true)
      UDFMAudioMastering.SetPCHeadphones()
    elseif presetType == EAudioMasteringPCType.NightMode then
      self._wtBtnAudioPrestPC.Three:SetSelectedView(true)
      UDFMAudioMastering.SetPCNightMode()
    end
  end
  if CallerType == ECallerType.Button then
    VolumeSettingLogic.ProcessAudioMasteringPC(presetType)
  end
end

return SystemSettingVolumePanel
