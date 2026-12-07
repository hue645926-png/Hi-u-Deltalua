-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @SettingLogicHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SettingLogicHD = {}

-- Original source @SettingLogicHD.lua, lines 66-72.
-- First live path: PRIMARY.debug.registry[number:877].<upvalue:_IntToBool>
SettingLogicHD.IntToBool = function(value)
  if value == 0 then
    return false
  else
    return true
  end
end

-- Original source @SettingLogicHD.lua, lines 247-292.
-- First live path: PRIMARY.debug.registry[number:909]
SettingLogicHD.SettingLogicHD = function()
  local function IsIDInAPMTable(targetID, array)
    for _, id in ipairs(array) do
      if id == targetID then
        return true
      end
    end
    return false
  end

  local function IsIDInSettingMapple(targetID, Mapping)
    for id, _ in pairs(Mapping) do
      if id == targetID then
        return true
      end
    end
    return false
  end

  loginfo("SettingLogicHD.UploadAPM()")
  if _videoSetting then
    local ResolutionStrValue = _videoSetting.ResolutionX .. "," .. _videoSetting.ResolutionY
    UDFMGameGPM.ReportStringParam("VideoSetting", "Resolution", ResolutionStrValue, 0)
    local RealViewportResolution = _videoSetting.RealViewportResolution.X .. "," .. _videoSetting.RealViewportResolution.Y
    UDFMGameGPM.ReportStringParam("VideoSetting", "RealViewportResolution", RealViewportResolution, 0)
  end
  local SetMapping = SettingRegLogicHD.GetSetMapping()
  for _, id in ipairs(VideoSettingLogicHD.APMUploadIDTable) do
    if IsIDInSettingMapple(id, SetMapping) then
      local value = CommonSettingLogicHD.GetDataByID(id)
      local category = "VideoSetting"
      CommonSettingLogicHD.GPMReportParam(category, id, value)
    end
  end
  if SetMapping.bScopeUseRT ~= nil then
    local value = CommonSettingLogicHD.GetDataByID("bScopeUseRT")
    local category = "GameSetting"
    CommonSettingLogicHD.GPMReportParam(category, "bScopeUseRT", value)
  end
end

-- Original source @SettingLogicHD.lua, lines 392-412.
-- First live path: PRIMARY.debug.registry[number:877].<upvalue:_SpecSettingConsole>[string:GraphicsPreset]
SettingLogicHD.GraphicsPreset = function(settingValue)
  settingValue = tonumber(settingValue)
  if settingValue == 7 then
    Timer.DelayCall(0, function()
      SettingLogicHD.ApplyRecommandGraphicsQulitySetting(false)
    end)
    return
  end
  CommonSettingLogicHD.SetDataByID("GraphicsPreset", settingValue)
  if settingValue ~= 0 then
    local level = VideoSettingLogicHD.PresetIndexToLevel(settingValue)
    local mappings = VideoSettingLogicHD.GetGraphicsQualityByLevel(level)
    SettingLogicHD.SetGraphicsQualityList(mappings, false)
  end
  CommonSettingLogicHD.ApplyPendingSettings()
  SettingRegLogicHD.FlushPendingSaveObjs()
end

-- Original source @SettingLogicHD.lua, lines 413-415.
-- First live path: PRIMARY.debug.registry[number:877].<upvalue:_SpecSettingConsole>[string:ForceBenchmarkLevel]
SettingLogicHD.ForceBenchmarkLevel = function(settingValue)
  VideoSettingLogicHD.CMD_ForceBenchmarkLevel(settingValue)
end

-- Original source @SettingLogicHD.lua, lines 418-453.
-- First live path: PRIMARY.debug.registry[number:877]
SettingLogicHD.SettingLogicHD__L418_453 = function(settingID, settingValue)
  local lowerID = string.lower(settingID)
  local setMappings = SettingRegLogicHD.GetSetMapping()
  for id, func in pairs(_SpecSettingConsole) do
    if lowerID == string.lower(id) then
      func(settingValue)
      return
    end
  end
  for id, mapping in pairs(setMappings) do
    if lowerID == string.lower(id) then
      local row = SettingDataTableLogicHD.GetDataTableRow(id)
      settingValue = tonumber(settingValue)
      local inputType = row.InputType
      if inputType == ESystemSettingInputTypeHD.Switcher then
        settingValue = _IntToBool(settingValue)
      elseif inputType == ESystemSettingInputTypeHD.FloatValue or inputType == ESystemSettingInputTypeHD.Volume then
      else
        settingValue = math.floor(settingValue)
      end
      SettingRegLogicHD.CallSetterByID(id, settingValue)
      CommonSettingLogicHD.RefreshPrerequisite(id)
      local curItems = Module.SystemSetting.Field:GetAllSettingItemHD()
      local item = curItems[id]
      if not hasdestroy(item) then
        item:ReloadSetting()
      end
      return
    end
  end
end

return SettingLogicHD
