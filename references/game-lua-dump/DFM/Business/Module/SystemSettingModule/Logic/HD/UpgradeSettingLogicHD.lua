-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.HD.UpgradeSettingLogicHD
-- Debug sources: @UpgradeSettingLogicHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UpgradeSettingLogicHD = {}

-- Original source @UpgradeSettingLogicHD.lua, lines 20-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.UpgradeSettingLogicHD][string:FlushIni]
UpgradeSettingLogicHD.FlushIni = function()
  if _debugMode then
    local GConfig = FConfigCacheIni.GetGlobalConfig()
    local Ini = FConfigCacheIni.LoadGlobalIni("UserSystemSettingHD")
    GConfig:Flush(false, Ini)
  end
end

-- Original source @UpgradeSettingLogicHD.lua, lines 44-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.UpgradeSettingLogicHD][string:_From_Unknow_To_She2_1]
UpgradeSettingLogicHD.From_Unknow_To_She2_1 = function(bForIni, settingData)
  logerror("not error: will upgrade in function From_Unknow_To_She2_1")
  if bForIni then
  elseif settingData then
    return settingData
  end
end

-- Original source @UpgradeSettingLogicHD.lua, lines 64-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.UpgradeSettingLogicHD][string:_From_She2_1_To_She2_2]
UpgradeSettingLogicHD.From_She2_1_To_She2_2 = function(bForIni, settingData)
  logerror("not error: will upgrade in function From_She2_1_To_She2_2")
end

-- Original source @UpgradeSettingLogicHD.lua, lines 69-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.UpgradeSettingLogicHD][string:_From_She2_2_To_She3_1]
UpgradeSettingLogicHD.From_She2_2_To_She3_1 = function(bForIni, settingData)
  logerror("not error: will upgrade in function From_She2_2_To_She3_1")
  if bForIni then
    local result, bShowNickName = UGPGConfigUtils.GetBool("/Script/GPGlobalDefines.ClientPrivacySettingHD", "bShowNickName", nil, "UserSystemSettingHD")
    logerror("not error: read bShowNickName result", result)
    if result then
      logerror("not error: _displaySetting.bShowNickName fromto:", _displaySetting.bShowNickName, bShowNickName)
      _displaySetting.bShowNickName = bShowNickName
      dirtySettings[_displaySetting] = true
    end
    logerror("not error: _displaySetting.MpMapScale", _displaySetting.MpMapScale)
    if math.round(_displaySetting.MpMapScale) == 85 then
      logerror("not error: MpMapScale 85 -> 100")
      _displaySetting.MpMapScale = 100
      dirtySettings[_displaySetting] = true
    end
  elseif settingData then
    logerror("not error: settingData[MpMapScale]", settingData.MpMapScale)
    if settingData.MpMapScale and math.round(settingData.MpMapScale) == 85 then
      logerror("not error: MpMapScale 85 -> 100")
      settingData.MpMapScale = 100
    end
    return settingData
  end
end

-- Original source @UpgradeSettingLogicHD.lua, lines 98-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.UpgradeSettingLogicHD][string:_From_She3_1_To_She4_1]
UpgradeSettingLogicHD.From_She3_1_To_She4_1 = function(bForIni, settingData)
  logerror("not error: will upgrade in function From_She3_1_To_She4_1")
  local correctGamepadSensitivityPresetModeArray = {
    3,
    4,
    5
  }
  if bForIni then
    local oldValue = _sensitivitySetting.GamepadSensitivityPresetMode
    _sensitivitySetting.GamepadSensitivityPresetMode = correctGamepadSensitivityPresetModeArray[oldValue] or oldValue
    dirtySettings[_sensitivitySetting] = true
    logerror("not error: read GamepadSensitivityPresetMode from-to", oldValue, _sensitivitySetting.GamepadSensitivityPresetMode)
  elseif settingData then
    local oldValue = settingData.GamepadSensitivityPresetMode
    if oldValue then
      settingData.GamepadSensitivityPresetMode = correctGamepadSensitivityPresetModeArray[oldValue] or oldValue
    end
    logerror("not error: settingData[GamepadSensitivityPresetMode] from-to", oldValue, settingData.GamepadSensitivityPresetMode)
    return settingData
  end
end

-- Original source @UpgradeSettingLogicHD.lua, lines 129-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.UpgradeSettingLogicHD][string:GetSaveVersion].<upvalue:upgradeFunctions>[number:5]
UpgradeSettingLogicHD.GetSaveVersion = function(_, settingData)
  logerror("not error: setting upgrade done")
end

-- Original source @UpgradeSettingLogicHD.lua, lines 135-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.UpgradeSettingLogicHD][string:GetSaveVersion]
UpgradeSettingLogicHD.GetSaveVersion__L135_137 = function()
  return #upgradeFunctions + 1
end

-- Original source @UpgradeSettingLogicHD.lua, lines 140-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.UpgradeSettingLogicHD][string:GetLocalSaveVersion]
UpgradeSettingLogicHD.GetLocalSaveVersion = function()
  local currentVersion = 0
  local result = false
  result, currentVersion = UGPGConfigUtils.GetInt("ClientSettingHD", "SaveVersion", nil, "UserSystemSettingHD")
  logerror("not error: read ini version", result, currentVersion)
  if currentVersion == nil or currentVersion < 0 then
    currentVersion = 0
  end
  return currentVersion
end

-- Original source @UpgradeSettingLogicHD.lua, lines 152-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.UpgradeSettingLogicHD][string:GetCloudSettingVersion]
UpgradeSettingLogicHD.GetCloudSettingVersion = function(settingData)
  if _debugMode and settingData then
    settingData.SaveVersion = nil
  end
  if settingData == nil then
    logerror("not error: UpgradeSettingLogicHD.Update_Cloud, nil settingData.")
    return 0
  end
  local currentVersion = settingData.SaveVersion
  logerror("not error: read cloud version", currentVersion)
  if currentVersion == nil or currentVersion < 0 then
    currentVersion = 0
  end
  return currentVersion
end

-- Original source @UpgradeSettingLogicHD.lua, lines 170-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.UpgradeSettingLogicHD][string:UpgradeForIni]
UpgradeSettingLogicHD.UpgradeForIni = function()
  if bLocalUpgraded then
    return
  end
  local currentVersion = UpgradeSettingLogicHD.GetLocalSaveVersion()
  currentVersion = math.max(currentVersion - 2, 0)
  while true do
    local UpgradeFunction = upgradeFunctions[currentVersion + 1]
    if UpgradeFunction then
      logerror("not error: will upgrade ini to version " .. currentVersion + 1)
      UpgradeFunction(true)
    else
      UGPGConfigUtils.SetInt("ClientSettingHD", "SaveVersion", UpgradeSettingLogicHD.GetSaveVersion(), "UserSystemSettingHD")
      for setting, _ in pairs(dirtySettings) do
        setting:SaveToSaved()
      end
      bLocalUpgraded = true
      UpgradeSettingLogicHD.FlushIni()
      return
    end
    currentVersion = currentVersion + 1
  end
end

-- Original source @UpgradeSettingLogicHD.lua, lines 196-211.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.UpgradeSettingLogicHD][string:UpgradeForCloud]
UpgradeSettingLogicHD.UpgradeForCloud = function(settingData)
  local currentVersion = UpgradeSettingLogicHD.GetCloudSettingVersion(settingData)
  currentVersion = math.max(currentVersion - 2, 0)
  local result = settingData
  while result do
    local UpgradeFunction = upgradeFunctions[currentVersion + 1]
    if UpgradeFunction then
      logerror("not error: will upgrade cloud to version " .. currentVersion + 1)
      result = UpgradeFunction(false, result) or result
    else
      result.SaveVersion = UpgradeSettingLogicHD.GetSaveVersion()
      return result
    end
    currentVersion = currentVersion + 1
  end
end

-- Original source @UpgradeSettingLogicHD.lua, lines 214-222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.UpgradeSettingLogicHD][string:FillSaveVersion]
UpgradeSettingLogicHD.FillSaveVersion = function(settingData)
  if not bLocalUpgraded then
    UpgradeSettingLogicHD.UpgradeForIni()
  end
  if settingData then
    settingData.SaveVersion = UpgradeSettingLogicHD.GetSaveVersion()
  end
  return settingData
end

-- Original source @UpgradeSettingLogicHD.lua, lines 224-229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.UpgradeSettingLogicHD][string:UpgradeForCloudMeta]
UpgradeSettingLogicHD.UpgradeForCloudMeta = function(meta)
  if meta then
    meta.SaveVersion = UpgradeSettingLogicHD.GetSaveVersion()
  end
  return meta
end

return UpgradeSettingLogicHD
