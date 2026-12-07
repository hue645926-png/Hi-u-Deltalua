-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.WeGameSDKModule.WeGameSDKModule
-- Debug sources: @WeGameSDKModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WeGameSDKModule = {}

-- Original source @WeGameSDKModule.lua, lines 33-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:Ctor]
WeGameSDKModule.Ctor = function(self)
end

-- Original source @WeGameSDKModule.lua, lines 41-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:OnInitModule]
WeGameSDKModule.OnInitModule = function(self)
  self._curInstallingPacks = {}
  self._weGamePackInfosOnQuery = {}
  self._curInstallingPacks = {}
  self._mountedPacks = {}
  if PLATFORM_WINDOWS then
    self:InitExpansionPackData()
    if not IsWeGameEnabled() or VersionUtil.IsGameChannelSteam() then
    elseif self:IsSupportLitePackage() then
      self:AddExpansionPackListeners()
    end
  end
end

-- Original source @WeGameSDKModule.lua, lines 74-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:OnDestroyModule]
WeGameSDKModule.OnDestroyModule = function(self)
  self:RemoveExpansionPackListeners()
end

-- Original source @WeGameSDKModule.lua, lines 79-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:OnGameFlowChangeLeave]
WeGameSDKModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
end

-- Original source @WeGameSDKModule.lua, lines 86-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:OnGameFlowChangeEnter]
WeGameSDKModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  if not (Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) and not self._isReceivedWeGamePackData and PLATFORM_WINDOWS and IsWeGameEnabled()) or VersionUtil.IsGameChannelSteam() then
  elseif self:IsSupportLitePackage() then
    loginfo("[WeGameSDKModule] OnGameFlowChangeEnter QueryExpansionPackList")
    self:QueryExpansionPackList()
  end
end

-- Original source @WeGameSDKModule.lua, lines 121-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:OnLoadingFrontend2Game]
WeGameSDKModule.OnLoadingFrontend2Game = function(self, gameFlowType)
end

-- Original source @WeGameSDKModule.lua, lines 129-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:GetWeGameDLCResultDelegate]
WeGameSDKModule.GetWeGameDLCResultDelegate = function(self)
  if WeGameManager then
    return WeGameManager.OnWeGameDLCUniversalResult
  end
end

-- Original source @WeGameSDKModule.lua, lines 136-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:AsyncCheckAllDLCsStateReady]
WeGameSDKModule.AsyncCheckAllDLCsStateReady = function(self)
  if WeGameManager and WeGameManager.AsyncCheckAllDlcsStateReady then
    return WeGameManager:AsyncCheckAllDlcsStateReady()
  else
    logerror("[WeGameSDKModule] WeGameManager not valid")
  end
  return false
end

-- Original source @WeGameSDKModule.lua, lines 150-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:GetIsBHDDLCInstalled]
WeGameSDKModule.GetIsBHDDLCInstalled = function(self, downloadPath)
  local dlcID = VersionUtil.GetBHDDlcId()
  downloadPath = setdefault(downloadPath, "")
  if WeGameManager and WeGameManager.IsDLCInstalled then
    local isInstalled, downloadPath = WeGameManager:IsDLCInstalled(dlcID, downloadPath)
    return isInstalled, dlcID, downloadPath
  else
    logerror("[WeGameSDKModule] WeGameManager not valid")
  end
  return false, dlcID, downloadPath
end

-- Original source @WeGameSDKModule.lua, lines 166-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:GetBHDDLCInfo]
WeGameSDKModule.GetBHDDLCInfo = function(self)
  local dlcID = VersionUtil.GetBHDDlcId()
  local FWeGameDLCInfo = import("WeGameDLCInfo")
  local dlcInfo = FWeGameDLCInfo()
  if WeGameManager and WeGameManager.GetDLCInfo then
    local isDlcExist, dlcInfo = WeGameManager:GetDLCInfo(dlcID, dlcInfo)
    return isDlcExist, dlcInfo
  else
    logerror("[WeGameSDKModule] WeGameManager not valid")
  end
  return false, dlcInfo
end

-- Original source @WeGameSDKModule.lua, lines 179-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:IsBHDDlcNeedUpdate]
WeGameSDKModule.IsBHDDlcNeedUpdate = function(self)
  local dlcID = VersionUtil.GetBHDDlcId()
  if WeGameManager and WeGameManager.IsDlcNeedUpdate then
    local bNeedUpdate = WeGameManager:IsDlcNeedUpdate(dlcID)
    return bNeedUpdate
  else
    logerror("[WeGameSDKModule] WeGameManager not valid")
  end
end

-- Original source @WeGameSDKModule.lua, lines 192-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:AsyncDownloadBHDDLC]
WeGameSDKModule.AsyncDownloadBHDDLC = function(self)
  local dlcID = VersionUtil.GetBHDDlcId()
  if WeGameManager and WeGameManager.AsyncInstallDLC then
    return WeGameManager:AsyncInstallDLC(dlcID)
  else
    logerror("[WeGameSDKModule] WeGameManager not valid")
  end
  return false, dlcID
end

-- Original source @WeGameSDKModule.lua, lines 205-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:AsyncPauseInstallBHDDLC]
WeGameSDKModule.AsyncPauseInstallBHDDLC = function(self)
  local dlcID = VersionUtil.GetBHDDlcId()
  if WeGameManager and WeGameManager.AsyncPauseInstallDLC then
    return WeGameManager:AsyncPauseInstallDLC(dlcID)
  else
    logerror("[WeGameSDKModule] WeGameManager not valid")
  end
  return false, dlcID
end

-- Original source @WeGameSDKModule.lua, lines 218-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:AsyncResumeInstallBHDDLC]
WeGameSDKModule.AsyncResumeInstallBHDDLC = function(self)
  local dlcID = VersionUtil.GetBHDDlcId()
  if WeGameManager and WeGameManager.AsyncResumeInstallDLC then
    return WeGameManager:AsyncResumeInstallDLC(dlcID)
  else
    logerror("[WeGameSDKModule] WeGameManager not valid")
  end
  return false, dlcID
end

-- Original source @WeGameSDKModule.lua, lines 231-239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:AsyncUninstalBHDDLC]
WeGameSDKModule.AsyncUninstalBHDDLC = function(self)
  local dlcID = VersionUtil.GetBHDDlcId()
  if WeGameManager and WeGameManager.AsyncUninstalDLC then
    return WeGameManager:AsyncUninstalDLC(dlcID)
  else
    logerror("[WeGameSDKModule] WeGameManager not valid")
  end
  return false, dlcID
end

-- Original source @WeGameSDKModule.lua, lines 244-251.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:AsyncShowDLCManageWindow]
WeGameSDKModule.AsyncShowDLCManageWindow = function(self)
  if WeGameManager and WeGameManager.AsyncShowDLCManageWindow then
    return WeGameManager:AsyncShowDLCManageWindow()
  else
    logerror("[WeGameSDKModule] WeGameManager not valid")
  end
  return false
end

-- Original source @WeGameSDKModule.lua, lines 255-430.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:InitExpansionPackData]
WeGameSDKModule.InitExpansionPackData = function(self)
  LiteDownloadDataTable = Facade.TableManager:GetTable("LitePackageDownload", true)
  local ShowCategoryDataTable = Facade.TableManager:GetTable("LitePackageCategory")
  if not LiteDownloadDataTable then
    logerror("[WeGameSDKModule] LitePackageDownload not valid")
    return
  end
  local bIsShipping = VersionUtil.IsShipping()
  for k, v in pairs(LiteDownloadDataTable) do
    local bAdd = true
    if bIsShipping and v.MapOrModeDownload == 3 then
      bAdd = false
    end
    if bAdd then
      if v.IsShow == 1 then
        if ExpansionPackCategoryList[v.ShowCategory] == nil then
          local categoryData = ShowCategoryDataTable[v.ShowCategory]
          if categoryData then
            ExpansionPackCategoryList[v.ShowCategory] = {
              Priority = categoryData.Priority,
              ShowCategoryID = categoryData.ShowCategoryID,
              CategoryTitle = categoryData.CategoryTitle,
              Quests = {}
            }
          end
        end
        if ExpansionPackCategoryList[v.ShowCategory] and type(ExpansionPackCategoryList[v.ShowCategory].Quests) == "table" then
          table.insert(ExpansionPackCategoryList[v.ShowCategory].Quests, {
            QuestID = v.QuestID,
            Priority = v.Priority
          })
        end
      end
      if v.MapOrModeDownload == 1 or v.MapOrModeDownload == 2 then
        MapIDToModuleNameMap[v.MapOrModeParams] = v.ModuleKey
        local arr = {}
        for mapid in string.gmatch(v.MapOrModeParams, "[^,]+") do
          table.insert(arr, mapid)
        end
        for i, mapid in ipairs(arr) do
          MapIDToModuleNameMap[mapid] = v.ModuleKey
        end
      end
    end
  end
  table.sort(ExpansionPackCategoryList, function(a, b)
    if a == nil or b == nil then
      return false
    end
    return a.Priority > b.Priority
  end)
  for k, v in pairs(ExpansionPackCategoryList) do
    if ExpansionPackCategoryList[k] and type(ExpansionPackCategoryList[k].Quests) == "table" then
      table.sort(ExpansionPackCategoryList[k].Quests, function(a, b)
        return a.Priority > b.Priority
      end)
    end
  end
  loginfo("MapIDToModuleNameMap")
  LogUtil.LogTable(MapIDToModuleNameMap)
  loginfo("ExpansionPackCategoryList")
  LogUtil.LogTable(ExpansionPackCategoryList)
  loginfo("ShowCategoryDataTable")
  LogUtil.LogTable(ShowCategoryDataTable)
  self._weGamePackInfosOnQuery = {}
  self._curInstallingPacks = {}
  self._mountedPacks = {}
  if VersionUtil.IsGameChannelSteam() then
    LiteSteamDlcDataTable = Facade.TableManager:GetTable("LitePackageSteamDlc")
    loginfo("LiteSteamDlcDataTable")
    LogUtil.LogTable(LiteSteamDlcDataTable)
    for i, v in pairs(LiteSteamDlcDataTable) do
      if v.IsSteamDlc == 1 then
        loginfo("v.SteamDlc:" .. tostring(v.SteamDlc))
        loginfo("v.ShowCategory:" .. tostring(v.ShowCategory))
        loginfo("v.PostName:" .. tostring(v.PostName))
        loginfo("v.QuestName:" .. tostring(v.QuestName))
        if ExpansionSteamDlcCategoryList[v.ShowCategory] == nil then
          local categoryData = ShowCategoryDataTable[v.ShowCategory]
          if categoryData then
            ExpansionSteamDlcCategoryList[v.ShowCategory] = {
              Priority = categoryData.Priority,
              ShowCategoryID = categoryData.ShowCategoryID,
              CategoryTitle = categoryData.CategoryTitle,
              Quests = {}
            }
          end
        end
        if ExpansionSteamDlcCategoryList[v.ShowCategory] and type(ExpansionSteamDlcCategoryList[v.ShowCategory].Quests) == "table" then
          table.insert(ExpansionSteamDlcCategoryList[v.ShowCategory].Quests, {
            QuestID = v.ID,
            Priority = v.Priority
          })
        end
      end
    end
    table.sort(ExpansionSteamDlcCategoryList, function(a, b)
      if a == nil or b == nil then
        return false
      end
      return a.Priority > b.Priority
    end)
    for k, v in pairs(ExpansionSteamDlcCategoryList) do
      if ExpansionSteamDlcCategoryList[k] and type(ExpansionSteamDlcCategoryList[k].Quests) == "table" then
        table.sort(ExpansionSteamDlcCategoryList[k].Quests, function(a, b)
          return a.Priority > b.Priority
        end)
      end
    end
  end
end

-- Original source @WeGameSDKModule.lua, lines 432-434.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:GetExpansionPackTableDataList]
WeGameSDKModule.GetExpansionPackTableDataList = function(self)
  return ExpansionPackCategoryList
end

-- Original source @WeGameSDKModule.lua, lines 436-444.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:GetExpansionPackTableDataListCnt]
WeGameSDKModule.GetExpansionPackTableDataListCnt = function(self)
  local cnt = 0
  for k, v in pairs(ExpansionPackCategoryList) do
    if v then
      cnt = cnt + 1
    end
  end
  return cnt
end

-- Original source @WeGameSDKModule.lua, lines 446-448.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:GetExpansionSteamDLCTableDataList]
WeGameSDKModule.GetExpansionSteamDLCTableDataList = function(self)
  return ExpansionSteamDlcCategoryList
end

-- Original source @WeGameSDKModule.lua, lines 450-458.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:GetExpansionSteamDLCTableDataListCnt]
WeGameSDKModule.GetExpansionSteamDLCTableDataListCnt = function(self)
  local cnt = 0
  for k, v in pairs(ExpansionSteamDlcCategoryList) do
    if v then
      cnt = cnt + 1
    end
  end
  return cnt
end

-- Original source @WeGameSDKModule.lua, lines 460-462.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:GetExpansionPackTableDataByQuestID]
WeGameSDKModule.GetExpansionPackTableDataByQuestID = function(self, questID)
  return LiteDownloadDataTable[questID]
end

-- Original source @WeGameSDKModule.lua, lines 464-471.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:GetExpansionPackTableDataByPackID]
WeGameSDKModule.GetExpansionPackTableDataByPackID = function(self, packID)
  for k, v in pairs(LiteDownloadDataTable) do
    if v.ModuleKey == packID then
      return v
    end
  end
  return nil
end

-- Original source @WeGameSDKModule.lua, lines 473-478.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:GetExpansionSteamDLCTableDataByQuestID]
WeGameSDKModule.GetExpansionSteamDLCTableDataByQuestID = function(self, ID)
  if not LiteSteamDlcDataTable then
    return nil
  end
  return LiteSteamDlcDataTable[ID]
end

-- Original source @WeGameSDKModule.lua, lines 480-485.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:GetExpansionSteamDLCTableData]
WeGameSDKModule.GetExpansionSteamDLCTableData = function(self)
  if not LiteSteamDlcDataTable then
    return nil
  end
  return LiteSteamDlcDataTable
end

-- Original source @WeGameSDKModule.lua, lines 495-504.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:GetExpansionSteamDLCTableDataByDLCID]
WeGameSDKModule.GetExpansionSteamDLCTableDataByDLCID = function(self, DlcID)
  local SteamDlcAppIdKey = self:MakeCurVersionSteamDLCAppIdKey()
  for k, v in pairs(LiteSteamDlcDataTable) do
    if v[SteamDlcAppIdKey] == DlcID then
      return v
    end
  end
  return nil
end

-- Original source @WeGameSDKModule.lua, lines 506-511.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:AddExpansionPackListeners]
WeGameSDKModule.AddExpansionPackListeners = function(self)
  if self:IsCPPManagerAvaiable() then
    WeGameManager.OnWeGamePackUniversalResult:Clear()
    WeGameManager.OnWeGamePackUniversalResult:Add(CreateCPlusCallBack(self.OnWeGamePackResult, self))
  end
end

-- Original source @WeGameSDKModule.lua, lines 513-517.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:RemoveExpansionPackListeners]
WeGameSDKModule.RemoveExpansionPackListeners = function(self)
  if self:IsCPPManagerAvaiable() then
    WeGameManager.OnWeGamePackUniversalResult:Clear()
  end
end

-- Original source @WeGameSDKModule.lua, lines 519-587.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:OnWeGamePackResult]
WeGameSDKModule.OnWeGamePackResult = function(self, eventID, eventData)
  loginfo("WeGameSDKModule.OnWeGamePackResult eventID = " .. eventID)
  if eventID == UE.EWeGamePackResultType.PackQueryExpansionPackListResult then
    self._curInstallingPacks = {}
    if not self:CheckAndPopErrorCodeTips(eventData.ErrorCode) then
      self._isReceivedWeGamePackData = true
      local WeGameExpansionPackList = self:GetWeGameExpansionPackList()
      if WeGameExpansionPackList then
        for i, v in pairs(WeGameExpansionPackList.ExpansionPackList) do
          if v.InstallState == UE.EWeGamePackInstallState.PackInstallStateInstalling then
            self:AddInstallingPackCache(v.PackID)
            self:RecordInstalledExpansionPack(v.PackID)
          elseif v.InstallState == UE.EWeGamePackInstallState.PackInstallStateInstalled and not self:IsPackMounted(v.packId) then
            self:MountPakFilesByPackId(v.PackID)
          end
        end
        if #WeGameExpansionPackList.ExpansionPackList == 0 then
          Module.WeGameSDK:MountAllExpansionPaks()
        end
        self:CheckIfMarkContentCorrupt()
      end
    end
  elseif eventID == UE.EWeGamePackResultType.PackInstallExpansionPackStart then
    if not self:CheckAndPopErrorCodeTips(eventData.ErrorCode) then
      self:AddInstallingPackCache(eventData.PackID)
      self:RecordInstalledExpansionPack(eventData.PackID)
      Module.ExpansionPackCoordinator.Config.Events.evtExpansionPackStateChanged:Invoke(eventData.PackID, Module.ExpansionPackCoordinator.Config.PackState.Installing)
    end
  elseif eventID == UE.EWeGamePackResultType.PackInstallExpansionPackProgress then
    self:AddInstallingPackCache(eventData.PackID)
    Module.ExpansionPackCoordinator.Config.Events.evtExpansionPackInstallProgress:Invoke(self:_MakeLuaTypeProgressInfo(eventData))
  elseif eventID == UE.EWeGamePackResultType.PackPauseInstallExpansionPack then
    self:CleanInstallingPackCache(eventData.PackID)
    self:CleanInstalledExpansionPack(eventData.PackID)
    if not self:CheckAndPopErrorCodeTips(eventData.ErrorCode) then
      Module.ExpansionPackCoordinator.Config.Events.evtExpansionPackStateChanged:Invoke(eventData.PackID, Module.ExpansionPackCoordinator.Config.PackState.Paused)
    end
  elseif eventID == UE.EWeGamePackResultType.PackResumeInstallExpansionPack then
    self:AddInstallingPackCache(eventData.PackID)
    self:RecordInstalledExpansionPack(eventData.PackID)
    if not self:CheckAndPopErrorCodeTips(eventData.ErrorCode) then
      Module.ExpansionPackCoordinator.Config.Events.evtExpansionPackStateChanged:Invoke(eventData.PackID, Module.ExpansionPackCoordinator.Config.PackState.Installing)
    end
  elseif eventID == UE.EWeGamePackResultType.PackInstallExpansionPackResult then
    self:CleanInstallingPackCache(eventData.PackID)
    local retState
    if not self:CheckAndPopErrorCodeTips(eventData.ErrorCode, eventData.ErrorMsg) then
      retState = Module.ExpansionPackCoordinator.Config.PackState.Installed
      if not self:IsPackMounted(eventData.packId) then
        self:MountPakFilesByPackId(eventData.PackID)
        self:CheckIfMarkContentCorrupt()
      end
    elseif eventData.ErrorCode == 1048003 then
      retState = Module.ExpansionPackCoordinator.Config.PackState.NotInstalled
      self:RecordInstalledExpansionPack(eventData.PackID)
    end
    Module.ExpansionPackCoordinator.Config.Events.evtExpansionPackStateChanged:Invoke(eventData.PackID, retState)
  elseif eventID == UE.EWeGamePackResultType.PackUninstallExpansionPackResult then
    self:CleanInstallingPackCache(eventData.PackID)
    if not self:CheckAndPopErrorCodeTips(eventData.ErrorCode) then
      Module.ExpansionPackCoordinator.Config.Events.evtExpansionPackStateChanged:Invoke(eventData.PackID, Module.ExpansionPackCoordinator.Config.PackState.NotInstalled)
    end
  end
end

-- Original source @WeGameSDKModule.lua, lines 589-619.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:CheckAndPopErrorCodeTips]
WeGameSDKModule.CheckAndPopErrorCodeTips = function(self, errorCode, errorMsg)
  logerror("[WeGameSDKModule:CheckAndPopErrorCodeTips]:" .. tostring(errorCode))
  if errorCode ~= 0 then
    local ErrorMsgs = {}
    ErrorMsgs[1048001] = Module.WeGameSDK.Config.Loc.ExpansionPackIDNotFound
    ErrorMsgs[1048002] = Module.WeGameSDK.Config.Loc.ExpansionPackOperationInvalid
    ErrorMsgs[1048003] = Module.WeGameSDK.Config.Loc.ExpansionPackCancelInstall
    ErrorMsgs[2080001] = Module.WeGameSDK.Config.Loc.ExpansionPackIDNotFound
    ErrorMsgs[2080002] = Module.WeGameSDK.Config.Loc.ExpansionPackOperationInvalid
    ErrorMsgs[2080003] = Module.WeGameSDK.Config.Loc.ExpansionPackCancelInstall
    if errorCode == 1048005 or errorCode == 2080005 then
      Module.WeGameSDK:MountAllExpansionPaks()
      return true
    end
    local msg = errorMsg or ""
    if 0 < string.len(msg) and ErrorMsgs[errorCode] == nil then
      Module.CommonTips:ShowSimpleTip(StringUtil.Key2StrFormat(Module.WeGameSDK.Config.Loc.ExpansionPackErrorCodeMsg, {errCode = errorCode, errMsg = msg}))
    else
      Module.CommonTips:ShowSimpleTip(ErrorMsgs[errorCode])
    end
    return true
  end
  return false
end

-- Original source @WeGameSDKModule.lua, lines 621-628.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:AddInstallingPackCache]
WeGameSDKModule.AddInstallingPackCache = function(self, packID)
  for k, v in pairs(self._curInstallingPacks) do
    if packID == v then
      return
    end
  end
  table.insert(self._curInstallingPacks, packID)
end

-- Original source @WeGameSDKModule.lua, lines 630-636.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:CleanInstallingPackCache]
WeGameSDKModule.CleanInstallingPackCache = function(self, packID)
  for i = #self._curInstallingPacks, 1, -1 do
    if self._curInstallingPacks[i] == packID then
      table.remove(self._curInstallingPacks, i)
    end
  end
end

-- Original source @WeGameSDKModule.lua, lines 638-645.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:IsInInstallingPackCache]
WeGameSDKModule.IsInInstallingPackCache = function(self, packID)
  for k, v in pairs(self._curInstallingPacks) do
    if packID == v then
      return true
    end
  end
  return false
end

-- Original source @WeGameSDKModule.lua, lines 647-649.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:HaveInstallingQuests]
WeGameSDKModule.HaveInstallingQuests = function(self)
  return self:GetInstallingQuestsCount() > 0
end

-- Original source @WeGameSDKModule.lua, lines 651-654.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:GetInstallingQuestsCount]
WeGameSDKModule.GetInstallingQuestsCount = function(self)
  loginfo("WeGameSDKModule:GetInstallingQuestsCount: " .. #self._curInstallingPacks)
  return #self._curInstallingPacks
end

-- Original source @WeGameSDKModule.lua, lines 656-663.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:GetInstallingQuestPackIdByIdx]
WeGameSDKModule.GetInstallingQuestPackIdByIdx = function(self, index)
  loginfo("WeGameSDKModule:GetInstallingQuestPackIdByIdx: " .. index)
  LogUtil.LogTable(self._curInstallingPacks)
  if self._curInstallingPacks[index] then
    return self._curInstallingPacks[index]
  end
  return nil
end

-- Original source @WeGameSDKModule.lua, lines 665-672.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:IsCPPManagerAvaiable]
WeGameSDKModule.IsCPPManagerAvaiable = function(self)
  if WeGameManager then
    return true
  else
    logerror("[WeGameSDKModule] WeGameManager not valid")
    return false
  end
end

-- Original source @WeGameSDKModule.lua, lines 674-679.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:QueryExpansionPackList]
WeGameSDKModule.QueryExpansionPackList = function(self)
  if self:IsCPPManagerAvaiable() then
    return WeGameManager:AsyncQueryExpansionPackList()
  end
  return false
end

-- Original source @WeGameSDKModule.lua, lines 681-686.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:GetExpansionPackCount]
WeGameSDKModule.GetExpansionPackCount = function(self)
  if self:IsCPPManagerAvaiable() then
    return WeGameManager:GetExpansionPackCount()
  end
  return 0
end

-- Original source @WeGameSDKModule.lua, lines 688-696.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:GetWeGameExpansionPackInfoByIndex]
WeGameSDKModule.GetWeGameExpansionPackInfoByIndex = function(self, idx)
  local PackInfo
  if self:IsCPPManagerAvaiable() then
    PackInfo = FWeGameExpansionPackInfo()
    local ret = false
    ret, PackInfo = WeGameManager:GetExpansionPackInfo(idx, PackInfo)
  end
  return PackInfo
end

-- Original source @WeGameSDKModule.lua, lines 698-703.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:AsyncInstallExpansionPack]
WeGameSDKModule.AsyncInstallExpansionPack = function(self, PackID)
  if self:IsCPPManagerAvaiable() then
    return WeGameManager:AsyncInstallExpansionPack(PackID)
  end
  return false
end

-- Original source @WeGameSDKModule.lua, lines 705-710.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:AsyncPauseInstallExpansionPack]
WeGameSDKModule.AsyncPauseInstallExpansionPack = function(self, PackID)
  if self:IsCPPManagerAvaiable() then
    return WeGameManager:AsyncPauseInstallExpansionPack(PackID)
  end
  return false
end

-- Original source @WeGameSDKModule.lua, lines 712-717.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:AsyncResumeInstallExpansionPack]
WeGameSDKModule.AsyncResumeInstallExpansionPack = function(self, PackID)
  if self:IsCPPManagerAvaiable() then
    return WeGameManager:AsyncResumeInstallExpansionPack(PackID)
  end
  return false
end

-- Original source @WeGameSDKModule.lua, lines 719-724.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:AsyncCancelInstallExpansionPack]
WeGameSDKModule.AsyncCancelInstallExpansionPack = function(self, PackID)
  if self:IsCPPManagerAvaiable() then
    return WeGameManager:AsyncCancelInstallExpansionPack(PackID)
  end
  return false
end

-- Original source @WeGameSDKModule.lua, lines 726-731.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:AsyncRemoveExpansionPack]
WeGameSDKModule.AsyncRemoveExpansionPack = function(self, PackID)
  if self:IsCPPManagerAvaiable() then
    return WeGameManager:AsyncRemoveExpansionPack(PackID)
  end
  return false
end

-- Original source @WeGameSDKModule.lua, lines 733-745.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:GetWeGameExpansionPackInfoByPackID]
WeGameSDKModule.GetWeGameExpansionPackInfoByPackID = function(self, packID)
  if string.isempty(packID) then
    return nil
  end
  local packInfo
  if self:IsCPPManagerAvaiable() and self._weGamePackInfosOnQuery[packID] then
    packInfo = self:GetWeGameExpansionPackInfoByIndex(self._weGamePackInfosOnQuery[packID].Index)
    packInfo.PackID = packID
  end
  return packInfo
end

-- Original source @WeGameSDKModule.lua, lines 747-760.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:_MakeLuaTypePackInfo]
WeGameSDKModule.MakeLuaTypePackInfo = function(self, cppData)
  local luaData = {
    PackID = "",
    PackName = "",
    PackDes = "",
    PackInstallSize = "",
    DownloadSize = "",
    DownloadedSize = "",
    InstallState = 0,
    Index = 0
  }
  if cppData then
    luaData.PackID = cppData.PackID
    luaData.PackName = cppData.PackName
    luaData.PackDes = cppData.PackDes
    luaData.PackInstallSize = cppData.PackInstallSize
    luaData.DownloadSize = cppData.DownloadSize
    luaData.DownloadedSize = cppData.DownloadedSize
    luaData.InstallState = cppData.InstallState
    luaData.Index = cppData.Index
  end
  return luaData
end

-- Original source @WeGameSDKModule.lua, lines 762-772.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:_MakeLuaTypeProgressInfo]
WeGameSDKModule.MakeLuaTypeProgressInfo = function(self, cppData)
  local luaData = {
    PackID = "",
    Progress = 0,
    FinishedBytes = "",
    TotalBytes = "",
    Speed = 0
  }
  if cppData then
    luaData.PackID = cppData.PackID
    luaData.Progress = cppData.Progress
    luaData.FinishedBytes = cppData.FinishedBytes
    luaData.TotalBytes = cppData.TotalBytes
    luaData.Speed = cppData.Speed
  end
  return luaData
end

-- Original source @WeGameSDKModule.lua, lines 774-787.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:GetWeGameExpansionPackList]
WeGameSDKModule.GetWeGameExpansionPackList = function(self)
  if self:IsCPPManagerAvaiable() then
    local PackList = WeGameManager:GetExpansionPackList()
    for i, v in pairs(PackList.ExpansionPackList) do
      self._weGamePackInfosOnQuery[v.PackID] = self:_MakeLuaTypePackInfo(v)
    end
    loginfo("WeGameSDKModule:GetWeGameExpansionPackList")
    LogUtil.LogTable(self._weGamePackInfosOnQuery)
    return PackList
  end
  return nil
end

-- Original source @WeGameSDKModule.lua, lines 789-799.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:IsSupportLitePackage]
WeGameSDKModule.IsSupportLitePackage = function(self)
  if self:IsCPPManagerAvaiable() then
    local isSupport = WeGameManager:IsSupportLitePackage()
    if Server.LitePackServer ~= nil and Server.LitePackServer.bValid == true then
      Server.LitePackServer:SetSupportLitePackageOnPC(isSupport)
    end
    return isSupport
  end
  return false
end

-- Original source @WeGameSDKModule.lua, lines 801-803.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:IsMapInstalled]
WeGameSDKModule.IsMapInstalled = function(self, mapID)
  return false
end

-- Original source @WeGameSDKModule.lua, lines 805-814.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:GetModuleNameByMapId]
WeGameSDKModule.GetModuleNameByMapId = function(self, mapID)
  local mapIDStr = tostring(mapID)
  local moduleName = MapIDToModuleNameMap[mapIDStr]
  if not moduleName then
    logerror("[WeGameSDKModule] GetModuleNameByMapId:" .. mapID .. ", MapIDToModuleNameMap has no content.")
  end
  return moduleName
end

-- Original source @WeGameSDKModule.lua, lines 816-825.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:GetQuestNameByMapId]
WeGameSDKModule.GetQuestNameByMapId = function(self, mapID)
  local packId = self:GetModuleNameByMapId(mapID)
  if packId then
    local packData = self:GetExpansionPackTableDataByPackID(packId)
    if packData then
      return packData.QuestName
    end
  end
  return ""
end

-- Original source @WeGameSDKModule.lua, lines 827-836.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:GetQuestIdByMapId]
WeGameSDKModule.GetQuestIdByMapId = function(self, mapID)
  local packId = self:GetModuleNameByMapId(mapID)
  if packId then
    local packData = self:GetExpansionPackTableDataByPackID(packId)
    if packData then
      return packData.QuestID
    end
  end
  return 0
end

-- Original source @WeGameSDKModule.lua, lines 838-847.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:IsDownloadedByModuleName]
WeGameSDKModule.IsDownloadedByModuleName = function(self, moduleName)
  if moduleName == nil then
    return true
  end
  local packInfo = self:GetWeGameExpansionPackInfoByPackID(moduleName)
  if packInfo and string.len(packInfo.PackID) > 0 then
    return packInfo.InstallState == UE.EWeGamePackInstallState.PackInstallStateInstalled
  end
  return true
end

-- Original source @WeGameSDKModule.lua, lines 849-858.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:IsDownloadingByModuleName]
WeGameSDKModule.IsDownloadingByModuleName = function(self, moduleName)
  if self:IsInInstallingPackCache(moduleName) then
    return true
  end
  local packInfo = self:GetWeGameExpansionPackInfoByPackID(moduleName)
  if packInfo and string.len(packInfo.PackID) > 0 then
    return packInfo.InstallState == UE.EWeGamePackInstallState.PackInstallStateInstalling
  end
  return false
end

-- Original source @WeGameSDKModule.lua, lines 860-866.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:IsWaitingByModuleName]
WeGameSDKModule.IsWaitingByModuleName = function(self, moduleName)
  local packInfo = self:GetWeGameExpansionPackInfoByPackID(moduleName)
  if packInfo and string.len(packInfo.PackID) > 0 then
    return packInfo.InstallState == UE.EWeGamePackInstallState.PackInstallStateWaitForInstallation
  end
  return false
end

-- Original source @WeGameSDKModule.lua, lines 868-881.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:CancelByModuleName]
WeGameSDKModule.CancelByModuleName = function(self, moduleName)
  logerror("WeGameSDKModule.CancelByModuleName:" .. tostring(moduleName))
  local packInfo = self:GetWeGameExpansionPackInfoByPackID(moduleName)
  if packInfo then
    if packInfo.InstallState == UE.EWeGamePackInstallState.PackInstallStateWaitForInstallation or packInfo.InstallState == UE.EWeGamePackInstallState.PackInstallStateInstalling or packInfo.InstallState == UE.EWeGamePackInstallState.PackInstallStatePauseInstallation then
      return self:AsyncCancelInstallExpansionPack(moduleName)
    elseif packInfo.InstallState == UE.EWeGamePackInstallState.PackInstallStateInstalled then
      logerror("[WeGameSDKModule] packid:", moduleName, ", is already installed.")
    end
  end
  return false
end

-- Original source @WeGameSDKModule.lua, lines 883-895.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:PauseByModuleName]
WeGameSDKModule.PauseByModuleName = function(self, moduleName)
  logerror("WeGameSDKModule.PauseByModuleName:" .. tostring(moduleName))
  local packInfo = self:GetWeGameExpansionPackInfoByPackID(moduleName)
  if packInfo then
    if packInfo.InstallState == UE.EWeGamePackInstallState.PackInstallStateWaitForInstallation or packInfo.InstallState == UE.EWeGamePackInstallState.PackInstallStateInstalling then
      return self:AsyncPauseInstallExpansionPack(moduleName)
    elseif packInfo.InstallState == UE.EWeGamePackInstallState.PackInstallStateInstalled then
      logerror("[WeGameSDKModule] packid:", moduleName, ", is already installed.")
    end
  end
  return false
end

-- Original source @WeGameSDKModule.lua, lines 897-915.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:DownloadByModuleName]
WeGameSDKModule.DownloadByModuleName = function(self, moduleName)
  logerror("WeGameSDKModule.DownloadByModuleName:" .. tostring(moduleName))
  local packInfo = self:GetWeGameExpansionPackInfoByPackID(moduleName)
  if packInfo then
    if packInfo.InstallState == UE.EWeGamePackInstallState.PackInstallStateWaitForInstallation or packInfo.InstallState == UE.EWeGamePackInstallState.PackInstallStateNotInstalled or packInfo.InstallState == UE.EWeGamePackInstallState.PackInstallStateInstallationFailed then
      if self:AsyncInstallExpansionPack(moduleName) then
        self:AddInstallingPackCache(moduleName)
        return true
      end
    elseif packInfo.InstallState == UE.EWeGamePackInstallState.PackInstallStatePauseInstallation then
      return self:AsyncResumeInstallExpansionPack(moduleName)
    else
      logerror("[WeGameSDKModule] DownloadByModuleName " .. moduleName .. "State:" .. packInfo.InstallState)
    end
  end
  return false
end

-- Original source @WeGameSDKModule.lua, lines 917-980.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:MakeDownloadProgressInfoByPackInfo]
WeGameSDKModule.MakeDownloadProgressInfoByPackInfo = function(self, info)
  loginfo("WeGameSDKModule.MakeDownloadProgressInfoByPackInfo")
  LogUtil.LogTable(info)
  local downloadInfo = {}
  downloadInfo.FormatSize = "- / -MB"
  downloadInfo.NowSize = 0
  downloadInfo.TotalSize = 0
  downloadInfo.Total2Sub = 0
  downloadInfo.PercentValue = 0.0
  downloadInfo.FormatNowSize = "-MB"
  downloadInfo.FormatTotal2SubSize = "-MB"
  if self._DownloadRecords == nil then
    self._DownloadRecords = {}
  end
  if info then
    local nowSize = 0
    local totalSize = 0
    local percent = 0.0
    if info.FinishedBytes then
      nowSize = tonumber(info.FinishedBytes) or 0
      totalSize = tonumber(info.TotalBytes) or 0
      if 0 < totalSize then
        percent = info.Progress / 100.0
        if self._DownloadRecords[info.PackID] then
          nowSize = math.max(self._DownloadRecords[info.PackID].recordSize, nowSize)
          percent = math.max(self._DownloadRecords[info.PackID].recordPercent, percent)
        end
        self._DownloadRecords[info.PackID] = {recordSize = nowSize, recordPercent = percent}
      end
    elseif info.DownloadedSize then
      loginfo("info.DownloadedSize:" .. tostring(info.DownloadedSize))
      loginfo("info.DownloadSize:" .. tostring(info.DownloadSize))
      loginfo("info.PackInstallSize:" .. tostring(info.PackInstallSize))
      nowSize = tonumber(info.DownloadedSize) or 0
      loginfo("nowSize:" .. nowSize)
      totalSize = tonumber(info.PackInstallSize) or 0
      loginfo("totalSize:" .. totalSize)
      if 0 < totalSize then
        percent = math.round(nowSize / totalSize * 1000) / 10
      end
      if self._DownloadRecords[info.PackID] then
        nowSize = math.max(self._DownloadRecords[info.PackID].recordSize, nowSize)
        percent = math.max(self._DownloadRecords[info.PackID].recordPercent, percent)
      end
      self._DownloadRecords[info.PackID] = {recordSize = nowSize, recordPercent = percent}
    end
    local showStr = string.format("%.1f / %.1fMB", nowSize / MBNum, totalSize / MBNum)
    downloadInfo.FormatSize = showStr
    downloadInfo.NowSize = nowSize
    downloadInfo.TotalSize = totalSize
    downloadInfo.Total2Sub = totalSize - nowSize
    downloadInfo.PercentValue = percent
    downloadInfo.FormatNowSize = string.format("%.1fMB", nowSize / MBNum)
    downloadInfo.FormatTotal2SubSize = string.format("%.1fMB", downloadInfo.Total2Sub / MBNum)
  end
  return downloadInfo
end

-- Original source @WeGameSDKModule.lua, lines 982-984.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:GetDownloadProgressInfoByModuleName]
WeGameSDKModule.GetDownloadProgressInfoByModuleName = function(self, moduleName)
  return self:MakeDownloadProgressInfoByPackInfo(self:GetWeGameExpansionPackInfoByPackID(moduleName))
end

-- Original source @WeGameSDKModule.lua, lines 986-992.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:GetNowSizeByModuleName]
WeGameSDKModule.GetNowSizeByModuleName = function(self, moduleName)
  local packInfo = self:GetWeGameExpansionPackInfoByPackID(moduleName)
  if packInfo then
    return tonumber(packInfo.DownloadedSize)
  end
  return 0
end

-- Original source @WeGameSDKModule.lua, lines 994-1000.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:GetTotalSizeByModuleName]
WeGameSDKModule.GetTotalSizeByModuleName = function(self, moduleName)
  local packInfo = self:GetWeGameExpansionPackInfoByPackID(moduleName)
  if packInfo then
    return tonumber(packInfo.PackInstallSize)
  end
  return 0
end

-- Original source @WeGameSDKModule.lua, lines 1002-1008.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:GetRemainderSizeByModuleName]
WeGameSDKModule.GetRemainderSizeByModuleName = function(self, moduleName)
  local progressInfo = self:MakeDownloadProgressInfoByPackInfo(self:GetWeGameExpansionPackInfoByPackID(moduleName))
  if progressInfo then
    return progressInfo.Total2Sub
  end
  return 0
end

-- Original source @WeGameSDKModule.lua, lines 1010-1016.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:MakeRemainderSizeByPackInfo]
WeGameSDKModule.MakeRemainderSizeByPackInfo = function(self, packInfo)
  if packInfo then
    local progressInfo = self:MakeDownloadProgressInfoByPackInfo(packInfo)
    return progressInfo.FormatTotal2SubSize
  end
  return "-MB"
end

-- Original source @WeGameSDKModule.lua, lines 1018-1029.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:PauseAll]
WeGameSDKModule.PauseAll = function(self)
  logerror("[WeGameSDKModule:PauseAll]")
  local WeGameExpansionPackList = self:GetWeGameExpansionPackList()
  if WeGameExpansionPackList then
    for i, v in pairs(WeGameExpansionPackList.ExpansionPackList) do
      if v.InstallState == UE.EWeGamePackInstallState.PackInstallStateInstalling or v.InstallState == UE.EWeGamePackInstallState.PackInstallStateWaitForInstallation then
        self:AsyncPauseInstallExpansionPack(v.PackID)
      end
    end
  end
end

-- Original source @WeGameSDKModule.lua, lines 1031-1055.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:ScanFilesWithExtenAndFilter]
WeGameSDKModule.ScanFilesWithExtenAndFilter = function(self, folderPath, extension, filter)
  loginfo("[WeGameSDKModule:ScanFilesWithExtenAndFilter] folderPath:" .. folderPath .. " extension:" .. extension)
  if filter ~= nil then
    loginfo("[WeGameSDKModule:ScanFilesWithExtenAndFilter] filter:" .. filter)
  end
  local filterFiles = {}
  local files = {}
  files = ULuaExtension.Ext_FindFilesRecursive(files, folderPath, "*" .. extension, true, false, false)
  if 0 < #files then
    if filter and type(filter) == "string" then
      for k, v in pairs(files) do
        loginfo("[WeGameSDKModule:ScanFilesWithExtenAndFilter] found files:" .. v)
        if string.match(v, filter) then
          table.insert(filterFiles, v)
        end
      end
      loginfo("[WeGameSDKModule:ScanFilesWithExtenAndFilter] fit filterFiles num:", #filterFiles)
      return filterFiles
    else
      return files
    end
  end
  return {}
end

-- Original source @WeGameSDKModule.lua, lines 1057-1081.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:MountAllExpansionPaks]
WeGameSDKModule.MountAllExpansionPaks = function(self)
  logerror("[WeGameSDKModule:MountAllExpansionPaks]")
  if self:IsCPPManagerAvaiable() then
    WeGameManager:SetLitePackageFeature(false)
  end
  local folderPath = FPaths.ProjectDir() .. "PackContent/Paks/"
  local expansionFolderPath = UBlueprintPathsLibrary.ConvertRelativePathToFull(folderPath, "")
  loginfo("[WeGameSDKModule:MountAllExpansionPaks] expansionFolderPath:" .. expansionFolderPath)
  if not ULuaExtension.Ext_DirectoryExists(expansionFolderPath) then
    logerror("WeGameSDKModule:MountAllExpansionPaks() path:" .. expansionFolderPath .. " not exists")
    return
  end
  local foundPakFiles = self:ScanFilesWithExtenAndFilter(expansionFolderPath, ".pak", nil)
  for k, v in pairs(foundPakFiles) do
    local ret = self:_MountPak(v)
    if not ret then
      logerror("[WeGameSDKModule MountAllExpansionPaks] mount failed file:" .. v)
    end
  end
end

-- Original source @WeGameSDKModule.lua, lines 1083-1140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:MountPakFilesByPackId]
WeGameSDKModule.MountPakFilesByPackId = function(self, packID)
  logerror("[WeGameSDKModule:MountPakFilesByPackId] :" .. packID)
  local packDataInfo = self:GetExpansionPackTableDataByPackID(packID)
  if not packDataInfo then
    logerror("[WeGameSDKModule:MountPakFilesByPackId] not such package:" .. packID)
    return
  end
  local folderPath = FPaths.ProjectDir() .. "PackContent/Paks/"
  local expansionFolderPath = UBlueprintPathsLibrary.ConvertRelativePathToFull(folderPath, "")
  if not ULuaExtension.Ext_DirectoryExists(expansionFolderPath) then
    logerror("WeGameSDKModule:MountPakFilesByPackId() path:" .. expansionFolderPath .. " not exists")
    return
  end
  local chunkIDs = string.split(packDataInfo.ChunkID, ",")
  local pakFilesList = {}
  if 0 < #chunkIDs then
    for k, v in pairs(chunkIDs) do
      local curChunkPaks = self:ScanFilesWithExtenAndFilter(expansionFolderPath, ".pak", "pakchunk" .. tostring(v))
      table.append(pakFilesList, curChunkPaks)
    end
  end
  if #pakFilesList == 0 then
    logerror("[WeGameSDKModule] MountPackByPackId not files found, packID:" .. packID)
    return
  end
  local mountSucceedFiles = {}
  local mountFailedFiles = {}
  for k, v in pairs(pakFilesList) do
    if not self:IsFileMounted(v) then
      local ret = self:_MountPak(v)
      if ret then
        table.insert(mountSucceedFiles, v)
      else
        logerror("[WeGameSDKModule] mount failed file:" .. v)
        table.insert(mountFailedFiles, v)
      end
    end
  end
  if 0 < #mountFailedFiles then
  else
    table.insert(self._mountedPacks, packID)
    self:RecordInstalledExpansionPack(packID)
    if Server.LitePackServer ~= nil and Server.LitePackServer.bValid == true then
      Server.LitePackServer:AddInstalledExpansionPackQuestID(packDataInfo.QuestID)
    end
  end
end

-- Original source @WeGameSDKModule.lua, lines 1142-1149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:IsPackMounted]
WeGameSDKModule.IsPackMounted = function(self, packID)
  for k, v in pairs(self._mountedPacks) do
    if packID == v then
      return true
    end
  end
  return false
end

-- Original source @WeGameSDKModule.lua, lines 1151-1167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:IsFileMounted]
WeGameSDKModule.IsFileMounted = function(self, filePath)
  local targetFileName = self:getFilenameFromPath(filePath)
  loginfo("[WeGameSDKModule] IsFileMounted targetFileName:" .. targetFileName)
  if string.len(targetFileName) > 0 then
    local allMountedFiles = UFlibPakHelper.GetAllMountedPaks()
    for k, v in pairs(allMountedFiles) do
      local fileName = self:getFilenameFromPath(v)
      loginfo("[WeGameSDKModule] IsFileMounted fileName:" .. fileName)
      if string.len(fileName) > 0 and targetFileName == fileName then
        loginfo("[WeGameSDKModule] IsFileMounted file: " .. fileName .. " mounted for sure!")
        return true
      end
    end
  end
  return false
end

-- Original source @WeGameSDKModule.lua, lines 1170-1176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:getFilenameFromPath]
WeGameSDKModule.getFilenameFromPath = function(self, filePath)
  if filePath == nil then
    return ""
  end
  return string.match(filePath, "([^/]*)$")
end

-- Original source @WeGameSDKModule.lua, lines 1178-1197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:CheckIsMapsDownload]
WeGameSDKModule.CheckIsMapsDownload = function(self, mapList, bFromRoom)
  loginfo("WeGameSDKModule:CheckIsMapsDownload", bFromRoom)
  logtable(mapList, true)
  if self:IsSupportLitePackage() then
    for key, value in pairs(mapList or {}) do
      local moduleName = self:GetModuleNameByMapId(value)
      local isDownload = self:IsDownloadedByModuleName(moduleName)
      if isDownload then
        loginfo("WeGameSDKModule:CheckIsMapsDownload isDownload")
        return true
      end
    end
    Module.Social:ShowNotDownloadTips(mapList[1], nil, bFromRoom)
    return false
  else
    loginfo("WeGameSDKModule:CheckIsMapsDownload not support litepackage")
    return true
  end
end

-- Original source @WeGameSDKModule.lua, lines 1199-1205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:GetQuestNameByModuleName]
WeGameSDKModule.GetQuestNameByModuleName = function(self, packId)
  local packData = self:GetExpansionPackTableDataByPackID(packId)
  if packData then
    return packData.QuestName
  end
  return ""
end

-- Original source @WeGameSDKModule.lua, lines 1207-1224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:GetAllPaksSizeByPath]
WeGameSDKModule.GetAllPaksSizeByPath = function(self, folderPath)
  local pakTotalSize = 0
  local expansionFolderPath = UBlueprintPathsLibrary.ConvertRelativePathToFull(folderPath, "")
  if not ULuaExtension.Ext_DirectoryExists(expansionFolderPath) then
    logerror("[WeGameSDKModule:GetAllPaksSizeByPath] path not exist:" .. expansionFolderPath)
    return pakTotalSize
  end
  local foundPakFiles = Module.WeGameSDK:ScanFilesWithExtenAndFilter(expansionFolderPath, ".pak", nil)
  if foundPakFiles and 0 < #foundPakFiles then
    for k, v in pairs(foundPakFiles) do
      if v and v ~= "" then
        local size = UFlibPakHelper.GetExtenFileSize(v)
        pakTotalSize = pakTotalSize + size
      end
    end
  end
  return pakTotalSize
end

-- Original source @WeGameSDKModule.lua, lines 1226-1252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:GetDownloadCategary]
WeGameSDKModule.GetDownloadCategary = function(self, iItemID)
  local ret = "None"
  if iItemID == nil then
    return ret
  end
  local tItem = ItemBase:NewIns(iItemID)
  loginfo("[WeGameSDKModule:GetDownloadCategary] iItemID:" .. iItemID .. ", tItem Type:" .. tostring(tItem.itemMainType))
  if tItem.itemMainType == EItemType.WeaponSkin or tItem.itemMainType == EItemType.VehicleSkin then
    local pakSelectorTableAllDataTable = Facade.TableManager:GetTable("PakSelectorTable")
    if isinvalid(pakSelectorTableAllDataTable) then
      logerror("[WeGameSDKModule.GetDownloadCategary] PakSelectorTable is nil iItemID:" .. iItemID)
      return ret
    end
    local numberItemID = tonumber(iItemID)
    for _, itemPakInfo in pairs(pakSelectorTableAllDataTable) do
      local id = tonumber(itemPakInfo.Id)
      if id == numberItemID then
        ret = itemPakInfo.MultiModuleName
        loginfo("[WeGameSDKModule:GetDownloadCategary] iItemID:" .. iItemID .. ", modulename ret:" .. ret)
        return ret
      end
    end
    logerror("[WeGameSDKModule.GetDownloadCategary] PakSelectorTable item not found:" .. iItemID)
  end
  return ret
end

-- Original source @WeGameSDKModule.lua, lines 1254-1332.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:CheckIfAutoDownloadPacks]
WeGameSDKModule.CheckIfAutoDownloadPacks = function(self, TriggerType)
  if not LiteDownloadDataTable or not self:IsSupportLitePackage() then
    logerror("[WeGameSDKModule:CheckIfAutoDownloadPacks] LiteDownloadDataTable not valid not IsSupportLitePackage")
    return
  end
  if self:HaveInstallingQuests() then
    logerror("[WeGameSDKModule:CheckIfAutoDownloadPacks] HaveInstallingQuests !!!")
    return
  end
  if TriggerType ~= 1 and TriggerType ~= 2 then
    logerror("[WeGameSDKModule:CheckIfAutoDownloadPacks] TriggerType must be 1 or 2!!!")
  end
  loginfo("WeGameSDKModule:CheckIfAutoDownloadPacks TriggerType:" .. tostring(TriggerType))
  local ShouldAutoDownloadPacks = {}
  local bIsShipping = VersionUtil.IsShipping()
  for k, v in pairs(LiteDownloadDataTable) do
    local bAdd = true
    if bIsShipping and v.MapOrModeDownload == 3 then
      bAdd = false
    end
    if bAdd and v.IsShow == 1 and v.TriggerStyle == 2 and (TriggerType == v.AutoDownloadTrigger or v.AutoDownloadTrigger == 0) then
      local priority = TriggerType == 1 and v.Priority or v.PriorityInMP
      table.insert(ShouldAutoDownloadPacks, {
        PackID = v.ModuleKey,
        Priority = priority
      })
    end
  end
  table.sort(ShouldAutoDownloadPacks, function(a, b)
    if a == nil or b == nil then
      return false
    end
    return a.Priority > b.Priority
  end)
  loginfo("WeGameSDKModule:CheckIfAutoDownloadPacks ShouldAutoDownloadPacks")
  LogUtil.LogTable(ShouldAutoDownloadPacks)
  local diskFreeSpaceStr = "0"
  if self:IsCPPManagerAvaiable() then
    diskFreeSpaceStr = WeGameManager:GetDiskFreeSpaceStr(FPaths.ProjectDir())
    logerror("[WeGameSDKModule:CheckIfAutoDownloadPacks] diskFreeSpaceStr:" .. diskFreeSpaceStr)
  end
  local diskFreeSpaceSize = tonumber(diskFreeSpaceStr)
  diskFreeSpaceSize = math.floor(diskFreeSpaceSize / MBNum)
  for k, v in pairs(ShouldAutoDownloadPacks) do
    if v then
      local packInfo = self:GetWeGameExpansionPackInfoByPackID(v.PackID)
      if packInfo and 0 < string.len(packInfo.PackID) and packInfo.InstallState ~= UE.EWeGamePackInstallState.PackInstallStateInstalled and packInfo.InstallState ~= UE.EWeGamePackInstallState.PackInstallStateInstalling and not self:IsPreviouslyInstalledPack(packInfo.PackID) then
        local progressInfo = self:MakeDownloadProgressInfoByPackInfo(packInfo)
        local remainderSize = 0
        if progressInfo then
          remainderSize = progressInfo.Total2Sub
        end
        remainderSize = math.floor(remainderSize / MBNum) + 10
        logerror("[WeGameSDKModule:CheckIfAutoDownloadPacks] pack" .. v.PackID .. " remainderSize:" .. tostring(remainderSize) .. " diskFreeSpaceSize:" .. tostring(diskFreeSpaceSize))
        if diskFreeSpaceSize > remainderSize then
          LogAnalysisTool.DoSendLiteDownloadEventPC(v.PackID, 3, 0)
          self:DownloadByModuleName(v.PackID)
          logerror("[WeGameSDKModule:CheckIfAutoDownloadPacks] start to download pack:" .. v.PackID)
          break
        end
      end
    end
  end
end

-- Original source @WeGameSDKModule.lua, lines 1334-1353.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:RecordInstalledExpansionPack]
WeGameSDKModule.RecordInstalledExpansionPack = function(self, PackId)
  if string.isempty(PackId) then
    return
  end
  local oldRecords = Facade.ConfigManager:GetString("PreviouslyInstalledPacks", "")
  logerror("[WeGameSDKModule:RecordInstalledExpansionPack] oldRecords:" .. tostring(oldRecords))
  local newRecords = oldRecords
  if not string.isempty(oldRecords) then
    if not string.find(oldRecords, PackId) then
      newRecords = oldRecords .. "," .. PackId
    end
  else
    newRecords = PackId
  end
  if newRecords ~= oldRecords then
    Facade.ConfigManager:SetString("PreviouslyInstalledPacks", newRecords)
    logerror("[WeGameSDKModule:RecordInstalledExpansionPack] newRecords:" .. tostring(newRecords))
  end
end

-- Original source @WeGameSDKModule.lua, lines 1355-1369.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:CleanInstalledExpansionPack]
WeGameSDKModule.CleanInstalledExpansionPack = function(self, PackId)
  if string.isempty(PackId) then
    return
  end
  local oldRecords = Facade.ConfigManager:GetString("PreviouslyInstalledPacks", "")
  if not string.isempty(oldRecords) and string.find(oldRecords, PackId) then
    local newRecords = string.gsub(oldRecords, PackId .. ",", "")
    newRecords = string.gsub(newRecords, "," .. PackId, "")
    newRecords = string.gsub(newRecords, PackId, "")
    Facade.ConfigManager:SetString("PreviouslyInstalledPacks", newRecords)
    logerror("[WeGameSDKModule:CleanInstalledExpansionPack] newRecords:" .. tostring(newRecords) .. " PackId:" .. PackId)
  end
end

-- Original source @WeGameSDKModule.lua, lines 1371-1380.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:IsPreviouslyInstalledPack]
WeGameSDKModule.IsPreviouslyInstalledPack = function(self, PackId)
  if string.isempty(PackId) then
    return false
  end
  local records = Facade.ConfigManager:GetString("PreviouslyInstalledPacks", "")
  if not string.isempty(records) and string.find(records, PackId) then
    return true
  end
  return false
end

-- Original source @WeGameSDKModule.lua, lines 1382-1400.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:ConvertModuleNameToSteamDLCID]
WeGameSDKModule.ConvertModuleNameToSteamDLCID = function(self, ModuleName)
  local packData = self:GetExpansionPackTableDataByPackID(ModuleName)
  local DLCID = ModuleName
  if packData and VersionUtil.IsGameChannelSteam() then
    local dlcData = self:GetSteamDLCDataByKey(packData.SteamDlc)
    if dlcData and dlcData.IsSteamDlc == 1 then
      local SteamDlcAppIdKey = self:MakeCurVersionSteamDLCAppIdKey()
      loginfo("[WeGameSDKModule.ConvertModuleNameToSteamDLCID] SteamAppIdKey:" .. SteamDlcAppIdKey)
      DLCID = dlcData[SteamDlcAppIdKey] or ""
      loginfo("[WeGameSDKModule.ConvertModuleNameToSteamDLCID] " .. "ModuleName:" .. tostring(ModuleName) .. " DLCID:" .. tostring(DLCID))
      return DLCID
    end
  end
  logerror("[WeGameSDKModule.ConvertModuleNameToSteamDLCID] ModuleName:" .. tostring(ModuleName))
  return DLCID
end

-- Original source @WeGameSDKModule.lua, lines 1402-1425.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:MakeCurVersionSteamDLCAppIdKey]
WeGameSDKModule.MakeCurVersionSteamDLCAppIdKey = function(self)
  if self._CurVersionSteamDLCAppIdKey then
    return self._CurVersionSteamDLCAppIdKey
  end
  local isPreRelease = false
  local commandline = string.lower(KismetSystemLibrary.GetCommandLine())
  if string.find(commandline, "-prerelease") then
    isPreRelease = true
  end
  local keyPrefix = "CN"
  local keyMiddle = "Test"
  local keyEndfix = "AppID"
  if IsBuildRegionGlobal() then
    keyPrefix = "Global"
  end
  if VersionUtil.IsRelease() then
    keyMiddle = "Release"
    if Module.DFOnlineService:IsBetaBranch() then
      keyMiddle = "Pre"
    end
  end
  self._CurVersionSteamDLCAppIdKey = keyPrefix .. keyMiddle .. keyEndfix
  return self._CurVersionSteamDLCAppIdKey
end

-- Original source @WeGameSDKModule.lua, lines 1428-1439.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:GetSteamDLCDataByKey]
WeGameSDKModule.GetSteamDLCDataByKey = function(self, steamDlcKey)
  if string.isempty(steamDlcKey) or not LiteSteamDlcDataTable then
    logerror("[WeGameSDKModule.GetSteamDLCDataByKey] string.isempty(steamDlcKey) or not LiteSteamDlcDataTable")
    return nil
  end
  for _, dlcInfo in pairs(LiteSteamDlcDataTable) do
    if dlcInfo.SteamDlc == steamDlcKey then
      return dlcInfo
    end
  end
  return nil
end

-- Original source @WeGameSDKModule.lua, lines 1441-1453.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:GetSteamDLCIdByID]
WeGameSDKModule.GetSteamDLCIdByID = function(self, ID)
  if string.isempty(ID) or not LiteSteamDlcDataTable then
    logerror("[WeGameSDKModule.GetSteamDLCIdByID] string.isempty(ID) or not LiteSteamDlcDataTable")
    return nil
  end
  local SteamDlcAppIdKey = self:MakeCurVersionSteamDLCAppIdKey()
  for _, dlcInfo in pairs(LiteSteamDlcDataTable) do
    if dlcInfo.ID == ID then
      return dlcInfo[SteamDlcAppIdKey]
    end
  end
  return nil
end

-- Original source @WeGameSDKModule.lua, lines 1455-1481.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:ConvertSteamDLCIDToModuleNames]
WeGameSDKModule.ConvertSteamDLCIDToModuleNames = function(self, DlcID)
  if string.isempty(DlcID) or not LiteSteamDlcDataTable then
    logerror("[WeGameSDKModule.ConvertSteamDLCIDToModuleNames] string.isempty(DlcID) or not LiteSteamDlcDataTable")
    return {}
  end
  local SteamDlcAppIdKey = self:MakeCurVersionSteamDLCAppIdKey()
  local SteamDlc
  for _, dlcInfo in pairs(LiteSteamDlcDataTable) do
    if dlcInfo[SteamDlcAppIdKey] == DlcID then
      SteamDlc = dlcInfo.SteamDlc
      break
    end
  end
  if not SteamDlc then
    return {}
  end
  local ModuleNames = {}
  for k, v in pairs(LiteDownloadDataTable) do
    if v.IsShow == 1 and v.SteamDlc == SteamDlc then
      table.insert(ModuleNames, v.ModuleKey)
    end
  end
  if #ModuleNames == 0 then
    logerror("[WeGameSDKModule.ConvertSteamDLCIDToModuleNames] DlcID not found:" .. DlcID)
  end
  return ModuleNames
end

-- Original source @WeGameSDKModule.lua, lines 1483-1498.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:GetAllSteamExpansionDLCIDs]
WeGameSDKModule.GetAllSteamExpansionDLCIDs = function(self)
  if not LiteSteamDlcDataTable then
    logerror("[WeGameSDKModule.GetAllSteamExpansionDlcIDs] not LiteSteamDlcDataTable")
    return {}
  end
  local SteamDlcIDs = {}
  local SteamDlcAppIdKey = self:MakeCurVersionSteamDLCAppIdKey()
  for _, dlcInfo in pairs(LiteSteamDlcDataTable) do
    if dlcInfo.IsSteamDlc == 1 then
      table.insert(SteamDlcIDs, dlcInfo[SteamDlcAppIdKey])
    end
  end
  return SteamDlcIDs
end

-- Original source @WeGameSDKModule.lua, lines 1500-1512.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:IsExpansionDLC]
WeGameSDKModule.IsExpansionDLC = function(self, DlcID)
  if not LiteSteamDlcDataTable then
    logerror("[WeGameSDKModule.IsExpansionDLC] not LiteSteamDlcDataTable")
    return false
  end
  local SteamDlcAppIdKey = self:MakeCurVersionSteamDLCAppIdKey()
  for _, dlcInfo in pairs(LiteSteamDlcDataTable) do
    if dlcInfo.IsSteamDlc == 1 and dlcInfo[SteamDlcAppIdKey] == DlcID then
      return true
    end
  end
  return false
end

-- Original source @WeGameSDKModule.lua, lines 1514-1530.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:_MountPak]
WeGameSDKModule.MountPak = function(self, PakPath)
  local rootPath = UBlueprintPathsLibrary.RootDir()
  local relativePakPath = ""
  local pathRet, relativePakPath = UBlueprintPathsLibrary.MakePathRelativeTo(PakPath, rootPath, relativePakPath)
  loginfo("WeGameSDKModule:_MountPak relativePakPath:" .. relativePakPath)
  if self._CorruptFiles == nil then
    self._CorruptFiles = {}
  end
  local ret = UFlibPakHelper.MountPak(PakPath, 5, "")
  if not ret then
    logerror("WeGameSDKModule:_MountPak bad file:" .. relativePakPath)
    table.insert(self._CorruptFiles, relativePakPath)
  end
  return ret
end

-- Original source @WeGameSDKModule.lua, lines 1536-1565.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.WeGameSDKModule][string:CheckIfMarkContentCorrupt]
WeGameSDKModule.CheckIfMarkContentCorrupt = function(self)
  if self:IsCPPManagerAvaiable() and self._CorruptFiles ~= nil and #self._CorruptFiles > 0 and WeGameManager:RepairDamagedGameFiles(self._CorruptFiles) then
    logerror("WeGameSDKModule:CheckIfMarkContentCorrupt CorruptFile num:" .. tostring(#self._CorruptFiles))
    self._CorruptFiles = nil
    self._CorruptFiles = {}
  end
end

return WeGameSDKModule
