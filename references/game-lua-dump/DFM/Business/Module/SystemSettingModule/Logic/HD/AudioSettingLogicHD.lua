-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD
-- Debug sources: @AudioSettingLogicHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local AudioSettingLogicHD = {}

-- Original source @AudioSettingLogicHD.lua, lines 16-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:Register].<upvalue:_RegVolumeBatch>.<upvalue:_VolumeApplyFunc>
AudioSettingLogicHD.Register = function(settingObj, key, value, rtpc)
  value = math.max(0, value)
  UGPAudioStatics.SetGlobalRTPCByName(rtpc, value, 0)
  if key == "Volume_Music" then
    Module.SystemSetting.Field:SetVolumeMusic(value)
  end
end

-- Original source @AudioSettingLogicHD.lua, lines 24-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:Register].<upvalue:_RegVolumeBatch>
AudioSettingLogicHD.Register__L24_28 = function(id, key, rtpc)
  local settingObj = _audioSetting
  SettingRegLogicHD.RegPassThroughMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _VolumeApplyFunc, {rtpc})
end

-- Original source @AudioSettingLogicHD.lua, lines 30-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:Register].<upvalue:_RegDynamicRange>.<upvalue:_DynamicRangeApplyFunc>
AudioSettingLogicHD.Register__L30_39 = function(settingObj, key, value)
  local EAudioDynamicRangeHD = Module.SystemSetting.Config.EAudioDynamicRangeHD
  if value == EAudioDynamicRangeHD.HomeCinema then
    UDFMAudioMastering.SetPCHomeCinema()
  elseif value == EAudioDynamicRangeHD.Headphones then
    UDFMAudioMastering.SetPCHeadphones()
  elseif value == EAudioDynamicRangeHD.NightMode then
    UDFMAudioMastering.SetPCNightMode()
  end
end

-- Original source @AudioSettingLogicHD.lua, lines 41-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:Register].<upvalue:_RegDynamicRange>
AudioSettingLogicHD.Register__L41_45 = function(id, key)
  local settingObj = _audioSetting
  SettingRegLogicHD.RegPassThroughMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _DynamicRangeApplyFunc)
end

-- Original source @AudioSettingLogicHD.lua, lines 47-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:ApplyGVoiceSettings].<upvalue:_MircrophoneVolumeApplyFunc>
AudioSettingLogicHD.ApplyGVoiceSettings = function(settingObj, key, value)
  if Facade.ModuleManager:IsModuleValid("GVoice") then
    value = math.max(0, value)
    Module.GVoice:SetMicrophoneVolume(math.ceil(value))
  end
end

-- Original source @AudioSettingLogicHD.lua, lines 54-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:Register].<upvalue:_RegMicrophoneVolumeBatch>
AudioSettingLogicHD.Register__L54_58 = function(id, key)
  local settingObj = _audioSetting
  SettingRegLogicHD.RegPassThroughMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _MircrophoneVolumeApplyFunc)
end

-- Original source @AudioSettingLogicHD.lua, lines 60-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:ApplyGVoiceSettings].<upvalue:_MicrophoneButtonTypApplyFunc>.<upvalue:_ConvertButtonType>
AudioSettingLogicHD.ApplyGVoiceSettings__L60_88 = function(MicrophoneButtonType, SpeakingChanel)
  local btnType = EGVoiceButtonType.Close
  if SpeakingChanel == ESpeakingChanel.Team then
    if MicrophoneButtonType == EMicrophoneButtonType.Press then
      btnType = EGVoiceButtonType.TeamPress
    elseif MicrophoneButtonType == EMicrophoneButtonType.Always then
      btnType = EGVoiceButtonType.Team
    end
  elseif SpeakingChanel == ESpeakingChanel.All then
    if MicrophoneButtonType == EMicrophoneButtonType.Press then
      btnType = EGVoiceButtonType.AllPress
    elseif MicrophoneButtonType == EMicrophoneButtonType.Always then
      btnType = EGVoiceButtonType.All
    end
  elseif SpeakingChanel == ESpeakingChanel.Camp then
    if MicrophoneButtonType == EMicrophoneButtonType.Press then
      btnType = EGVoiceButtonType.CampPress
    elseif MicrophoneButtonType == EMicrophoneButtonType.Always then
      btnType = EGVoiceButtonType.Camp
    end
  end
  return btnType
end

-- Original source @AudioSettingLogicHD.lua, lines 90-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:ApplyGVoiceSettings].<upvalue:_MicrophoneButtonTypApplyFunc>
AudioSettingLogicHD.ApplyGVoiceSettings__L90_97 = function(settingObj, key, value)
  if Facade.ModuleManager:IsModuleValid("GVoice") then
    local MicrophoneButtonType = value
    local SpeakingChanel = CommonSettingLogicHD.GetDataByID("SpeakingChanel")
    local btnType = _ConvertButtonType(MicrophoneButtonType, SpeakingChanel)
    Module.GVoice:SetMicrophoneButtonType(btnType, true)
  end
end

-- Original source @AudioSettingLogicHD.lua, lines 99-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:ApplyGVoiceSettings].<upvalue:_SpeakingChanelApplyFunc>
AudioSettingLogicHD.ApplyGVoiceSettings__L99_106 = function(settingObj, key, value)
  if Facade.ModuleManager:IsModuleValid("GVoice") then
    local MicrophoneButtonType = CommonSettingLogicHD.GetDataByID("MicrophoneButtonType")
    local SpeakingChanel = value
    local btnType = _ConvertButtonType(MicrophoneButtonType, SpeakingChanel)
    Module.GVoice:SetMicrophoneButtonType(btnType, true)
  end
end

-- Original source @AudioSettingLogicHD.lua, lines 108-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:ApplyGVoiceSettings].<upvalue:_ListeningChanelApplyFunc>
AudioSettingLogicHD.ApplyGVoiceSettings__L108_119 = function(settingObj, key, value)
  if Facade.ModuleManager:IsModuleValid("GVoice") then
    local btnType = EGVoiceButtonType.Close
    if value == EListenChanel.All then
      btnType = EGVoiceButtonType.All
    end
    if value == EListenChanel.Camp then
      btnType = EGVoiceButtonType.Camp
    end
    Module.GVoice:SetSpeakerButtonType(btnType, true)
  end
end

-- Original source @AudioSettingLogicHD.lua, lines 122-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:Register].<upvalue:_RegMicrophoneButtonTypeBatch>
AudioSettingLogicHD.Register__L122_126 = function(id, key)
  local settingObj = _audioSetting
  SettingRegLogicHD.RegPassThroughMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _MicrophoneButtonTypApplyFunc)
end

-- Original source @AudioSettingLogicHD.lua, lines 128-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:Register].<upvalue:_RegSpeakingChanelBatch>
AudioSettingLogicHD.Register__L128_132 = function(id, key)
  local settingObj = _audioSetting
  SettingRegLogicHD.RegPassThroughMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _SpeakingChanelApplyFunc)
end

-- Original source @AudioSettingLogicHD.lua, lines 134-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:Register].<upvalue:_RegListeningChanelBatch>
AudioSettingLogicHD.Register__L134_138 = function(id, key)
  local settingObj = _audioSetting
  SettingRegLogicHD.RegPassThroughMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _ListeningChanelApplyFunc)
end

-- Original source @AudioSettingLogicHD.lua, lines 173-178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:Register].<upvalue:_Reg3DAudioTypeBatch>.<upvalue:_3DAudioTypeApplyFunc>
AudioSettingLogicHD.Register__L173_178 = function(settingObj, key, value)
  if IsConsole() then
  else
    UGPAudioStatics.SetHRTFPluginMode(value)
  end
end

-- Original source @AudioSettingLogicHD.lua, lines 180-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:Register].<upvalue:_RegMixModeSolBatch>.<upvalue:_AudioMixTypeApplyFunc_SOL>
AudioSettingLogicHD.Register__L180_185 = function(settingObj, key, value)
  if IsConsole() then
  else
    UGPAudioStatics.SetAudioModeByGameModeName(value, "SOL")
  end
end

-- Original source @AudioSettingLogicHD.lua, lines 187-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:Register].<upvalue:_RegMixModeMPBatch>.<upvalue:_AudioMixTypeApplyFunc_MP>
AudioSettingLogicHD.Register__L187_192 = function(settingObj, key, value)
  if IsConsole() then
  else
    UGPAudioStatics.SetAudioModeByGameModeName(value, "MP")
  end
end

-- Original source @AudioSettingLogicHD.lua, lines 194-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:Register].<upvalue:_Reg3DAudioTypeBatch>
AudioSettingLogicHD.Register__L194_198 = function(id, key)
  local settingObj = _audioSetting
  SettingRegLogicHD.RegPassThroughMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _3DAudioTypeApplyFunc)
end

-- Original source @AudioSettingLogicHD.lua, lines 200-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:Register].<upvalue:_RegMixModeSolBatch>
AudioSettingLogicHD.Register__L200_204 = function(id, key)
  local settingObj = _audioSetting
  SettingRegLogicHD.RegPassThroughMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _AudioMixTypeApplyFunc_SOL)
end

-- Original source @AudioSettingLogicHD.lua, lines 206-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:Register].<upvalue:_RegMixModeMPBatch>
AudioSettingLogicHD.Register__L206_210 = function(id, key)
  local settingObj = _audioSetting
  SettingRegLogicHD.RegPassThroughMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _AudioMixTypeApplyFunc_MP)
end

-- Original source @AudioSettingLogicHD.lua, lines 212-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:_RegWarTapMode].<upvalue:_ChangeWarTapeModeApplyFunc>
AudioSettingLogicHD.RegWarTapMode = function(settingObj, key, value)
  UGPAudioStatics.OpenWarTapeMode(value)
end

-- Original source @AudioSettingLogicHD.lua, lines 216-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:_RegMultiOutput].<upvalue:_ChangeMultiOutputApplyFunc>
AudioSettingLogicHD.RegMultiOutput = function(settingObj, key, value)
  if IsConsole() then
  else
    UGPAudioStatics.Set714OutPut(value)
  end
end

-- Original source @AudioSettingLogicHD.lua, lines 223-243.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:GetAudioDeviceOptions]
AudioSettingLogicHD.GetAudioDeviceOptions = function(id, deviceType)
  local options = {}
  local index = 0
  local lastDeviceID = CommonSettingLogicHD.GetDataByID(id)
  local count = Module.GVoice:GetDeviceCount(deviceType)
  for i = 1, count do
    local deviceId, deviceName = Module.GVoice:DescribleDevice(deviceType, i - 1)
    table.insert(options, deviceName)
    if deviceId == lastDeviceID then
      index = i - 1
    end
  end
  if count == 0 then
    options = CommonSettingLogicHD.GetDropDownOptionsByID(id)
  end
  return options, index
end

-- Original source @AudioSettingLogicHD.lua, lines 245-256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:IsValidAudioDeviceId]
AudioSettingLogicHD.IsValidAudioDeviceId = function(deviceType, deviceId)
  local bValid = false
  local count = Module.GVoice:GetDeviceCount(deviceType)
  for i = 1, count do
    local tmpDeviceId, _ = Module.GVoice:DescribleDevice(deviceType, i - 1)
    if tmpDeviceId == deviceId then
      bValid = true
      break
    end
  end
  return bValid
end

-- Original source @AudioSettingLogicHD.lua, lines 258-260.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:_RegAudioInputDeviceBatch].<upvalue:_AudioDeviceRsetter>
AudioSettingLogicHD.RegAudioInputDeviceBatch = function(settingObj, key, value)
  settingObj[key] = ""
end

-- Original source @AudioSettingLogicHD.lua, lines 262-264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:_RegAudioInputDeviceBatch].<upvalue:_AudioDeviceGetter>
AudioSettingLogicHD.RegAudioInputDeviceBatch__L262_264 = function(settingObj, key)
  return settingObj[key]
end

-- Original source @AudioSettingLogicHD.lua, lines 266-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:_RegAudioInputDeviceBatch].<upvalue:_AudioDeviceSetter>
AudioSettingLogicHD.RegAudioInputDeviceBatch__L266_269 = function(settingObj, key, value, deviceType)
  local deviceId = value
  settingObj[key] = deviceId
end

-- Original source @AudioSettingLogicHD.lua, lines 271-288.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:_RegAudioInputDeviceBatch].<upvalue:_AudioDeviceApplyFunc>
AudioSettingLogicHD.RegAudioInputDeviceBatch__L271_288 = function(settingObj, key, value, deviceType)
  if Facade.ModuleManager:IsModuleValid("GVoice") then
    local deviceId = value
    if deviceId == "" then
      local count = Module.GVoice:GetDeviceCount(deviceType)
      if 0 < count then
        deviceId = Module.GVoice:DescribleDevice(deviceType, 0)
      end
    end
    if deviceId ~= "" then
      Module.GVoice:SelectDevice(deviceType, deviceId)
    end
  end
  if deviceType == 0 and value ~= "" then
    AudioSettingLogicHD.SetOutputDevice(value)
  end
end

-- Original source @AudioSettingLogicHD.lua, lines 290-302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:_RegAudioInputDeviceBatch]
AudioSettingLogicHD.RegAudioInputDeviceBatch__L290_302 = function(id, key)
  local settingObj = _audioSetting
  SettingRegLogicHD.RegMapping(id, settingObj, key, _AudioDeviceGetter, _AudioDeviceSetter, _AudioDeviceApplyFunc, {1})
  SettingRegLogicHD.RegResetMapping(id, settingObj, key, _AudioDeviceRsetter)
end

-- Original source @AudioSettingLogicHD.lua, lines 304-316.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:Register].<upvalue:_RegAudioOutputDeviceBatch>
AudioSettingLogicHD.Register__L304_316 = function(id, key)
  local settingObj = _audioSetting
  SettingRegLogicHD.RegMapping(id, settingObj, key, _AudioDeviceGetter, _AudioDeviceSetter, _AudioDeviceApplyFunc, {0})
  SettingRegLogicHD.RegResetMapping(id, settingObj, key, _AudioDeviceRsetter)
end

-- Original source @AudioSettingLogicHD.lua, lines 324-346.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:_RegWarTapMode]
AudioSettingLogicHD.RegWarTapMode__L324_346 = function(id, key)
  local settingObj = _audioSetting
  SettingRegLogicHD.RegMapping(id, settingObj, key, function(settingObj, key)
    return settingObj[key]
  end, function(settingObj, key, value, deviceType)
    local bOpen = value
    settingObj[key] = bOpen
  end, _ChangeWarTapeModeApplyFunc)
end

-- Original source @AudioSettingLogicHD.lua, lines 348-352.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:_RegMultiOutput]
AudioSettingLogicHD.RegMultiOutput__L348_352 = function(id, key)
  local settingObj = _audioSetting
  SettingRegLogicHD.RegPassThroughMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _ChangeMultiOutputApplyFunc)
end

-- Original source @AudioSettingLogicHD.lua, lines 355-361.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:ApplySettingData]
AudioSettingLogicHD.ApplySettingData = function()
end

-- Original source @AudioSettingLogicHD.lua, lines 363-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:ApplyGVoiceSettings]
AudioSettingLogicHD.ApplyGVoiceSettings__L363_402 = function()
  AudioSettingLogicHD.VerifySettings()
  Module.GVoice.Config.Events.evtOnGVoiceGetDeviceCount:AddListener(AudioSettingLogicHD._OnDeviceCountChanged)
  local Volume_Microphone = CommonSettingLogicHD.GetDataByID("Volume_Microphone")
  _MircrophoneVolumeApplyFunc(nil, nil, Volume_Microphone)
  local MicrophoneButtonType = CommonSettingLogicHD.GetDataByID("MicrophoneButtonType")
  _MicrophoneButtonTypApplyFunc(nil, nil, MicrophoneButtonType)
  local AudioOutputDevice = CommonSettingLogicHD.GetDataByID("AudioOutputDevice")
  _AudioDeviceApplyFunc(_audioSetting, "AudioOutputDevice", AudioOutputDevice, 0)
  local AudioInputDevice = CommonSettingLogicHD.GetDataByID("AudioInputDevice")
  _AudioDeviceApplyFunc(_audioSetting, "AudioInputDevice", AudioInputDevice, 1)
  local SpeakingChanel = CommonSettingLogicHD.GetDataByID("SpeakingChanel")
  _SpeakingChanelApplyFunc(_audioSetting, "SpeakingChanel", SpeakingChanel)
  local ListeningChanel = CommonSettingLogicHD.GetDataByID("ListeningChanel")
  _ListeningChanelApplyFunc(_audioSetting, "ListeningChanel", ListeningChanel)
  if IsConsole() then
    if IsXboxSeries() then
      UGPAudioStatics.Add714Output()
    elseif IsPS5Family() then
      UGPAudioStatics.Add714Output()
    end
  end
end

-- Original source @AudioSettingLogicHD.lua, lines 404-416.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:VerifySettings]
AudioSettingLogicHD.VerifySettings = function()
  local AudioOutputDevice = CommonSettingLogicHD.GetDataByID("AudioOutputDevice")
  if not AudioSettingLogicHD.IsValidAudioDeviceId(0, AudioOutputDevice) then
    CommonSettingLogicHD.SetDataByID("AudioOutputDevice", "")
  end
  local AudioInputDevice = CommonSettingLogicHD.GetDataByID("AudioInputDevice")
  if not AudioSettingLogicHD.IsValidAudioDeviceId(1, AudioInputDevice) then
    CommonSettingLogicHD.SetDataByID("AudioInputDevice", "")
  end
  SettingRegLogicHD.FlushPendingSaveObjs()
end

-- Original source @AudioSettingLogicHD.lua, lines 418-442.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:_OnDeviceCountChanged]
AudioSettingLogicHD.OnDeviceCountChanged = function(deviceType, deviceCount)
  local audioDeviceType
  if deviceType == 0 then
    audioDeviceType = "AudioOutputDevice"
  elseif deviceType == 1 then
    audioDeviceType = "AudioInputDevice"
  end
  if audioDeviceType then
    local AudioDevice = CommonSettingLogicHD.GetDataByID(audioDeviceType)
    if not AudioSettingLogicHD.IsValidAudioDeviceId(deviceType, AudioDevice) then
      CommonSettingLogicHD.SetDataByID(audioDeviceType, "")
    end
    SettingRegLogicHD.FlushPendingSaveObjs()
    local curItems = Module.SystemSetting.Field:GetAllSettingItemHD()
    if curItems then
      local item = curItems[audioDeviceType]
      if not hasdestroy(item) then
        item:ReloadSetting()
      end
    end
  end
end

-- Original source @AudioSettingLogicHD.lua, lines 444-448.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:Init]
AudioSettingLogicHD.Init = function()
  AudioSettingLogicHD.SetVolumeData()
end

-- Original source @AudioSettingLogicHD.lua, lines 450-453.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:SetVolumeData]
AudioSettingLogicHD.SetVolumeData = function()
  local volumeMusic = CommonSettingLogicHD.GetDataByID("Volume_Music")
  Module.SystemSetting.Field:SetVolumeMusic(volumeMusic)
end

-- Original source @AudioSettingLogicHD.lua, lines 455-459.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:Uninit]
AudioSettingLogicHD.Uninit = function()
  if Facade.ModuleManager:IsModuleValid("GVoice") then
    Module.GVoice.Config.Events.evtOnGVoiceGetDeviceCount:RemoveListener(AudioSettingLogicHD._OnDeviceCountChanged)
  end
end

-- Original source @AudioSettingLogicHD.lua, lines 461-467.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:MuteCopyrightMusic]
AudioSettingLogicHD.MuteCopyrightMusic = function(settingObj, key, value)
  if settingObj[key] then
    UGPAudioStatics.SetGlobalRTPCByName("Music_Copyright_Mute", 1, 0)
  else
    UGPAudioStatics.SetGlobalRTPCByName("Music_Copyright_Mute", 0, 0)
  end
end

-- Original source @AudioSettingLogicHD.lua, lines 469-607.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:Register]
AudioSettingLogicHD.Register__L469_607 = function()
  SettingRegLogicHD.BeginRegSection(_audioSetting)
  _RegVolumeBatch("Volume_All", "VolumeAll", "Volume_All")
  _RegVolumeBatch("Volume_Music", "Volume_Music", "Volume_Music")
  _RegVolumeBatch("Volume_SFX", "Volume_SFX", "Volume_SFX")
  _RegVolumeBatch("Volume_UI", "Volume_UI", "Volume_UI")
  _RegVolumeBatch("Volume_CG", "Volume_CG", "Volume_CG")
  _RegVolumeBatch("Volume_VO", "Volume_VO", "Volume_VO")
  _RegMicrophoneVolumeBatch("Volume_Microphone", "Volume_Microphone", "Volume_Microphone")
  SettingRegLogicHD.RegPassThroughMappingWithFunc("Volume_MemberList", "Volume_MemberList", function(settingObj, key, value)
    Module.SystemSetting.Config.Event.evtSetMemberListVolume:Invoke(value)
  end)
  _RegDynamicRange("AudioDynamicRange", "AudioDynamicRange")
  _RegMicrophoneButtonTypeBatch("MicrophoneButtonType", "MicrophoneButtonType")
  _RegSpeakingChanelBatch("SpeakingChanel", "SpeakingChanel")
  _RegListeningChanelBatch("ListeningChanel", "ListeningChanel")
  SettingRegLogicHD.RegPassThroughMappingWithFunc("bCopyrightMusicPlayback", "bCopyrightMusicPlayback", AudioSettingLogicHD.MuteCopyrightMusic)
  SettingRegLogicHD.RegPassThroughMapping("bSOLImmersion", "bSOLImmersion")
  SettingRegLogicHD.RegPrerequisite("MicrophoneButtonType", "SpeakingChanel", function(value)
    return value ~= ESpeakingChanel.Close
  end)
  SettingRegLogicHD.RegPrerequisite("AudioInputDevice", "SpeakingChanel", function(value)
    return value ~= ESpeakingChanel.Close
  end)
  SettingRegLogicHD.RegPrerequisite("Volume_Microphone", "SpeakingChanel", function(value)
    return value ~= ESpeakingChanel.Close
  end)
  _Reg3DAudioTypeBatch("ThreeDAudioType", "ThreeDAudioType")
  _RegMixModeSolBatch("AudioMixMode_SOL", "AudioMixMode_SOL")
  _RegMixModeMPBatch("AudioMixMode_MP", "AudioMixMode_MP")
  SettingRegLogicHD.RegPassThroughMapping("BeHitAudioType", "BeHitAudioType")
  AudioSettingLogicHD._RegMultiOutput("bMultiOutput", "bMultiOutput")
  AudioSettingLogicHD._RegAudioInputDeviceBatch("AudioInputDevice", "AudioInputDevice")
  _RegAudioOutputDeviceBatch("AudioOutputDevice", "AudioOutputDevice")
  SettingRegLogicHD.RegPrerequisite("AudioInputDevice", nil, function()
    if Facade.ModuleManager:IsModuleValid("GVoice") then
      return Module.GVoice:GetDeviceCount(1) > 0
    else
      return false
    end
  end)
  SettingRegLogicHD.RegPrerequisite("AudioOutputDevice", nil, function()
    if Facade.ModuleManager:IsModuleValid("GVoice") then
      return 0 < Module.GVoice:GetDeviceCount(0)
    else
      return false
    end
  end)
  SettingRegLogicHD.RegPassThroughMapping("bMuteBackground", "bMuteBackground")
  AudioSettingLogicHD._RegWarTapMode("bOpenWarTapeMode", "bOpenWarTapeMode")
  SettingRegLogicHD.EndRegSection()

  function AudioSettingLogicHD.GetAudioDeviceList()
    local deviceList = UGPAudioStatics.GetSystemDeviceList()
    return deviceList
  end

  function AudioSettingLogicHD.GetCurAudioDeviceID()
    local curDeviceID = UGPAudioStatics.GetCurUsingSystemDeviceID()
    return curDeviceID
  end

  function AudioSettingLogicHD.SetOutputDevice(curDeviceID)
    local WWiseDeiveceID = UGPAudioStatics.FindMatchDeviceIDByDirectSoundGUID(curDeviceID)
    if WWiseDeiveceID ~= 0 then
      UGPAudioStatics.ReplaceOutputDevice(WWiseDeiveceID)
    end
  end

  function AudioSettingLogicHD.IDStrToInt(curDeviceID)
    return UGPAudioStatics.GetIDFromString(curDeviceID)
  end

  function AudioSettingLogicHD.GetVolumeSFX()
    local VolumeSFX = 0
    VolumeSFX = CommonSettingLogicHD.GetDataByID("Volume_SFX")
    return VolumeSFX
  end

  function AudioSettingLogicHD.GetVolumeUI()
    local VolumeUI = 0
    VolumeUI = CommonSettingLogicHD.GetDataByID("Volume_UI")
    return VolumeUI
  end

  function AudioSettingLogicHD.GetVolumeAll()
    local Volume_All = 0
    Volume_All = CommonSettingLogicHD.GetDataByID("Volume_All")
    return Volume_All
  end
end

-- Original source @AudioSettingLogicHD.lua, lines 563-566.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:GetAudioDeviceList]
AudioSettingLogicHD.GetAudioDeviceList = function()
  local deviceList = UGPAudioStatics.GetSystemDeviceList()
  return deviceList
end

-- Original source @AudioSettingLogicHD.lua, lines 569-572.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:GetCurAudioDeviceID]
AudioSettingLogicHD.GetCurAudioDeviceID = function()
  local curDeviceID = UGPAudioStatics.GetCurUsingSystemDeviceID()
  return curDeviceID
end

-- Original source @AudioSettingLogicHD.lua, lines 575-581.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:SetOutputDevice]
AudioSettingLogicHD.SetOutputDevice = function(curDeviceID)
  local WWiseDeiveceID = UGPAudioStatics.FindMatchDeviceIDByDirectSoundGUID(curDeviceID)
  if WWiseDeiveceID ~= 0 then
    UGPAudioStatics.ReplaceOutputDevice(WWiseDeiveceID)
  end
end

-- Original source @AudioSettingLogicHD.lua, lines 584-586.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:IDStrToInt]
AudioSettingLogicHD.IDStrToInt = function(curDeviceID)
  return UGPAudioStatics.GetIDFromString(curDeviceID)
end

-- Original source @AudioSettingLogicHD.lua, lines 588-592.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:GetVolumeSFX]
AudioSettingLogicHD.GetVolumeSFX = function()
  local VolumeSFX = 0
  VolumeSFX = CommonSettingLogicHD.GetDataByID("Volume_SFX")
  return VolumeSFX
end

-- Original source @AudioSettingLogicHD.lua, lines 594-598.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:GetVolumeUI]
AudioSettingLogicHD.GetVolumeUI = function()
  local VolumeUI = 0
  VolumeUI = CommonSettingLogicHD.GetDataByID("Volume_UI")
  return VolumeUI
end

-- Original source @AudioSettingLogicHD.lua, lines 600-604.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.AudioSettingLogicHD][string:GetVolumeAll]
AudioSettingLogicHD.GetVolumeAll = function()
  local Volume_All = 0
  Volume_All = CommonSettingLogicHD.GetDataByID("Volume_All")
  return Volume_All
end

return AudioSettingLogicHD
