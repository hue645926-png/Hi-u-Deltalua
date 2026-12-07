-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LiveRadioModule.Logic.H5LiveRadioLogic_OS
-- Debug sources: @H5LiveRadioLogic_OS.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local H5LiveRadioLogic_OS = {}

-- Original source @H5LiveRadioLogic_OS.lua, lines 20-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.Logic.H5LiveRadioLogic_OS][string:OpenLiveRadioFullScreen]
H5LiveRadioLogic_OS.OpenLiveRadioFullScreen = function(sourceId, url)
  Server.LiveRadioServer:ReqH5LiveSaveClickTime()
  Module.LiveRadio.Field:ClearH5RedDot()
  Module.LiveRadio.Field._isH5LiveRadioOpened = true
  if not sourceId or sourceId == "" then
    sourceId = "100"
  end
  local sep = string.find(url, "?", 1, true) and "&" or "?"
  url = url .. sep .. H5LiveRadioLogic_OS._GetExtraUrl(sourceId)
  local extraJson = "{\"notch_full_screen\": 1, \"visibleShareMore\": false}"
  if PLATFORM_ANDROID then
    Module.GCloudSDK:OpenUrl(url, 3, false, true, extraJson, false)
  elseif PLATFORM_IOS then
    Module.GCloudSDK:OpenUrl(url, 3, false, true, extraJson, false)
  elseif PLATFORM_WINDOWS then
    Module.GCloudSDK:OpenUrl(url, nil, true, true, "", false)
  end
  Module.LiveRadio.Field:SetH5SavedVolume()
  UGPAudioStatics.SetGlobalRTPCByName("Volume_Music", 0, 0)
  UGPAudioStatics.SetGlobalRTPCByName("Volume_SFX", 0, 0)
  UKismetSystemLibrary.ControlScreensaver(false)
end

-- Original source @H5LiveRadioLogic_OS.lua, lines 57-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.Logic.H5LiveRadioLogic_OS][string:CloseLiveRadioFullScreen]
H5LiveRadioLogic_OS.CloseLiveRadioFullScreen = function()
  if not Module.LiveRadio.Field._isH5LiveRadioOpened then
    loginfo("H5LiveRadioLogic_OS.CloseLiveRadioFullScreen skipped, H5LiveRadio is not opened")
    return
  end
  Module.LiveRadio.Field._isH5LiveRadioOpened = false
  local savedVolumeMusic, savedVolumeSFX = Module.LiveRadio.Field:GetH5SavedVolume()
  if savedVolumeMusic and savedVolumeSFX then
    UGPAudioStatics.SetGlobalRTPCByName("Volume_Music", savedVolumeMusic, 0)
    UGPAudioStatics.SetGlobalRTPCByName("Volume_SFX", savedVolumeSFX, 0)
  end
  UKismetSystemLibrary.ControlScreensaver(true)
  if Module.LiveRadio.Field.bH5ShowEntrance then
    Server.LiveRadioServer:ReqH5LiveGetContestInfo()
  end
end

-- Original source @H5LiveRadioLogic_OS.lua, lines 91-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.Logic.H5LiveRadioLogic_OS][string:_GetExtraUrl]
H5LiveRadioLogic_OS.GetExtraUrl = function(sourceId)
  local ParamStr = ""
  ParamStr = ParamStr .. "area=" .. Facade.ConfigManager:GetString("lastUserAreaId", "")
  if IsBuildRegionCN() then
    ParamStr = ParamStr .. "&" .. "partition=" .. (Server.SDKInfoServer:GetZoneId() or "")
  elseif IsBuildRegionGlobal() or IsBuildRegionGA() then
    ParamStr = ParamStr .. "&" .. "partition=0"
  end
  ParamStr = ParamStr .. "&" .. "platid=" .. (H5LiveRadioLogic_OS._GetPlatId() or "")
  ParamStr = ParamStr .. "&" .. "zoneid=" .. (Server.SDKInfoServer:GetZoneId() or "")
  ParamStr = ParamStr .. "&" .. "gopenid=" .. (Server.SDKInfoServer:GetOpenIdStr() or "")
  ParamStr = ParamStr .. "&" .. "idareacode=" .. (Server.SDKInfoServer:GetFirstLoginRegion() or "")
  ParamStr = ParamStr .. "&" .. "current_area_code=" .. (Server.SDKInfoServer:GetCurrentLoginRegion() or "")
  ParamStr = ParamStr .. "&" .. "lang=" .. (LocalizeTool.GetCurrentCulture() or "")
  ParamStr = ParamStr .. "&" .. "timezone=" .. (TimeUtil.GetClientTimeZone() or "")
  ParamStr = ParamStr .. "&" .. "game_ver=" .. (VersionUtil.GetVersionFull() or "")
  ParamStr = ParamStr .. "&" .. "source=" .. (sourceId or "")
  ParamStr = ParamStr .. "&" .. "nick_name=" .. StringUtil.Base64Encode(Server.SDKInfoServer:GetUserName() or "")
  local platForm, deviceName, software = Server.LiveRadioServer:GetDeviceInfo()
  ParamStr = ParamStr .. "&" .. "platform=" .. platForm
  ParamStr = ParamStr .. "&" .. "device_model=" .. H5LiveRadioLogic_OS._UrlEncode(deviceName)
  ParamStr = ParamStr .. "&" .. "system_version=" .. H5LiveRadioLogic_OS._UrlEncode(software)
  if IsMobile() then
    ParamStr = ParamStr .. "&" .. "safeAreaWidth=" .. (DFMGameNotch:GetApplicationSafeZoneX() or "")
  end
  local curFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  local gameMode = Facade.GameFlowManager:CheckMainFlowSOL(curFlow) and "SOL" or "MP"
  ParamStr = ParamStr .. "&" .. "game_mode=" .. gameMode
  ParamStr = ParamStr .. "&" .. "block_chat=" .. (Server.SDKInfoServer:GetShouldBlockGAMinorChat() and "true" or "false")
  ParamStr = ParamStr .. "&" .. "adult=" .. (Server.SDKInfoServer:GetPlayerAdultState() or "")
  loginfo("H5LiveRadioLogic_OS._GetExtraUrl", ParamStr)
  return ParamStr
end

-- Original source @H5LiveRadioLogic_OS.lua, lines 125-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.Logic.H5LiveRadioLogic_OS][string:_GetPlatId]
H5LiveRadioLogic_OS.GetPlatId = function()
  if PLATFORM_IOS then
    return Module.CustomerServices.Config.PlatIds.IOS
  elseif PLATFORM_ANDROID then
    return Module.CustomerServices.Config.PlatIds.Android
  elseif PLATFORM_OPENHARMONY then
    return Module.CustomerServices.Config.PlatIds.OpenHarmaoney
  elseif PLATFORM_PS4 then
  elseif IsPS5Family() then
    return Module.CustomerServices.Config.PlatIds.PS5
  elseif IsXboxSeries() then
    return Module.CustomerServices.Config.PlatIds.XBox
  elseif PLATFORM_SWITCH then
    return Module.CustomerServices.Config.PlatIds.NintendoSwitch
  elseif PLATFORM_WINDOWS and WeGameManager ~= nil and IsWeGameEnabled() then
    if WeGameManager:GetPlatformType() == UE.EWeGamePlatformType.PlatformTypeSteam then
      return Module.CustomerServices.Config.PlatIds.Steam
    elseif WeGameManager:GetPlatformType() == UE.EWeGamePlatformType.PlatformTypeEpic then
      return Module.CustomerServices.Config.PlatIds.Epic
    end
    return Module.CustomerServices.Config.PlatIds.Windows
  end
  return Module.CustomerServices.Config.PlatIds.Windows
end

-- Original source @H5LiveRadioLogic_OS.lua, lines 154-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.Logic.H5LiveRadioLogic_OS][string:_UrlEncode]
H5LiveRadioLogic_OS.UrlEncode = function(s)
  s = string.gsub(s, "([^%w%.%- ])", function(c)
    return string.format("%%%02X", string.byte(c))
  end)
  return string.gsub(s, " ", "+")
end

return H5LiveRadioLogic_OS
