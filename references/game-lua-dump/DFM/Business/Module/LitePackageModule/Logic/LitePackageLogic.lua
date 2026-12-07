-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LitePackageModule.Logic.LitePackageLogic
-- Debug sources: @LitePackageLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LitePackageLogic = {}

-- Original source @LitePackageLogic.lua, lines 24-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LitePackageLogic][string:DoSomeThingProcess]
LitePackageLogic.DoSomeThingProcess = function(...)
end

-- Original source @LitePackageLogic.lua, lines 30-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LitePackageLogic][string:ShowMainPanelProcess]
LitePackageLogic.ShowMainPanelProcess = function(...)
  local function OnCreateCallback(self, uiIns)
    Module.LitePackage.Field:SetMainPanel(uiIns)
  end

  Facade.UIManager:AsyncShowUI(UIName2ID.LitePackageMainPanel, OnCreateCallback, nil, ...)
end

-- Original source @LitePackageLogic.lua, lines 48-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LitePackageLogic][string:OnMainPanelCreateFinished]
LitePackageLogic.OnMainPanelCreateFinished = function(uiIns)
  Module.LitePackage.Field:SetMainPanel(uiIns)
end

-- Original source @LitePackageLogic.lua, lines 52-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LitePackageLogic][string:CloseMainPanelProcess]
LitePackageLogic.CloseMainPanelProcess = function()
end

-- Original source @LitePackageLogic.lua, lines 60-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LitePackageLogic][string:SkipPufferUpdateStep]
LitePackageLogic.SkipPufferUpdateStep = function()
  Module.LitePackage:FinishPufferUpdateStep(true)
end

-- Original source @LitePackageLogic.lua, lines 64-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LitePackageLogic][string:InitLocalizeRes]
LitePackageLogic.InitLocalizeRes = function()
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.Localize.EnableOnlyLoadSpecificTarget 0", nil)
  if not IsHD() and not IsBuildRegionCN() then
    UKismetLocalizationLibrary.Loc_SetBeforeLoginStage(false)
    local curCulture = LocalizeTool.GetCurrentCulture()
    LocalizeTool.DecompressCultureDb(curCulture)
    UKismetLocalizationLibrary.Loc_OnDownloadCurrentCultureDB()
  end
  LocalizeTool.InitCulture()
end

-- Original source @LitePackageLogic.lua, lines 79-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LitePackageLogic][string:GetLocalizationResModuleName]
LitePackageLogic.GetLocalizationResModuleName = function()
  local curCulture = LocalizeTool.GetCurrentCulture()
  local pakCulture = string.lower(curCulture)
  pakCulture = string.gsub(pakCulture, "-", "_")
  return "Loc_" .. pakCulture
end

-- Original source @LitePackageLogic.lua, lines 86-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LitePackageLogic][string:GetLocalizationVoiceModuleName]
LitePackageLogic.GetLocalizationVoiceModuleName = function(voiceCulture)
  local donwload_key = "EnglishVoiceAudio"
  local voiceConfig = Facade.TableManager:GetTable("Localize/LocalizeVoiceConfig")
  local bFound = false
  for _, voiceInfo in pairs(voiceConfig) do
    if voiceInfo.CultureWwise == voiceCulture then
      donwload_key = voiceInfo.DownloadKey
      bFound = true
      break
    end
  end
  return donwload_key
end

-- Original source @LitePackageLogic.lua, lines 104-211.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LitePackageLogic][string:CheckAndDeleteUnnecessaryPaks]
LitePackageLogic.CheckAndDeleteUnnecessaryPaks = function()
  loginfo(string.format("[puffer]CheckAndDeleteUnnecessaryPaks begin"))
  local UDFMGameMaple = import("DFMGameMaple")
  local UDFMGameMapleIns = UDFMGameMaple.GetMapleIns(GetGameInstance())
  local DeleteFlagFromMaple = 0
  if UDFMGameMapleIns then
    DeleteFlagFromMaple = UDFMGameMapleIns:GetDeleteVersionResFlag()
  end
  local bDeletePak = DeleteFlagFromMaple == 0 and bLocalDeletePak
  if not bDeletePak then
    return
  end
  loginfo(string.format("[puffer]CheckAndDeleteUnnecessaryPaks true"))
  local LitePackageWrapper = import("LitePackageWrapper")
  local litePackageMgr = LitePackageWrapper.GetInstance(GetGameInstance())
  local AllNewestFileNames = litePackageMgr:GetAllPakNames()
  local UFlibPakHelper = import("FlibPakHelper")
  local bIsShipping = UGameVersionUtils.IsShipping()
  local pufferPath = gameSDKManager:GetSavedPath(bIsShipping, "Puffer")
  local localPakFiles = UFlibPakHelper.ScanPakFilesByPath(pufferPath)
  local newestPakSet = {}
  for _, newestPakName in pairs(AllNewestFileNames) do
    if string.find(newestPakName, "%.pak$") then
      newestPakSet[newestPakName] = true
    end
  end
  local lastVerionPakNames = {}
  local dictLastVersionAllPaks = LiteDownloadManager:GetLastVersionAllPaks()
  local combineMainfestPakNames = {}
  local dictCombineMainfestPaks = LiteDownloadManager:GetAllCombineMainfestPaks()
  local bNeedHD = Facade.ConfigManager:GetBoolean("LITE_NEED_UPDATE_HD_FLAG", false)
  for _, lastVersionPakName in pairs(dictLastVersionAllPaks) do
    if string.find(lastVersionPakName, "%.pak$") then
      loginfo(string.format("[puffer]CheckAndDeleteUnnecessaryPaks lastVerionPakNames:%s", lastVersionPakName))
      lastVerionPakNames[lastVersionPakName] = true
      local pakIndexOption = lastVersionPakName:match("%-([Pp]akchunk[^]-]-optional[^]-]-)%-")
      if pakIndexOption ~= nil then
        if bNeedHD == true then
          local pakIndex = lastVersionPakName:match("%-([Pp]akchunk[^]-]-optional[^]-]-)%-")
          for indexNeedCombine, pakNameNeedCombine in pairs(dictCombineMainfestPaks) do
            local pakNeedCombineIndex = pakNameNeedCombine:match("%-([Pp]akchunk[^]-]-optional[^]-]-)%-")
            if pakIndex == pakNeedCombineIndex then
              combineMainfestPakNames[lastVersionPakName] = true
              loginfo(string.format("[puffer]CheckAndDeleteUnnecessaryPaks combineMainfestPakNames[lastVersionPakName] = true HD:%s", lastVersionPakName))
              break
            end
          end
        end
      else
        local pakIndex = lastVersionPakName:match("%-([Pp]akchunk[^]-]-)%-")
        for indexNeedCombine, pakNameNeedCombine in pairs(dictCombineMainfestPaks) do
          local pakNeedCombineIndex = pakNameNeedCombine:match("%-([Pp]akchunk[^]-]-)%-")
          local pakNeedCombineIndexOption = pakNameNeedCombine:match("%-([Pp]akchunk[^]-]-optional[^]-]-)%-")
          if pakIndex == pakNeedCombineIndex and pakNeedCombineIndexOption == nil then
            combineMainfestPakNames[lastVersionPakName] = true
            loginfo(string.format("[puffer]CheckAndDeleteUnnecessaryPaks combineMainfestPakNames[lastVersionPakName] = true:%s", lastVersionPakName))
            break
          end
        end
      end
    end
  end
  local LiteDownloadManager = require("DFM.Business.Module.LitePackageModule.Logic.LiteDownloadManager")
  for _, localPakFile in pairs(localPakFiles) do
    if localPakFile then
      local shortPakName = localPakFile:match("[^/\\]+$")
      loginfo(string.format("[puffer]CheckAndDeleteUnnecessaryPaks shortPakName:%s", shortPakName))
      if shortPakName and newestPakSet[shortPakName] == nil then
        local bCounldDelete = true
        if lastVerionPakNames[shortPakName] ~= nil and combineMainfestPakNames[shortPakName] ~= nil then
          loginfo(string.format("[puffer] CheckAndDeleteUnnecessaryPaks not optional_pak: true, bCounldDelete = false, shortPakName:" .. tostring(shortPakName)))
          bCounldDelete = false
        end
        local bPatchAndCach = string.find(shortPakName, "patch-") or string.find(shortPakName, "cached-")
        if bPatchAndCach then
          bCounldDelete = false
          loginfo(string.format("[puffer] CheckAndDeleteUnnecessaryPaks bPatchAndCach = true, bCounldDelete = false, shortPakName:" .. tostring(shortPakName)))
        end
        loginfo(string.format("[puffer]CheckAndDeleteUnnecessaryPaks shortPakName:%s, bCounldDelete:%s", shortPakName, tostring(bCounldDelete)))
        if bCounldDelete == true then
          LiteDownloadManager:DeleteFileByPakName(shortPakName)
        end
      else
        loginfo(string.format("[puffer]CheckAndDeleteUnnecessaryPaks both in last and now version, shortPakName: %s", shortPakName))
      end
    end
  end
  loginfo(string.format("[puffer]CheckAndDeleteUnnecessaryPaks end"))
end

-- Original source @LitePackageLogic.lua, lines 213-219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LitePackageLogic][string:IsOpenMountMapLazy]
LitePackageLogic.IsOpenMountMapLazy = function()
  return false
end

-- Original source @LitePackageLogic.lua, lines 222-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LitePackageLogic][string:GetDownloadType]
LitePackageLogic.GetDownloadType = function()
  if ClientDownloadSettingIns then
    return ClientDownloadSettingIns.DownloadType
  end
end

-- Original source @LitePackageLogic.lua, lines 228-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LitePackageLogic][string:SetDownloadType]
LitePackageLogic.SetDownloadType = function(downloadType)
  if ClientDownloadSettingIns then
    ClientDownloadSettingIns.DownloadType = downloadType + 1
    ClientDownloadSettingIns:SaveDataConfig()
  end
end

-- Original source @LitePackageLogic.lua, lines 235-237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LitePackageLogic][string:DownLoadWithCheck]
LitePackageLogic.DownLoadWithCheck = function(checkStr, confirmHandle, cancelHandle)
  Module.CommonTips:ShowConfirmWindow(checkStr, confirmHandle, cancelHandle)
end

-- Original source @LitePackageLogic.lua, lines 240-254.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LitePackageLogic][string:InitPackageReddot]
LitePackageLogic.InitPackageReddot = function()
  local bVersionChanged = curVersion ~= "" and curVersion ~= lastVersion
  local LiteDownloadDataTable = Facade.TableManager:GetTable("LitePackageDownload")
  for _, pak in pairs(LiteDownloadDataTable) do
    local moduleName = pak.ModuleKey
    if LiteDownloadManager:IsHDDownloadStatus() then
      moduleName = LiteDownloadManager:GetHDRuntimeNameByModuleName(pak.ModuleKey)
    end
    local key = moduleName .. "ShowReddot"
    if Facade.ConfigManager:GetString(key, "") == "" and pak.IsShow > 0 then
      local showStr = pak.bShowReddot and "true" or "false"
      Facade.ConfigManager:SetString(key, showStr)
    end
  end
end

-- Original source @LitePackageLogic.lua, lines 256-275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.Logic.LitePackageLogic][string:CheckHasPackageReddot]
LitePackageLogic.CheckHasPackageReddot = function()
  local LiteDownloadDataTable = Facade.TableManager:GetTable("LitePackageDownload")
  for _, pak in pairs(LiteDownloadDataTable) do
    if pak.IsShow > 0 then
      local key = pak.ModuleKey
      local moduleName = ""
      if LiteDownloadManager:IsHDDownloadStatus() then
        moduleName = LiteDownloadManager:GetHDRuntimeNameByModuleName(key)
      else
        moduleName = pak.ModuleKey
      end
      key = moduleName .. "ShowReddot"
      if Facade.ConfigManager:GetString(key, "") == "true" and not LiteDownloadManager:IsDownloadedByModuleName(moduleName) then
        return true
      end
    end
  end
  return false
end

return LitePackageLogic
