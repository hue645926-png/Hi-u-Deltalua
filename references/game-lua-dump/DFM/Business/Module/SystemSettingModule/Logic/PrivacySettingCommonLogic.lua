-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.PrivacySettingCommonLogic
-- Debug sources: @PrivacySettingCommonLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PrivacySettingCommonLogic = {}

-- Original source @PrivacySettingCommonLogic.lua, lines 11-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.PrivacySettingCommonLogic][string:OpenPrivacyPolicy]
PrivacySettingCommonLogic.OpenPrivacyPolicy = function()
  local url = "https://www.playdeltaforce.com/privacy-policy.html"
  if DFHD_LUA == 1 and IsBuildRegionCN() and VersionUtil.IsGameChannelSteam() then
    url = "https://df.qq.com/cp/a20240125main/tencent_other_privacy_Steam.shtml"
  end
  if IsBuildRegionGA() then
    local GarenaLang2Url = Facade.TableManager:GetTable("GarenaLang2Url")
    local langCode = LocalizeTool.GetCurrentCulture()
    loginfo("PrivacySettingCommonLogic.OpenPrivacyPolicy langCode:", langCode)
    url = "https://contentgarena-a.akamaihd.net/legal/pp/pp_en.html"
    for k, v in pairs(GarenaLang2Url) do
      if langCode == v.Language then
        url = v.PrivacyPolicyUrl
      end
    end
  end
  loginfo("PrivacySettingCommonLogic.OpenPrivacyPolicy url:", url)
  if PLATFORM_WINDOWS then
    Module.GCloudSDK:LaunchURL(url)
  else
    Module.GCloudSDK:OpenUrl(url)
  end
end

-- Original source @PrivacySettingCommonLogic.lua, lines 42-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.PrivacySettingCommonLogic][string:OpenTermsOfUse]
PrivacySettingCommonLogic.OpenTermsOfUse = function()
  local url = "https://www.playdeltaforce.com/terms-of-use.html"
  if DFHD_LUA == 1 and IsBuildRegionCN() and VersionUtil.IsGameChannelSteam() then
    url = "https://df.qq.com/cp/a20240125main/tencent_other_contract_Steam.shtml"
  end
  if IsBuildRegionGA() then
    local GarenaLang2Url = Facade.TableManager:GetTable("GarenaLang2Url")
    local langCode = LocalizeTool.GetCurrentCulture()
    loginfo("PrivacySettingCommonLogic.OpenTermsOfUse langCode:", langCode)
    url = "https://contentgarena-a.akamaihd.net/legal/tos/tos_en.html"
    for k, v in pairs(GarenaLang2Url) do
      if langCode == v.Language then
        url = v.TermsConditionsUrl
      end
    end
  end
  if IsPS5Family() then
    url = "https://www.playdeltaforce.com/sony/terms-of-use.html"
  end
  loginfo("PrivacySettingCommonLogic.OpenTermsOfUse url:", url)
  if PLATFORM_WINDOWS then
    Module.GCloudSDK:LaunchURL(url)
  else
    Module.GCloudSDK:OpenUrl(url)
  end
end

-- Original source @PrivacySettingCommonLogic.lua, lines 78-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.PrivacySettingCommonLogic][string:IsInvisible]
PrivacySettingCommonLogic.IsInvisible = function(bInvisible, privacyDataList)
  if ClientPrivacySetting then
    ClientPrivacySetting.bInvisible = bInvisible
    Module.SystemSetting.Config.Event.evtChangeInvisibleState:Invoke()
    ClientPrivacySetting:SaveDataConfig()
  end
end

-- Original source @PrivacySettingCommonLogic.lua, lines 86-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.PrivacySettingCommonLogic][string:ProcessLootingVisible]
PrivacySettingCommonLogic.ProcessLootingVisible = function(bOpen)
  if ClientPrivacySetting then
    ClientPrivacySetting.bLootingVisible = bOpen
    Module.SystemSetting.Config.Event.evtSpectateLootingStateChanged:Invoke()
    ClientPrivacySetting:SaveDataConfig()
  end
end

-- Original source @PrivacySettingCommonLogic.lua, lines 94-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.PrivacySettingCommonLogic][string:ProcessSecondPassword]
PrivacySettingCommonLogic.ProcessSecondPassword = function(bOpen)
  if ClientPrivacySetting then
    ClientPrivacySetting.bSecondaryPassword = bOpen
    ClientPrivacySetting:SaveDataConfig()
  end
  Module.SystemSetting.Config.Event.evtSecondaryPasswordStateChanged:Invoke()
end

-- Original source @PrivacySettingCommonLogic.lua, lines 102-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.PrivacySettingCommonLogic][string:ProcessFreeLimit]
PrivacySettingCommonLogic.ProcessFreeLimit = function(bOpen)
  if ClientPrivacySetting then
    ClientPrivacySetting.bFreeLimit = bOpen
    ClientPrivacySetting:SaveDataConfig()
  end
end

return PrivacySettingCommonLogic
