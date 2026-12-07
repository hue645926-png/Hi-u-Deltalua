-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.HD.LanguageSettingLogicHD
-- Debug sources: @LanguageSettingLogicHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LanguageSettingLogicHD = {}

-- Original source @LanguageSettingLogicHD.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.LanguageSettingLogicHD][string:Register].<upvalue:_RegTextLanguageBatch>.<upvalue:_TextLanguageSetter>
LanguageSettingLogicHD.Register = function(settingObj, key, value)
end

-- Original source @LanguageSettingLogicHD.lua, lines 26-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.LanguageSettingLogicHD][string:Register].<upvalue:_RegTextLanguageBatch>.<upvalue:_TextLanguageGetter>
LanguageSettingLogicHD.Register__L26_29 = function(settingObj, key)
  return nil
end

-- Original source @LanguageSettingLogicHD.lua, lines 31-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.LanguageSettingLogicHD][string:Register].<upvalue:_RegTextLanguageBatch>
LanguageSettingLogicHD.Register__L31_35 = function(id, key)
  local settingObj = _displaySetting
  SettingRegLogicHD.RegMapping(id, settingObj, key, _TextLanguageGetter, _TextLanguageSetter)
  SettingRegLogicHD.RegResetMapping(id, settingObj, key, _TextLanguageResetter)
end

-- Original source @LanguageSettingLogicHD.lua, lines 50-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.LanguageSettingLogicHD][string:Register].<upvalue:_RegVoiceLanguageBatch>
LanguageSettingLogicHD.Register__L50_54 = function(id, key)
  local settingObj = _displaySetting
  SettingRegLogicHD.RegMapping(id, settingObj, key, _VoiceLanguageGetter, _VoiceLanguageSetter)
  SettingRegLogicHD.RegResetMapping(id, settingObj, key, _VoiceLanguageResetter)
end

-- Original source @LanguageSettingLogicHD.lua, lines 56-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.LanguageSettingLogicHD][string:ApplyVoiceLanguage]
LanguageSettingLogicHD.ApplyVoiceLanguage = function(inCulture)
  local locMgr = UDFMLocalizationManager.Get(GetGameInstance())
  local retVal = locMgr:SetCurrentVoiceCulture(inCulture)
  if retVal then
    UGPAudioStatics.SetCurrentAudioCulture(inCulture)
    return true
  else
    return false
  end
end

-- Original source @LanguageSettingLogicHD.lua, lines 67-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.LanguageSettingLogicHD][string:ShowConfirmWindow]
LanguageSettingLogicHD.ShowConfirmWindow = function(fConfirm, fCancel)
  local tipText = Module.SystemSetting.Config.Loc.HDSetting.PostCultureRebootTxt
  local confirmText = Module.SystemSetting.Config.Loc.HDSetting.PostCultureRebootConfirmTxt
  local cancelText = Module.SystemSetting.Config.Loc.HDSetting.PostCultureRebootCancelTxt
  Module.CommonTips:ShowConfirmWindow(tipText, fConfirm, fCancel, cancelText, confirmText)
end

-- Original source @LanguageSettingLogicHD.lua, lines 83-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.LanguageSettingLogicHD][string:Register]
LanguageSettingLogicHD.Register__L83_106 = function()
  SettingRegLogicHD.BeginRegSection(_displaySetting)
  _RegTextLanguageBatch("TextLanguage", "TextLanguage")
  _RegVoiceLanguageBatch("VoiceLanguage", "VoiceLanguage")
  SettingRegLogicHD.RegPrerequisite("TextLanguage", nil, function()
    return Facade.GameFlowManager:GetCurrentGameFlow() ~= EGameFlowStageType.Game
  end)
  SettingRegLogicHD.RegPrerequisite("VoiceLanguage", nil, function()
    return Facade.GameFlowManager:GetCurrentGameFlow() ~= EGameFlowStageType.Game
  end)
  SettingRegLogicHD.EndRegSection()
end

-- Original source @LanguageSettingLogicHD.lua, lines 108-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.LanguageSettingLogicHD][string:Init]
LanguageSettingLogicHD.Init = function()
  local locMgr = UDFMLocalizationManager.Get(GetGameInstance())
  local curVoiceCulture = locMgr:GetCurrentVoiceCulture()
  UGPAudioStatics.SetCurrentAudioCulture(curVoiceCulture)
end

-- Original source @LanguageSettingLogicHD.lua, lines 114-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.LanguageSettingLogicHD][string:Uninit]
LanguageSettingLogicHD.Uninit = function()
end

-- Original source @LanguageSettingLogicHD.lua, lines 117-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.LanguageSettingLogicHD][string:VerifySettings]
LanguageSettingLogicHD.VerifySettings = function()
  local locMgr = UDFMLocalizationManager.Get(GetGameInstance())
  local curVoiceCulture = locMgr:GetCurrentVoiceCulture()
  local invalidCulture = curVoiceCulture == ""
  if not invalidCulture then
    local found = false
    local cultureConfig = Facade.TableManager:GetTable("Localize/LocalizeCultureConfig")
    for _, cultureInfo in pairs(cultureConfig) do
      if cultureInfo.CultureWwise == curVoiceCulture then
        found = true
        break
      end
    end
    invalidCulture = not found
  end
  if invalidCulture then
    local curVoiceCulture = LocalizeTool.GetLanguageVoiceCulture()
    LocalizeTool.SetCurrentAudioCulture(curVoiceCulture)
  end
end

return LanguageSettingLogicHD
