-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @VersionUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local VersionUtil = {}

-- Original source @VersionUtil.lua, lines 51-63.
-- First live path: PRIMARY._G[string:VersionUtil][string:GetProjectBranch]
VersionUtil.VersionUtil_GetProjectBranch = function()
  if VersionUtil.Data.versionFull == "12.34.56.0" then
    return EProjectBranch.Master
  else
    local branchNum = math.floor(VersionUtil.Data.dsVersionNum / 100000)
    for name, num in pairs(EProjectBranch) do
      if branchNum == num then
        return EProjectBranch[name]
      end
    end
  end
  return nil
end

-- Original source @VersionUtil.lua, lines 66-68.
-- First live path: PRIMARY._G[string:VersionUtil][string:GetVersionFull]
VersionUtil.VersionUtil_GetVersionFull = function()
  return VersionUtil.Data.versionFull
end

-- Original source @VersionUtil.lua, lines 71-73.
-- First live path: PRIMARY._G[string:VersionUtil][string:GetWeGameVersion]
VersionUtil.VersionUtil_GetWeGameVersion = function()
  return VersionUtil.Data.wegameVersion
end

-- Original source @VersionUtil.lua, lines 76-78.
-- First live path: PRIMARY._G[string:VersionUtil][string:GetAppVersion]
VersionUtil.VersionUtil_GetAppVersion = function()
  return VersionUtil.Data.appVersion
end

-- Original source @VersionUtil.lua, lines 81-87.
-- First live path: PRIMARY._G[string:VersionUtil][string:GetAppProductVersion]
VersionUtil.VersionUtil_GetAppProductVersion = function()
  if IsHD() then
    return VersionUtil.Data.appProductVersion
  else
    return VersionUtil.Data.appVersion
  end
end

-- Original source @VersionUtil.lua, lines 90-93.
-- First live path: PRIMARY._G[string:VersionUtil][string:GetResVersion]
VersionUtil.VersionUtil_GetResVersion = function()
  VersionUtil.Data.resVersion = UGameVersionUtils.GetResVersion()
  return VersionUtil.Data.resVersion
end

-- Original source @VersionUtil.lua, lines 95-97.
-- First live path: PRIMARY._G[string:VersionUtil][string:GetSVNRevision]
VersionUtil.VersionUtil_GetSVNRevision = function()
  return VersionUtil.Data.svnRevision
end

-- Original source @VersionUtil.lua, lines 99-101.
-- First live path: PRIMARY._G[string:VersionUtil][string:GetCIPipeline]
VersionUtil.VersionUtil_GetCIPipeline = function()
  return VersionUtil.Data.ciPipeline
end

-- Original source @VersionUtil.lua, lines 103-105.
-- First live path: PRIMARY._G[string:VersionUtil][string:GetCIBuildNum]
VersionUtil.VersionUtil_GetCIBuildNum = function()
  return VersionUtil.Data.ciBuildNum
end

-- Original source @VersionUtil.lua, lines 107-109.
-- First live path: PRIMARY._G[string:VersionUtil][string:GetCIBuildTime]
VersionUtil.VersionUtil_GetCIBuildTime = function()
  return VersionUtil.Data.ciBuildTime
end

-- Original source @VersionUtil.lua, lines 111-113.
-- First live path: PRIMARY._G[string:VersionUtil][string:GetUEBuildConfiguration]
VersionUtil.VersionUtil_GetUEBuildConfiguration = function()
  return VersionUtil.Data.ueBuildConfiguration
end

-- Original source @VersionUtil.lua, lines 123-125.
-- First live path: PRIMARY._G[string:VersionUtil][string:GetUEBuildTargetType]
VersionUtil.VersionUtil_GetUEBuildTargetType = function()
  return VersionUtil.Data.ueBuildTargetType
end

-- Original source @VersionUtil.lua, lines 128-130.
-- First live path: PRIMARY._G[string:VersionUtil][string:IsTestClientType]
VersionUtil.VersionUtil_IsTestClientType = function()
  return VersionUtil.Data.ueBuildTargetType == "Game" or VersionUtil.Data.ueBuildTargetType == "Editor"
end

-- Original source @VersionUtil.lua, lines 132-134.
-- First live path: PRIMARY._G[string:VersionUtil][string:GetGameBuildConfiguration]
VersionUtil.VersionUtil_GetGameBuildConfiguration = function()
  return VersionUtil.Data.gameBuildConfiguration
end

-- Original source @VersionUtil.lua, lines 136-138.
-- First live path: PRIMARY._G[string:VersionUtil][string:GetGameBuildRegion]
VersionUtil.VersionUtil_GetGameBuildRegion = function()
  return VersionUtil.Data.gameBuildRegion
end

-- Original source @VersionUtil.lua, lines 140-142.
-- First live path: PRIMARY._G[string:VersionUtil][string:GetGameChannel]
VersionUtil.VersionUtil_GetGameChannel = function()
  return VersionUtil.Data.GameChannel
end

-- Original source @VersionUtil.lua, lines 144-146.
-- First live path: PRIMARY._G[string:VersionUtil][string:IsGameChannelOfficial]
VersionUtil.VersionUtil_IsGameChannelOfficial = function()
  return VersionUtil.Data.GameChannel == EGameChannel.Official
end

-- Original source @VersionUtil.lua, lines 148-150.
-- First live path: PRIMARY._G[string:VersionUtil][string:IsGameChannelWeGame]
VersionUtil.VersionUtil_IsGameChannelWeGame = function()
  return VersionUtil.Data.GameChannel == EGameChannel.WeGame
end

-- Original source @VersionUtil.lua, lines 152-154.
-- First live path: PRIMARY._G[string:VersionUtil][string:IsGameChannelSteam]
VersionUtil.VersionUtil_IsGameChannelSteam = function()
  return VersionUtil.Data.GameChannel == EGameChannel.Steam
end

-- Original source @VersionUtil.lua, lines 156-158.
-- First live path: PRIMARY._G[string:VersionUtil][string:IsGameChannelEpic]
VersionUtil.VersionUtil_IsGameChannelEpic = function()
  return VersionUtil.Data.GameChannel == EGameChannel.Epic
end

-- Original source @VersionUtil.lua, lines 160-162.
-- First live path: PRIMARY._G[string:VersionUtil][string:IsGameChannelGoogle]
VersionUtil.VersionUtil_IsGameChannelGoogle = function()
  return VersionUtil.Data.GameChannel == EGameChannel.Google
end

-- Original source @VersionUtil.lua, lines 164-166.
-- First live path: PRIMARY._G[string:VersionUtil][string:GetLauncherChannel]
VersionUtil.VersionUtil_GetLauncherChannel = function()
  return VersionUtil.Data.LauncherChannel
end

-- Original source @VersionUtil.lua, lines 170-176.
-- First live path: PRIMARY._G[string:VersionUtil][string:IsShipping]
VersionUtil.VersionUtil_IsShipping = function()
  return VersionUtil.Data.gameBuildConfiguration == EGameBuildConfiguration.Release or VersionUtil.Data.gameBuildConfiguration == EGameBuildConfiguration.Shipping or VersionUtil.Data.gameBuildConfiguration == EGameBuildConfiguration.ShippingTest or VersionUtil.Data.gameBuildConfiguration == EGameBuildConfiguration.Match
end

-- Original source @VersionUtil.lua, lines 178-180.
-- First live path: PRIMARY._G[string:VersionUtil][string:IsRelease]
VersionUtil.VersionUtil_IsRelease = function()
  return VersionUtil.Data.gameBuildConfiguration == EGameBuildConfiguration.Release
end

-- Original source @VersionUtil.lua, lines 182-187.
-- First live path: PRIMARY._G[string:VersionUtil][string:IsBuildConfigShipping]
VersionUtil.VersionUtil_IsBuildConfigShipping = function(buildConfig)
  return buildConfig == EGameBuildConfiguration.Release or buildConfig == EGameBuildConfiguration.Shipping or buildConfig == EGameBuildConfiguration.ShippingTest or buildConfig == EGameBuildConfiguration.Match
end

-- Original source @VersionUtil.lua, lines 189-195.
-- First live path: PRIMARY._G[string:VersionUtil][string:EnablePerformanceMode]
VersionUtil.VersionUtil_EnablePerformanceMode = function()
  if VersionUtil.Data.enablePerformanceMode == nil then
    VersionUtil.Data.enablePerformanceMode = VersionUtil.Data.buildConfiguration == "Shipping" or VersionUtil.Data.buildConfiguration == "Test" or VersionUtil.Data.forcePerformanceMode
  end
  return VersionUtil.Data.enablePerformanceMode
end

-- Original source @VersionUtil.lua, lines 197-206.
-- First live path: PRIMARY._G[string:VersionUtil][string:ForceEnablePerformanceMode]
VersionUtil.VersionUtil_ForceEnablePerformanceMode = function(bForceEnable)
  VersionUtil.Data.forcePerformanceMode = bForceEnable
  VersionUtil.EnablePerformanceMode()
  LuaGlobalEvents.evtEnablePerformanceMode:Invoke(bForceEnable)
  toggleLuaLog(not bForceEnable)
end

-- Original source @VersionUtil.lua, lines 210-215.
-- First live path: PRIMARY._G[string:VersionUtil][string:IsInReview]
VersionUtil.VersionUtil_IsInReview = function()
  if bForceInReview then
    return true
  end
  return UGameVersionUtils.IsInReview()
end

-- Original source @VersionUtil.lua, lines 217-219.
-- First live path: PRIMARY._G[string:VersionUtil][string:ForceDebugInReview]
VersionUtil.VersionUtil_ForceDebugInReview = function()
  bForceInReview = true
end

-- Original source @VersionUtil.lua, lines 222-224.
-- First live path: PRIMARY._G[string:VersionUtil][string:IsVersionUsable]
VersionUtil.VersionUtil_IsVersionUsable = function()
  return UGameVersionUtils.IsVersionUsable()
end

-- Original source @VersionUtil.lua, lines 227-229.
-- First live path: PRIMARY._G[string:VersionUtil][string:IsPreRelease]
VersionUtil.VersionUtil_IsPreRelease = function()
  return UGameVersionUtils.IsPreRelease()
end

-- Original source @VersionUtil.lua, lines 232-234.
-- First live path: PRIMARY._G[string:VersionUtil][string:ClearFiles]
VersionUtil.VersionUtil_ClearFiles = function()
  loginfo("[VersionUtil] ClearFiles")
end

-- Original source @VersionUtil.lua, lines 236-279.
-- First live path: PRIMARY._G[string:VersionUtil][string:GetBHDDlcId]
VersionUtil.VersionUtil_GetBHDDlcId = function()
  if BHD_DLCID == "0" then
    local command = string.lower(UKismetSystemLibrary.GetCommandLine())
    local prePos = string.find(command, "-prerelease")
    local isPrelease = prePos ~= nil
    if VersionUtil.IsGameChannelSteam() then
      if isPrelease then
        BHD_DLCID = UAppSetting.Get().SteamPreDlcId
      elseif VersionUtil.IsRelease() then
        BHD_DLCID = UAppSetting.Get().SteamReleaseDlcId
      elseif VersionUtil.IsShipping() then
        BHD_DLCID = UAppSetting.Get().SteamShippingDlcId
      else
        BHD_DLCID = UAppSetting.Get().SteamTestDlcId
      end
    elseif isPrelease then
      BHD_DLCID = UAppSetting.Get().WeGamePreDlcId
    elseif VersionUtil.IsRelease() then
      BHD_DLCID = UAppSetting.Get().WeGameReleaseDlcId
    elseif VersionUtil.IsShipping() then
      BHD_DLCID = UAppSetting.Get().WeGameShippingDlcId
    else
      BHD_DLCID = UAppSetting.Get().WeGameTestDlcId
    end
    local pos = string.find(command, "--dlcid=")
    if pos ~= nil then
      local target_command = string.sub(command, pos, #command)
      local CMDs = StringUtil.StringSplit(target_command, " ")
      if 0 < #CMDs then
        local dlccmdstr = CMDs[1]
        local dlccmds = StringUtil.StringSplit(dlccmdstr, "=")
        if 1 < #dlccmds then
          BHD_DLCID = dlccmds[2]
          logerror("Force Set dlc id" .. BHD_DLCID)
        end
      end
    end
    logerror("VersionUtil.GetBHDDlcId() " .. BHD_DLCID)
  end
  return BHD_DLCID
end

-- Original source @VersionUtil.lua, lines 281-318.
-- First live path: PRIMARY._G[string:VersionUtil][string:GetBHDVersion]
VersionUtil.VersionUtil_GetBHDVersion = function()
  local bhdVersion = ""
  local dlcID = VersionUtil.GetBHDDlcId()
  if PLATFORM_WINDOWS and IsWeGameEnabled() then
    local isInstalled = false
    local DlcPath = ""
    if VersionUtil.IsGameChannelSteam() then
      isInstalled = SteamService:IsDLCInstalled(dlcID)
      if isInstalled then
        local appID = "2507950"
        local theTrueOne = "2918370"
        local AppInstallDir = SteamService:GetAppInstallDir(appID)
        if VersionUtil.GetBHDDlcId() == theTrueOne then
          DlcPath = AppInstallDir .. "/DLC/BlackHawkDown"
        else
          DlcPath = AppInstallDir .. "/DLC/BlackHawkDown" .. VersionUtil.GetBHDDlcId()
        end
      end
    else
      isInstalled, DlcPath = WeGameManager:IsDLCInstalled(dlcID, DlcPath)
    end
    if isInstalled and string.len(DlcPath) > 0 then
      local path = DlcPath .. "/version.json"
      local IsTrue, content = ULuaExtension.Ext_LoadFileToString("", path)
      if IsTrue and content then
        local JsonFactory = require("DFM.YxFramework.Plugin.Json.Json")
        local Json = JsonFactory.createJson()
        local data = Json.decode(content)
        if data and table.istable(data) and data.version then
          bhdVersion = tostring(data.version)
          loginfo("【BHDGameController】bhdVersion = ", bhdVersion)
        end
      end
    end
  end
  return bhdVersion
end

-- Original source @VersionUtil.lua, lines 320-322.
-- First live path: PRIMARY._G[string:VersionUtil][string:GetLuaVersion]
VersionUtil.VersionUtil_GetLuaVersion = function()
  return tostring(UGameVersionUtils.GetVersion()) .. "." .. tostring(LuaSubsystem:GetMoLiVersion())
end

-- Original source @VersionUtil.lua, lines 324-326.
-- First live path: PRIMARY._G[string:VersionUtil][string:IsGlobalConsole]
VersionUtil.VersionUtil_IsGlobalConsole = function()
  return IsConsole() and IsBuildRegionGlobal()
end

-- Original source @VersionUtil.lua, lines 328-330.
-- First live path: PRIMARY._G[string:VersionUtil][string:IsBuildInExper]
VersionUtil.VersionUtil_IsBuildInExper = function(self)
  return BUILD_REGION_CN_EXPER or BUILD_REGION_GLOBAL_EXPER or BUILD_REGION_GA_EXPER
end

return VersionUtil
