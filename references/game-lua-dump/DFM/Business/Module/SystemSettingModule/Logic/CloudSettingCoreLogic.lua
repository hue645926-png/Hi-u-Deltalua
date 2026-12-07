-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.CloudSettingCoreLogic
-- Debug sources: @CloudSettingCoreLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CloudSettingCoreLogic = {}

-- Original source @CloudSettingCoreLogic.lua, lines 41-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSettingCoreLogic][string:GetAutoUploadState]
CloudSettingCoreLogic.GetAutoUploadState = function(Setting)
  local bAutoUpload = Setting.DefaultAutoUpload
  local meta = Setting.GetMeta()
  if meta and meta.bAutoUpload ~= nil then
    bAutoUpload = meta.bAutoUpload
  end
  return bAutoUpload
end

-- Original source @CloudSettingCoreLogic.lua, lines 50-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSettingCoreLogic][string:SetAutoUploadState]
CloudSettingCoreLogic.SetAutoUploadState = function(Setting, bIsChecked, AppendedSettings)
  local meta = Setting.GetMeta() or {}
  bIsChecked = bIsChecked == true
  if meta.bAutoUpload ~= bIsChecked then
    meta.pending = true
    meta.bAutoUpload = bIsChecked
  end
  if bIsChecked then
    CloudSettingCoreLogic.CheckCurrentSlotModifiedAndSend(Setting)
    if type(AppendedSettings) == "table" then
      for _, v in ipairs(AppendedSettings) do
        CloudSettingCoreLogic.CheckCurrentSlotModifiedAndSend(v)
      end
    end
  end
  CloudSettingCoreLogic.SendMeta(Setting)
end

-- Original source @CloudSettingCoreLogic.lua, lines 71-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSettingCoreLogic][string:CheckCurrentSlotModifiedAndSend]
CloudSettingCoreLogic.CheckCurrentSlotModifiedAndSend = function(Setting, Params)
  local bChanged = CloudSettingCoreLogic.UpdateIfCurrentSlotModified(Setting, Params)
  if bChanged then
    local appliedIndex = CloudSettingCoreLogic.GetAppliedCloudSettingIndex(Setting)
    CloudSettingCoreLogic.SendSetting(Setting, appliedIndex)
  end
  return bChanged
end

-- Original source @CloudSettingCoreLogic.lua, lines 80-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSettingCoreLogic][string:UpdateIfCurrentSlotModified]
CloudSettingCoreLogic.UpdateIfCurrentSlotModified = function(Setting, Params)
  local appliedIndex = CloudSettingCoreLogic.GetAppliedCloudSettingIndex(Setting) or 0
  if not (0 < appliedIndex) or not (appliedIndex <= Setting.MaxSlotCount) then
    loginfo(Setting.KeyPrefix .. " UpdateIfCurrentSlotModified bad appliedIndex", appliedIndex)
    return false
  end
  local bChanged = true
  if Setting.bDisable then
    return false
  end
  local SlotSettingData = CloudSettingCoreLogic.GetSettingBySlotIndex(Setting, appliedIndex)
  local AppliedSettingData = Setting.GetAppliedSetting()
  local name = SlotSettingData and SlotSettingData.name or CloudSettingCoreLogic.GenerateNewSlotName(Setting, CloudSettingCoreLogic.IsLocal(Setting, appliedIndex))
  if Setting.bHasName then
    AppliedSettingData.name = name
  end
  if SlotSettingData then
    if Setting.bHasName then
      SlotSettingData.name = name
    end
    if Setting.IsDifferent then
      bChanged = Setting.IsDifferent(Params, SlotSettingData, AppliedSettingData)
    else
      bChanged = CloudSettingCoreLogic.IsDifferent(SlotSettingData, AppliedSettingData)
    end
  end
  if bChanged then
    loginfo(Setting.KeyPrefix, "UpdateIfCurrentSlotModified setting changed")
    CloudSettingCoreLogic.SetSettingBySlotIndex(Setting, appliedIndex, AppliedSettingData)
    CloudSettingCoreLogic.UpdateSaveTime(Setting, appliedIndex)
  end
  return bChanged
end

-- Original source @CloudSettingCoreLogic.lua, lines 121-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSettingCoreLogic][string:SetAppliedCloudSettingIndex]
CloudSettingCoreLogic.SetAppliedCloudSettingIndex = function(Setting, index)
  index = setdefault(index, 0)
  local meta = Setting.GetMeta()
  if meta and meta.Slots then
    if 0 < index and index < Setting.MaxSlotCount then
      local appliedIndex = Setting.GetAppliedIndexFromMeta(meta)
      for _, v in ipairs(meta.Slots) do
        if v.index == index and appliedIndex ~= index then
          meta.pending = true
          Setting.SetAppliedIndexToMeta(meta, index)
          break
        end
      end
    elseif index == 0 then
      local oldIndex = CloudSettingCoreLogic.GetAppliedCloudSettingIndex(Setting) or 0
      if 0 < oldIndex and oldIndex < Setting.MaxSlotCount then
        Setting.SetAppliedIndexToMeta(meta, nil)
        meta.pending = true
      end
    end
  end
  UGPGConfigUtils.SetInt(Setting.ini.section, Setting.ini.keyAppliedIndex, index, Setting.ini.ini)
  CloudSettingCoreLogic.FlushIni(Setting.ini.ini)
  if Setting.GetStats then
    local stats = Setting.GetStats()
    if stats.AppliedIndex ~= index then
      stats.AppliedIndex = index
      stats.pending = true
      CloudSettingCoreLogic._SendStats(Setting)
    end
  end
end

-- Original source @CloudSettingCoreLogic.lua, lines 162-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSettingCoreLogic][string:ReqUploadedSetting]
CloudSettingCoreLogic.ReqUploadedSetting = function(bDueError, Settings)
  bDueError = setdefault(bDueError, false)
  if bReentryLock then
    if bDueError then
      reentryFailCount = reentryFailCount + 1
      if 2 <= reentryFailCount then
        logerror("[CloudSettingCoreLogic] reentry + retry times > 2, stop it and retry after 10s")
        Timer.DelayCall(10, function()
          if 0 < reentryFailCount then
            reentryFailCount = 0
            CloudSettingCoreLogic.ReqUploadedSetting(bDueError, Settings)
          end
        end)
        return
      end
    else
      reentryFailCount = 0
    end
    return
  end
  bReentryLock = true
  reentryFailCount = 0

  local function OnFetchRes(res, settings)
    logerror("[CloudSettingCoreLogic] Fetched Setting", bDueError)
    if res.result == 0 then
      loginfo("[CloudSettingCoreLogic] Fetch Setting Success")
      reentryFailCount = 0
      for _, setting in ipairs(settings) do
        if setting.ParserRes then
          setting.ParserRes(res)
        end
        local allSetting = setting.GetAllSetting()
        local result, str = UGPGConfigUtils.GetString(setting.ini.section, setting.ini.keyData, nil, setting.ini.ini)
        if result and str ~= "" then
          local localSetting
          if setting.Decode then
            localSetting = setting.Decode(str)
          else
            localSetting = str
          end
          if localSetting then
            if setting.UpgradeLogic then
              setting.UpgradeLogic.UpgradeForCloud(localSetting)
            end
            local key = CloudSettingCoreLogic._GetKeyByIndex(setting, setting.LocalSlotIndex)
            allSetting[key] = localSetting
          end
        end
        logerror("[CloudSettingCoreLogic] remoteSetting ", setting.KeyPrefix, table.dump(allSetting))
      end
      for _, setting in ipairs(settings) do
        if setting.ProccessConsistency then
          setting.ProccessConsistency(bDueError)
        end
      end
      for _, setting in ipairs(settings) do
        if setting.OnSlotChanged then
          setting.OnSlotChanged()
        end
      end
    else
      if IsInEditor() then
        for _, setting in ipairs(settings) do
          if setting.ProccessConsistency then
            setting.ProccessConsistency(bDueError)
          end
        end
      end
      logerror("[CloudSettingCoreLogic] Fetch Setting Failed", res.result)
    end
  end

  local type2settings = {}
  for _, setting in ipairs(Settings) do
    type2settings[setting.CloudType] = type2settings[setting.CloudType] or {}
    table.insert(type2settings[setting.CloudType], setting)
  end
  for _, settings in pairs(type2settings) do
    local mainSetting = settings[1]
    if not mainSetting.bDisable then
      local function _OnFetchRes(res)
        OnFetchRes(res, settings)
      end
      
      CloudSettingCoreLogic.Request({callback = _OnFetchRes, setting = mainSetting})
    end
  end
  loginfo("[CloudSettingCoreLogic] Fetching Setting")
  bReentryLock = false
end

-- Original source @CloudSettingCoreLogic.lua, lines 271-330.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSettingCoreLogic][string:SendSetting]
CloudSettingCoreLogic.SendSetting = function(Setting, index)
  if Setting.bDisable then
    return
  end
  loginfo("[CloudSettingCoreLogic] _SendSetting index=", index, Setting.KeyPrefix)
  local settingData = CloudSettingCoreLogic.GetSettingBySlotIndex(Setting, index, true)
  local nameDirty = settingData and settingData.nameDirty
  local bSendUploadEvent = settingData and (not CloudSettingCoreLogic.IsLocal(Setting, index) or nameDirty)
  if settingData and type(settingData) == "table" then
    settingData.nameDirty = nil
  end

  local function OnSendDataRes(res, resIndex, settingData)
    if res.result == 0 then
      if CloudSettingCoreLogic.IsLocal(Setting, resIndex) then
        local settingJson = settingData or ""
        if settingData and Setting.Encode then
          settingJson = Setting.Encode and Setting.Encode(settingData)
        end
        UGPGConfigUtils.SetString(Setting.ini.section, Setting.ini.keyData, settingJson, Setting.ini.ini)
        CloudSettingCoreLogic.FlushIni(Setting.ini.ini)
      elseif nameDirty then
        CloudSettingCoreLogic.SendMeta(Setting)
      end
      loginfo("[CloudSettingCoreLogic] SendSetting index Succeed", resIndex)
      if bSendUploadEvent then
        Module.SystemSetting.Config.Event.evtCloudSettingUploadStateChanged:Invoke("success")
      end
    else
      logerror("[CloudSettingCoreLogic] SendSetting index Failed", resIndex, res.result)
      if bSendUploadEvent then
        Module.SystemSetting.Config.Event.evtCloudSettingUploadStateChanged:Invoke("fail")
      end
      CloudSettingCoreLogic.ReqUploadedSetting(true, {Setting})
    end
  end

  if bSendUploadEvent then
    Module.SystemSetting.Config.Event.evtCloudSettingUploadStateChanged:Invoke("start")
  end
  if not settingData or not nameDirty and CloudSettingCoreLogic.IsLocal(Setting, index) then
    if bSendUploadEvent then
      Timer.DelayCall(0.1, function()
        OnSendDataRes({result = 0}, index, settingData)
      end)
    else
      OnSendDataRes({result = 0}, index, settingData)
    end
  else
    local function OnSendRes(res)
      OnSendDataRes(res, index, settingData)
    end
    
    CloudSettingCoreLogic.Request({
      key = CloudSettingCoreLogic._GetKeyByIndex(Setting, index),
      value = settingData,
      callback = OnSendRes,
      title = settingData.name,
      index = index,
      setting = Setting
    })
  end
end

-- Original source @CloudSettingCoreLogic.lua, lines 332-365.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSettingCoreLogic][string:SendMeta]
CloudSettingCoreLogic.SendMeta = function(Setting)
  if Setting.bDisable then
    return
  end
  loginfo("[CloudSettingCoreLogic] DoSendMeta")
  local meta = Setting.GetMeta() or {}
  if not meta.pending then
    logwarning("[CloudSettingCoreLogic] skip Send Meta:" .. table.dump(meta))
    return
  end
  if not Setting.Request then
    meta.pending = nil
  end

  local function OnSendRes(res)
    if res.result == 0 then
      loginfo("[CloudSettingCoreLogic] Send Meta Succeed")
      Module.SystemSetting.Config.Event.evtCloudSettingUploadStateChanged:Invoke("success")
    else
      logerror("[CloudSettingCoreLogic] Send Meta Failed", res.result)
      Module.SystemSetting.Config.Event.evtCloudSettingUploadStateChanged:Invoke("fail")
    end
  end

  Module.SystemSetting.Config.Event.evtCloudSettingUploadStateChanged:Invoke("start")
  CloudSettingCoreLogic.Request({
    key = "Meta",
    value = meta,
    callback = OnSendRes,
    setting = Setting
  })
  loginfo("[CloudSettingCoreLogic] Send Meta:" .. table.dump(meta))
end

-- Original source @CloudSettingCoreLogic.lua, lines 376-407.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSettingCoreLogic][string:_SendStats]
CloudSettingCoreLogic.SendStats = function(Setting)
  if Setting.bDisable then
    return
  end
  loginfo("[CloudSettingCoreLogic] _SendStats")
  local stats = Setting.GetStats()
  if not stats.pending then
    logwarning("[CloudSettingCoreLogic] skip Send Stats:" .. table.dump(stats))
    return
  end
  stats.pending = nil

  local function OnSendRes(res)
    if res.result == 0 then
      loginfo("[CloudSettingCoreLogic] Send Stats Succeed")
    else
      loginfo("[CloudSettingCoreLogic] Send Stats Failed", res.result)
    end
  end

  local Json = JsonFactory.createJson()
  local statsJson = Json.encode(stats)
  CloudSettingCoreLogic.Request({
    key = "Stats",
    value = statsJson,
    callback = OnSendRes,
    setting = Setting
  })
  loginfo("[CloudSettingCoreLogic] Send Stats:" .. table.dump(stats))
end

-- Original source @CloudSettingCoreLogic.lua, lines 409-411.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSettingCoreLogic][string:_GetLocalKey]
CloudSettingCoreLogic.GetLocalKey = function()
  return "Local"
end

-- Original source @CloudSettingCoreLogic.lua, lines 413-426.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSettingCoreLogic][string:_GetKeyByIndex]
CloudSettingCoreLogic.GetKeyByIndex = function(Setting, index)
  if Setting.GetKeyByIndex then
    local key = Setting.GetKeyByIndex(index)
    if key then
      return key
    end
  end
  if index == Setting.LocalSlotIndex then
    local key = CloudSettingCoreLogic._GetLocalKey()
    return Setting.KeyPrefix .. key
  end
  return Setting.KeyPrefix .. tostring(index)
end

-- Original source @CloudSettingCoreLogic.lua, lines 428-451.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSettingCoreLogic][string:GetSettingBySlotIndex]
CloudSettingCoreLogic.GetSettingBySlotIndex = function(Setting, index, bAllowNotSynced)
  if not bAllowNotSynced and index and 0 < index and index <= Setting.CloudSlotCount then
    local meta = Setting.GetMeta()
    if not meta or not meta.Slots then
      return nil
    end
    local bFound = false
    for _, v in ipairs(meta.Slots) do
      if v.index == index then
        bFound = true
      end
    end
    if not bFound then
      return nil
    end
  end
  local key = CloudSettingCoreLogic._GetKeyByIndex(Setting, index)
  local all = key and Setting.GetAllSetting()
  if all then
    return all[key]
  end
  return nil
end

-- Original source @CloudSettingCoreLogic.lua, lines 453-459.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSettingCoreLogic][string:SetSettingBySlotIndex]
CloudSettingCoreLogic.SetSettingBySlotIndex = function(Setting, index, Data)
  local key = CloudSettingCoreLogic._GetKeyByIndex(Setting, index)
  local all = key and Setting.GetAllSetting()
  if all then
    all[key] = Data
  end
end

-- Original source @CloudSettingCoreLogic.lua, lines 461-463.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSettingCoreLogic][string:IsLocal]
CloudSettingCoreLogic.IsLocal = function(Setting, index)
  return index == Setting.LocalSlotIndex
end

-- Original source @CloudSettingCoreLogic.lua, lines 466-495.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSettingCoreLogic][string:GetAppliedCloudSettingIndex]
CloudSettingCoreLogic.GetAppliedCloudSettingIndex = function(Setting)
  local index = 1
  local result = false
  result, index = UGPGConfigUtils.GetInt(Setting.ini.section, Setting.ini.keyAppliedIndex, nil, Setting.ini.ini)
  if result and index == Setting.LocalSlotIndex then
    local localSetting = CloudSettingCoreLogic.GetSettingBySlotIndex(Setting, index)
    if localSetting then
      return index
    end
  end
  local meta = Setting.GetMeta()
  if meta and meta.Slots then
    local appliedIndex = Setting.GetAppliedIndexFromMeta(meta)
    if appliedIndex then
      for _, v in ipairs(meta.Slots) do
        if v.index == appliedIndex then
          if index ~= appliedIndex then
            CloudSettingCoreLogic.SetAppliedCloudSettingIndex(Setting, appliedIndex)
          end
          return appliedIndex
        end
      end
    end
  end
  return nil
end

-- Original source @CloudSettingCoreLogic.lua, lines 498-536.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSettingCoreLogic][string:GenerateNewSlotName]
CloudSettingCoreLogic.GenerateNewSlotName = function(Setting, bLocal)
  if bLocal then
    return autoNamePrefix .. tostring(Setting.LocalSlotIndex)
  end
  local freeNameIndex = 1
  local bContinueFinding = true

  local function _CheckName(name)
    if name and string.starts_with(name, autoNamePrefix) then
      local nameIndex = tonumber(string.match(name, "%d+"))
      if nameIndex == freeNameIndex then
        freeNameIndex = freeNameIndex + 1
        bContinueFinding = true
        return true
      end
    end
  end

  local validSettings = {}
  local meta = Setting.GetMeta()
  if meta and meta.Slots then
    for _, v in ipairs(meta.Slots) do
      table.insert(validSettings, CloudSettingCoreLogic.GetSettingBySlotIndex(Setting, v.index))
    end
    table.insert(validSettings, CloudSettingCoreLogic.GetSettingBySlotIndex(Setting, Setting.LocalSlotIndex))
  else
    validSettings = Setting.GetAllSetting() or {}
  end
  while bContinueFinding do
    bContinueFinding = false
    for _, v in pairs(validSettings) do
      if v and _CheckName(v.name) then
        break
      end
    end
  end
  return autoNamePrefix .. tostring(freeNameIndex)
end

-- Original source @CloudSettingCoreLogic.lua, lines 538-554.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSettingCoreLogic][string:GetFreeIndex]
CloudSettingCoreLogic.GetFreeIndex = function(Setting)
  local meta = Setting.GetMeta()
  local index = 1
  if meta and meta.Slots then
    local bContinueFinding = true
    while bContinueFinding do
      bContinueFinding = false
      for _, v in ipairs(meta.Slots) do
        if index == v.index then
          index = index + 1
          bContinueFinding = true
        end
      end
    end
  end
  return index
end

-- Original source @CloudSettingCoreLogic.lua, lines 557-582.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSettingCoreLogic][string:SetName]
CloudSettingCoreLogic.SetName = function(Setting, index, name, bCreating, bOverwtrite)
  if bCreating and CloudSettingCoreLogic.GetAppliedCloudSettingIndex(Setting) == index then
    CloudSettingCoreLogic.SetAppliedCloudSettingIndex(Setting)
    local meta = Setting.GetMeta()
    if type(meta.AppliedIndex) == "table" then
      for platformName, appliedIndex in pairs(meta.AppliedIndex) do
        if appliedIndex == index then
          meta.AppliedIndex[platformName] = nil
          meta.pending = true
        end
      end
    end
  end
  local setting = CloudSettingCoreLogic.GetSettingBySlotIndex(Setting, index)
  if not setting or bCreating or bOverwtrite then
    setting = Setting.GetAppliedSetting()
  end
  if Setting.bHasName then
    setting.name = name
    setting.nameDirty = true
  end
  CloudSettingCoreLogic.SetSettingBySlotIndex(Setting, index, setting)
  CloudSettingCoreLogic.SendSetting(Setting, index)
end

-- Original source @CloudSettingCoreLogic.lua, lines 584-634.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSettingCoreLogic][string:DeleteIndex]
CloudSettingCoreLogic.DeleteIndex = function(Settings, index)
  local MainSetting = Settings[1]
  if CloudSettingCoreLogic.GetAppliedCloudSettingIndex(MainSetting) == index then
    CloudSettingCoreLogic.SetAppliedCloudSettingIndex(MainSetting)
    local meta = MainSetting.GetMeta()
    if type(meta.AppliedIndex) == "table" then
      for platformName, appliedIndex in pairs(meta.AppliedIndex) do
        if appliedIndex == index then
          meta.AppliedIndex[platformName] = nil
          meta.pending = true
        end
      end
    end
  end
  if CloudSettingCoreLogic.IsLocal(MainSetting, index) then
    for _, v in ipairs(Settings) do
      local setting = CloudSettingCoreLogic.GetSettingBySlotIndex(v, index)
      if setting then
        CloudSettingCoreLogic.SetSettingBySlotIndex(v, index, nil)
        CloudSettingCoreLogic.SendSetting(v, index)
        CloudSettingCoreLogic.OnSlotDeleted(v, index)
      end
    end
  else
    local meta = MainSetting.GetMeta()
    if meta.Slots then
      for i, v in ipairs(meta.Slots) do
        if v.index == index then
          table.remove(meta.Slots, i)
          meta.pending = true
          if MainSetting.GetStats then
            local stats = MainSetting.GetStats()
            if stats.CloudSlotCount ~= #meta.Slots then
              stats.CloudSlotCount = #meta.Slots
              stats.pending = true
            end
            CloudSettingCoreLogic._SendStats(MainSetting)
          end
          CloudSettingCoreLogic.OnSlotDeleted(MainSetting, index)
          break
        end
      end
    end
  end
  CloudSettingCoreLogic.SendMeta(MainSetting)
  if MainSetting.OnSlotChanged then
    MainSetting.OnSlotChanged()
  end
end

-- Original source @CloudSettingCoreLogic.lua, lines 636-652.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSettingCoreLogic][string:ApplyIndex]
CloudSettingCoreLogic.ApplyIndex = function(Settings, index)
  local MainSetting = Settings[1]
  if MainSetting.bDisable then
    return
  end
  index = setdefault(index, 0)
  if 0 < index and index <= MainSetting.MaxSlotCount then
    for _, v in ipairs(Settings) do
      v.ApplyIndexForSetting(index)
    end
    CloudSettingCoreLogic.SetAppliedCloudSettingIndex(MainSetting, index)
    CloudSettingCoreLogic.SendMeta(MainSetting)
    if MainSetting.OnSlotChanged then
      MainSetting.OnSlotChanged()
    end
  end
end

-- Original source @CloudSettingCoreLogic.lua, lines 655-658.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSettingCoreLogic][string:CreateNameWindow]
CloudSettingCoreLogic.CreateNameWindow = function(Setting, fOnNameConfirmed, bLocal, oldName, windowId)
  local newName = oldName or CloudSettingCoreLogic.GenerateNewSlotName(Setting, bLocal)
  Facade.UIManager:AsyncShowUI(windowId, nil, nil, fOnNameConfirmed, newName, oldName == nil)
end

-- Original source @CloudSettingCoreLogic.lua, lines 663-700.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSettingCoreLogic][string:Request]
CloudSettingCoreLogic.Request = function(data)
  if data.setting.bDisable then
    return
  end
  if data.setting.Request and data.key ~= "Meta" then
    data.setting.Request(data)
  elseif _bBlockSending then
    table.insert(_SendingQueue, data)
  else
    local req
    if data.key then
      if data.key == "Meta" then
        data.value = JsonFactory.createJson().encode(data.value)
      elseif string.starts_with(data.key, data.setting.KeyPrefix) then
        data.value = data.value or ""
        if data.setting.Encode then
          data.value = data.setting.Encode and data.setting.Encode(data.value)
        end
      end
      req = pb.CSSettingPutKeyValueReq:New()
      req.kv = {
        type = data.setting.CloudType,
        key = data.key,
        value = data.value,
        title = data.title
      }
    else
      req = pb.CSSettingGetValuesByTypeReq:New()
      req.type = data.setting.CloudType
    end
    loginfo("[CloudSettingCoreLogic] Request", table.dump(data))
    req:Request(data.callback, {bEnableHighFrequency = true})
    _bBlockSending = true
    Timer.DelayCall(0.2, function()
      _bBlockSending = false
      local queueHead = _SendingQueue[1]
      if queueHead then
        CloudSettingCoreLogic.Request(queueHead)
        table.remove(_SendingQueue, 1)
      end
    end)
  end
end

-- Original source @CloudSettingCoreLogic.lua, lines 702-719.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSettingCoreLogic][string:GetDisplayNameFromCloudName]
CloudSettingCoreLogic.GetDisplayNameFromCloudName = function(Setting, cloudName)
  local name = cloudName
  if name and string.starts_with(cloudName, autoNamePrefix) then
    local index = tonumber(string.match(cloudName, "%d+"))
    if index then
      if 0 < index and index < Setting.MaxSlotCount then
        name = Setting.AutoNamePrefixText .. tostring(index)
      elseif index == Setting.LocalSlotIndex then
        name = Setting.LocalNameDefaultText
      end
    end
  end
  local result, validName = NameValidationLogic.CheckPlayerNameValid(tostring(name))
  validName = validName or ""
  return validName
end

-- Original source @CloudSettingCoreLogic.lua, lines 721-727.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSettingCoreLogic][string:GetDisplayNameFromIndex]
CloudSettingCoreLogic.GetDisplayNameFromIndex = function(Setting, index)
  local setting = CloudSettingCoreLogic.GetSettingBySlotIndex(Setting, index)
  if setting then
    return CloudSettingCoreLogic.GetDisplayNameFromCloudName(Setting, setting.name)
  end
  return ""
end

-- Original source @CloudSettingCoreLogic.lua, lines 729-741.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSettingCoreLogic][string:OverWrite]
CloudSettingCoreLogic.OverWrite = function(Setting, index)
  local setting = CloudSettingCoreLogic.GetSettingBySlotIndex(Setting, index)
  if not setting then
    logerror("[CloudSettingCoreLogic] nil setting to overwrite", index)
    return
  end
  local appliedSetting = Setting.GetAppliedSetting()
  if Setting.bHasName then
    appliedSetting.name = setting.name
  end
  CloudSettingCoreLogic.SetSettingBySlotIndex(Setting, index, appliedSetting)
  CloudSettingCoreLogic.SendSetting(Setting, index)
end

-- Original source @CloudSettingCoreLogic.lua, lines 743-778.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSettingCoreLogic][string:CheckUnsave]
CloudSettingCoreLogic.CheckUnsave = function(Settings, fOnconfirm, fOnCancel, fOnChanged)
  fOnconfirm = fOnconfirm or function()
    Facade.UIManager:PopStackUI()
  end
  local MainSetting = Settings[1]
  if not MainSetting.GetAutoUploadJustClosed() then
    fOnconfirm()
    return
  end
  local appliedIndex = CloudSettingCoreLogic.GetAppliedCloudSettingIndex(MainSetting)
  if appliedIndex and 0 < appliedIndex and appliedIndex < MainSetting.MaxSlotCount then
    local function _CheckData(setting)
      local DataA = CloudSettingCoreLogic.GetSettingBySlotIndex(setting, appliedIndex)
      
      local DataB = setting.GetAppliedSetting()
      if CloudSettingCoreLogic.IsDifferent(DataA, DataB) then
        fOnChanged()
        return false
      end
      return true
    end
    
    for _, setting in ipairs(Settings) do
      if not _CheckData(setting) then
        return
      end
    end
  end
  fOnconfirm()
end

-- Original source @CloudSettingCoreLogic.lua, lines 780-833.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSettingCoreLogic][string:UpdateSaveTime]
CloudSettingCoreLogic.UpdateSaveTime = function(Setting, index)
  local timestamp = Facade.ClockManager:GetLocalTimestamp()
  if CloudSettingCoreLogic.IsLocal(Setting, index) then
    CloudSettingCoreLogic.SetLocalSlotTimeStamp(Setting, timestamp)
  else
    local meta = Setting.GetMeta() or {}
    meta.Slots = setdefault(meta.Slots, {})
    local bFoundOld = false
    for i, v in ipairs(meta.Slots) do
      if v.index == index then
        v.timestamp = timestamp
        meta.Slots[i] = v
        if not Setting.bNoTimeStamp then
          meta.pending = true
        end
        bFoundOld = true
        break
      end
    end
    if not bFoundOld then
      local newSlot = {index = index, timestamp = timestamp}
      table.insert(meta.Slots, newSlot)
      meta.pending = true
      if CloudSettingCoreLogic.GetAppliedCloudSettingIndex(Setting) == index then
        CloudSettingCoreLogic.SetAppliedCloudSettingIndex(Setting)
        if type(meta.AppliedIndex) == "table" then
          for platformName, appliedIndex in pairs(meta.AppliedIndex) do
            if appliedIndex == index then
              meta.AppliedIndex[platformName] = nil
              meta.pending = true
            end
          end
        end
      end
    end
    if Setting.GetStats then
      local stats = Setting.GetStats()
      if stats.CloudSlotCount ~= #meta.Slots then
        stats.CloudSlotCount = #meta.Slots
        stats.pending = true
        CloudSettingCoreLogic._SendStats(Setting)
      end
    end
  end
  if Setting.OnSlotChanged then
    Setting.OnSlotChanged()
  end
end

-- Original source @CloudSettingCoreLogic.lua, lines 835-841.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSettingCoreLogic][string:GetLocalSlotTimeStamp]
CloudSettingCoreLogic.GetLocalSlotTimeStamp = function(Setting)
  local result, timestamp = UGPGConfigUtils.GetInt(Setting.ini.section, Setting.ini.keyTimeStamp, nil, Setting.ini.ini)
  if result then
    return timestamp
  end
  return Facade.ClockManager:GetLocalTimestamp()
end

-- Original source @CloudSettingCoreLogic.lua, lines 843-846.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSettingCoreLogic][string:SetLocalSlotTimeStamp]
CloudSettingCoreLogic.SetLocalSlotTimeStamp = function(Setting, timestamp)
  UGPGConfigUtils.SetInt(Setting.ini.section, Setting.ini.keyTimeStamp, timestamp, Setting.ini.ini)
  CloudSettingCoreLogic.FlushIni(Setting.ini.ini)
end

-- Original source @CloudSettingCoreLogic.lua, lines 848-852.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSettingCoreLogic][string:FlushIni]
CloudSettingCoreLogic.FlushIni = function(ini)
  local GConfig = FConfigCacheIni.GetGlobalConfig()
  local Ini = FConfigCacheIni.LoadGlobalIni(ini)
  GConfig:Flush(false, Ini)
end

-- Original source @CloudSettingCoreLogic.lua, lines 854-863.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSettingCoreLogic][string:OnNewSlotCreated]
CloudSettingCoreLogic.OnNewSlotCreated = function(Setting)
  if Setting.GetStats then
    local stats = Setting.GetStats()
    if not stats.bCreatedSlot then
      stats.bCreatedSlot = true
      stats.pending = true
      CloudSettingCoreLogic._SendStats(Setting)
    end
  end
end

-- Original source @CloudSettingCoreLogic.lua, lines 865-877.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSettingCoreLogic][string:OnSlotDeleted]
CloudSettingCoreLogic.OnSlotDeleted = function(Setting, index)
  if Setting.GetStats then
    local stats = Setting.GetStats()
    if not stats.bDeletedSlot then
      stats.bDeletedSlot = true
      stats.pending = true
      CloudSettingCoreLogic._SendStats(Setting)
    end
  end
  if Setting.OnSlotDeleted then
    Setting.OnSlotDeleted(index)
  end
end

-- Original source @CloudSettingCoreLogic.lua, lines 884-907.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSettingCoreLogic][string:OnReloadSetting]
CloudSettingCoreLogic.OnReloadSetting = function(item)
  if colorfulCloudSetting then
    if not showCloudSettingColor then
      showCloudSettingColor = Facade.ColorManager:GetLinerColor("Quality_Dark_Blue")
      notShowCloudSettingColor = Facade.ColorManager:GetLinerColor("Quality_Dark_Red")
    end
    if not checkExistTable then
      checkExistTable = {}
      for _, id in ipairs(Module.SystemSetting.Config.SimpleCloudSettingIDs) do
        checkExistTable[id] = true
      end
      for _, id in ipairs(Module.SystemSetting.Config.CrossHairCloudSettingIDs) do
        checkExistTable[id] = true
      end
    end
  end
  if checkExistTable and not SettingRegLogicHD.IsJumpMapping(item.ID) then
    if checkExistTable[item.ID] then
      item:SetColorAndOpacity(showCloudSettingColor)
    else
      item:SetColorAndOpacity(notShowCloudSettingColor)
    end
  end
end

-- Original source @CloudSettingCoreLogic.lua, lines 909-945.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CloudSettingCoreLogic][string:IsDifferent]
CloudSettingCoreLogic.IsDifferent = function(DataA, DataB, comparedTable)
  if type(DataA) == "number" and DataA % 1 ~= 0 then
    DataA = math.floor(DataA * 10000 + 0.5)
  end
  if type(DataB) == "number" and DataB % 1 ~= 0 then
    DataB = math.floor(DataB * 10000 + 0.5)
  end
  if DataA == DataB then
    return false
  end
  if type(DataA) ~= type(DataB) or type(DataA) ~= "table" then
    loginfo("IsDifferent found first changed value", DataA, DataB)
    return true
  end
  comparedTable = comparedTable or {}
  if table.contains(comparedTable, {DataA, DataB}) or table.contains(comparedTable, {DataB, DataA}) then
    return false
  end
  table.insert(comparedTable, {DataA, DataB})
  for k, v in pairs(DataA) do
    if CloudSettingCoreLogic.IsDifferent(v, DataB[k], comparedTable) then
      loginfo("IsDifferent found first changed key", k)
      return true
    end
  end
  return false
end

return CloudSettingCoreLogic
