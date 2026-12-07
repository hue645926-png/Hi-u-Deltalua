-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule
-- Debug sources: @DFOnlineServiceModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DFOnlineServiceModule = {}

-- Original source @DFOnlineServiceModule.lua, lines 21-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:Ctor]
DFOnlineServiceModule.Ctor = function(self)
end

-- Original source @DFOnlineServiceModule.lua, lines 29-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:OnInitModule]
DFOnlineServiceModule.OnInitModule = function(self)
  if PLATFORM_WINDOWS and VersionUtil.IsGameChannelSteam() and SteamService ~= nil then
    self:InitSteamAchievements()
    if self:IsSupportLitePackage() then
      self:AddSteamExpansionDLCListeners()
      self:MountMainPakFilesInPackContent()
      self:MountAllExpansionDLCPaks()
    end
  end
end

-- Original source @DFOnlineServiceModule.lua, lines 56-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:OnDestroyModule]
DFOnlineServiceModule.OnDestroyModule = function(self)
  self:RemoveSteamExpansionDlcListeners()
  self:RemoveAllLuaEvent()
end

-- Original source @DFOnlineServiceModule.lua, lines 63-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:OnGameFlowChangeLeave]
DFOnlineServiceModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
end

-- Original source @DFOnlineServiceModule.lua, lines 70-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:OnGameFlowChangeEnter]
DFOnlineServiceModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  loginfo("DFOnlineServiceModule:OnGameFlowChangeEnter 1")
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) and gameFlowType == EGameFlowStageType.ModeHall and self.DFServerRecordsOfSteamAchi == nil then
    loginfo("DFOnlineServiceModule:OnGameFlowChangeEnter 2")
    self:QuerySteamProgressOnLogin()
    self:ReportSteamExpansionPackTest()
  end
end

-- Original source @DFOnlineServiceModule.lua, lines 90-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:OnLoadingLogin2Frontend]
DFOnlineServiceModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
end

-- Original source @DFOnlineServiceModule.lua, lines 102-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:InitSteamAchievements]
DFOnlineServiceModule.InitSteamAchievements = function(self)
  if PLATFORM_WINDOWS and VersionUtil.IsGameChannelSteam() and SteamService ~= nil then
    loginfo("DFOnlineServiceModule:InitSteamAchievements 2")
    self.SteamAchiTableData = nil
    self.SteamAchiTableData = Facade.TableManager:GetTable("SteamAchievement")
    Facade.ProtoManager:AddNtfListener("CSAchieveUpdateSteamProgressNtf", self.OnCSAchieveUpdateSteamProgressNtf, self)
  end
end

-- Original source @DFOnlineServiceModule.lua, lines 115-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:QuerySteamProgressOnLogin]
DFOnlineServiceModule.QuerySteamProgressOnLogin = function(self)
  loginfo("DFOnlineServiceModule:QuerySteamProgressOnLogin 1")
  if PLATFORM_WINDOWS and VersionUtil.IsGameChannelSteam() and SteamService ~= nil then
    self.DFServerRecordsOfSteamAchi = nil
    self.DFServerRecordsOfSteamAchi = {}
    SteamService:CleanAchievement()
    
    local function OnCSAchieveQuerySteamProgressRes(res)
      if res.result == 0 then
        loginfo(string.format("OnCSAchieveQuerySteamProgressRes items num:%d ", #res.items))
        for i = 1, #res.items do
          if self.SteamAchiTableData[res.items[i].id] then
            local info = {}
            info.AchievementNameID = res.items[i].id
            info.AchievementName = tostring(self.SteamAchiTableData[res.items[i].id].AchievementName)
            info.AchievementDes = tostring(self.SteamAchiTableData[res.items[i].id].AchievementDesc)
            info.IsAchieved = res.items[i].value >= res.items[i].max
            info.StatAPIName = self.SteamAchiTableData[res.items[i].id].Statapiname
            info.CurInt = res.items[i].value
            info.MaxInt = res.items[i].max
            info.IsLegal = true
            self.DFServerRecordsOfSteamAchi[info.AchievementNameID] = info
            SteamService:AddAchievement(info.AchievementNameID, info.AchievementName, info.AchievementDes, info.IsAchieved, info.StatAPIName, info.MaxInt, info.CurInt)
            loginfo("info.AchievementNameID: " .. info.AchievementNameID)
            loginfo("info.AchievementName:" .. info.AchievementName)
            loginfo("info.StatAPIName:" .. info.StatAPIName)
            loginfo("info.CurInt:" .. info.CurInt)
            loginfo("info.MaxInt:" .. info.MaxInt)
            if res.items[i].max ~= self.SteamAchiTableData[res.items[i].id].Maxvalue then
              logerror(string.format("achievement id:%d table max:%d server max:%d", res.items[i].id, self.SteamAchiTableData[res.items[i].id].Maxvalue, res.items[i].max))
            end
          end
        end
        SteamService:SyncAllAchievements()
      end
    end
    
    local req = pb.CSAchieveQuerySteamProgressReq:New()
    req:Request(OnCSAchieveQuerySteamProgressRes)
  end
end

-- Original source @DFOnlineServiceModule.lua, lines 165-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:OnCSAchieveUpdateSteamProgressNtf]
DFOnlineServiceModule.OnCSAchieveUpdateSteamProgressNtf = function(self, res)
  loginfo("DFOnlineServiceModule:OnCSAchieveUpdateSteamProgressNtf 1")
  if PLATFORM_WINDOWS and VersionUtil.IsGameChannelSteam() and SteamService ~= nil then
    if self.DFServerRecordsOfSteamAchi == nil then
      self.DFServerRecordsOfSteamAchi = {}
    end
    for i = 1, #res.items do
      if self.SteamAchiTableData[res.items[i].id] then
        local info = {}
        info.AchievementNameID = res.items[i].id
        info.AchievementName = tostring(self.SteamAchiTableData[res.items[i].id].AchievementName)
        info.AchievementDes = tostring(self.SteamAchiTableData[res.items[i].id].AchievementDesc)
        info.IsAchieved = res.items[i].value == res.items[i].max
        info.StatAPIName = self.SteamAchiTableData[res.items[i].id].Statapiname
        info.CurInt = res.items[i].value
        info.MaxInt = res.items[i].max
        info.IsLegal = true
        self.DFServerRecordsOfSteamAchi[info.AchievementNameID] = info
        loginfo("info.AchievementNameID: " .. info.AchievementNameID)
        loginfo("info.AchievementName:" .. info.AchievementName)
        loginfo("info.StatAPIName:" .. info.StatAPIName)
        loginfo("info.CurInt:" .. info.CurInt)
        loginfo("info.MaxInt:" .. info.MaxInt)
        if res.items[i].max ~= self.SteamAchiTableData[res.items[i].id].Maxvalue then
          logerror(string.format("achievement id:%d table max:%d server max:%d", res.items[i].id, self.SteamAchiTableData[res.items[i].id].Maxvalue, res.items[i].max))
        end
      end
    end
    SteamService:CleanAchievement()
    for i, v in pairs(self.DFServerRecordsOfSteamAchi) do
      SteamService:AddAchievement(v.AchievementNameID, v.AchievementName, v.AchievementDes, v.IsAchieved, v.StatAPIName, v.MaxInt, v.CurInt)
    end
    SteamService:SyncAllAchievements()
  end
end

-- Original source @DFOnlineServiceModule.lua, lines 205-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:GetSteamDLCInstallDelegate]
DFOnlineServiceModule.GetSteamDLCInstallDelegate = function(self)
  if PLATFORM_WINDOWS and VersionUtil.IsGameChannelSteam() and SteamService ~= nil then
    return SteamService.OnDlcInstalled
  end
  return nil
end

-- Original source @DFOnlineServiceModule.lua, lines 214-232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:AddSteamExpansionDLCListeners]
DFOnlineServiceModule.AddSteamExpansionDLCListeners = function(self)
  if self:IsSteamServiceAvaiable() then
    if self._SteamDLCInstalledHandle then
      SteamService.OnDlcInstalled:Remove(self._SteamDLCInstalledHandle)
      self._SteamDLCInstalledHandle = nil
    end
    if self._ExpansionDlctickHandle then
      self._ExpansionDlctickHandle:Release()
      self._ExpansionDlctickHandle = nil
    end
    self._SteamDLCInstalledHandle = SteamService.OnDlcInstalled:Add(CreateCPlusCallBack(self.OnSteamExpansionDLCInstalledResult, self))
    self._ExpansionDlctickHandle = Timer:NewIns(1, 0)
    self._ExpansionDlctickHandle:AddListener(self.CheckExpansionDlcStateTick, self)
    self._ExpansionDlctickHandle:Start()
  end
end

-- Original source @DFOnlineServiceModule.lua, lines 234-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:RemoveSteamExpansionDlcListeners]
DFOnlineServiceModule.RemoveSteamExpansionDlcListeners = function(self)
  if self:IsSteamServiceAvaiable() then
    if self._SteamDLCInstalledHandle then
      SteamService.OnDlcInstalled:Remove(self._SteamDLCInstalledHandle)
      self._SteamDLCInstalledHandle = nil
    end
    if self._ExpansionDlctickHandle then
      self._ExpansionDlctickHandle:Release()
      self._ExpansionDlctickHandle = nil
    end
  end
end

-- Original source @DFOnlineServiceModule.lua, lines 247-284.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:CheckExpansionDlcStateTick]
DFOnlineServiceModule.CheckExpansionDlcStateTick = function(self)
  if self._expansionDlcStates == nil then
    self._expansionDlcStates = {}
  end
  if Facade.ModuleManager:IsModuleValid("WeGameSDK") then
    local DlcIDs = Module.WeGameSDK:GetAllSteamExpansionDLCIDs()
    for _, DlcID in pairs(DlcIDs) do
      if self:IsSteamServiceAvaiable() then
        local curDlcPreState = self._expansionDlcStates[DlcID]
        if not SteamService:IsDLCInstalled(DlcID) then
          local IsDownloading, Progress, Downloaded, Total
          IsDownloading, Progress, Downloaded, Total = SteamService:GetDlcDownloadProgress(DlcID, Progress, Downloaded, Total)
          loginfo("DFOnlineServiceModule:CheckExpansionDlcStateTick:DlcID:" .. DlcID .. ",IsDownloading:" .. tostring(IsDownloading) .. ",Progress:" .. Progress)
          if IsDownloading then
            self._expansionDlcStates[DlcID] = Module.ExpansionPackCoordinator.Config.PackState.Installing
            local luaData = {
              PackID = DlcID,
              DlcID = DlcID,
              Progress = Progress,
              FinishedBytes = Downloaded,
              TotalBytes = Total,
              Speed = 0
            }
            Module.ExpansionPackCoordinator.Config.Events.evtExpansionSteamDlcInstallProgress:Invoke(luaData)
          elseif curDlcPreState == Module.ExpansionPackCoordinator.Config.PackState.InitiatingInstall then
          else
            self._expansionDlcStates[DlcID] = Module.ExpansionPackCoordinator.Config.PackState.NotInstalled
          end
        else
          self._expansionDlcStates[DlcID] = Module.ExpansionPackCoordinator.Config.PackState.Installed
        end
        if curDlcPreState and curDlcPreState ~= self._expansionDlcStates[DlcID] and self._expansionDlcStates[DlcID] ~= Module.ExpansionPackCoordinator.Config.PackState.Installed then
          self:NotifyExpansionSteamDlcStateChange(DlcID, self._expansionDlcStates[DlcID])
        end
      end
    end
  end
end

-- Original source @DFOnlineServiceModule.lua, lines 286-294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:NotifyExpansionSteamDlcStateChange]
DFOnlineServiceModule.NotifyExpansionSteamDlcStateChange = function(self, DlcID, NewState)
  Module.ExpansionPackCoordinator.Config.Events.evtExpansionSteamDlcStateChanged:Invoke(DlcID, NewState)
  local ModuleNames = Module.WeGameSDK:ConvertSteamDLCIDToModuleNames(DlcID)
  if 0 < #ModuleNames then
    for i, v in pairs(ModuleNames) do
      Module.ExpansionPackCoordinator.Config.Events.evtExpansionPackStateChanged:Invoke(v, NewState)
    end
  end
end

-- Original source @DFOnlineServiceModule.lua, lines 296-298.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:HaveInstallingQuests]
DFOnlineServiceModule.HaveInstallingQuests = function(self)
  return self:GetInstallingQuestsCount() > 0
end

-- Original source @DFOnlineServiceModule.lua, lines 300-312.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:GetInstallingQuestsCount]
DFOnlineServiceModule.GetInstallingQuestsCount = function(self)
  if not self._expansionDlcStates then
    return 0
  end
  local cnt = 0
  for dlcId, state in pairs(self._expansionDlcStates) do
    if state == Module.ExpansionPackCoordinator.Config.PackState.Installing then
      cnt = cnt + 1
    end
  end
  loginfo("DFOnlineServiceModule:GetInstallingQuestsCount: " .. cnt)
  return cnt
end

-- Original source @DFOnlineServiceModule.lua, lines 314-329.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:GetInstallingQuestPackIdByIdx]
DFOnlineServiceModule.GetInstallingQuestPackIdByIdx = function(self, index)
  loginfo("DFOnlineServiceModule:GetInstallingQuestPackIdByIdx: " .. index)
  if not self._expansionDlcStates then
    return 0
  end
  local idx = 0
  for dlcId, state in pairs(self._expansionDlcStates) do
    if state == Module.ExpansionPackCoordinator.Config.PackState.Installing then
      idx = idx + 1
      if idx == index then
        return dlcId
      end
    end
  end
  return nil
end

-- Original source @DFOnlineServiceModule.lua, lines 331-341.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:OnSteamExpansionDLCInstalledResult]
DFOnlineServiceModule.OnSteamExpansionDLCInstalledResult = function(self, DlcID)
  if Facade.ModuleManager:IsModuleValid("WeGameSDK") then
    if self:MountExpansionDLCPakFilesByDLCID(DlcID) then
      self:CheckExpansionDlcStateTick()
      self:NotifyExpansionSteamDlcStateChange(DlcID, Module.ExpansionPackCoordinator.Config.PackState.Installed)
    else
      self:CheckIfMarkContentCorrupt()
    end
  end
end

-- Original source @DFOnlineServiceModule.lua, lines 343-357.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:GetIsBHDDLCInstalled]
DFOnlineServiceModule.GetIsBHDDLCInstalled = function(self)
  local isInstalled = false
  if PLATFORM_WINDOWS and VersionUtil.IsGameChannelSteam() and SteamService ~= nil then
    loginfo("VersionUtil.GetBHDDlcId()" .. VersionUtil.GetBHDDlcId())
    isInstalled = SteamService:IsDLCInstalled(VersionUtil.GetBHDDlcId())
    if isInstalled then
      loginfo("DFOnlineServiceModule GetIsBHDDLCInstalled true")
    else
      loginfo("DFOnlineServiceModule GetIsBHDDLCInstalled false")
    end
  end
  return isInstalled
end

-- Original source @DFOnlineServiceModule.lua, lines 359-376.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:GetBHDDlcInstallDir]
DFOnlineServiceModule.GetBHDDlcInstallDir = function(self)
  local DlcPath = ""
  if PLATFORM_WINDOWS and VersionUtil.IsGameChannelSteam() and SteamService ~= nil then
    local UAppSetting = import("AppSetting")
    local AppSetting = UAppSetting.Get()
    local appID = AppSetting.SteamAppId
    local theTrueOne = "2918370"
    local AppInstallDir = SteamService:GetAppInstallDir(appID)
    if VersionUtil.GetBHDDlcId() == theTrueOne then
      DlcPath = AppInstallDir .. "/DLC/BlackHawkDown"
    else
      DlcPath = AppInstallDir .. "/DLC/BlackHawkDown" .. VersionUtil.GetBHDDlcId()
    end
  end
  return DlcPath
end

-- Original source @DFOnlineServiceModule.lua, lines 378-385.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:AsyncDownloadBHDDLC]
DFOnlineServiceModule.AsyncDownloadBHDDLC = function(self)
  if PLATFORM_WINDOWS and VersionUtil.IsGameChannelSteam() and SteamService ~= nil then
    loginfo("DFOnlineServiceModule:AsyncDownloadDLC 2")
    SteamService:InstallDLC(VersionUtil.GetBHDDlcId())
  end
end

-- Original source @DFOnlineServiceModule.lua, lines 387-395.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:AsyncGetBHDDlcDownloadProgress]
DFOnlineServiceModule.AsyncGetBHDDlcDownloadProgress = function(self)
  if PLATFORM_WINDOWS and VersionUtil.IsGameChannelSteam() and SteamService ~= nil then
    local IsDownloading, Progress, Downloaded, Total
    IsDownloading, Progress, Downloaded, Total = SteamService:GetDlcDownloadProgress(VersionUtil.GetBHDDlcId(), Progress, Downloaded, Total)
    return IsDownloading, Progress, Downloaded, Total
  end
end

-- Original source @DFOnlineServiceModule.lua, lines 397-403.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:AsyncUninstallBHDDLC]
DFOnlineServiceModule.AsyncUninstallBHDDLC = function(self)
  if PLATFORM_WINDOWS and VersionUtil.IsGameChannelSteam() and SteamService ~= nil then
    SteamService:UninstallDLC(VersionUtil.GetBHDDlcId())
  end
end

-- Original source @DFOnlineServiceModule.lua, lines 405-411.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:AsyncShowDLCManageWindow]
DFOnlineServiceModule.AsyncShowDLCManageWindow = function(self)
  if PLATFORM_WINDOWS and VersionUtil.IsGameChannelSteam() and SteamService ~= nil then
    SteamService:ActivateGameOverLay(UE.EOverlayType.ToWebPage, "https://store.steampowered.com/app/2918370/Delta_Force__Black_Hawk_Down/")
  end
end

-- Original source @DFOnlineServiceModule.lua, lines 413-431.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:GetSubscribedDlcList]
DFOnlineServiceModule.GetSubscribedDlcList = function(self)
  local DlcList = {}
  if PLATFORM_WINDOWS and VersionUtil.IsGameChannelSteam() and SteamService ~= nil then
    local DLCCount = SteamService:GetDLCCount()
    if 0 < DLCCount then
      local Ret, AppID, IsAvailable, DLCName
      for i = 0, DLCCount - 1 do
        Ret, AppID, IsAvailable, DLCName = SteamService:GetDLCDataByIndex(i, AppID, IsAvailable, DLCName)
        local IsSubscribed = SteamService:IsSubscribedApp(AppID)
        if IsSubscribed then
          table.insert(DlcList, AppID)
        end
      end
    end
  end
  return DlcList
end

-- Original source @DFOnlineServiceModule.lua, lines 433-441.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:GetSteamID]
DFOnlineServiceModule.GetSteamID = function(self)
  if PLATFORM_WINDOWS and VersionUtil.IsGameChannelSteam() and SteamService ~= nil then
    local SteamIDStr = SteamService:GetSteamID()
    return ULuautils.GetUInt64StrToInt64(SteamIDStr)
  end
  return 0
end

-- Original source @DFOnlineServiceModule.lua, lines 444-455.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:IsSupportLitePackage]
DFOnlineServiceModule.IsSupportLitePackage = function(self)
  local isSupport = false
  if PLATFORM_WINDOWS then
    if VersionUtil.IsGameChannelSteam() and SteamService then
      isSupport = SteamService:IsSupportLitePackage()
    end
    if Server.LitePackServer ~= nil and Server.LitePackServer.bValid == true then
      Server.LitePackServer:SetSupportLitePackageOnPC(isSupport)
    end
  end
  return isSupport
end

-- Original source @DFOnlineServiceModule.lua, lines 457-464.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:IsSteamServiceAvaiable]
DFOnlineServiceModule.IsSteamServiceAvaiable = function(self)
  if VersionUtil.IsGameChannelSteam() and SteamService then
    return true
  else
    logerror("[DFOnlineServiceModule] SteamService not valid")
    return false
  end
end

-- Original source @DFOnlineServiceModule.lua, lines 466-469.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:IsMapInstalled]
DFOnlineServiceModule.IsMapInstalled = function(self, MapID)
  return false
end

-- Original source @DFOnlineServiceModule.lua, lines 471-473.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:GetModuleNameByMapId]
DFOnlineServiceModule.GetModuleNameByMapId = function(self, mapID)
  return nil
end

-- Original source @DFOnlineServiceModule.lua, lines 475-482.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:IsExpansionDLCDownloadedByDLCID]
DFOnlineServiceModule.IsExpansionDLCDownloadedByDLCID = function(self, DlcID)
  if Facade.ModuleManager:IsModuleValid("WeGameSDK") and Module.WeGameSDK:IsExpansionDLC(DlcID) then
    return self:IsDownloadedByDLCID(DlcID)
  end
  return true
end

-- Original source @DFOnlineServiceModule.lua, lines 484-495.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:IsDownloadedByDLCID]
DFOnlineServiceModule.IsDownloadedByDLCID = function(self, DlcID)
  if string.isempty(DlcID) then
    return true
  end
  if self:IsSteamServiceAvaiable() and not SteamService:IsDLCInstalled(DlcID) then
    return false
  end
  return true
end

-- Original source @DFOnlineServiceModule.lua, lines 497-510.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:IsDownloadingByDLCID]
DFOnlineServiceModule.IsDownloadingByDLCID = function(self, DlcID)
  if string.isempty(DlcID) then
    return false
  end
  if self:IsSteamServiceAvaiable() and not SteamService:IsDLCInstalled(DlcID) then
    local IsDownloading, Progress, Downloaded, Total
    IsDownloading, Progress, Downloaded, Total = SteamService:GetDlcDownloadProgress(DlcID, Progress, Downloaded, Total)
    return IsDownloading
  end
  return false
end

-- Original source @DFOnlineServiceModule.lua, lines 516-542.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:DownloadExpansionDLCByDLCID]
DFOnlineServiceModule.DownloadExpansionDLCByDLCID = function(self, DlcID)
  logerror("DFOnlineServiceModule:DownloadExpansionDLCByDLCID " .. DlcID)
  local ret = false
  if self:IsSteamServiceAvaiable() and not SteamService:IsDLCInstalled(DlcID) then
    SteamService:InstallDLC(DlcID)
    if self._expansionDlcStates then
      local curDlcPreState = self._expansionDlcStates[DlcID]
      if curDlcPreState and curDlcPreState ~= Module.ExpansionPackCoordinator.Config.PackState.Installing and curDlcPreState ~= Module.ExpansionPackCoordinator.Config.PackState.InitiatingInstall then
        self._expansionDlcStates[DlcID] = Module.ExpansionPackCoordinator.Config.PackState.InitiatingInstall
        self:NotifyExpansionSteamDlcStateChange(DlcID, self._expansionDlcStates[DlcID])
      end
    end
    UISystemUtil.OpenWeb("steam://open/downloads")
    ret = true
    logerror("DFOnlineServiceModule:DownloadExpansionDLCByDLCID ret:true")
  end
  return ret
end

-- Original source @DFOnlineServiceModule.lua, lines 544-550.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:IsInitiatingInstallExpansionDLCByDLCID]
DFOnlineServiceModule.IsInitiatingInstallExpansionDLCByDLCID = function(self, DlcID)
  if self._expansionDlcStates and self._expansionDlcStates[DlcID] then
    return self._expansionDlcStates[DlcID] == Module.ExpansionPackCoordinator.Config.PackState.InitiatingInstall
  end
  return false
end

-- Original source @DFOnlineServiceModule.lua, lines 552-554.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:IsWaitingByModuleName]
DFOnlineServiceModule.IsWaitingByModuleName = function(self, moduleName)
  return false
end

-- Original source @DFOnlineServiceModule.lua, lines 556-590.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:GetSteamDLCInfoByDLCID]
DFOnlineServiceModule.GetSteamDLCInfoByDLCID = function(self, DlcID)
  local DLCInfo = {}
  DLCInfo.PackID = DlcID
  DLCInfo.DlcID = DlcID
  DLCInfo.PackName = ""
  DLCInfo.PackDes = ""
  DLCInfo.PackInstallSize = "0"
  DLCInfo.DownloadSize = "0"
  DLCInfo.DownloadedSize = "0"
  DLCInfo.InstallState = Module.ExpansionPackCoordinator.Config.PackState.NotInstalled
  if self:IsSteamServiceAvaiable() then
    if SteamService:IsDLCInstalled(DlcID) then
      DLCInfo.InstallState = Module.ExpansionPackCoordinator.Config.PackState.Installed
    else
      local IsDownloading, Progress, Downloaded, Total
      IsDownloading, Progress, Downloaded, Total = SteamService:GetDlcDownloadProgress(DlcID, Progress, Downloaded, Total)
      if IsDownloading then
        DLCInfo.InstallState = Module.ExpansionPackCoordinator.Config.PackState.Installing
        DLCInfo.PackInstallSize = Total
        DLCInfo.DownloadSize = Total
        DLCInfo.DownloadedSize = Downloaded
      end
    end
  end
  return DLCInfo
end

-- Original source @DFOnlineServiceModule.lua, lines 592-617.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:MakeDownloadProgressInfoByDLCInfo]
DFOnlineServiceModule.MakeDownloadProgressInfoByDLCInfo = function(self, info)
  loginfo("DFOnlineServiceModule.MakeDownloadProgressInfoByPackInfo")
  local downloadInfo = {}
  downloadInfo.FormatSize = ""
  downloadInfo.NowSize = 0
  downloadInfo.TotalSize = 0
  downloadInfo.Total2Sub = 0
  downloadInfo.PercentValue = 0
  downloadInfo.FormatNowSize = ""
  downloadInfo.FormatTotal2SubSize = ""
  local nowSize = tonumber(info.FinishedBytes) or 0
  local totalSize = tonumber(info.TotalBytes) or 0
  if 0 < totalSize then
    local showStr = string.format("%.1f / %.1fMB", nowSize / MBNum, totalSize / MBNum)
    downloadInfo.FormatSize = showStr
    downloadInfo.NowSize = nowSize
    downloadInfo.TotalSize = totalSize
    downloadInfo.Total2Sub = totalSize - nowSize
    downloadInfo.PercentValue = tonumber(info.Progress) or 0
    downloadInfo.FormatNowSize = string.format("%.1fMB", nowSize / MBNum)
    downloadInfo.FormatTotal2SubSize = string.format("%.1fMB", downloadInfo.Total2Sub / MBNum)
  end
  return downloadInfo
end

-- Original source @DFOnlineServiceModule.lua, lines 619-649.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:GetDownloadProgressInfoByDLCID]
DFOnlineServiceModule.GetDownloadProgressInfoByDLCID = function(self, DlcID)
  local downloadInfo = {}
  downloadInfo.FormatSize = ""
  downloadInfo.NowSize = 0
  downloadInfo.TotalSize = 0
  downloadInfo.Total2Sub = 0
  downloadInfo.PercentValue = 0
  downloadInfo.FormatNowSize = ""
  downloadInfo.FormatTotal2SubSize = ""
  if self:IsSteamServiceAvaiable() and not SteamService:IsDLCInstalled(DlcID) then
    local IsDownloading, Progress, Downloaded, Total
    IsDownloading, Progress, Downloaded, Total = SteamService:GetDlcDownloadProgress(DlcID, Progress, Downloaded, Total)
    if IsDownloading then
      local nowSize = tonumber(Downloaded) or 0
      local totalSize = tonumber(Total) or 0
      local showStr = string.format("%.1f / %.1fMB", nowSize / MBNum, totalSize / MBNum)
      downloadInfo.FormatSize = showStr
      downloadInfo.NowSize = nowSize
      downloadInfo.TotalSize = totalSize
      downloadInfo.Total2Sub = totalSize - nowSize
      downloadInfo.PercentValue = tonumber(Progress) or 0
      downloadInfo.FormatNowSize = string.format("%.1fMB", nowSize / MBNum)
      downloadInfo.FormatTotal2SubSize = string.format("%.1fMB", downloadInfo.Total2Sub / MBNum)
    end
  end
  return downloadInfo
end

-- Original source @DFOnlineServiceModule.lua, lines 651-653.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:GetRemainderSizeByModuleName]
DFOnlineServiceModule.GetRemainderSizeByModuleName = function(self, moduleName)
end

-- Original source @DFOnlineServiceModule.lua, lines 655-667.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:GetBetaBranchName]
DFOnlineServiceModule.GetBetaBranchName = function(self)
  if self._BetaBranchName ~= nil then
    return self._BetaBranchName
  end
  if self:IsSteamServiceAvaiable() then
    local branchName = ""
    local isBetaBranch, branchName = SteamService:GetCurrentBetaName(branchName)
    self._BetaBranchName = branchName
    self._isBetaBranch = isBetaBranch
    return self._BetaBranchName
  end
  return ""
end

-- Original source @DFOnlineServiceModule.lua, lines 669-681.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:IsBetaBranch]
DFOnlineServiceModule.IsBetaBranch = function(self)
  if self._isBetaBranch ~= nil then
    return self._isBetaBranch
  end
  if self:IsSteamServiceAvaiable() then
    local branchName = ""
    local isBetaBranch, branchName = SteamService:GetCurrentBetaName(branchName)
    self._BetaBranchName = branchName
    self._isBetaBranch = isBetaBranch
    return self._isBetaBranch
  end
  return false
end

-- Original source @DFOnlineServiceModule.lua, lines 683-710.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:ReportSteamExpansionPackTest]
DFOnlineServiceModule.ReportSteamExpansionPackTest = function(self)
  if self:IsSteamServiceAvaiable() then
    logerror("DFOnlineServiceModule:ReportSteamExpansionPackTest")
    local TestDlcID = "4215790"
    if IsBuildRegionGlobal() then
      TestDlcID = "4107400"
    end
    logerror("TestDlcID:" .. TestDlcID)
    local InstallState = self:IsDownloadedByDLCID(TestDlcID) and 1 or 0
    logerror("InstallState:" .. tostring(InstallState))
    local MarkerFile1MD5 = "0"
    local MarkerFile2MD5 = "0"
    local MarkerFile3MD5 = "0"
    if InstallState == 1 then
      local MarkerFiles = {
        "7C865567",
        "684474D8",
        "F158EBBB"
      }
      local appID = "2507950"
      local AppInstallDir = SteamService:GetAppInstallDir(appID)
      logerror("AppInstallDir:" .. AppInstallDir)
      MarkerFile1MD5 = ULuaExtension.CalcFileMD5(AppInstallDir .. "/Game/DeltaForce/PackContent/Marker/" .. MarkerFiles[1])
      MarkerFile2MD5 = ULuaExtension.CalcFileMD5(AppInstallDir .. "/Game/DeltaForce/PackContent/Marker/" .. MarkerFiles[2])
      MarkerFile3MD5 = ULuaExtension.CalcFileMD5(AppInstallDir .. "/Game/DeltaForce/PackContent/Marker/" .. MarkerFiles[3])
    end
    logerror("MarkerFile1MD5:" .. MarkerFile1MD5)
    logerror("MarkerFile2MD5:" .. MarkerFile2MD5)
    logerror("MarkerFile3MD5:" .. MarkerFile3MD5)
    LogAnalysisTool.DoSendSteamExpansionPackTest(InstallState, MarkerFile1MD5, MarkerFile2MD5, MarkerFile3MD5)
  end
end

-- Original source @DFOnlineServiceModule.lua, lines 712-724.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:CheckIfMarkContentCorrupt]
DFOnlineServiceModule.CheckIfMarkContentCorrupt = function(self)
  if self:IsSteamServiceAvaiable() then
    if self._CorruptFiles == nil or self._MissingFiles == nil then
      return
    end
    if #self._CorruptFiles > 0 or #self._MissingFiles > 0 then
      local checkMissingFilesOnly = #self._CorruptFiles == 0 and #self._MissingFiles > 0
      SteamService:MarkContentCorrupt(checkMissingFilesOnly)
      self._CorruptFiles = {}
      self._MissingFiles = {}
    end
  end
end

-- Original source @DFOnlineServiceModule.lua, lines 726-744.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:LoadDlcManifestBySteamDlcKey]
DFOnlineServiceModule.LoadDlcManifestBySteamDlcKey = function(self, SteamDlcKey)
  if not string.isempty(SteamDlcKey) then
    local filePrefix = "Test_"
    local fileMiddle = SteamDlcKey
    local fileEndfix = "_Manifest.json"
    if VersionUtil.IsRelease() then
      filePrefix = ""
    end
    local folderPath = FPaths.ProjectDir() .. "PackContent/"
    local filePath = folderPath .. filePrefix .. fileMiddle .. fileEndfix
    loginfo("DFOnlineServiceModule:LoadDlcManifestBySteamDlcKey filePath:" .. filePath)
    local fileData = JsonConverter.Json2Table(filePath)
    if fileData then
      fileData.manifestFile = filePrefix .. fileMiddle .. fileEndfix
      return fileData
    end
  end
  return nil
end

-- Original source @DFOnlineServiceModule.lua, lines 746-768.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:_MountPak]
DFOnlineServiceModule.MountPak = function(self, relativePakPath)
  if self._CorruptFiles == nil then
    self._CorruptFiles = {}
  end
  if self._MissingFiles == nil then
    self._MissingFiles = {}
  end
  local ret = false
  local absolutePath = UBlueprintPathsLibrary.ConvertRelativePathToFull(relativePakPath, "")
  if ULuaExtension.Ext_FileExists(absolutePath) then
    ret = UFlibPakHelper.MountPak(absolutePath, 5, "")
    if not ret then
      logerror("DFOnlineServiceModule:_MountPak bad file:" .. relativePakPath)
      table.insert(self._CorruptFiles, relativePakPath)
    end
  else
    logerror("DFOnlineServiceModule:_MountPak missing file:" .. relativePakPath)
    table.insert(self._MissingFiles, relativePakPath)
  end
  return ret
end

-- Original source @DFOnlineServiceModule.lua, lines 770-784.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:MountAllExpansionDLCPaks]
DFOnlineServiceModule.MountAllExpansionDLCPaks = function(self)
  logerror("[DFOnlineServiceModule:MountAllExpansionDLCPaks]")
  if Facade.ModuleManager:IsModuleValid("WeGameSDK") then
    local steamDlcTableData = Module.WeGameSDK:GetExpansionSteamDLCTableData()
    for i, v in pairs(steamDlcTableData) do
      if v.IsSteamDlc == 1 then
        local dlcID = Module.WeGameSDK:GetSteamDLCIdByID(v.ID)
        local ret = self:MountExpansionDLCPakFilesByDLCID(dlcID)
        logerror("[DFOnlineServiceModule:MountAllExpansionDLCPaks] dlc:" .. dlcID .. " ret:" .. tostring(ret))
      end
    end
    self:CheckIfMarkContentCorrupt()
  end
end

-- Original source @DFOnlineServiceModule.lua, lines 786-804.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:MountMainPakFilesInPackContent]
DFOnlineServiceModule.MountMainPakFilesInPackContent = function(self)
  local filePath = FPaths.ProjectDir() .. "PackContent/DeltaForce_PackContent_MainFiles.json"
  local manifestData = JsonConverter.Json2Table(filePath)
  if manifestData then
    manifestData.manifestFile = "DeltaForce_PackContent_MainFiles.json"
    local appVersion = VersionUtil.GetAppProductVersion()
    logerror(manifestData.manifestFile .. "-->version:" .. manifestData.version)
    logerror("appVersion:" .. appVersion)
    if self:IsSameVersion(appVersion, manifestData.version, 4) then
      logerror("DFOnlineServiceModule:MountMainPakFilesInPackContent")
      for _, file in pairs(manifestData.files) do
        local relativeFilePath = string.gsub(file.name, "DeltaForce/", "")
        self:_MountPak(FPaths.ProjectDir() .. relativeFilePath)
      end
    end
  end
end

-- Original source @DFOnlineServiceModule.lua, lines 806-848.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:MountExpansionDLCPakFilesByDLCID]
DFOnlineServiceModule.MountExpansionDLCPakFilesByDLCID = function(self, dlcID)
  if string.isempty(dlcID) then
    logerror("[DFOnlineServiceModule:MountExpansionDLCPakFilesByDLCID] dlcID empty")
    return false
  end
  if self:IsDownloadedByDLCID(dlcID) and Facade.ModuleManager:IsModuleValid("WeGameSDK") then
    local dlcData = Module.WeGameSDK:GetExpansionSteamDLCTableDataByDLCID(dlcID)
    if dlcData and dlcData.IsSteamDlc == 1 then
      local ManifestInfo = self:LoadDlcManifestBySteamDlcKey(dlcData.SteamDlc)
      if ManifestInfo then
        local appVersion = VersionUtil.GetAppProductVersion()
        logerror(ManifestInfo.manifestFile .. "-->version:" .. ManifestInfo.version)
        logerror("appVersion:" .. appVersion)
        if self:IsSameVersion(appVersion, ManifestInfo.version, 4) then
          logerror("DFOnlineServiceModule:MountExpansionDLCPakFilesByDLCID:" .. tostring(dlcID))
          local ret = true
          for _, file in pairs(ManifestInfo.files) do
            local relativeFilePath = string.gsub(file.name, "DeltaForce/", "")
            if not self:_MountPak(FPaths.ProjectDir() .. relativeFilePath) then
              ret = false
            end
          end
          if ret and Server.LitePackServer ~= nil and Server.LitePackServer.bValid == true then
            local ModuleNames = Module.WeGameSDK:ConvertSteamDLCIDToModuleNames(dlcID)
            for _, moduleName in pairs(ModuleNames) do
              local packData = Module.WeGameSDK:GetExpansionPackTableDataByPackID(moduleName)
              if packData then
                Server.LitePackServer:AddInstalledExpansionPackQuestID(packData.QuestID)
              end
            end
          end
          return ret
        end
      end
    end
  end
  return false
end

-- Original source @DFOnlineServiceModule.lua, lines 851-860.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:GetVersionPrefix]
DFOnlineServiceModule.GetVersionPrefix = function(self, version, segCount)
  local segments = {}
  for seg in string.gmatch(version, "[^%.]+") do
    table.insert(segments, seg)
    if segCount <= #segments then
      break
    end
  end
  return table.concat(segments, ".")
end

-- Original source @DFOnlineServiceModule.lua, lines 863-866.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DFOnlineServiceModule.DFOnlineServiceModule][string:IsSameVersion]
DFOnlineServiceModule.IsSameVersion = function(self, ver1, ver2, segCount)
  segCount = segCount or 4
  return self:GetVersionPrefix(ver1, segCount) == self:GetVersionPrefix(ver2, segCount)
end

return DFOnlineServiceModule
