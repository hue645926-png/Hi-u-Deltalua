-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CustomerServicesModule.Logic.CustomerServicesLogic
-- Debug sources: @CustomerServicesLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CustomerServicesLogic = {}

-- Original source @CustomerServicesLogic.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CustomerServicesModule.Logic.CustomerServicesLogic][string:OnInitModule]
CustomerServicesLogic.OnInitModule = function()
  CustomerServicesField = Module.CustomerServices.Field
end

-- Original source @CustomerServicesLogic.lua, lines 27-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CustomerServicesModule.Logic.CustomerServicesLogic][string:CheckEntranceEnable]
CustomerServicesLogic.CheckEntranceEnable = function(entranceType)
  if CustomerServicesField and (entranceType == CustomerServicesEntranceType.LoginPage or Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSystemCustomerService) == EFirstLockResult.Open) and CustomerServicesField:GetCustomerServicesSupportPlatforms(entranceType) & CustomerServicesField._curPlatform ~= 0 then
    return true
  end
  return false
end

-- Original source @CustomerServicesLogic.lua, lines 39-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CustomerServicesModule.Logic.CustomerServicesLogic][string:OpenEntrance]
CustomerServicesLogic.OpenEntrance = function(entranceType)
  if CustomerServicesField then
    if IsBuildRegionCN() then
      local DisplayType = CustomerServicesField:GetCustomerServicesDisplayType(entranceType)
      local CustomerServicesDisplayType = import("ECustomerServicesDisplayType")
      if DisplayType == CustomerServicesDisplayType.Inside_Webview or DisplayType == CustomerServicesDisplayType.Outside_Webview then
        local WebParams = CustomerServicesField:GetCustomerServicesWebParams(entranceType)
        logwarning("CustomerServicesLogic OpenEntrance WebParams " .. WebParams)
        if entranceType ~= CustomerServicesEntranceType.LoginPage and entranceType ~= CustomerServicesEntranceType.ESCPage then
          if IsBuildRegionCN() then
            if PLATFORM_WINDOWS then
              WebParams = CustomerServicesLogic.GenerateWinMSDKParams(WebParams, entranceType)
            elseif IsMobile() then
              WebParams = CustomerServicesLogic.GenerateMobileMSDKParams(WebParams)
            end
          end
          WebParams = Module.GCloudSDK:GetEncodeUrl(WebParams)
        end
        logwarning("CustomerServicesLogic OpenEntrance final WebParams " .. WebParams)
        local result = -1
        if (PLATFORM_ANDROID or PLATFORM_OPENHARMONY or PLATFORM_IOS) and Facade.ModuleManager:IsModuleValid("Gamelet") then
          result = Module.Gamelet:ShowGameletStackNoCB("8857", WebParams)
        end
        if result == -1 or result == -2 then
          if PLATFORM_WINDOWS and DisplayType == CustomerServicesDisplayType.Outside_Webview then
            Module.GCloudSDK:LaunchURL(WebParams)
          else
            Module.GCloudSDK:OpenUrl(WebParams, PLATFORM_WINDOWS and 1 or 3, false, false, "", DisplayType == CustomerServicesDisplayType.Outside_Webview and true or false)
          end
        end
        logwarning("CustomerServicesLogic OpenEntrance DisplayType " .. DisplayType)
      end
    elseif IsBuildRegionGlobal() then
      CustomerServicesLogic.HandleOverSeaService(entranceType)
    elseif IsBuildRegionGA() then
      OverSeasServiceLogic.GarenaCallService()
    end
  end
end

-- Original source @CustomerServicesLogic.lua, lines 96-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CustomerServicesModule.Logic.CustomerServicesLogic][string:GenerateMobileMSDKParams]
CustomerServicesLogic.GenerateMobileMSDKParams = function(OriginalURL)
  local UGameLogin = import("DFMGameLogin")
  local UGameLoginIns = UGameLogin.Get(GetGameInstance())
  local qi = UGameLoginIns:IsQQInstalled() and 1 or 0
  local wi = UGameLoginIns:IsWechatInstalled() and 1 or 0
  local platid = (PLATFORM_ANDROID or PLATFORM_OPENHARMONY) and 1 or 0
  local appid = ""
  local channel = Server.SDKInfoServer:GetChannel()
  if channel == EChannelType.kChannelWechat then
    appid = "wx39308a0a1bd83d22"
  elseif channel == EChannelType.kChannelQQ then
    appid = "1110543085"
  end
  local z = ""
  local zn = ""
  local role = Server.SDKInfoServer:GetUserName()
  local roleID = Server.SDKInfoServer:GetOpenIdStr()
  local openID = roleID
  local safe = 60
  return string.format("%s&qi=%d&wi=%d&platid=%d&z=%s&zn=%s&role=%s&roleid=%s&appid=%s&openid=%s&safe=%d", OriginalURL, qi, wi, platid, z, zn, CustomerServicesLogic.encodeURL(role), roleID, appid, openID, safe)
end

-- Original source @CustomerServicesLogic.lua, lines 143-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CustomerServicesModule.Logic.CustomerServicesLogic][string:GenerateWinMSDKParams]
CustomerServicesLogic.GenerateWinMSDKParams = function(OriginalURL, entraceType)
  local UGameLogin = import("DFMGameLogin")
  local UGameLoginIns = UGameLogin.Get(GetGameInstance())
  local LoginType = "2"
  if entraceType and (entraceType == CustomerServicesEntranceType.SafePage_Global_Mobile or entraceType == CustomerServicesEntranceType.SafePage_Global_PC or entraceType == CustomerServicesEntranceType.SafePage_Mobile or entraceType == CustomerServicesEntranceType.SafePage_PC) then
    LoginType = "1"
  end
  local accountType = Server.SDKInfoServer:GetChannel() == EChannelType.kChannelQQ and "1" or "2"
  local appid = "1110543085"
  local openid = Server.SDKInfoServer:GetOpenIdStr()
  local z = ""
  local zn = ""
  local role = Server.SDKInfoServer:GetUserName()
  local roleID = openid
  return string.format("%s&loginType=%s&accountType=%s&appid=%s&openid=%s&z=%s&zn=%s&role=%s&roleid=%s", OriginalURL, LoginType, accountType, appid, openid, z, zn, CustomerServicesLogic.encodeURL(role), roleID)
end

-- Original source @CustomerServicesLogic.lua, lines 182-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CustomerServicesModule.Logic.CustomerServicesLogic][string:decodeURL]
CustomerServicesLogic.decodeURL = function(s)
  s = string.gsub(s, "%%(%x%x)", function(h)
    return string.char(tonumber(h, 16))
  end)
  return s
end

-- Original source @CustomerServicesLogic.lua, lines 187-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CustomerServicesModule.Logic.CustomerServicesLogic][string:encodeURL]
CustomerServicesLogic.encodeURL = function(s)
  s = string.gsub(s, "([^%w%.%-_~ ])", function(c)
    return string.format("%%%02X", string.byte(c))
  end)
  return string.gsub(s, " ", "+")
end

-- Original source @CustomerServicesLogic.lua, lines 194-222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CustomerServicesModule.Logic.CustomerServicesLogic][string:HandleOverSeaService]
CustomerServicesLogic.HandleOverSeaService = function(entranceType)
  local OverSeaSceneID = ""
  local bUseInsideWebView = false
  if entranceType == CustomerServicesEntranceType.LoginPage then
    OverSeaSceneID = Module.CustomerServices.Config.SceneIds.Login
  elseif entranceType == CustomerServicesEntranceType.MainPage or entranceType == CustomerServicesEntranceType.SettingPage or entranceType == CustomerServicesEntranceType.ESCPage then
    if PLATFORM_WINDOWS then
      OverSeaSceneID = Module.CustomerServices.Config.SceneIds.PC_ESC
    elseif IsXboxSeries() or IsPS5Family() then
      OverSeaSceneID = Module.CustomerServices.Config.SceneIds.Console_ESC
    else
      OverSeaSceneID = Module.CustomerServices.Config.SceneIds.MainAndSetting
    end
  elseif entranceType == CustomerServicesEntranceType.ActivityPage then
    OverSeaSceneID = Module.CustomerServices.Config.SceneIds.Activity
  elseif entranceType == CustomerServicesEntranceType.RechargePage then
    OverSeaSceneID = Module.CustomerServices.Config.SceneIds.Recharge
  elseif entranceType == CustomerServicesEntranceType.SafePage_Global_Mobile or entranceType == CustomerServicesEntranceType.SafePage_Global_PC then
    bUseInsideWebView = true
    OverSeaSceneID = Module.CustomerServices.Config.SceneIds.SafePage
  end
  if string.len(OverSeaSceneID) > 0 then
    OverSeasServiceLogic.CallServiceByScene(OverSeaSceneID, bUseInsideWebView)
  end
end

return CustomerServicesLogic
