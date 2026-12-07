-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSetting.GamepadKeySettingD<truncated>
-- Debug sources: @GamepadKeySettingDefineHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GamepadKeySettingD_truncated = {}

-- Original source @GamepadKeySettingDefineHD.lua, lines 19-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSetting.GamepadKeySettingD<truncated>][string:GetKeyByIndex]
GamepadKeySettingD_truncated.GetKeyByIndex = function(index)
  if index == 1 then
    return GamepadKeySettingDefineHD.KeyPrefix
  end
  return nil
end

-- Original source @GamepadKeySettingDefineHD.lua, lines 26-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSetting.GamepadKeySettingD<truncated>][string:GetAllSetting]
GamepadKeySettingD_truncated.GetAllSetting = function()
  return Module.SystemSetting.Field:GetCloudGamepadKeySetting()
end

-- Original source @GamepadKeySettingDefineHD.lua, lines 30-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSetting.GamepadKeySettingD<truncated>][string:SetAllSetting]
GamepadKeySettingD_truncated.SetAllSetting = function(allSetting)
  Module.SystemSetting.Field:SetCloudGamepadKeySetting(allSetting)
end

-- Original source @GamepadKeySettingDefineHD.lua, lines 34-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSetting.GamepadKeySettingD<truncated>][string:GetAppliedSetting]
GamepadKeySettingD_truncated.GetAppliedSetting = function()
  return SettingLogicHD.GetHDSettingInfo_GamepadKeySetting()
end

-- Original source @GamepadKeySettingDefineHD.lua, lines 38-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSetting.GamepadKeySettingD<truncated>][string:ApplyIndexForSetting]
GamepadKeySettingD_truncated.ApplyIndexForSetting = function(index)
  loginfo("[GamepadKeySettingDefineHD] ApplyIndexForSetting", index)
  local remoteDataGamepadKeySetting = CloudSettingCoreLogic.GetSettingBySlotIndex(GamepadKeySettingDefineHD, index)
  if remoteDataGamepadKeySetting then
    SettingLogicHD.ApplyGamepadKeySettingJsonStr(remoteDataGamepadKeySetting)
  end
end

-- Original source @GamepadKeySettingDefineHD.lua, lines 47-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSetting.GamepadKeySettingD<truncated>][string:ParserRes]
GamepadKeySettingD_truncated.ParserRes = function(res)
  if res.kv_array then
    GamepadKeySettingDefineHD.SetAllSetting({})
    for _, v in ipairs(res.kv_array) do
      if v.type == GamepadKeySettingDefineHD.CloudType and string.starts_with(v.key, GamepadKeySettingDefineHD.KeyPrefix) then
        local remoteSetting = {}
        for i = 1, GamepadKeySettingDefineHD.CloudSlotCount do
          if v.key == CloudSettingCoreLogic._GetKeyByIndex(GamepadKeySettingDefineHD, i) and v.value ~= nil and v.value ~= "" then
            remoteSetting[v.key] = v.value
            CloudSettingCoreLogic.SetSettingBySlotIndex(GamepadKeySettingDefineHD, i, remoteSetting[v.key])
          end
        end
      end
    end
  end
end

return GamepadKeySettingD_truncated
