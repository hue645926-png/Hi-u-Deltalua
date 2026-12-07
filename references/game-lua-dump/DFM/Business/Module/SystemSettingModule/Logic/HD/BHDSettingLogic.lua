-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.HD.BHDSettingLogic
-- Debug sources: @BHDSettingLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BHDSettingLogic = {}

-- Original source @BHDSettingLogic.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.BHDSettingLogic][string:Register].<upvalue:_RegTextLanguageBatch>.<upvalue:_TextLanguageSetter>
BHDSettingLogic.Register = function(settingObj, key, value)
  settingObj[key] = value
end

-- Original source @BHDSettingLogic.lua, lines 26-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.BHDSettingLogic][string:Register].<upvalue:_RegTextLanguageBatch>.<upvalue:_TextLanguageGetter>
BHDSettingLogic.Register__L26_28 = function(settingObj, key)
  return settingObj[key]
end

-- Original source @BHDSettingLogic.lua, lines 30-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.BHDSettingLogic][string:Register].<upvalue:_RegTextLanguageBatch>
BHDSettingLogic.Register__L30_34 = function(id, key)
  local settingObj = _bhdSetting
  SettingRegLogicHD.RegMapping(id, settingObj, key, _TextLanguageGetter, _TextLanguageSetter)
  SettingRegLogicHD.RegResetMapping(id, settingObj, key, _TextLanguageResetter)
end

-- Original source @BHDSettingLogic.lua, lines 48-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.BHDSettingLogic][string:Register].<upvalue:_RegVoiceLanguageBatch>
BHDSettingLogic.Register__L48_52 = function(id, key)
  local settingObj = _bhdSetting
  SettingRegLogicHD.RegMapping(id, settingObj, key, _VoiceLanguageGetter, _VoiceLanguageSetter)
  SettingRegLogicHD.RegResetMapping(id, settingObj, key, _VoiceLanguageResetter)
end

-- Original source @BHDSettingLogic.lua, lines 55-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.BHDSettingLogic][string:Register].<upvalue:_RegAudioInputDeviceBatch>.<upvalue:_AudioDeviceRsetter>
BHDSettingLogic.Register__L55_57 = function(settingObj, key, value)
  settingObj[key] = ""
end

-- Original source @BHDSettingLogic.lua, lines 71-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.BHDSettingLogic][string:Register].<upvalue:_RegAudioInputDeviceBatch>
BHDSettingLogic.Register__L71_75 = function(id, key)
  local settingObj = _bhdSetting
  SettingRegLogicHD.RegPassThroughMapping(id, key)
  SettingRegLogicHD.RegResetMapping(id, settingObj, key, _AudioDeviceRsetter)
end

-- Original source @BHDSettingLogic.lua, lines 79-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.BHDSettingLogic][string:Register].<upvalue:_ExtraSensitivityDataHDHorizontalValueGetter>
BHDSettingLogic.Register__L79_81 = function(settingObj, key)
  return settingObj[key].HorizontalExtraSensitivity
end

-- Original source @BHDSettingLogic.lua, lines 82-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.BHDSettingLogic][string:Register].<upvalue:_ExtraSensitivityDataHDHorizontalValueSetter>
BHDSettingLogic.Register__L82_84 = function(settingObj, key, value)
  settingObj[key].HorizontalExtraSensitivity = value
end

-- Original source @BHDSettingLogic.lua, lines 85-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.BHDSettingLogic][string:Register].<upvalue:_ExtraSensitivityDataHDHorizontalValueApplyFunc>
BHDSettingLogic.Register__L85_86 = function(settingObj, key, value)
end

-- Original source @BHDSettingLogic.lua, lines 87-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.BHDSettingLogic][string:Register].<upvalue:_ExtraSensitivityDataHDVerticalValueGetter>
BHDSettingLogic.Register__L87_89 = function(settingObj, key)
  return settingObj[key].VerticalExtraSensitivity
end

-- Original source @BHDSettingLogic.lua, lines 90-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.BHDSettingLogic][string:Register].<upvalue:_ExtraSensitivityDataHDVerticalValueSetter>
BHDSettingLogic.Register__L90_92 = function(settingObj, key, value)
  settingObj[key].VerticalExtraSensitivity = value
end

-- Original source @BHDSettingLogic.lua, lines 97-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.BHDSettingLogic][string:Register].<upvalue:_ExtraSensitivityDataHDStartupTimeGetter>
BHDSettingLogic.Register__L97_99 = function(settingObj, key)
  return settingObj[key].StarupTime
end

-- Original source @BHDSettingLogic.lua, lines 100-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.BHDSettingLogic][string:Register].<upvalue:_ExtraSensitivityDataHDStartupTimeSetter>
BHDSettingLogic.Register__L100_102 = function(settingObj, key, value)
  settingObj[key].StarupTime = value
end

-- Original source @BHDSettingLogic.lua, lines 107-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.BHDSettingLogic][string:Register].<upvalue:_ExtraSensitivityDataHDDelayTimeGetter>
BHDSettingLogic.Register__L107_109 = function(settingObj, key)
  return settingObj[key].DelayTime
end

-- Original source @BHDSettingLogic.lua, lines 110-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.BHDSettingLogic][string:Register].<upvalue:_ExtraSensitivityDataHDDelayTimeSetter>
BHDSettingLogic.Register__L110_112 = function(settingObj, key, value)
  settingObj[key].DelayTime = value
end

-- Original source @BHDSettingLogic.lua, lines 125-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.BHDSettingLogic][string:Register].<upvalue:_GamepadThumbRestrictDataHDDeadZoneGetter>
BHDSettingLogic.Register__L125_127 = function(settingObj, key)
  return settingObj[key].DeadZone
end

-- Original source @BHDSettingLogic.lua, lines 128-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.BHDSettingLogic][string:Register].<upvalue:_GamepadThumbRestrictDataHDDeadZoneSetter>
BHDSettingLogic.Register__L128_130 = function(settingObj, key, value)
  settingObj[key].DeadZone = value
end

-- Original source @BHDSettingLogic.lua, lines 135-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.BHDSettingLogic][string:Register].<upvalue:_GamepadThumbRestrictDataHDMaximumThresholdGetter>
BHDSettingLogic.Register__L135_137 = function(settingObj, key)
  return settingObj[key].MaximumThreshold
end

-- Original source @BHDSettingLogic.lua, lines 138-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.BHDSettingLogic][string:Register].<upvalue:_GamepadThumbRestrictDataHDMaximumThresholdSetter>
BHDSettingLogic.Register__L138_140 = function(settingObj, key, value)
  settingObj[key].MaximumThreshold = value
end

-- Original source @BHDSettingLogic.lua, lines 145-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.BHDSettingLogic][string:Register].<upvalue:_GamepadThumbRestrictDataHDAxisZoneAssistGetter>
BHDSettingLogic.Register__L145_147 = function(settingObj, key)
  return settingObj[key].AxisZoneAssist
end

-- Original source @BHDSettingLogic.lua, lines 148-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.BHDSettingLogic][string:Register].<upvalue:_GamepadThumbRestrictDataHDAxisZoneAssistSetter>
BHDSettingLogic.Register__L148_150 = function(settingObj, key, value)
  settingObj[key].AxisZoneAssist = value
end

-- Original source @BHDSettingLogic.lua, lines 155-399.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.BHDSettingLogic][string:Register]
BHDSettingLogic.Register__L155_399 = function()
  SettingRegLogicHD.BeginRegSection(_bhdSetting)
  SettingRegLogicHD.RegPassThroughMapping("bOpenFlagVoice_BHD", "bOpenFlagVoice")
  SettingRegLogicHD.RegPassThroughMapping("FlagColorA_BHD", "FlagColorA")
  SettingRegLogicHD.RegPassThroughMapping("Sensitivity_BHD", "BaseSensitivity")
  SettingRegLogicHD.RegPassThroughMapping("VerticalSensitivity_BHD", "VerticalSensitivity")
  SettingRegLogicHD.RegPassThroughMapping("HorizontalSensitivity_BHD", "HorizontalSensitivity")
  SettingRegLogicHD.RegPassThroughMapping("ADS_Sensitivty_Ratio_BHD", "BaseADSSensitivity")
  SettingRegLogicHD.RegPassThroughMapping("AimVerticalSensitivity_BHD", "AimVerticalSensitivity")
  SettingRegLogicHD.RegPassThroughMapping("AimHorizontalSensitivity_BHD", "AimHorizontalSensitivity")
  SettingRegLogicHD.RegPassThroughMapping("SensitivityMode_BHD", "SensitivityMode")
  SettingRegLogicHD.RegPassThroughMapping("MDV_BHD", "MDV")
  SettingRegLogicHD.RegPassThroughMapping("MDVSwitchingMode_BHD", "MDVSwitchingMode")
  SettingRegLogicHD.RegPassThroughMapping("bAllVerticalMMReversed_BHD", "bAllVerticalMMReversed")
  SettingRegLogicHD.RegPassThroughMapping("bInfantryVerticalMMReversed_BHD", "bInfantryVerticalMMReversed")
  SettingRegLogicHD.RegPassThroughMapping("bGunnerVerticalMMReversed_BHD", "bGunnerVerticalMMReversed")
  SettingRegLogicHD.RegPassThroughMapping("GamepadMDV_BHD", "GamepadMDV")
  SettingRegLogicHD.RegPassThroughMapping("GamepadMDVSwitchingMode_BHD", "GamepadMDVSwitchingMode")
  SettingRegLogicHD.RegPassThroughMapping("VerticalGamepadSensitivity_BHD", "VerticalGamepadSensitivity")
  SettingRegLogicHD.RegPassThroughMapping("HorizontalGamepadSensitivity_BHD", "HorizontalGamepadSensitivity")
  SettingRegLogicHD.RegPassThroughMapping("AimHorizontalGamepadSensitivity_BHD", "AimHorizontalGamepadSensitivity")
  SettingRegLogicHD.RegPassThroughMapping("AimVerticalGamepadSensitivity_BHD", "AimVerticalGamepadSensitivity")
  SettingRegLogicHD.RegPassThroughMapping("bAllVerticalMMReversedGamepad_BHD", "bAllVerticalMMReversedGamepad")
  SettingRegLogicHD.RegPassThroughMapping("bInfantryVerticalMMReversedGamepad_BHD", "bInfantryVerticalMMReversedGamepad")
  SettingRegLogicHD.RegPassThroughMapping("bGunnerVerticalMMReversedGamepad_BHD", "bGunnerVerticalMMReversedGamepad")
  SettingRegLogicHD.RegPassThroughMapping("GamepadSensitivityPresetMode_BHD", "GamepadSensitivityPresetMode")
  SettingRegLogicHD.RegPassThroughMapping("GamepadSensitivityCurveType_BHD", "GamepadSensitivityCurveType")
  SettingRegLogicHD.RegPassThroughMapping("bEnableScopeCustom_BHD", "bEnableScopeCustom")
  SettingRegLogicHD.RegMapping("ExtraSensitivityDataHDHorizontalValue_BHD", _bhdSetting, "ExtraSensitivityDataHD", _ExtraSensitivityDataHDHorizontalValueGetter, _ExtraSensitivityDataHDHorizontalValueSetter, _ExtraSensitivityDataHDHorizontalValueApplyFunc)
  SettingRegLogicHD.RegMapping("ExtraSensitivityDataHDVerticalValue_BHD", _bhdSetting, "ExtraSensitivityDataHD", _ExtraSensitivityDataHDVerticalValueGetter, _ExtraSensitivityDataHDVerticalValueSetter, _ExtraSensitivityDataHDVerticalValueApplyFunc)
  SettingRegLogicHD.RegMapping("ExtraSensitivityDataHDStartTime_BHD", _bhdSetting, "ExtraSensitivityDataHD", _ExtraSensitivityDataHDStartupTimeGetter, _ExtraSensitivityDataHDStartupTimeSetter, _ExtraSensitivityDataHDStartupTimeApplyFunc)
  SettingRegLogicHD.RegMapping("ExtraSensitivityDataHDDelayTime_BHD", _bhdSetting, "ExtraSensitivityDataHD", _ExtraSensitivityDataHDDelayTimeGetter, _ExtraSensitivityDataHDDelayTimeSetter, _ExtraSensitivityDataHDDelayTimeApplyFunc)
  SettingRegLogicHD.RegMapping("ADSExtraSensitivityDataHDHorizontalValue_BHD", _bhdSetting, "ADSExtraSensitivityDataHD", _ExtraSensitivityDataHDHorizontalValueGetter, _ExtraSensitivityDataHDHorizontalValueSetter, _ExtraSensitivityDataHDHorizontalValueApplyFunc)
  SettingRegLogicHD.RegMapping("ADSExtraSensitivityDataHDVerticalValue_BHD", _bhdSetting, "ADSExtraSensitivityDataHD", _ExtraSensitivityDataHDVerticalValueGetter, _ExtraSensitivityDataHDVerticalValueSetter, _ExtraSensitivityDataHDVerticalValueApplyFunc)
  SettingRegLogicHD.RegMapping("ADSExtraSensitivityDataHDStartTime_BHD", _bhdSetting, "ADSExtraSensitivityDataHD", _ExtraSensitivityDataHDStartupTimeGetter, _ExtraSensitivityDataHDStartupTimeSetter, _ExtraSensitivityDataHDStartupTimeApplyFunc)
  SettingRegLogicHD.RegMapping("ADSExtraSensitivityDataHDDelayTime_BHD", _bhdSetting, "ADSExtraSensitivityDataHD", _ExtraSensitivityDataHDDelayTimeGetter, _ExtraSensitivityDataHDDelayTimeSetter, _ExtraSensitivityDataHDDelayTimeApplyFunc)
  SettingRegLogicHD.RegMapping("GamepadRightThumbDeadZone_BHD", _bhdSetting, "GamepadRightThumbRestrictDataHD", _GamepadThumbRestrictDataHDDeadZoneGetter, _GamepadThumbRestrictDataHDDeadZoneSetter, _GamepadThumbRestrictDataHDDeadZoneApplyFunc)
  SettingRegLogicHD.RegMapping("GamepadRightThumbMaximumThreshold_BHD", _bhdSetting, "GamepadRightThumbRestrictDataHD", _GamepadThumbRestrictDataHDMaximumThresholdGetter, _GamepadThumbRestrictDataHDMaximumThresholdSetter, _GamepadThumbRestrictDataHDMaximumThresholdApplyFunc)
  SettingRegLogicHD.RegMapping("GamepadRightThumbAxisZoneAssist_BHD", _bhdSetting, "GamepadRightThumbRestrictDataHD", _GamepadThumbRestrictDataHDAxisZoneAssistGetter, _GamepadThumbRestrictDataHDAxisZoneAssistSetter, _GamepadThumbRestrictDataHDAxisZoneAssistApplyFunc)
  SettingRegLogicHD.RegMapping("GamepadLeftThumbDeadZone_BHD", _bhdSetting, "GamepadLeftThumbRestrictDataHD", _GamepadThumbRestrictDataHDDeadZoneGetter, _GamepadThumbRestrictDataHDDeadZoneSetter, _GamepadThumbRestrictDataHDDeadZoneApplyFunc)
  SettingRegLogicHD.RegMapping("GamepadLeftThumbMaximumThreshold_BHD", _bhdSetting, "GamepadLeftThumbRestrictDataHD", _GamepadThumbRestrictDataHDMaximumThresholdGetter, _GamepadThumbRestrictDataHDMaximumThresholdSetter, _GamepadThumbRestrictDataHDMaximumThresholdApplyFunc)
  SettingRegLogicHD.RegMapping("GamepadLeftThumbAxisZoneAssist_BHD", _bhdSetting, "GamepadLeftThumbRestrictDataHD", _GamepadThumbRestrictDataHDAxisZoneAssistGetter, _GamepadThumbRestrictDataHDAxisZoneAssistSetter, _GamepadThumbRestrictDataHDAxisZoneAssistApplyFunc)
  SettingRegLogicHD.RegPassThroughMapping("Display_PerformanceStatus_BHD", "bDisplay_PerformanceStatus")
  SettingRegLogicHD.RegPassThroughMapping("bGunnerVerticalMMReversed_BHD", "bGunnerVerticalMMReversed")
  _RegTextLanguageBatch("TextLanguage_BHD", "TextLanguage")
  _RegVoiceLanguageBatch("VoiceLanguage_BHD", "VoiceLanguage")
  SettingRegLogicHD.RegPassThroughMapping("Volume_All_BHD", "VolumeAll")
  SettingRegLogicHD.RegPassThroughMapping("AudioDynamicRange_BHD", "AudioDynamicRange")
  SettingRegLogicHD.RegPassThroughMapping("ThreeDAudioType_BHD", "ThreeDAudioType")
  SettingRegLogicHD.RegPassThroughMapping("Volume_Music_BHD", "Volume_Music")
  SettingRegLogicHD.RegPassThroughMapping("Volume_SFX_BHD", "Volume_SFX")
  SettingRegLogicHD.RegPassThroughMapping("Volume_UI_BHD", "Volume_UI")
  SettingRegLogicHD.RegPassThroughMapping("Volume_VO_BHD", "Volume_VO")
  SettingRegLogicHD.RegPassThroughMapping("Volume_Microphone_BHD", "Volume_Microphone")
  SettingRegLogicHD.RegPassThroughMapping("MicrophoneButtonType_BHD", "MicrophoneButtonType")
  _RegAudioInputDeviceBatch("AudioInputDevice_BHD", "AudioInputDevice")
  SettingRegLogicHD.RegPassThroughMapping("SpeakingChanel_BHD", "SpeakingChanel")
  SettingRegLogicHD.RegPassThroughMapping("ListeningChanel_BHD", "ListeningChanel")
  SettingRegLogicHD.EndRegSection()
  SettingRegLogicHD.RegValueBridge("Volume_All_BHD", "Volume_All", true)
  SettingRegLogicHD.RegValueBridge("AudioDynamicRange_BHD", "AudioDynamicRange", true)
  SettingRegLogicHD.RegValueBridge("ThreeDAudioType_BHD", "ThreeDAudioType", true)
  SettingRegLogicHD.RegValueBridge("Volume_Music_BHD", "Volume_Music", true)
  SettingRegLogicHD.RegValueBridge("Volume_SFX_BHD", "Volume_SFX", true)
  SettingRegLogicHD.RegValueBridge("Volume_UI_BHD", "Volume_UI", true)
  SettingRegLogicHD.RegValueBridge("Volume_VO_BHD", "Volume_VO", true)
  SettingRegLogicHD.RegValueBridge("Volume_Microphone_BHD", "Volume_Microphone", true)
  SettingRegLogicHD.RegValueBridge("MicrophoneButtonType_BHD", "MicrophoneButtonType", true)
  SettingRegLogicHD.RegValueBridge("AudioInputDevice_BHD", "AudioInputDevice", true)
  SettingRegLogicHD.RegValueBridge("SpeakingChanel_BHD", "SpeakingChanel", true)
  SettingRegLogicHD.RegValueBridge("ListeningChanel_BHD", "ListeningChanel", true)
  SettingRegLogicHD.RegPrerequisite("MicrophoneButtonType_BHD", "SpeakingChanel_BHD", function(value)
    return value ~= ESpeakingChanel.Close
  end)
  SettingRegLogicHD.RegPrerequisite("AudioInputDevice_BHD", "SpeakingChanel_BHD", function(value)
    return value ~= ESpeakingChanel.Close
  end)
  SettingRegLogicHD.RegPrerequisite("Volume_Microphone_BHD", "SpeakingChanel_BHD", function(value)
    return value ~= ESpeakingChanel.Close
  end)
  SettingRegLogicHD.RegPrerequisite("AudioInputDevice_BHD", nil, function()
    if Facade.ModuleManager:IsModuleValid("GVoice") then
      return Module.GVoice:GetDeviceCount(1) > 0
    else
      return false
    end
  end)
end

-- Original source @BHDSettingLogic.lua, lines 480-496.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.BHDSettingLogic][string:GetASDAndMDVDataList]
BHDSettingLogic.GetASDAndMDVDataList = function()
  local ADSList = {}
  local MDVList = {}
  local zoomData = InputSettingLogicHD.GetSortedZoomData(0)
  for i, _ in ipairs(zoomData) do
    local sensitivity0 = _bhdSetting:GetCustomADSSensitivityByIndex(i - 1, 0, false)
    local sensitivity1 = _bhdSetting:GetCustomADSSensitivityByIndex(i - 1, 1, false)
    table.insert(ADSList, {sensitivity0, sensitivity1})
  end
  for i, _ in ipairs(zoomData) do
    local mdv = _bhdSetting:GetZoomratedMDVByIndex(i - 1, false)
    table.insert(MDVList, mdv)
  end
  return ADSList, MDVList
end

-- Original source @BHDSettingLogic.lua, lines 498-513.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.BHDSettingLogic][string:SetASDAndMDVDataList]
BHDSettingLogic.SetASDAndMDVDataList = function(ADSList, MDVList)
  if ADSList ~= nil then
    for i, v in ipairs(ADSList) do
      _bhdSetting:SetADSSensitivityByIndex(i - 1, 0, v[1], false)
      _bhdSetting:SetADSSensitivityByIndex(i - 1, 1, v[2], false)
    end
  end
  if MDVList ~= nil then
    for i, v in ipairs(MDVList) do
      _bhdSetting:SetZoomratedMDVByIndex(i - 1, v, false)
    end
  end
end

-- Original source @BHDSettingLogic.lua, lines 515-550.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.BHDSettingLogic][string:GetLocalCommonSettingDataAndHash]
BHDSettingLogic.GetLocalCommonSettingDataAndHash = function()
  local values = {}
  local commonSettingData = {}
  local simpleSettingData = {}
  local GetDataByID = CommonSettingLogicHD.GetDataByID
  local insert = table.insert
  for _, id in ipairs(_simpleSettingIDs) do
    local value = GetDataByID(id)
    simpleSettingData[id] = value
    insert(values, tostring(value))
  end
  local ADSList, MDVList = BHDSettingLogic.GetASDAndMDVDataList()
  for _, ads in ipairs(ADSList) do
    insert(values, tostring(ads[1]))
    insert(values, tostring(ads[2]))
  end
  for _, mdv in ipairs(MDVList) do
    insert(values, tostring(mdv))
  end
  local valueStr = table.concat(values)
  local hash = ULuaExtension.String2UpperMD5(valueStr)
  local commonSettingData = {
    SimpleSettingData = simpleSettingData,
    ADSList = ADSList,
    MDVList = MDVList
  }
  return commonSettingData, hash
end

-- Original source @BHDSettingLogic.lua, lines 552-562.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.BHDSettingLogic][string:GetCultureSettingData]
BHDSettingLogic.GetCultureSettingData = function()
  local cultureSettingData = {}
  cultureSettingData.TextLanguage = CommonSettingLogicHD.GetDataByID("TextLanguage_BHD")
  if not cultureSettingData.TextLanguage or cultureSettingData.TextLanguage == "" then
    cultureSettingData.TextLanguage = LanguageSettingLogic.GetCurrentCulture()
  end
  cultureSettingData.VoiceLanguage = CommonSettingLogicHD.GetDataByID("VoiceLanguage_BHD")
  return cultureSettingData
end

-- Original source @BHDSettingLogic.lua, lines 564-587.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.BHDSettingLogic][string:GetSettingData]
BHDSettingLogic.GetSettingData = function()
  local commonSettingData, hash = BHDSettingLogic.GetLocalCommonSettingDataAndHash()
  local keySettingJsonStr = UBlackHawkDownKeySettingManager.Get(GetGameInstance()):SerializeCustomKeySetting()
  local cultureSettingData = BHDSettingLogic.GetCultureSettingData()
  local roomMemberVolume = {}
  local btnType = Module.GVoice:GetMicrophoneButtonType()
  local memberInfoList = Module.GVoice:GetTeamMemberList(btnType)
  for _, memberInfo in pairs(memberInfoList) do
    local playerID = memberInfo.playerId or memberInfo.playerUin
    if not Server.TeamServer:IsMe(playerID) then
      local volume = Module.GVoice:GetRoomMemberVolume(playerID)
      roomMemberVolume[playerID] = volume
    end
  end
  local settingData = {
    CommonSettingData = commonSettingData,
    KeySettingJsonStr = keySettingJsonStr,
    CultureSettingData = cultureSettingData,
    RoomMemberVolume = roomMemberVolume
  }
  return settingData
end

-- Original source @BHDSettingLogic.lua, lines 589-595.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.BHDSettingLogic][string:CacheSettingJson]
BHDSettingLogic.CacheSettingJson = function()
  local settingData = BHDSettingLogic.GetSettingData()
  local Json = JsonFactory.createJson()
  local settingJsonStr = Json.encode(settingData)
  _bhdSetting:CacheSettingJson(settingJsonStr)
end

-- Original source @BHDSettingLogic.lua, lines 597-631.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.BHDSettingLogic][string:ApplyBHDSettingData]
BHDSettingLogic.ApplyBHDSettingData = function(inSettingData)
  local settingData = inSettingData
  local simpleSettingData = settingData.CommonSettingData.SimpleSettingData
  local SetDataByID = CommonSettingLogicHD.SetDataByIDImmediately
  for _, id in ipairs(_simpleSettingIDs) do
    local settingValue = simpleSettingData[id]
    if settingValue ~= nil then
      SetDataByID(id, settingValue)
    else
      anyError = true
    end
  end
  local ADSList = settingData.CommonSettingData.ADSList
  local MDVList = settingData.CommonSettingData.MDVList
  BHDSettingLogic.SetASDAndMDVDataList(ADSList, MDVList)
  local roomMemberVolume = inSettingData.RoomMemberVolume
  if roomMemberVolume then
    for id, volume in pairs(roomMemberVolume) do
      Module.GVoice:SetRoomMemberVolume(id, volume)
    end
  end
  keySettingJsonStr = settingData.KeySettingJsonStr
  if keySettingJsonStr ~= nil then
    UBlackHawkDownKeySettingManager.Get(GetGameInstance()):ReceiveCustomKeySetting(keySettingJsonStr)
  end
end

-- Original source @BHDSettingLogic.lua, lines 633-638.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.BHDSettingLogic][string:SendBHDSettingData]
BHDSettingLogic.SendBHDSettingData = function()
  local settingData = BHDSettingLogic.GetSettingData()
  settingData.Type = "DF_SYNC_SETTINGS"
  Module.LobbyBHD:SendJsonToClient(settingData)
end

-- Original source @BHDSettingLogic.lua, lines 645-647.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.BHDSettingLogic][string:Uninit]
BHDSettingLogic.Uninit = function()
end

-- Original source @BHDSettingLogic.lua, lines 650-683.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.BHDSettingLogic][string:DoSendBHDCommonSetting]
BHDSettingLogic.DoSendBHDCommonSetting = function(commonSettingData, hash)
  loginfo("[BHDSettingLogic.Cloud] DoSendBHDCommonSetting")

  local function OnSendHashRes(res)
    if res.result == 0 then
      Module.SystemSetting.Field:SetFetchedCommonSettingHashBHD(hash)
      loginfo("[BHDSettingLogic.Cloud] Hash Succeed")
    else
      logerror("[BHDSettingLogic.Cloud] Hash Failed", res.result)
    end
  end

  local function OnSendDataRes(res)
    if res.result == 0 then
      loginfo("[BHDSettingLogic.Cloud] Data Succeed")
      local reqHash = pb.CSSettingPutKeyValueReq:New()
      reqHash.kv = {
        type = "CommonSettingBHD",
        key = "Hash",
        value = hash
      }
      reqHash:Request(OnSendHashRes, {bEnableHighFrequency = true})
    else
      logerror("[BHDSettingLogic.Cloud] Data Failed", res.result)
    end
  end

  local Json = JsonFactory.createJson()
  local commonSettingJson = Json.encode(commonSettingData)
  local reqData = pb.CSSettingPutKeyValueReq:New()
  reqData.kv = {
    type = "CommonSettingBHD",
    key = "Data",
    value = commonSettingJson
  }
  reqData:Request(OnSendDataRes, {bEnableHighFrequency = true})
end

-- Original source @BHDSettingLogic.lua, lines 685-695.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.BHDSettingLogic][string:TrySendSetting]
BHDSettingLogic.TrySendSetting = function()
  loginfo("[BHDSettingLogic.Cloud] TrySendSetting")
  local commonSettingData, hash = BHDSettingLogic.GetLocalCommonSettingDataAndHash()
  local fetchedHash = Module.SystemSetting.Field:GetFetchedCommonSettingHashBHD()
  if hash ~= fetchedHash then
    BHDSettingLogic.DoSendBHDCommonSetting(commonSettingData, hash)
  end
end

-- Original source @BHDSettingLogic.lua, lines 697-768.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.BHDSettingLogic][string:FetchSetting]
BHDSettingLogic.FetchSetting = function()
  loginfo("[BHDSettingLogic.Cloud] FetchSetting")

  local function OnFetchRes(res)
    if res.result == 0 then
      loginfo("[BHDSettingLogic.Cloud] FetchSetting Succ")
      local remoteData, remoteHash
      for _, v in ipairs(res.kv_array) do
        if v.type == "CommonSettingBHD" then
          if v.key == "Data" then
            local commonSettingJson = v.value
            local Json = JsonFactory.createJson()
            remoteData = Json.decode(commonSettingJson)
          elseif v.key == "Hash" then
            remoteHash = v.value
          end
        end
      end
      if remoteData then
        loginfo("[BHDSettingLogic.Cloud] remoteData " .. table.dump(remoteData))
      end
      if remoteHash then
        loginfo("[BHDSettingLogic.Cloud] remoteHash " .. remoteHash)
      end
      if remoteData and remoteHash then
        do
          local localData, localHash = BHDSettingLogic.GetLocalCommonSettingDataAndHash()
          if localData then
            loginfo("[BHDSettingLogic.Cloud] localData " .. table.dump(localData))
          end
          if localHash then
            loginfo("[BHDSettingLogic.Cloud] localHash " .. localHash)
          end
          if localHash ~= remoteHash then
            logwarning("[BHDSettingLogic.Cloud] FetchSetting LocalDiff")
            trycall(function()
              local SetDataByID = CommonSettingLogicHD.SetDataByIDImmediately
              local simpleSettingData = remoteData.SimpleSettingData
              for _, id in ipairs(_simpleSettingIDs) do
                local settingValue = simpleSettingData[id]
                if settingValue ~= nil then
                  SetDataByID(id, settingValue)
                end
              end
              local ADSList = remoteData.ADSList
              local MDVList = remoteData.MDVList
              BHDSettingLogic.SetASDAndMDVDataList(ADSList, MDVList)
            end)
            Module.SystemSetting.Field:SetFetchedCommonSettingHashBHD(hash)
          end
        end
      end
    else
      logerror("[BHDSettingLogic.Cloud] FetchSetting Failed", res.result)
    end
  end

  local req = pb.CSSettingGetValuesByTypeReq:New()
  req.type = "CommonSettingBHD"
  req:Request(OnFetchRes, {bEnableHighFrequency = true})
end

return BHDSettingLogic
