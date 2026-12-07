-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.CloudSetting.CrosshairSettingDefin<truncated>
-- Debug sources: @CrosshairSettingDefine.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CrosshairSettingDefin_truncated = {}

-- Original source @CrosshairSettingDefine.lua, lines 22-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSetting.CrosshairSettingDefin<truncated>][string:DecodeShareCode].<upvalue:_crossHairCloudSettingID2Bits>[string:CustomCrossHairStyle][number:2][string:convertFunc]
CrosshairSettingDefin_truncated.DecodeShareCode_CustomCrossHairStyle_convertFunc = function(value, _1, _2)
  return value
end

-- Original source @CrosshairSettingDefine.lua, lines 26-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSetting.CrosshairSettingDefin<truncated>][string:DecodeShareCode].<upvalue:_crossHairCloudSettingID2Bits>[string:bUseCustomCrossHair][number:2][string:convertFunc]
CrosshairSettingDefin_truncated.DecodeShareCode_bUseCustomCrossHair_convertFunc = function(value, inverse, _)
  if inverse then
    return value == 1 and true or false
  else
    return value and 1 or 0
  end
end

-- Original source @CrosshairSettingDefine.lua, lines 34-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSetting.CrosshairSettingDefin<truncated>][string:DecodeShareCode].<upvalue:_crossHairCloudSettingID2Bits>[string:CustomCrossHairOuterLength][number:2][string:convertFunc]
CrosshairSettingDefin_truncated.DecodeShareCode_CustomCrossHairOuterLength_convertFunc = function(value, inverse, factor)
  if inverse then
    return value / factor
  else
    return math.round(value * factor)
  end
end

-- Original source @CrosshairSettingDefine.lua, lines 132-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSetting.CrosshairSettingDefin<truncated>][string:GetMeta]
CrosshairSettingDefin_truncated.GetMeta = function()
  return Module.SystemSetting.Field:GetCloudSettingCrossHairMeta()
end

-- Original source @CrosshairSettingDefine.lua, lines 136-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSetting.CrosshairSettingDefin<truncated>][string:SetMeta]
CrosshairSettingDefin_truncated.SetMeta = function(meta)
  Module.SystemSetting.Field:SetCloudSettingCrossHairMeta(meta)
end

-- Original source @CrosshairSettingDefine.lua, lines 140-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSetting.CrosshairSettingDefin<truncated>][string:GetAllSetting]
CrosshairSettingDefin_truncated.GetAllSetting = function()
  return Module.SystemSetting.Field:GetCloudCrossHairSetting()
end

-- Original source @CrosshairSettingDefine.lua, lines 144-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSetting.CrosshairSettingDefin<truncated>][string:SetAllSetting]
CrosshairSettingDefin_truncated.SetAllSetting = function(AllSetting)
  Module.SystemSetting.Field:SetCloudCrossHairSetting(AllSetting)
end

-- Original source @CrosshairSettingDefine.lua, lines 158-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSetting.CrosshairSettingDefin<truncated>][string:GetAppliedIndexFromMeta]
CrosshairSettingDefin_truncated.GetAppliedIndexFromMeta = function(meta)
  if meta and meta.Slots then
    if type(meta.AppliedIndex) ~= "table" then
      meta.AppliedIndex = {}
    end
    if meta.AppliedIndex[_platformName] then
      return meta.AppliedIndex[_platformName]
    else
      for plat, index in ipairs(meta.AppliedIndex) do
        return index
      end
    end
  end
  return nil
end

-- Original source @CrosshairSettingDefine.lua, lines 174-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSetting.CrosshairSettingDefin<truncated>][string:SetAppliedIndexToMeta]
CrosshairSettingDefin_truncated.SetAppliedIndexToMeta = function(meta, index)
  if meta and meta.Slots then
    meta.AppliedIndex[_platformName] = index
    if index and meta.Slots and #meta.Slots == 1 then
      for _, plat in pairs({
        "PC",
        "Mobile",
        "Console"
      }) do
        if not meta.AppliedIndex[plat] then
          meta.AppliedIndex[plat] = index
        end
      end
    end
    meta.pending = true
  end
end

-- Original source @CrosshairSettingDefine.lua, lines 191-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSetting.CrosshairSettingDefin<truncated>][string:SetPendingSetting]
CrosshairSettingDefin_truncated.SetPendingSetting = function(setting)
  _pendingSetting = setting
end

-- Original source @CrosshairSettingDefine.lua, lines 195-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSetting.CrosshairSettingDefin<truncated>][string:ClearPendingSetting]
CrosshairSettingDefin_truncated.ClearPendingSetting = function()
  _pendingSetting = nil
end

-- Original source @CrosshairSettingDefine.lua, lines 199-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSetting.CrosshairSettingDefin<truncated>][string:GetAppliedSetting]
CrosshairSettingDefin_truncated.GetAppliedSetting = function()
  local data = _pendingSetting or {}
  if not next(data) then
    for _, id in ipairs(SystemSettingConfig.CrossHairCloudSettingIDs) do
      local value = _crosshairSettingMobile[id]
      data[id] = value
    end
  end
  UpgradeLogic.FillSaveVersion(data)
  return data
end

-- Original source @CrosshairSettingDefine.lua, lines 212-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSetting.CrosshairSettingDefin<truncated>][string:OnSlotChanged]
CrosshairSettingDefin_truncated.OnSlotChanged = function()
  SystemSettingConfig.Event.evtCloudCrossHairSettingSlotStateChanged:Invoke()
end

-- Original source @CrosshairSettingDefine.lua, lines 216-218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSetting.CrosshairSettingDefin<truncated>][string:Encode]
CrosshairSettingDefin_truncated.Encode = function(setting)
  return setting and JsonFactory.createJson().encode({
    code = CrosshairSettingDefine.GenerateShareCode(setting),
    name = setting.name
  }) or ""
end

-- Original source @CrosshairSettingDefine.lua, lines 220-232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSetting.CrosshairSettingDefin<truncated>][string:Decode]
CrosshairSettingDefin_truncated.Decode = function(jsonStr)
  local setting
  local data = JsonFactory.createJson().decode(jsonStr)
  if data then
    setting = CrosshairSettingDefine.DecodeShareCode(data.code)
    if setting then
      setting.name = data.name
    else
      logerror("[CrosshairSettingDefine] Decode failed ", table.dump(data))
    end
  end
  return setting
end

-- Original source @CrosshairSettingDefine.lua, lines 234-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSetting.CrosshairSettingDefin<truncated>][string:DecodeShareCode]
CrosshairSettingDefin_truncated.DecodeShareCode = function(code)
  local values = _base64Codec.Base64DecodeBits(code, _bitArray)
  if values and #values == #_bitArray then
    local setting = {}
    setting.SaveVersionV1 = values[1]
    for i, id in ipairs(SystemSettingConfig.CrossHairCloudSettingIDs) do
      local bitInfo = _crossHairCloudSettingID2Bits[id]
      local convFunc, factor = bitInfo[2].convertFunc, bitInfo[2].factor
      local value = convFunc(values[i + 1], true, factor)
      local range = bitInfo[3]
      if range and (value < range.min or value > range.max) then
        return nil
      end
      setting[id] = value
    end
    return setting
  end
  return nil
end

-- Original source @CrosshairSettingDefine.lua, lines 255-332.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSetting.CrosshairSettingDefin<truncated>][string:ProccessConsistency]
CrosshairSettingDefin_truncated.ProccessConsistency = function(bDueError)
  local meta = CrosshairSettingDefine.GetMeta()
  if meta then
    meta.Slots = setdefault(meta.Slots, {})
    for i = #meta.Slots, 1, -1 do
      local index = meta.Slots[i].index
      local setting = CloudSettingCoreLogic.GetSettingBySlotIndex(CrosshairSettingDefine, index)
      if setting == nil then
        local appliedSetting = CrosshairSettingDefine.GetAppliedSetting()
        appliedSetting.name = CloudSettingCoreLogic.GenerateNewSlotName(CrosshairSettingDefine, false)
        CloudSettingCoreLogic.SetSettingBySlotIndex(CrosshairSettingDefine, index, appliedSetting)
        logwarning("[CrosshairSettingDefine] detect inconsistency CrosshairSettingDefine and add key:", CloudSettingCoreLogic._GetKeyByIndex(CrosshairSettingDefine, index))
      else
        if CloudSettingCoreLogic.IsLocal(CrosshairSettingDefine, index) then
          table.remove(meta.Slots, i)
          meta.pending = true
        end
        if not setting.name then
          setting.name = CloudSettingCoreLogic.GenerateNewSlotName(CrosshairSettingDefine, false)
          CloudSettingCoreLogic.SetSettingBySlotIndex(CrosshairSettingDefine, index, setting)
          logwarning("[CrosshairSettingDefine] detect inconsistency CrosshairSettingDefine and add name:", CloudSettingCoreLogic._GetKeyByIndex(CrosshairSettingDefine, index))
        end
      end
    end
    for index = 1, CrosshairSettingDefine.CloudSlotCount do
      local foundInMeta = false
      for _, slot in ipairs(meta.Slots) do
        if slot.index == index then
          foundInMeta = true
          break
        end
      end
      if not foundInMeta then
        CloudSettingCoreLogic.SetSettingBySlotIndex(CrosshairSettingDefine, index, nil)
        logwarning("[CrosshairSettingDefine] clear setting for index not in meta.Slots:", index)
      end
    end
    if meta.bAutoUpload == nil then
      meta.bAutoUpload = CrosshairSettingDefine.DefaultAutoUpload
      meta.pending = true
    end
    CloudSettingCoreLogic.SendMeta(CrosshairSettingDefine)
  else
    meta = {
      Slots = {
        {
          index = 1,
          timestamp = Facade.ClockManager:GetLocalTimestamp()
        }
      },
      SaveVersionV1 = CrosshairSettingDefine.UpgradeLogic.GetSaveVersion(),
      pending = true,
      bAutoUpload = CrosshairSettingDefine.DefaultAutoUpload,
      AppliedIndex = {
        PC = 1,
        Mobile = 1,
        Console = 1
      }
    }
    CrosshairSettingDefine.SetAllSetting({})
    _crosshairSettingMobile:ResetToDefault({
      "CustomCrossHair"
    })
    local appliedSetting = CrosshairSettingDefine.GetAppliedSetting()
    appliedSetting.name = CloudSettingCoreLogic.GenerateNewSlotName(CrosshairSettingDefine, false)
    CloudSettingCoreLogic.SetSettingBySlotIndex(CrosshairSettingDefine, 1, appliedSetting)
    CloudSettingCoreLogic.SendSetting(CrosshairSettingDefine, 1)
    CrosshairSettingDefine.SetMeta(meta)
    CloudSettingCoreLogic.SetAppliedCloudSettingIndex(CrosshairSettingDefine, 1)
    CloudSettingCoreLogic.SendMeta(CrosshairSettingDefine)
  end
  CloudSettingCoreLogic.ApplyIndex({CrosshairSettingDefine}, CloudSettingCoreLogic.GetAppliedCloudSettingIndex(CrosshairSettingDefine))
end

-- Original source @CrosshairSettingDefine.lua, lines 335-374.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSetting.CrosshairSettingDefin<truncated>][string:ApplyIndexForSetting]
CrosshairSettingDefin_truncated.ApplyIndexForSetting = function(index)
  if _disableCrosshairSetting then
    return
  end
  loginfo("[CrosshairSettingDefine] ApplyIndexForSetting", index)
  CrosshairSettingDefine.bApplying = true
  local remoteData = CloudSettingCoreLogic.GetSettingBySlotIndex(CrosshairSettingDefine, index)
  if IsHD() then
    local SetDataByID = CommonSettingLogicHD.SetDataByIDImmediately
    if remoteData then
      local curItems = Module.SystemSetting.Field:GetAllSettingItemHD()
      for _, id in ipairs(SystemSettingConfig.CrossHairCloudSettingIDs) do
        local settingValue = remoteData[id]
        if settingValue ~= nil then
          SetDataByID(id, settingValue)
          if curItems[id] and not hasdestroy(curItems[id]) then
            curItems[id]:ReloadSetting()
          end
        elseif id then
          logerror("[CrosshairSettingDefine] " .. id .. " value not found in cloud data")
        else
          logerror("[CrosshairSettingDefine] id nil")
        end
      end
    end
    SettingRegLogicHD.FlushPendingSaveObjs()
  else
    for _, id in ipairs(SystemSettingConfig.CrossHairCloudSettingIDs) do
      if remoteData[id] ~= nil then
        _crosshairSettingMobile[id] = remoteData[id]
      end
    end
    _crosshairSettingMobile:SaveDataConfig()
  end
  CrosshairSettingDefine.bApplying = false
end

-- Original source @CrosshairSettingDefine.lua, lines 376-378.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSetting.CrosshairSettingDefin<truncated>][string:GetAutoUploadJustClosed]
CrosshairSettingDefin_truncated.GetAutoUploadJustClosed = function()
  return Module.SystemSetting.Field:GetCloudSettingCrossHairAutoUploadJustClosed()
end

-- Original source @CrosshairSettingDefine.lua, lines 426-528.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSetting.CrosshairSettingDefin<truncated>][string:ParserRes]
CrosshairSettingDefin_truncated.ParserRes = function(res)
  if _disableCrosshairSetting then
    return
  end
  local remoteSettings = {}
  if res.designs then
    for _, v in ipairs(res.designs) do
      local key = CloudSettingCoreLogic._GetKeyByIndex(CrosshairSettingDefine, v.slot_index)
      local values = _base64Codec.Base64DecodeBits(v.settings, _bitArray)
      local setting = {}
      setting.SaveVersionV1 = values[1]
      for i, id in ipairs(SystemSettingConfig.CrossHairCloudSettingIDs) do
        local bitInfo = _crossHairCloudSettingID2Bits[id]
        local convFunc, factor = bitInfo[2].convertFunc, bitInfo[2].factor
        setting[id] = convFunc(values[i + 1], true, factor)
      end
      setting.name = v.design_name
      setting.timestamp = v.last_update_time
      UpgradeLogic.UpgradeForCloud(setting)
      remoteSettings[key] = setting
    end
    CrosshairSettingDefine.SetAllSetting(remoteSettings)
  end
  if res.plat_settings then
    logerror("[CrosshairSettingDefine] remoteMetaData " .. table.dump(res.plat_settings))
  end
  if res.kv_array then
    CrosshairSettingDefine.SetAllSetting({})
    CrosshairSettingDefine.SetMeta(nil)
    for _, v in ipairs(res.kv_array) do
      if v.type == CrosshairSettingDefine.CloudType then
        if string.starts_with(v.key, CrosshairSettingDefine.KeyPrefix) then
          for i = 1, CrosshairSettingDefine.CloudSlotCount do
            if v.key == CloudSettingCoreLogic._GetKeyByIndex(CrosshairSettingDefine, i) then
              local remoteSetting = CrosshairSettingDefine.Decode(v.value)
              if remoteSetting then
                if v.title and v.title ~= "" then
                  remoteSetting.name = v.title
                end
                CrosshairSettingDefine.UpgradeLogic.UpgradeForCloud(remoteSetting)
                CloudSettingCoreLogic.SetSettingBySlotIndex(CrosshairSettingDefine, i, remoteSetting)
              end
              break
            end
          end
        elseif v.key == "Meta" and v.value ~= nil and v.value ~= "" then
          local remoteMeta
          remoteMeta = JsonFactory.createJson().decode(v.value)
          if remoteMeta then
            CrosshairSettingDefine.UpgradeLogic.UpgradeForCloudMeta(remoteMeta)
            logerror("[CrosshairSettingDefine] remoteMetaData " .. table.dump(remoteMeta))
          end
          CrosshairSettingDefine.SetMeta(remoteMeta)
        end
      end
    end
  end
end

-- Original source @CrosshairSettingDefine.lua, lines 530-535.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSetting.CrosshairSettingDefin<truncated>][string:OnSlotDeleted]
CrosshairSettingDefin_truncated.OnSlotDeleted = function(self, index)
end

-- Original source @CrosshairSettingDefine.lua, lines 537-547.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSetting.CrosshairSettingDefin<truncated>][string:IsDifferent]
CrosshairSettingDefin_truncated.IsDifferent = function(Params, DataA, DataB)
  if _disableCrosshairSetting then
    return false
  end
  if Params then
    return 0 < #Params
  else
    return true
  end
end

-- Original source @CrosshairSettingDefine.lua, lines 554-584.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSetting.CrosshairSettingDefin<truncated>][string:DecodeShareCode].<upvalue:_base64Codec>[string:Base64EncodeBits]
CrosshairSettingDefin_truncated.DecodeShareCode_Base64EncodeBits = function(bitArray)
  local binaryStr = ""
  for _, item in ipairs(bitArray) do
    local bitCount, value = item[1], item[2]
    if 0 < bitCount then
      for i = bitCount - 1, 0, -1 do
        local bit = value >> i & 1
        binaryStr = binaryStr .. (bit == 1 and "1" or "0")
      end
    end
  end
  local paddingBits = (6 - #binaryStr % 6) % 6
  binaryStr = binaryStr .. string.rep("0", paddingBits)
  local result = binaryStr:gsub("%d%d%d%d%d%d", function(x)
    local c = 0
    for i = 1, 6 do
      c = c + (x:sub(i, i) == "1" and 2 ^ (6 - i) or 0)
    end
    return base64CharTable:sub(c + 1, c + 1)
  end)
  local paddingChars = paddingBits == 2 and "==" or paddingBits == 4 and "=" or ""
  return result .. paddingChars
end

-- Original source @CrosshairSettingDefine.lua, lines 590-630.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSetting.CrosshairSettingDefin<truncated>][string:DecodeShareCode].<upvalue:_base64Codec>[string:Base64DecodeBits]
CrosshairSettingDefin_truncated.DecodeShareCode_Base64DecodeBits = function(base64Str, bitArray)
  base64Str = base64Str:gsub("=", "")
  local binaryStr = base64Str:gsub(".", function(x)
    local pos = base64CharTable:find(x)
    if not pos then
      return ""
    end
    local r = ""
    local value = pos - 1
    for i = 5, 0, -1 do
      r = r .. (value >> i & 1 == 1 and "1" or "0")
    end
    return r
  end)
  local paddingBits = (6 - #binaryStr % 6) % 6
  if 0 < paddingBits then
    binaryStr = binaryStr:sub(1, #binaryStr - paddingBits)
  end
  local valueArray = {}
  local bitPos = 1
  for _, bitCount in ipairs(bitArray) do
    if bitPos + bitCount - 1 <= #binaryStr then
      local valueStr = binaryStr:sub(bitPos, bitPos + bitCount - 1)
      local value = 0
      for i = 1, bitCount do
        value = value + (valueStr:sub(i, i) == "1" and 2 ^ (bitCount - i) or 0)
      end
      table.insert(valueArray, value)
      bitPos = bitPos + bitCount
    end
  end
  return valueArray
end

-- Original source @CrosshairSettingDefine.lua, lines 632-645.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSetting.CrosshairSettingDefin<truncated>][string:GenerateShareCode]
CrosshairSettingDefin_truncated.GenerateShareCode = function(settingData)
  local bitToValue = {
    {
      6,
      UpgradeLogic.GetSaveVersion()
    }
  }
  for _, id in ipairs(SystemSettingConfig.CrossHairCloudSettingIDs) do
    local bitInfo = _crossHairCloudSettingID2Bits[id]
    assert(bitInfo)
    local bits, convFunc, factor = bitInfo[1], bitInfo[2].convertFunc, bitInfo[2].factor
    table.insert(bitToValue, {
      bits,
      convFunc(settingData[id], false, factor)
    })
  end
  return _base64Codec.Base64EncodeBits(bitToValue)
end

-- Original source @CrosshairSettingDefine.lua, lines 657-675.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSetting.CrosshairSettingDefin<truncated>][string:UpgradeLogic][string:_From_Unknow_To_Ma2]
CrosshairSettingDefin_truncated.UpgradeLogic_From_Unknow_To_Ma2 = function(bForIni, settingData)
  logerror("not error: will upgrade in function _From_Unknow_To_Ma2")
  if bForIni then
  elseif settingData then
    return settingData
  end
end

-- Original source @CrosshairSettingDefine.lua, lines 678-692.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSetting.CrosshairSettingDefin<truncated>][string:UpgradeLogic][string:_From_Ma2_To_Ma2_1]
CrosshairSettingDefin_truncated.UpgradeLogic_From_Ma2_To_Ma2_1 = function(bForIni, settingData)
  logerror("not error: will upgrade in function _From_Unknow_To_Ma2")
  if bForIni then
    _crosshairSettingMobile.bUseCustomCrossHair = false
    _crosshairSettingMobile.CustomCrossHairColor = 0
    _crosshairSettingHD.bUseCustomCrossHair = false
    _crosshairSettingHD.CustomCrossHairColor = 0
    dirtySettings[_crosshairSettingMobile] = true
    dirtySettings[_crosshairSettingHD] = true
  elseif settingData then
    settingData.bUseCustomCrossHair = false
    settingData.CustomCrossHairColor = 0
    return settingData
  end
end

-- Original source @CrosshairSettingDefine.lua, lines 703-705.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSetting.CrosshairSettingDefin<truncated>][string:UpgradeLogic][string:GetSaveVersion].<upvalue:upgradeFunctions>[number:3]
CrosshairSettingDefin_truncated.UpgradeLogic_GetSaveVersion = function(_, settingData)
  logerror("not error: setting upgrade done")
end

-- Original source @CrosshairSettingDefine.lua, lines 709-711.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSetting.CrosshairSettingDefin<truncated>][string:UpgradeLogic][string:GetSaveVersion]
CrosshairSettingDefin_truncated.UpgradeLogic_GetSaveVersion__L709_711 = function()
  return #upgradeFunctions + 1
end

-- Original source @CrosshairSettingDefine.lua, lines 714-723.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSetting.CrosshairSettingDefin<truncated>][string:UpgradeLogic][string:_GetLocalSaveVersion]
CrosshairSettingDefin_truncated.UpgradeLogic_GetLocalSaveVersion = function()
  local currentVersion = 0
  local result = false
  result, currentVersion = UGPGConfigUtils.GetInt("CrosshairSetting", "SaveVersionV1", nil, CrosshairSettingDefine.ini.ini)
  logerror("not error: read ini version", result, currentVersion)
  if currentVersion == nil or currentVersion < 0 then
    currentVersion = 0
  end
  return currentVersion
end

-- Original source @CrosshairSettingDefine.lua, lines 726-737.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSetting.CrosshairSettingDefin<truncated>][string:UpgradeLogic][string:_GetCloudSettingVersion]
CrosshairSettingDefin_truncated.UpgradeLogic_GetCloudSettingVersion = function(settingData)
  if settingData == nil then
    logerror("not error: UpgradeLogic._GetCloudSettingVersion, nil settingData.")
    return 0
  end
  local currentVersion = settingData.SaveVersionV1
  logerror("not error: read cloud version", currentVersion)
  if currentVersion == nil or currentVersion < 0 then
    currentVersion = 0
  end
  return currentVersion
end

-- Original source @CrosshairSettingDefine.lua, lines 740-778.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSetting.CrosshairSettingDefin<truncated>][string:UpgradeLogic][string:UpgradeForIni]
CrosshairSettingDefin_truncated.UpgradeLogic_UpgradeForIni = function()
  if bLocalUpgraded then
    return
  end
  local rawstr = "SaveVersionV16"
  for _, id in ipairs(SystemSettingConfig.CrossHairCloudSettingIDs) do
    local bits = _crossHairCloudSettingID2Bits[id][1]
    assert(bits)
    rawstr = rawstr .. id .. bits
  end
  local base64 = StringUtil.Base64Encode(rawstr)
  assert(base64 == "U2F2ZVZlcnNpb25WMTZiVXNlQ3VzdG9tQ3Jvc3NIYWlyMWJIaWRlQ3VzdG9tQ3Jvc3NIYWlyV2hlblJ1bm5pbmcxQ3VzdG9tQ3Jvc3NIYWlyU3R5bGUxYlNob3dDdXN0b21Dcm9zc0hhaXJNb3ZlRGVsdGExTW92ZURlbHRhQ3VzdG9tQ3Jvc3NIYWlyRmFjdG9yNWJTaG93Q3VzdG9tQ3Jvc3NIYWlyRmlyZURlbHRhMUZpcmVEZWx0YUN1c3RvbUNyb3NzSGFpckZhY3RvcjViQWZmZWN0ZWRCeVdlYXBvbjFDdXN0b21Dcm9zc0hhaXJDYXRlZ29yeTRDdXN0b21Dcm9zc0hhaXJDb2xvcjRDdXN0b21Dcm9zc0hhaXJPdXRlckxlbmd0aDVDdXN0b21Dcm9zc0hhaXJPdXRlclRoaWNrbmVzczVDdXN0b21Dcm9zc0hhaXJPdXRlclNwYWNpbmc1Q3VzdG9tQ3Jvc3NIYWlyT3V0ZXJPcGFjaXR5N2JDdXN0b21Dcm9zc0hhaXJPdXRsaW5lMUN1c3RvbUNyb3NzSGFpck91dGxpbmVUaGlja25lc3M1YkN1c3RvbUNyb3NzSGFpckNlbnRlclBvaW50MUN1c3RvbUNyb3NzSGFpckNlbnRlclBvaW50T3BhY2l0eTdDdXN0b21Dcm9zc0hhaXJDZW50ZXJQb2ludFRoaWNrbmVzczViVXNlQ3VzdG9tQ3Jvc3NIYWlyRm9yQWJpbGl0eUl0ZW0x")
  local currentVersion = UpgradeLogic._GetLocalSaveVersion()
  currentVersion = math.max(currentVersion - 2, 0)
  while true do
    local UpgradeFunction = upgradeFunctions[currentVersion + 1]
    if UpgradeFunction then
      logerror("not error: will upgrade ini to version " .. currentVersion + 1)
      UpgradeFunction(true)
    else
      UGPGConfigUtils.SetInt("CrosshairSetting", "SaveVersionV1", UpgradeLogic.GetSaveVersion(), CrosshairSettingDefine.ini.ini)
      for setting, _ in pairs(dirtySettings) do
        if setting.SaveToSaved then
          setting:SaveToSaved()
        end
        if setting.SaveDataConfig then
          setting:SaveDataConfig()
        end
      end
      bLocalUpgraded = true
      return
    end
    currentVersion = currentVersion + 1
  end
end

-- Original source @CrosshairSettingDefine.lua, lines 781-796.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSetting.CrosshairSettingDefin<truncated>][string:UpgradeLogic][string:UpgradeForCloud]
CrosshairSettingDefin_truncated.UpgradeLogic_UpgradeForCloud = function(settingData)
  local currentVersion = UpgradeLogic._GetCloudSettingVersion(settingData)
  currentVersion = math.max(currentVersion - 2, 0)
  local result = settingData
  while result do
    local UpgradeFunction = upgradeFunctions[currentVersion + 1]
    if UpgradeFunction then
      logerror("not error: will upgrade cloud to version " .. currentVersion + 1)
      result = UpgradeFunction(false, result) or result
    else
      result.SaveVersionV1 = UpgradeLogic.GetSaveVersion()
      return result
    end
    currentVersion = currentVersion + 1
  end
end

-- Original source @CrosshairSettingDefine.lua, lines 799-807.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSetting.CrosshairSettingDefin<truncated>][string:UpgradeLogic][string:FillSaveVersion]
CrosshairSettingDefin_truncated.UpgradeLogic_FillSaveVersion = function(settingData)
  if not bLocalUpgraded then
    UpgradeLogic.UpgradeForIni()
  end
  if settingData then
    settingData.SaveVersionV1 = UpgradeLogic.GetSaveVersion()
  end
  return settingData
end

-- Original source @CrosshairSettingDefine.lua, lines 809-814.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSetting.CrosshairSettingDefin<truncated>][string:UpgradeLogic][string:UpgradeForCloudMeta]
CrosshairSettingDefin_truncated.UpgradeLogic_UpgradeForCloudMeta = function(meta)
  if meta then
    meta.SaveVersionV1 = UpgradeLogic.GetSaveVersion()
  end
  return meta
end

return CrosshairSettingDefin_truncated
