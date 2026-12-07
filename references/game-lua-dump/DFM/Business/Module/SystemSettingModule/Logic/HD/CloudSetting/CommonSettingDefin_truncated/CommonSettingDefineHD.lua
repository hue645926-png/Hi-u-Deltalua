-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSetting.CommonSettingDefin<truncated>
-- Debug sources: @CommonSettingDefineHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonSettingDefin_truncated = {}

-- Original source @CommonSettingDefineHD.lua, lines 16-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSetting.CommonSettingDefin<truncated>][string:ParserRes].<upvalue:logalways>
CommonSettingDefin_truncated.ParserRes = function(...)
  logerror("NOT error :", ...)
end

-- Original source @CommonSettingDefineHD.lua, lines 44-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSetting.CommonSettingDefin<truncated>][string:UpgradeLogic][string:UpgradeForCloud]
CommonSettingDefin_truncated.UpgradeLogic_UpgradeForCloud = function(setting)
  UpgradeSettingLogicHD.UpgradeForCloud(setting.SimpleSettingData)
end

-- Original source @CommonSettingDefineHD.lua, lines 47-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSetting.CommonSettingDefin<truncated>][string:UpgradeLogic][string:GetCloudSettingVersion]
CommonSettingDefin_truncated.UpgradeLogic_GetCloudSettingVersion = function(setting)
  return UpgradeSettingLogicHD.GetCloudSettingVersion(setting.SimpleSettingData)
end

-- Original source @CommonSettingDefineHD.lua, lines 84-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSetting.CommonSettingDefin<truncated>][string:GetKeyByIndex]
CommonSettingDefin_truncated.GetKeyByIndex = function(index)
  if index == 1 then
    return CommonSettingDefineHD.KeyPrefix
  end
  return nil
end

-- Original source @CommonSettingDefineHD.lua, lines 91-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSetting.CommonSettingDefin<truncated>][string:GetAllSetting]
CommonSettingDefin_truncated.GetAllSetting = function()
  return Module.SystemSetting.Field:GetCloudCommonSetting()
end

-- Original source @CommonSettingDefineHD.lua, lines 95-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSetting.CommonSettingDefin<truncated>][string:SetAllSetting]
CommonSettingDefin_truncated.SetAllSetting = function(AllSetting)
  Module.SystemSetting.Field:SetCloudCommonSetting(AllSetting)
end

-- Original source @CommonSettingDefineHD.lua, lines 116-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSetting.CommonSettingDefin<truncated>][string:GetAppliedSetting]
CommonSettingDefin_truncated.GetAppliedSetting = function()
  local commonSettingData, _ = SettingLogicHD.GetLocalCommonSettingDataAndHash()
  commonSettingData.SimpleSettingData = CommonSettingDefineHD.UpgradeLogic.FillSaveVersion(commonSettingData.SimpleSettingData)
  commonSettingData.RouletteList = SettingLogicHD.GetRouletteDataList(false)
  commonSettingData.RouletteListFour = SettingLogicHD.GetRouletteDataList(true)
  return commonSettingData
end

-- Original source @CommonSettingDefineHD.lua, lines 124-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSetting.CommonSettingDefin<truncated>][string:OnSlotChanged]
CommonSettingDefin_truncated.OnSlotChanged = function()
  Module.SystemSetting.Config.Event.evtCloudSettingSlotStateChanged:Invoke()
end

-- Original source @CommonSettingDefineHD.lua, lines 128-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSetting.CommonSettingDefin<truncated>][string:Encode]
CommonSettingDefin_truncated.Encode = function(setting)
  return setting and JsonFactory.createJson().encode(setting) or ""
end

-- Original source @CommonSettingDefineHD.lua, lines 132-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSetting.CommonSettingDefin<truncated>][string:Decode]
CommonSettingDefin_truncated.Decode = function(jsonStr)
  return JsonFactory.createJson().decode(jsonStr)
end

-- Original source @CommonSettingDefineHD.lua, lines 137-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSetting.CommonSettingDefin<truncated>][string:ProccessConsistency]
CommonSettingDefin_truncated.ProccessConsistency = function(bDueError)
  local allCommonSetting = CommonSettingDefineHD.GetAllSetting()
  if allCommonSetting then
    for k, v in pairs(allCommonSetting) do
      if not v.name or v.name == "" then
        v.name = CloudSettingCoreLogic.GenerateNewSlotName(CommonSettingDefineHD)
        v.nameDirty = true
      end
    end
  end
  local meta = CommonSettingDefineHD.GetMeta()
  if meta then
    meta.Slots = setdefault(meta.Slots, {})
    for i = #meta.Slots, 1, -1 do
      local index = meta.Slots[i].index
      local bHasCommonSetting = CloudSettingCoreLogic.GetSettingBySlotIndex(CommonSettingDefineHD, index) ~= nil
      local bHasKeySetting = CloudSettingCoreLogic.GetSettingBySlotIndex(KeySettingDefineHD, index) ~= nil
      local bHasGamepadKeySetting = CloudSettingCoreLogic.GetSettingBySlotIndex(GamepadKeySettingDefineHD, index) ~= nil
      if not (bHasCommonSetting and bHasKeySetting) or not bHasGamepadKeySetting then
        if not bHasCommonSetting then
          CloudSettingCoreLogic.SetSettingBySlotIndex(CommonSettingDefineHD, index, CommonSettingDefineHD.GetAppliedSetting())
          logwarning("[CommonSettingDefineHD] detect inconsistency CommonSettingDefineHD and add key:", CloudSettingCoreLogic._GetKeyByIndex(CommonSettingDefineHD, index))
        end
        if not bHasKeySetting then
          CloudSettingCoreLogic.SetSettingBySlotIndex(KeySettingDefineHD, index, KeySettingDefineHD.GetAppliedSetting())
          logwarning("[CommonSettingDefineHD] detect inconsistency DataKeySetting and add key:", CloudSettingCoreLogic._GetKeyByIndex(KeySettingDefineHD, index))
        end
        if not bHasGamepadKeySetting then
          CloudSettingCoreLogic.SetSettingBySlotIndex(GamepadKeySettingDefineHD, index, GamepadKeySettingDefineHD.GetAppliedSetting())
          logwarning("[CommonSettingDefineHD] detect inconsistency DataGamepadKeySetting and add key:", CloudSettingCoreLogic._GetKeyByIndex(GamepadKeySettingDefineHD, index))
        end
      elseif CloudSettingCoreLogic.IsLocal(CommonSettingDefineHD, index) then
        table.remove(meta.Slots, i)
        meta.pending = true
      end
    end
    for index = 1, CommonSettingDefineHD.CloudSlotCount do
      local foundInMeta = false
      for _, slot in ipairs(meta.Slots) do
        if slot.index == index then
          foundInMeta = true
          break
        end
      end
      if not foundInMeta then
        CloudSettingCoreLogic.SetSettingBySlotIndex(CommonSettingDefineHD, index, nil)
        CloudSettingCoreLogic.SetSettingBySlotIndex(KeySettingDefineHD, index, nil)
        CloudSettingCoreLogic.SetSettingBySlotIndex(GamepadKeySettingDefineHD, index, nil)
        logwarning("[CommonSettingDefineHD] clear setting for index not in meta.Slots:", index)
      end
    end
    if meta.bAutoUpload == nil then
      meta.bAutoUpload = CommonSettingDefineHD.DefaultAutoUpload
      meta.pending = true
    end
    CloudSettingCoreLogic.SendMeta(CommonSettingDefineHD)
  else
    local function proccessOldPlayer(Setting)
      if CloudSettingCoreLogic.GetSettingBySlotIndex(Setting, 1) then
        Setting.ApplyIndexForSetting(1)
      else
        local newSettingData = Setting.GetAppliedSetting()
        if Setting.bHasName then
          newSettingData.name = CloudSettingCoreLogic.GenerateNewSlotName(CommonSettingDefineHD)
          newSettingData.nameDirty = true
        end
        Setting.SetAllSetting({})
        CloudSettingCoreLogic.SetSettingBySlotIndex(Setting, 1, newSettingData)
        CloudSettingCoreLogic.SendSetting(Setting, 1)
      end
    end
    
    proccessOldPlayer(CommonSettingDefineHD)
    proccessOldPlayer(KeySettingDefineHD)
    proccessOldPlayer(GamepadKeySettingDefineHD)
    meta = {
      Slots = {
        {
          index = 1,
          timestamp = Facade.ClockManager:GetLocalTimestamp()
        }
      },
      SaveVersion = CommonSettingDefineHD.UpgradeLogic.GetSaveVersion(),
      pending = true,
      bAutoUpload = CommonSettingDefineHD.DefaultAutoUpload,
      AppliedIndex = 1
    }
    CommonSettingDefineHD.SetMeta(meta)
    CloudSettingCoreLogic.SetAppliedCloudSettingIndex(CommonSettingDefineHD, 1)
    CloudSettingCoreLogic.SendMeta(CommonSettingDefineHD)
  end
  CloudSettingCoreLogic.ApplyIndex({
    CommonSettingDefineHD,
    KeySettingDefineHD,
    GamepadKeySettingDefineHD
  }, CloudSettingCoreLogic.GetAppliedCloudSettingIndex(CommonSettingDefineHD))
  local stats = CommonSettingDefineHD.GetStats()
  if stats.CloudSlotCount ~= #meta.Slots then
    stats.CloudSlotCount = #meta.Slots
    stats.pending = true
    CloudSettingCoreLogic._SendStats(CommonSettingDefineHD)
  end
end

-- Original source @CommonSettingDefineHD.lua, lines 247-249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSetting.CommonSettingDefin<truncated>][string:GetStats]
CommonSettingDefin_truncated.GetStats = function()
  return Module.SystemSetting.Field:GetCloudSettingStats()
end

-- Original source @CommonSettingDefineHD.lua, lines 251-253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSetting.CommonSettingDefin<truncated>][string:SetStats]
CommonSettingDefin_truncated.SetStats = function(stats)
  Module.SystemSetting.Field:SetCloudSettingStats(stats)
end

-- Original source @CommonSettingDefineHD.lua, lines 255-292.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSetting.CommonSettingDefin<truncated>][string:ApplyIndexForSetting]
CommonSettingDefin_truncated.ApplyIndexForSetting = function(index)
  logalways("[CommonSettingDefineHD] ApplyIndexForCommonSetting", index)
  local SetDataByID = CommonSettingLogicHD.SetDataByIDImmediately
  local remoteData = CloudSettingCoreLogic.GetSettingBySlotIndex(CommonSettingDefineHD, index)
  if remoteData then
    local curItems = Module.SystemSetting.Field:GetAllSettingItemHD()
    for _, id in ipairs(Module.SystemSetting.Config.SimpleCloudSettingIDs) do
      local settingValue = remoteData.SimpleSettingData[id]
      if settingValue ~= nil then
        SetDataByID(id, settingValue)
        if curItems[id] and not hasdestroy(curItems[id]) then
          curItems[id]:ReloadSetting()
        end
      elseif id then
        logalways("[CommonSettingDefineHD] " .. id .. " value not found in cloud data")
      else
        logalways("[CommonSettingDefineHD] id nil")
      end
    end
    if remoteData.RouletteList then
      SettingLogicHD.SetRouletteDataList(remoteData.RouletteList, false)
    end
    if remoteData.RouletteListFour then
      SettingLogicHD.SetRouletteDataList(remoteData.RouletteListFour, true)
    end
    SettingLogicHD.SetASDAndMDVDataList(remoteData.ADSList, remoteData.MDVList, false)
    SettingLogicHD.SetASDAndMDVDataList(remoteData.ADSListGamepad, remoteData.MDVListGamepad, true)
  end
  SettingRegLogicHD.FlushPendingSaveObjs()
end

-- Original source @CommonSettingDefineHD.lua, lines 294-296.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSetting.CommonSettingDefin<truncated>][string:GetAutoUploadJustClosed]
CommonSettingDefin_truncated.GetAutoUploadJustClosed = function()
  return Module.SystemSetting.Field:GetCloudSettingAutoUploadJustClosed()
end

-- Original source @CommonSettingDefineHD.lua, lines 299-343.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSetting.CommonSettingDefin<truncated>][string:IsDifferent]
CommonSettingDefin_truncated.IsDifferent = function(Params, DataA, DataB)
  Params = setdefault(Params, {
    Ids = Module.SystemSetting.Config.SimpleCloudSettingIDs,
    ADSChanged = true,
    MDVChanged = true,
    RouletteChanged = true
  })
  if DataA == DataB then
    return false
  end
  if type(DataA) ~= type(DataB) or type(DataA) ~= "table" then
    return true
  end
  Params.Ids = Params.Ids or {}
  if #Params.Ids > 0 then
    local tableA = DataA.SimpleSettingData or {}
    local tableB = DataB.SimpleSettingData or {}
    for _, id in ipairs(Params.Ids) do
      if CloudSettingCoreLogic.IsDifferent(tableA[id], tableB[id]) then
        return true
      end
    end
  end
  if Params.ADSChanged and CloudSettingCoreLogic.IsDifferent(DataA.ADSList, DataB.ADSList) then
    return true
  end
  if Params.MDVChanged and CloudSettingCoreLogic.IsDifferent(DataA.MDVList, DataB.MDVList) then
    return true
  end
  if Params.RouletteChanged and (CloudSettingCoreLogic.IsDifferent(DataA.RouletteList, DataB.RouletteList) or CloudSettingCoreLogic.IsDifferent(DataA.RouletteListFour, DataB.RouletteListFour)) then
    return true
  end
  return false
end

-- Original source @CommonSettingDefineHD.lua, lines 345-382.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSetting.CommonSettingDefin<truncated>][string:ParserRes]
CommonSettingDefin_truncated.ParserRes__L345_382 = function(res)
  if res.kv_array then
    CommonSettingDefineHD.SetAllSetting({})
    CommonSettingDefineHD.SetMeta(nil)
    CommonSettingDefineHD.SetStats(nil)
    for _, v in ipairs(res.kv_array) do
      if v.type == CommonSettingDefineHD.CloudType then
        if string.starts_with(v.key, CommonSettingDefineHD.KeyPrefix) then
          local remoteSetting = {}
          for i = 1, CommonSettingDefineHD.CloudSlotCount do
            if v.key == CloudSettingCoreLogic._GetKeyByIndex(CommonSettingDefineHD, i) and v.value ~= nil and v.value ~= "" then
              remoteSetting[v.key] = CommonSettingDefineHD.Decode(v.value)
              if v.title and v.title ~= "" then
                remoteSetting[v.key].name = v.title
              end
              CommonSettingDefineHD.UpgradeLogic.UpgradeForCloud(remoteSetting[v.key])
              CloudSettingCoreLogic.SetSettingBySlotIndex(CommonSettingDefineHD, i, remoteSetting[v.key])
            end
          end
        elseif CommonSettingDefineHD.UpgradeLogic and v.key == "Meta" and v.value ~= nil and v.value ~= "" then
          local remoteMeta = JsonFactory.createJson().decode(v.value)
          if remoteMeta then
            CommonSettingDefineHD.UpgradeLogic.UpgradeForCloudMeta(remoteMeta)
            CommonSettingDefineHD.SetMeta(remoteMeta)
            logalways("[CommonSettingDefineHD] remoteMetaData " .. table.dump(remoteMeta))
          end
        elseif CommonSettingDefineHD.SetStats and v.key == "Stats" and v.value ~= nil and v.value ~= "" then
          local remoteStats
          remoteStats = JsonFactory.createJson().decode(v.value)
          if remoteStats then
            CommonSettingDefineHD.SetStats(remoteStats)
            logalways("[CommonSettingDefineHD] remoteStats " .. table.dump(remoteStats))
          end
        end
      end
    end
  end
end

return CommonSettingDefin_truncated
