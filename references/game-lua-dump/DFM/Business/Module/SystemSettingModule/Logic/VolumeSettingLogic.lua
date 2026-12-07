-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.VolumeSettingLogic
-- Debug sources: @VolumeSettingLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local VolumeSettingLogic = {}

-- Original source @VolumeSettingLogic.lua, lines 15-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.VolumeSettingLogic][string:ProcessVolumeAll]
VolumeSettingLogic.ProcessVolumeAll = function(value)
  if clientVolumeSetting then
    clientVolumeSetting.VolumeAll = value
    UGPAudioStatics.SetGlobalRTPCByName("Volume_All", value, 0)
    clientVolumeSetting:SaveDataConfig()
    Module.SystemSetting.Config.Event.evtSettingVolumeChanged:Invoke()
  end
end

-- Original source @VolumeSettingLogic.lua, lines 25-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.VolumeSettingLogic][string:GetVolumeAll]
VolumeSettingLogic.GetVolumeAll = function()
  if clientVolumeSetting and clientVolumeSetting.VolumeAll then
    local VolumeAll = 0
    VolumeAll = clientVolumeSetting.VolumeAll
    return VolumeAll
  end
end

-- Original source @VolumeSettingLogic.lua, lines 34-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.VolumeSettingLogic][string:ProcessVolumeMusic]
VolumeSettingLogic.ProcessVolumeMusic = function(value)
  if clientVolumeSetting then
    clientVolumeSetting.VolumeMusic = value
    Module.SystemSetting.Field:SetVolumeMusic(value)
    UGPAudioStatics.SetGlobalRTPCByName("Volume_Music", value, 0)
    clientVolumeSetting:SaveDataConfig()
    Module.SystemSetting.Config.Event.evtSettingVolumeChanged:Invoke()
  end
end

-- Original source @VolumeSettingLogic.lua, lines 45-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.VolumeSettingLogic][string:ProcessVolumeMusic_temp]
VolumeSettingLogic.ProcessVolumeMusic_temp = function(value)
  if clientVolumeSetting and value then
    clientVolumeSetting.VolumeMusic = value
    UGPAudioStatics.SetGlobalRTPCByName("Volume_Music", value, 0)
    Module.SystemSetting.Config.Event.evtSettingVolumeChanged:Invoke()
  end
end

-- Original source @VolumeSettingLogic.lua, lines 53-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.VolumeSettingLogic][string:ProcessCopyRightPlay]
VolumeSettingLogic.ProcessCopyRightPlay = function(bOpen)
  if clientVolumeSetting then
    clientVolumeSetting.bCopyrightMusicPlayback = bOpen
    if bOpen then
      UGPAudioStatics.SetGlobalRTPCByName("Music_Copyright_Mute", 1, 0)
    else
      UGPAudioStatics.SetGlobalRTPCByName("Music_Copyright_Mute", 0, 0)
    end
    clientVolumeSetting:SaveDataConfig()
  end
end

-- Original source @VolumeSettingLogic.lua, lines 65-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.VolumeSettingLogic][string:ProcessSOLImmersion]
VolumeSettingLogic.ProcessSOLImmersion = function(bOpen)
  if clientVolumeSetting then
    clientVolumeSetting.bSOLImmersion = bOpen
    clientVolumeSetting:SaveDataConfig()
  end
end

-- Original source @VolumeSettingLogic.lua, lines 72-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.VolumeSettingLogic][string:Process3DBeHitAudio]
VolumeSettingLogic.Process3DBeHitAudio = function(bOpen)
  if clientVolumeSetting then
    clientVolumeSetting.b3DBeHitAudio = bOpen
    clientVolumeSetting:SaveDataConfig()
  end
end

-- Original source @VolumeSettingLogic.lua, lines 80-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.VolumeSettingLogic][string:ProcessVolumeSFX]
VolumeSettingLogic.ProcessVolumeSFX = function(value)
  if clientVolumeSetting then
    clientVolumeSetting.VolumeSFX = value
    UGPAudioStatics.SetGlobalRTPCByName("Volume_SFX", value, 0)
    clientVolumeSetting:SaveDataConfig()
    Module.SystemSetting.Config.Event.evtSettingVolumeChanged:Invoke()
  end
end

-- Original source @VolumeSettingLogic.lua, lines 90-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.VolumeSettingLogic][string:GetVolumeSFX]
VolumeSettingLogic.GetVolumeSFX = function()
  if clientVolumeSetting and clientVolumeSetting.VolumeSFX then
    local VolumeSFX = 0
    VolumeSFX = clientVolumeSetting.VolumeSFX
    return VolumeSFX
  end
end

-- Original source @VolumeSettingLogic.lua, lines 99-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.VolumeSettingLogic][string:ProcessVolumeUI]
VolumeSettingLogic.ProcessVolumeUI = function(value)
  if clientVolumeSetting then
    clientVolumeSetting.VolumeUI = value
    UGPAudioStatics.SetGlobalRTPCByName("Volume_UI", value, 0)
    clientVolumeSetting:SaveDataConfig()
    Module.SystemSetting.Config.Event.evtSettingVolumeChanged:Invoke()
  end
end

-- Original source @VolumeSettingLogic.lua, lines 109-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.VolumeSettingLogic][string:GetVolumeUI]
VolumeSettingLogic.GetVolumeUI = function()
  if clientVolumeSetting and clientVolumeSetting.VolumeUI then
    local VolumeUI = 0
    VolumeUI = clientVolumeSetting.VolumeUI
    return VolumeUI
  end
end

-- Original source @VolumeSettingLogic.lua, lines 118-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.VolumeSettingLogic][string:ProcessVolumeCG]
VolumeSettingLogic.ProcessVolumeCG = function(value)
  if clientVolumeSetting then
    clientVolumeSetting.Volume_CG = value
    UGPAudioStatics.SetGlobalRTPCByName("Volume_CG", value, 0)
    clientVolumeSetting:SaveDataConfig()
    Module.SystemSetting.Config.Event.evtSettingVolumeChanged:Invoke()
  end
end

-- Original source @VolumeSettingLogic.lua, lines 128-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.VolumeSettingLogic][string:ProcessVolumeVO]
VolumeSettingLogic.ProcessVolumeVO = function(value)
  if clientVolumeSetting then
    clientVolumeSetting.VolumeVO = value
    UGPAudioStatics.SetGlobalRTPCByName("Volume_VO", value, 0)
    clientVolumeSetting:SaveDataConfig()
  end
end

-- Original source @VolumeSettingLogic.lua, lines 137-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.VolumeSettingLogic][string:ProcessEarpieceVolume]
VolumeSettingLogic.ProcessEarpieceVolume = function(value)
  if clientVolumeSetting then
    clientVolumeSetting.EarpieceVolume = value
    UGPAudioStatics.SetGlobalRTPCByName("Volume_GVoice", value, 0)
    clientVolumeSetting:SaveDataConfig()
  end
  Module.GVoice:SetSpeakerVolume(math.ceil(value))
end

-- Original source @VolumeSettingLogic.lua, lines 147-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.VolumeSettingLogic][string:ProcessMicrophoneVolume]
VolumeSettingLogic.ProcessMicrophoneVolume = function(value)
  if clientVolumeSetting then
    clientVolumeSetting.MicrophoneVolume = value
    clientVolumeSetting:SaveDataConfig()
  end
  Module.GVoice:SetMicrophoneVolume(math.ceil(value))
end

-- Original source @VolumeSettingLogic.lua, lines 155-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.VolumeSettingLogic][string:GetSpeakerVolume]
VolumeSettingLogic.GetSpeakerVolume = function()
  if clientVolumeSetting then
    return clientVolumeSetting.EarpieceVolume
  end
  return nil
end

-- Original source @VolumeSettingLogic.lua, lines 162-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.VolumeSettingLogic][string:GetMicrophoneVolume]
VolumeSettingLogic.GetMicrophoneVolume = function()
  if clientVolumeSetting then
    return clientVolumeSetting.MicrophoneVolume
  end
  return nil
end

-- Original source @VolumeSettingLogic.lua, lines 170-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.VolumeSettingLogic][string:ProcessLODLevel]
VolumeSettingLogic.ProcessLODLevel = function(level)
  if clientVolumeSetting then
    clientVolumeSetting.LODLevel = level
    clientVolumeSetting:SaveDataConfig()
    Module.GCloudSDK:SetPerfGearData("AudioLevel", tostring(level))
  end
end

-- Original source @VolumeSettingLogic.lua, lines 178-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.VolumeSettingLogic][string:SetVolumeSettingData]
VolumeSettingLogic.SetVolumeSettingData = function()
  if clientVolumeSetting then
    UGPAudioStatics.SetGlobalRTPCByName("Volume_All", clientVolumeSetting.VolumeAll, 0)
    UGPAudioStatics.SetGlobalRTPCByName("Volume_Music", clientVolumeSetting.VolumeMusic, 0)
    UGPAudioStatics.SetGlobalRTPCByName("Volume_UI", clientVolumeSetting.VolumeUI, 0)
    UGPAudioStatics.SetGlobalRTPCByName("Volume_CG", clientVolumeSetting.Volume_CG, 0)
    UGPAudioStatics.SetGlobalRTPCByName("Volume_VO", clientVolumeSetting.VolumeVO, 0)
    UGPAudioStatics.SetGlobalRTPCByName("Volume_GVoice", clientVolumeSetting.EarpieceVolume, 0)
    local E3DAudioType = Module.SystemSetting.Config.E3DAudioType
    Module.SystemSetting.Field:SetVolumeMusic(clientVolumeSetting.VolumeMusic)
    VolumeSettingLogic.Process3DAudioType(clientVolumeSetting.ThreeDAudioType, false)
    UGPAudioStatics.SetResonanceEnable(clientVolumeSetting.bHRTFAudio)
  end
end

-- Original source @VolumeSettingLogic.lua, lines 195-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.VolumeSettingLogic][string:Process3DAudioType]
VolumeSettingLogic.Process3DAudioType = function(inType, bSave)
  local E3DAudioType = Module.SystemSetting.Config.E3DAudioType
  if inType == E3DAudioType.Stereo then
    UGPAudioStatics.SetDolbyPluginEnable(true)
    UGPAudioStatics.SetDolbyNotDownMix(false)
  elseif inType == E3DAudioType.DolbyAtoms then
    UGPAudioStatics.SetDolbyPluginEnable(true)
    UGPAudioStatics.SetDolbyNotDownMix(true)
  end
  if bSave and clientVolumeSetting then
    clientVolumeSetting.ThreeDAudioType = inType
    clientVolumeSetting:SaveDataConfig()
  end
end

-- Original source @VolumeSettingLogic.lua, lines 212-219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.VolumeSettingLogic][string:ProcessHRTF]
VolumeSettingLogic.ProcessHRTF = function(bOpen)
  if clientVolumeSetting then
    clientVolumeSetting.bHRTFAudio = bOpen
    clientVolumeSetting:SaveDataConfig()
  end
  UGPAudioStatics.SetResonanceEnable(bOpen)
end

-- Original source @VolumeSettingLogic.lua, lines 223-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.VolumeSettingLogic][string:ProcessAudioPresetPC]
VolumeSettingLogic.ProcessAudioPresetPC = function(Type)
  if clientVolumeSetting then
    clientVolumeSetting.PCAudioPreset = Type
    clientVolumeSetting:SaveDataConfig()
  end
end

-- Original source @VolumeSettingLogic.lua, lines 231-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.VolumeSettingLogic][string:ProcessAudioMasteringPC]
VolumeSettingLogic.ProcessAudioMasteringPC = function(Type)
  if clientVolumeSetting then
    clientVolumeSetting.PCAudioMasteringType = Type
    clientVolumeSetting:SaveDataConfig()
  end
end

return VolumeSettingLogic
