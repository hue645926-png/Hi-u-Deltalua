-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.HD.SettingLogicHD
-- Debug sources: @SettingLogicHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SettingLogicHD = {}

-- Original source @SettingLogicHD.lua, lines 74-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingLogicHD][string:ApplyAllSettingData]
SettingLogicHD.ApplyAllSettingData = function()
  local applyMappings = SettingRegLogicHD.GetApplyMapping()
  local mobileMappings = SettingRegLogicHD.GetMobileMapping()
  local idList = table.getkeys(applyMappings)
  for mobileKey, _ in pairs(mobileMappings) do
    if not applyMappings[mobileKey] then
      table.insert(idList, mobileKey)
    end
  end
  local ordered = SettingRegLogicHD.SortPrerequisiteIDs(idList)
  for _, id in ipairs(ordered) do
    trycall(function()
      local applyMapping = applyMappings[id]
      if applyMapping then
        local value = SettingRegLogicHD.CallGetterByID(id)
        local settingObj = applyMapping.settingObj
        applyMapping.applyFunc(settingObj, applyMapping.key, value, table.unpack(applyMapping.applyParams))
        loginfo("Apply Setting:", id, value)
      end
      local mobileMapping = mobileMappings[id]
      if mobileMapping then
        local value = SettingRegLogicHD.CallGetterByID(id)
        mobileMapping.mobileFunc(mobileMapping.mobileSettingObj, value, table.unpack(mobileMapping.mobileParams))
        loginfo("Apply Mobile Setting:", id, value)
      end
    end)
  end
  VideoSettingLogicHD.RecordRealViewportResolution(true)
end

-- Original source @SettingLogicHD.lua, lines 116-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingLogicHD][string:ApplyOutOfGameSettingData]
SettingLogicHD.ApplyOutOfGameSettingData = function()
  local idArr = UClientSettingHelperHD.GetOutOfGameApplySettings()
  local idList = {}
  for _, id in pairs(idArr) do
    table.insert(idList, id)
  end
  local applyMappings = SettingRegLogicHD.GetApplyMapping()
  local ordered = SettingRegLogicHD.SortPrerequisiteIDs(idList)
  for _, id in ipairs(ordered) do
    local applyMapping = applyMappings[id]
    if applyMapping then
      local settingObj = applyMapping.settingObj
      local value = SettingRegLogicHD.CallGetterByID(id)
      applyMapping.applyFunc(settingObj, applyMapping.key, value, table.unpack(applyMapping.applyParams))
      loginfo("Apply Setting:", id, value)
    end
  end
  UClientSettingHelperHD.ClearOutOfGameApplySettings()
end

-- Original source @SettingLogicHD.lua, lines 141-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingLogicHD][string:CheckDataTable].<upvalue:_LoadDefaultsFromDataTable>
SettingLogicHD.CheckDataTable = function()
  local resetMappings = SettingRegLogicHD.GetResetMapping()
  local setMappings = SettingRegLogicHD.GetSetMapping()
  for id, mapping in pairs(setMappings) do
    local tableValue = CommonSettingLogicHD.GetDefaultDataByID(id)
    local resetMapping = resetMappings[id]
    if resetMapping then
      local settingObj = resetMapping.settingObj
      resetMapping.resetter(settingObj, resetMapping.key, tableValue, table.unpack(resetMapping.resetParams))
    else
      local settingObj = mapping.settingObj
      mapping.setter(settingObj, mapping.key, tableValue, table.unpack(mapping.setParams))
    end
  end
end

-- Original source @SettingLogicHD.lua, lines 171-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingLogicHD][string:CheckDataTable]
SettingLogicHD.CheckDataTable__L171_194 = function()
  if UClientSettingHelperHD.IsEditor() then
    local originTable = Facade.TableManager:GetDataTableManager():GetDataTable(SettingDataTableLogicHD.GetDataTableName(ESettingGameType.DeltaForce))
    local guid = UDataTableSystemManagerLite.GetTableAssetGuid(originTable)
    local baseSetting = _baseSettingHD
    if guid ~= baseSetting.DataTableGUID then
      _LoadDefaultsFromDataTable()
      VideoSettingLogicHD.ReloadExtraDefaults()
      baseSetting.DataTableGUID = guid
      baseSetting:SaveToDefault()
      for _, setting in ipairs(_allSettingOjbs) do
        setting:SaveToDefault()
      end
    end
  end
  InputSettingLogicHD.CheckDataTable()
end

-- Original source @SettingLogicHD.lua, lines 202-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingLogicHD][string:ResetCurrentSettings]
SettingLogicHD.ResetCurrentSettings = function()
  SettingRegLogicHD.FlushPendingSaveObjs()
  local curItems = Module.SystemSetting.Field:GetAllSettingItemHD()
  for id, item in pairs(curItems) do
    if CommonSettingLogicHD.IsValidID(id) and CommonSettingLogicHD.IsValueChanged(id, CommonSettingLogicHD.GetDataByID(id), true) then
      CommonSettingLogicHD.ResetDataByID(id, CommonSettingLogicHD.GetDefaultDataByID(id))
      if not hasdestroy(item) then
        item:ReloadSetting()
      end
    end
  end
end

-- Original source @SettingLogicHD.lua, lines 219-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingLogicHD][string:ResetSettings]
SettingLogicHD.ResetSettings = function(inIDList)
  SettingRegLogicHD.FlushPendingSaveObjs()
  for _, id in ipairs(inIDList) do
    if CommonSettingLogicHD.IsValidID(id) and CommonSettingLogicHD.IsValueChanged(id, CommonSettingLogicHD.GetDataByID(id), true) then
      CommonSettingLogicHD.ResetDataByID(id, CommonSettingLogicHD.GetDefaultDataByID(id))
    end
  end
end

-- Original source @SettingLogicHD.lua, lines 230-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingLogicHD][string:Register]
SettingLogicHD.Register = function()
  GameSettingLogicHD.Register()
  AudioSettingLogicHD.Register()
  CameraSettingLogicHD.Register()
  DisplaySettingLogicHD.Register()
  InputSettingLogicHD.Register()
  HeroPreferenceSettingLogicHD.Register()
  VideoSettingLogicHD.Register()
  PrivacySettingLogicHD.Register()
  LanguageSettingLogicHD.Register()
  BHDSettingLogic.Register()
end

-- Original source @SettingLogicHD.lua, lines 294-367.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingLogicHD][string:Init]
SettingLogicHD.Init = function()
  if false and IsInEditor() then
    local TestBenchMarkLogicHD = require("DFM.Business.Module.SystemSettingModule.Logic.HD.Debug.TestBenchMarkLogicHD")
    TestBenchMarkLogicHD.Test()
  end
  UpgradeSettingLogicHD.UpgradeForIni()
  local CrosshairSettingDefine = require("DFM.Business.Module.SystemSettingModule.Logic.CloudSetting.CrosshairSettingDefine")
  CrosshairSettingDefine.UpgradeLogic.UpgradeForIni()
  local lastVersion = _videoSetting.RecommandVersion
  trycall(SettingLogicHD.Register)
  trycall(SettingLogicHD.CheckDataTable)
  trycall(SettingLogicHD.VerifySettings)
  local preset = UClientVideoSettingHD.ParsePresetCommandLine()
  if preset ~= -1 then
    local level = VideoSettingLogicHD.PresetIndexToLevel(preset)
    local mappings = VideoSettingLogicHD.GetGraphicsQualityByLevel(level)
    SettingLogicHD.SetGraphicsQualityList(mappings, true)
  end
  local PerfGearInst = UPerfGearFuncLib.GetPerfGearInst()
  if UVideoSettingHelper.UsingIntegratedIntelGPU("", {
    "Iris",
    "UHD",
    "Arc"
  }) then
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "perfgear.enable_fake_param 1")
    PerfGearInst:SetDeviceLevelHD(0)
  end
  PerfGearInst:Apply(false, false, false)
  CommonSettingLogicHD.SetIsInitialApplying(true)
  trycall(SettingLogicHD.ApplyAllSettingData)
  CommonSettingLogicHD.SetIsInitialApplying(false)
  consoleHandle = _baseSettingHD.OnSettingHD:Add(SettingLogicHD._OnConsole)
  VideoSettingLogicHD.Init()
  VRamSettingLogicHD.Init()
  AudioSettingLogicHD.Init()
  LanguageSettingLogicHD.Init()
  MiscSettingLogicHD.Init()
  BHDSettingLogic.Init()
  if lastVersion ~= VideoSettingLogicHD.VideoSettingRecommandVersion then
    _videoSetting.RecommandVersion = VideoSettingLogicHD.VideoSettingRecommandVersion
    _videoSetting:SaveToSaved()
  end
  SettingLogicHD.UploadAPM()
  if UDFMCrashSight then
    UDFMCrashSight.ReportFrameGen()
  end
  local UDFMGameGPMManager = import("DFMGameGPMManager").GetDFMGameGPMManager()
  onLevelLoadHandle = UDFMGameGPMManager.OnLevelLoad:Add(SettingLogicHD.UploadAPM)
end

-- Original source @SettingLogicHD.lua, lines 369-389.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingLogicHD][string:Uninit]
SettingLogicHD.Uninit = function()
  SettingRegLogicHD.FlushPendingSaveObjs()
  if consoleHandle and isvalid(consoleHandle) then
    _baseSettingHD.OnSettingHD:Remove(consoleHandle)
    consoleHandle = nil
  end
  VRamSettingLogicHD.Uninit()
  VideoSettingLogicHD.Uninit()
  AudioSettingLogicHD.Uninit()
  LanguageSettingLogicHD.Uninit()
  MiscSettingLogicHD.Uninit()
  BHDSettingLogic.Uninit()
  local UDFMGameGPMManager = import("DFMGameGPMManager").GetDFMGameGPMManager()
  if onLevelLoadHandle and isvalid(onLevelLoadHandle) then
    UDFMGameGPMManager.OnLevelLoad:Remove(onLevelLoadHandle)
    onLevelLoadHandle = nil
  end
end

-- Original source @SettingLogicHD.lua, lines 455-461.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingLogicHD][string:RefreshSettingUIByID]
SettingLogicHD.RefreshSettingUIByID = function(settingID)
  local curItems = Module.SystemSetting.Field:GetAllSettingItemHD()
  local item = curItems[settingID]
  if not hasdestroy(item) then
    item:ReloadSetting()
  end
end

-- Original source @SettingLogicHD.lua, lines 463-491.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingLogicHD][string:SetGraphicsQualityList]
SettingLogicHD.SetGraphicsQualityList = function(mappings, immediately)
  Module.SystemSetting.Field:SetIsChangingGraphicsPresetHD(true)
  local curItems = Module.SystemSetting.Field:GetAllSettingItemHD()
  for id, value in pairs(mappings) do
    local row = SettingDataTableLogicHD.GetDataTableRow(id)
    if row.InputType == ESystemSettingInputTypeHD.Switcher then
      if value == 0 then
        value = false
      else
        value = true
      end
    elseif row.InputType == ESystemSettingInputTypeHD.DropDown and row.Min ~= row.Max then
      value = math.floor(math.clamp(value, row.Min, row.Max - 1))
    end
    if immediately then
      CommonSettingLogicHD.SetDataByIDImmediately(id, value)
    else
      CommonSettingLogicHD.SetDataByID(id, value)
    end
    local item = curItems[id]
    if not hasdestroy(item) then
      item:ReloadSetting()
    end
  end
  Module.SystemSetting.Field:SetIsChangingGraphicsPresetHD(false)
end

-- Original source @SettingLogicHD.lua, lines 493-520.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingLogicHD][string:ApplyRecommandGraphicsQulitySetting]
SettingLogicHD.ApplyRecommandGraphicsQulitySetting = function(immediately)
  trycall(function()
    local preset = UClientVideoSettingHD.ParsePresetCommandLine()
    if preset ~= -1 then
      return
    end
    local mappings = VideoSettingLogicHD.GetRecommandGraphicsQuality()
    SettingLogicHD.SetGraphicsQualityList(mappings, immediately)
    VideoSettingLogicHD.RecommandDisplayMode(immediately)
    VideoSettingLogicHD.RecommandSuperResolutionSetting(immediately)
    VideoSettingLogicHD.RecommandMisc(immediately)
    VideoSettingLogicHD.RecordBenchmarkLevels()
    if immediately then
      VideoSettingLogicHD.RecordRealViewportResolution(false)
    end
    if immediately then
      SettingRegLogicHD.FlushPendingSaveObjs()
    end
  end)
end

-- Original source @SettingLogicHD.lua, lines 522-528.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingLogicHD][string:ApplyRecommandMaxFPSSettingHD]
SettingLogicHD.ApplyRecommandMaxFPSSettingHD = function(immediately)
  VideoSettingLogicHD.RecommandMaxFPSSetting(immediately)
  if immediately then
    SettingRegLogicHD.FlushPendingSaveObjs()
  end
end

-- Original source @SettingLogicHD.lua, lines 530-538.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingLogicHD][string:ApplyRecommandGraphicsSettingMisc]
SettingLogicHD.ApplyRecommandGraphicsSettingMisc = function(bForce)
end

-- Original source @SettingLogicHD.lua, lines 540-543.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingLogicHD][string:ApplyLateSettings]
SettingLogicHD.ApplyLateSettings = function()
  AudioSettingLogicHD.ApplyGVoiceSettings()
  GameSettingLogicHD.ApplyLateSettings()
end

-- Original source @SettingLogicHD.lua, lines 545-566.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingLogicHD][string:VerifySettings]
SettingLogicHD.VerifySettings = function()
  local success1 = trycall(VideoSettingLogicHD.VerifySettings)
  local success2 = trycall(InputSettingLogicHD.VerifySettings)
  loginfo("SettingLogicHD.VerifySettings success: ", success1, success2)
  local setMappings = SettingRegLogicHD.GetSetMapping()
  for id, mapping in pairs(setMappings) do
    local row = SettingDataTableLogicHD.GetDataTableRow(id)
    if row and row.InputType == ESystemSettingInputTypeHD.DropDown and row.Min ~= row.Max then
      local rawIndex = CommonSettingLogicHD.GetDataByID(id)
      local newIndex = math.floor(math.clamp(rawIndex, row.Min, row.Max - 1))
      if rawIndex ~= newIndex then
        CommonSettingLogicHD.SetDataByIDImmediately(id, newIndex, false)
      end
    end
  end
  SettingRegLogicHD.FlushPendingSaveObjs()
end

-- Original source @SettingLogicHD.lua, lines 622-625.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingLogicHD][string:GetHDSettingInfo_CommonSetting].<upvalue:_truncate>
SettingLogicHD.GetHDSettingInfo_CommonSetting = function(num)
  local mult = 100
  return math.floor(num * mult) / mult
end

-- Original source @SettingLogicHD.lua, lines 627-656.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingLogicHD][string:GetASDAndMDVDataList]
SettingLogicHD.GetASDAndMDVDataList = function(bNeedTruncate, bGamepad)
  local truncate
  if bNeedTruncate then
    truncate = _truncate
  else
    function truncate(v)
      return v
    end
  end
  local ADSList = {}
  local MDVList = {}
  for mode = EMouseSensitivityMode.ENormalWeapon, EMouseSensitivityMode.EJet do
    local ads = {}
    local mdvList = {}
    local zoomData = InputSettingLogicHD.GetSortedZoomData(mode)
    for i, _ in ipairs(zoomData) do
      local sensitivity0 = InputSettingLogicHD.GetADSSensitivity(mode, i, 0, bGamepad)
      local sensitivity1 = InputSettingLogicHD.GetADSSensitivity(mode, i, 1, bGamepad)
      table.insert(ads, {
        truncate(sensitivity0),
        truncate(sensitivity1)
      })
    end
    for i, _ in ipairs(zoomData) do
      local mdv = InputSettingLogicHD.GetZoomratedMDV(mode, i)
      table.insert(mdvList, truncate(mdv))
    end
    ADSList[mode] = ads
    MDVList[mode] = mdvList
  end
  return ADSList, MDVList
end

-- Original source @SettingLogicHD.lua, lines 658-703.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingLogicHD][string:SetASDAndMDVDataList]
SettingLogicHD.SetASDAndMDVDataList = function(ADSList, MDVList, bGamepad)
  local anyError = false
  if ADSList == nil or MDVList == nil then
    return true
  end
  for mode = EMouseSensitivityMode.ENormalWeapon, EMouseSensitivityMode.EJet do
    local ads = ADSList[mode]
    local mdv = MDVList[mode]
    ads = ads or ADSList[tostring(mode)]
    mdv = mdv or MDVList[tostring(mode)]
    local zoomData = InputSettingLogicHD.GetSortedZoomData(mode)
    local localNum = #zoomData
    if ads then
      if localNum == #ads then
        for i, v in ipairs(ads) do
          InputSettingLogicHD.SetADSSensitivity(mode, i, 0, v[1], bGamepad)
          InputSettingLogicHD.SetADSSensitivity(mode, i, 1, v[2], bGamepad)
        end
      else
        anyError = true
      end
    else
      anyError = true
    end
    if mdv then
      if localNum == #mdv then
        for i, v in ipairs(mdv) do
          InputSettingLogicHD.SetZoomratedMDV(mode, i, v)
        end
      else
        anyError = true
      end
    else
      anyError = true
    end
  end
  return anyError
end

-- Original source @SettingLogicHD.lua, lines 707-728.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingLogicHD][string:GetHDSettingInfo_CommonSetting]
SettingLogicHD.GetHDSettingInfo_CommonSetting__L707_728 = function()
  local rst = {}
  for _, id in ipairs(_CommonSettingInfoIDs) do
    if CommonSettingLogicHD.IsValidID(id) then
      local value = CommonSettingLogicHD.GetDataByID(id)
      if type(value) == "number" and math.type(value) == "float" then
        value = _truncate(value)
      end
      rst[id] = value
    else
      logerror("GetHDSettingInfo_CommonSetting Cannot find ID:", id)
    end
  end
  local ADSList, MDVList = SettingLogicHD.GetASDAndMDVDataList(true)
  rst.ADS = ADSList
  rst.MDVList = MDVList
  local Json = JsonFactory.createJson()
  return Json.encode(rst)
end

-- Original source @SettingLogicHD.lua, lines 730-736.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingLogicHD][string:GetHDSettingInfo_KeySetting]
SettingLogicHD.GetHDSettingInfo_KeySetting = function()
  local keySettingMgr = UDFHDKeySettingManager.Get(GetGameInstance())
  if isvalid(keySettingMgr) and keySettingMgr.SerializeCustomKeySetting ~= nil then
    return keySettingMgr:SerializeCustomKeySetting()
  end
  return ""
end

-- Original source @SettingLogicHD.lua, lines 739-748.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingLogicHD][string:GetHDSettingInfo_GamepadKeySetting]
SettingLogicHD.GetHDSettingInfo_GamepadKeySetting = function()
  local gameplayInputMgr = UDFMGameplayInputManager.Get(GetGameInstance())
  if isvalid(gameplayInputMgr) then
    local gamepadKeySettingMgr = gameplayInputMgr.KeyRebindingSaveGame
    if isvalid(gamepadKeySettingMgr) and gamepadKeySettingMgr.SerializeCustomKeySetting ~= nil then
      return gamepadKeySettingMgr:SerializeCustomKeySetting()
    end
  end
  return ""
end

-- Original source @SettingLogicHD.lua, lines 750-762.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingLogicHD][string:SetRouletteDataList]
SettingLogicHD.SetRouletteDataList = function(RouletteList, isFour)
  if RouletteList == nil then
    return true
  end
  local num = 8
  if isFour then
    num = 4
  end
  for index = 1, num do
    SettingLogicHD.SetPlayerMarkRolette(index, RouletteList[index])
  end
end

-- Original source @SettingLogicHD.lua, lines 764-770.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingLogicHD][string:GetRouletteDataList]
SettingLogicHD.GetRouletteDataList = function(isFour)
  isFour = setdefault(isFour, false)
  local rouletteList = {}
  rouletteList = GameSettingLogicHD.GetMarkingItems(isFour)
  return rouletteList
end

-- Original source @SettingLogicHD.lua, lines 772-780.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingLogicHD][string:GetHDSettingInfoJsonStr]
SettingLogicHD.GetHDSettingInfoJsonStr = function()
  local info = {
    CommonSetting = SettingLogicHD.GetHDSettingInfo_CommonSetting(),
    KeySetting = SettingLogicHD.GetHDSettingInfo_KeySetting(),
    GamepadKeySetting = SettingLogicHD.GetHDSettingInfo_GamepadKeySetting()
  }
  local jsonStr = UClientSettingHelperHD.MergeJson(info)
  return jsonStr
end

-- Original source @SettingLogicHD.lua, lines 782-844.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingLogicHD][string:GetLocalCommonSettingDataAndHash]
SettingLogicHD.GetLocalCommonSettingDataAndHash = function()
  local values = {}
  local simpleSettingData = {}
  local GetDataByID = CommonSettingLogicHD.GetDataByID
  local insert = table.insert
  for _, id in ipairs(Module.SystemSetting.Config.SimpleCloudSettingIDs) do
    local value = GetDataByID(id)
    simpleSettingData[id] = value
    insert(values, tostring(value))
  end
  local adsList, mdvList = SettingLogicHD.GetASDAndMDVDataList(false, false)
  local adsList_gamepad, mdvList_gamepad = SettingLogicHD.GetASDAndMDVDataList(false, true)
  for mode = EMouseSensitivityMode.ENormalWeapon, EMouseSensitivityMode.EJet do
    local adsByMode = adsList[mode]
    local mdvByMode = mdvList[mode]
    for _, ads in ipairs(adsByMode) do
      insert(values, tostring(ads[1]))
      insert(values, tostring(ads[2]))
    end
    for _, mdv in ipairs(mdvByMode) do
      insert(values, tostring(mdv))
    end
    local adsByMode_gamepad = adsList_gamepad[mode]
    local mdvByMode_gamepad = mdvList_gamepad[mode]
    for _, ads in ipairs(adsByMode_gamepad) do
      insert(values, tostring(ads[1]))
      insert(values, tostring(ads[2]))
    end
    for _, mdv in ipairs(mdvByMode_gamepad) do
      insert(values, tostring(mdv))
    end
  end
  local rouletteList = SettingLogicHD.GetRouletteDataList(false)
  local rouletteListFour = SettingLogicHD.GetRouletteDataList(true)
  for _, item in ipairs(rouletteList) do
    insert(values, tostring(item))
  end
  for _, item in ipairs(rouletteListFour) do
    insert(values, tostring(item))
  end
  local valueStr = table.concat(values)
  local hash = ULuaExtension.String2UpperMD5(valueStr)
  local commonSettingData = {
    SimpleSettingData = simpleSettingData,
    ADSList = adsList,
    MDVList = mdvList,
    ADSListGamepad = adsList_gamepad,
    MDVListGamepad = mdvList_gamepad,
    RouletteList = rouletteList,
    RouletteListFour = rouletteListFour
  }
  return commonSettingData, hash
end

-- Original source @SettingLogicHD.lua, lines 846-851.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingLogicHD][string:SetPlayerMarkRolette]
SettingLogicHD.SetPlayerMarkRolette = function(index, value)
  if _gameSetting then
    _gameSetting:ChangeMarkItem(index - 1, value)
    _gameSetting:SaveToSaved()
  end
end

-- Original source @SettingLogicHD.lua, lines 853-859.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingLogicHD][string:ResetRouletteItems]
SettingLogicHD.ResetRouletteItems = function()
  if _gameSetting then
    _gameSetting:ResetChangeMarkItems()
    Module.SystemSetting.Config.Event.evtOnMarkRoletteChanged:Invoke()
    _gameSetting:SaveToSaved()
  end
end

-- Original source @SettingLogicHD.lua, lines 999-1135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingLogicHD][string:TryHandlePendingOverwriteTask]
SettingLogicHD.TryHandlePendingOverwriteTask = function()
end

-- Original source @SettingLogicHD.lua, lines 1137-1222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingLogicHD][string:FetchSetting]
SettingLogicHD.FetchSetting = function()
  loginfo("[SettingLogicHD.Cloud] FetchSetting")
  local CloudSettingLogic = require("DFM.Business.Module.SystemSettingModule.Logic.CloudSettingLogic")
  CloudSettingLogic.ReqAllUploadedSettingData()
end

-- Original source @SettingLogicHD.lua, lines 1224-1232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingLogicHD][string:ApplyKeySettingJsonStr]
SettingLogicHD.ApplyKeySettingJsonStr = function(keySettingJsonStr)
  loginfo("[SettingLogicHD.Cloud] ApplyKeySettingJsonStr keySettingJsonStr:" .. keySettingJsonStr)
  local DFHDKeySettingMgr = UDFHDKeySettingManager.Get(GetGameInstance())
  if DFHDKeySettingMgr then
    DFHDKeySettingMgr:ReceiveCustomKeySetting(keySettingJsonStr)
  else
    logerror("[SettingLogicHD.Cloud] ApplyKeySettingJsonStr DFHDKeySettingMgr nil")
  end
end

-- Original source @SettingLogicHD.lua, lines 1235-1250.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingLogicHD][string:ApplyGamepadKeySettingJsonStr]
SettingLogicHD.ApplyGamepadKeySettingJsonStr = function(gamepadKeySettingJsonStr)
  loginfo("[SettingLogicHD.Cloud] ApplyGamepadKeySettingJsonStr gamepadKeySettingJsonStr:" .. gamepadKeySettingJsonStr)
  local gameplayInputMgr = UDFMGameplayInputManager.Get(GetGameInstance())
  if isvalid(gameplayInputMgr) then
    local DFMInputKeyRebindingSaveGameMgr = gameplayInputMgr.KeyRebindingSaveGame
    if DFMInputKeyRebindingSaveGameMgr then
      DFMInputKeyRebindingSaveGameMgr:ReceiveCustomKeySetting(gamepadKeySettingJsonStr)
      Module.SystemSetting.Field.bIsGamepadSettingChanged = true
    else
      logerror("[SettingLogicHD.Cloud] ApplyGamepadKeySettingJsonStr DFMInputKeyRebindingSaveGameMgr nil")
    end
  else
    logerror("[SettingLogicHD.Cloud] ApplyGamepadKeySettingJsonStr gameplayInputMgr nil")
  end
end

return SettingLogicHD
