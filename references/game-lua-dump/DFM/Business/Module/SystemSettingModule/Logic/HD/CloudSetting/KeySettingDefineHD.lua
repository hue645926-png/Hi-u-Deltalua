-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSetting.KeySettingDefineHD
-- Debug sources: @KeySettingDefineHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local KeySettingDefineHD = {}

-- Original source @KeySettingDefineHD.lua, lines 20-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSetting.KeySettingDefineHD][string:GetKeyByIndex]
KeySettingDefineHD.GetKeyByIndex = function(index)
  if index == 1 then
    return KeySettingDefineHD.KeyPrefix
  end
  return nil
end

-- Original source @KeySettingDefineHD.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSetting.KeySettingDefineHD][string:GetAllSetting]
KeySettingDefineHD.GetAllSetting = function()
  return Module.SystemSetting.Field:GetCloudKeySetting()
end

-- Original source @KeySettingDefineHD.lua, lines 31-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSetting.KeySettingDefineHD][string:SetAllSetting]
KeySettingDefineHD.SetAllSetting = function(allSetting)
  Module.SystemSetting.Field:SetCloudKeySetting(allSetting)
end

-- Original source @KeySettingDefineHD.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSetting.KeySettingDefineHD][string:GetAppliedSetting]
KeySettingDefineHD.GetAppliedSetting = function()
  return SettingLogicHD.GetHDSettingInfo_KeySetting()
end

-- Original source @KeySettingDefineHD.lua, lines 39-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSetting.KeySettingDefineHD][string:ApplyIndexForSetting]
KeySettingDefineHD.ApplyIndexForSetting = function(index)
  loginfo("[KeySettingDefineHD] ApplyIndexForSetting", index)
  local remoteDataKeySetting = CloudSettingCoreLogic.GetSettingBySlotIndex(KeySettingDefineHD, index)
  if remoteDataKeySetting then
    SettingLogicHD.ApplyKeySettingJsonStr(remoteDataKeySetting)
  end
end

-- Original source @KeySettingDefineHD.lua, lines 48-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSetting.KeySettingDefineHD][string:ParserRes]
KeySettingDefineHD.ParserRes = function(res)
  if res.kv_array then
    KeySettingDefineHD.SetAllSetting({})
    for _, v in ipairs(res.kv_array) do
      if v.type == KeySettingDefineHD.CloudType and string.starts_with(v.key, KeySettingDefineHD.KeyPrefix) then
        local remoteSetting = {}
        for i = 1, KeySettingDefineHD.CloudSlotCount do
          if v.key == CloudSettingCoreLogic._GetKeyByIndex(KeySettingDefineHD, i) and v.value ~= nil and v.value ~= "" then
            remoteSetting[v.key] = v.value
            CloudSettingCoreLogic.SetSettingBySlotIndex(KeySettingDefineHD, i, remoteSetting[v.key])
          end
        end
      end
    end
  end
end

return KeySettingDefineHD
