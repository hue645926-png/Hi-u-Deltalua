-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDLogic
-- Debug sources: @LobbyBHDLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LobbyBHDLogic = {}

-- Original source @LobbyBHDLogic.lua, lines 11-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDLogic][string:GetIndexByCampaignId]
LobbyBHDLogic.GetIndexByCampaignId = function(chapterId)
  local campaignInfoTable = Module.LobbyBHD.Config.BHDCampaignInfoTable
  if campaignInfoTable then
    local index = 0
    local campaigmIdList = table.keys(campaignInfoTable)
    table.sort(campaigmIdList, function(L, R)
      L = tonumber(L)
      R = tonumber(R)
      return L < R
    end)
    for _, campaignId in pairs(campaigmIdList) do
      index = index + 1
      if chapterId == tonumber(campaignId) then
        return index
      end
    end
  end
  return 0
end

-- Original source @LobbyBHDLogic.lua, lines 52-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDLogic][string:GetCampaignInfoByID]
LobbyBHDLogic.GetCampaignInfoByID = function(campaignId)
  if not campaignId then
    return
  end
  local campaignInfoTable = Module.LobbyBHD.Config.BHDCampaignInfoTable
  return campaignInfoTable[campaignId] or {}
end

-- Original source @LobbyBHDLogic.lua, lines 58-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDLogic][string:CheckMapIdIsChapterId]
LobbyBHDLogic.CheckMapIdIsChapterId = function(mapId)
  local BHDCampaignInfoTable = Module.LobbyBHD.Config.BHDCampaignInfoTable
  if BHDCampaignInfoTable then
    if BHDCampaignInfoTable[tostring(mapId)] then
      return mapId
    else
      logerror("LobbyBHDLogic.CheckMapIdIsChapterId mapId", mapId, "在BHDCampaignInfoTable中找不到对应项")
      return nil
    end
  end
end

-- Original source @LobbyBHDLogic.lua, lines 70-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDLogic][string:GetCurPlayableCampaignIdList]
LobbyBHDLogic.GetCurPlayableCampaignIdList = function()
  local campaignIdList = {}
  local campaignInfoTable = Module.LobbyBHD.Config.BHDCampaignInfoTable
  for campaignIdStr, _ in pairs(campaignInfoTable) do
    table.insert(campaignIdList, tonumber(campaignIdStr))
  end
  return campaignIdList
end

-- Original source @LobbyBHDLogic.lua, lines 79-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDLogic][string:ExitTeam]
LobbyBHDLogic.ExitTeam = function()
  Server.GameModeServer:SetMatchMode(Server.GameModeServer:GetUnknownGameMode())
  Server.GameModeServer:SetMatchModes({})

  local function fExitTeamCallback()
    if Server.TeamServer:IsInTeam() then
      Server.TeamServer:ExitTeam()
    end
  end

  local function fTryClear()
    if Server.MatchServer:GetIsMatching() then
      if Server.TeamServer:IsMember() then
        fExitTeamCallback()
      else
        Server.TeamServer:SendCancelMatching(fExitTeamCallback)
      end
    elseif Server.TeamServer:IsInTeam() then
      Server.TeamServer:ExitTeam()
    end
  end

  trycall(fTryClear)
end

-- Original source @LobbyBHDLogic.lua, lines 103-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDLogic][string:CheckIsTeamInBHD]
LobbyBHDLogic.CheckIsTeamInBHD = function()
  local matchMode = Server.TeamServer:GetTeamMatchMode()
  if matchMode then
  end
end

-- Original source @LobbyBHDLogic.lua, lines 110-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDLogic][string:SetCurSelectMatchMode]
LobbyBHDLogic.SetCurSelectMatchMode = function(chapterInfo)
  if not chapterInfo then
    return
  end
  if chapterInfo.mode_info and chapterInfo.mode_info.map_id and LobbyBHDLogic.CheckIsBHDMode(chapterInfo.mode_info) then
    LobbyBHDLogic.SetGameMode(chapterInfo.mode_info)
  else
    editordump(chapterInfo)
    logerror("LobbyBHDLogic.SetCurSelectMatchMode, chapterInfo中配置有误")
  end
end

-- Original source @LobbyBHDLogic.lua, lines 120-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDLogic][string:SetGameMode]
LobbyBHDLogic.SetGameMode = function(modeInfo)
  local gameModeServer = Server.GameModeServer
  gameModeServer:SetMatchMode(modeInfo)
  gameModeServer:SetMatchModes({modeInfo})
  gameModeServer:SetMainMode(EGameMainMode.BHD)
  gameModeServer:SetSubMode(EGameSubMode.BHD)
  gameModeServer:SetMapID(modeInfo.map_id)
end

-- Original source @LobbyBHDLogic.lua, lines 129-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDLogic][string:CheckIsBHDMode]
LobbyBHDLogic.CheckIsBHDMode = function(modeInfo)
  if modeInfo and modeInfo.game_mode == MatchGameMode.BlackHawkDown then
    return true
  else
    return false
  end
end

-- Original source @LobbyBHDLogic.lua, lines 137-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDLogic][string:GetCurSelectedModeIsUnlocked]
LobbyBHDLogic.GetCurSelectedModeIsUnlocked = function(campaignId)
  local modeInfo = Server.TeamServer:GetTeamMatchMode()
  campaignId = setdefault(campaignId, modeInfo and modeInfo.map_id or nil)
  if not campaignId then
    return false
  end
  local chapterInfo = Server.BHDServer:GetChapterInfoByChapterId(modeInfo.map_id)
  if chapterInfo and chapterInfo.is_unlocked then
    return true
  end
  return false
end

-- Original source @LobbyBHDLogic.lua, lines 149-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDLogic][string:IsCurSelectedChapterUnlocked]
LobbyBHDLogic.IsCurSelectedChapterUnlocked = function()
  local chapterInfo = LobbyBHDLogic.GetCurSelectedChapterInfo()
  return chapterInfo and chapterInfo.is_unlocked or false
end

-- Original source @LobbyBHDLogic.lua, lines 154-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDLogic][string:GetCurSelectedChapterInfo]
LobbyBHDLogic.GetCurSelectedChapterInfo = function()
  local modeInfo = Server.TeamServer:GetTeamMatchMode()
  if modeInfo and modeInfo.map_id then
    return Server.BHDServer:GetChapterInfoByChapterId(modeInfo.map_id)
  end
  return nil
end

-- Original source @LobbyBHDLogic.lua, lines 191-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDLogic][string:GetIsBHDDownloaded]
LobbyBHDLogic.GetIsBHDDownloaded = function()
  LobbyBHDLogic.testDownload = setdefault(LobbyBHDLogic.testDownload, true)
  if PLATFORM_WINDOWS then
    if IsWeGameEnabled() then
      if VersionUtil.IsGameChannelSteam() then
        return Module.DFOnlineService:GetIsBHDDLCInstalled()
      else
        return Module.WeGameSDK:GetIsBHDDLCInstalled()
      end
    end
  elseif ConsoleDlc then
    return ConsoleDlc:IsDLCAvailable(ConsoleDlc.BHDDlcName)
  end
  return LobbyBHDLogic.testDownload
end

-- Original source @LobbyBHDLogic.lua, lines 210-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDLogic][string:GMTestSetDownloaded]
LobbyBHDLogic.GMTestSetDownloaded = function(bDownloaded)
  LobbyBHDLogic.testDownload = bDownloaded
end

-- Original source @LobbyBHDLogic.lua, lines 214-235.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDLogic][string:PlayBHDBGM]
LobbyBHDLogic.PlayBHDBGM = function()
  local audioEvt = DFMAudioRes.BHD_BGM_Lobby_First
  local bBHDBGMFirstPlayed = Server.TipsRecordServer:GetBoolean(Server.TipsRecordServer.keys.BHDBGMFirstPlayed)
  local bCompleteAllLevel = LobbyBHDLogic.GetIsCompleteAllLevel()
  if not bBHDBGMFirstPlayed then
    audioEvt = DFMAudioRes.BHD_BGM_Lobby_First
  elseif not bCompleteAllLevel then
    audioEvt = DFMAudioRes.BHD_BGM_Lobby_Second
  elseif bCompleteAllLevel then
    audioEvt = DFMAudioRes.BHD_BGM_Lobby_Finished
  end
  Facade.SoundManager:StopBGM()
  Facade.SoundManager:PlayUIAudioEvent(audioEvt)
  loginfo("LobbyBHDLogic.PlayBHDBGM audioEvt = ", audioEvt)
  LobbyBHDLogic.bhdBGMAudioEvent = audioEvt
  if audioEvt == DFMAudioRes.BHD_BGM_Lobby_First then
    Server.TipsRecordServer:SetBoolean(Server.TipsRecordServer.keys.BHDBGMFirstPlayed, true)
  end
  LobbyBHDLogic.CheckCPUVersion()
end

-- Original source @LobbyBHDLogic.lua, lines 237-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDLogic][string:GetIsCompleteAllLevel]
LobbyBHDLogic.GetIsCompleteAllLevel = function()
  local bCompleteAllLevel = false
  local chapterInfoList = Server.BHDServer:GetChapterInfoList()
  local campaignInfoTable = Module.LobbyBHD.Config.BHDCampaignInfoTable
  if chapterInfoList and campaignInfoTable then
    if LobbyBHDLogic.GetMapCount(chapterInfoList) < LobbyBHDLogic.GetMapCount(campaignInfoTable) then
      bCompleteAllLevel = false
    else
      for _, chapterInfo in pairs(chapterInfoList) do
        if chapterInfo.best_record and chapterInfo.best_record.rating and chapterInfo.best_record.rating ~= BhdMissionRating.BhdMissionRatingFailed or chapterInfo.best_record_muti and chapterInfo.best_record_muti.rating and chapterInfo.best_record_muti.rating ~= BhdMissionRating.BhdMissionRatingFailed or chapterInfo.best_record_solo and chapterInfo.best_record_solo.rating and chapterInfo.best_record_solo.rating ~= BhdMissionRating.BhdMissionRatingFailed then
          bCompleteAllLevel = true
        else
          bCompleteAllLevel = false
          break
        end
      end
    end
  end
  return bCompleteAllLevel
end

-- Original source @LobbyBHDLogic.lua, lines 260-268.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDLogic][string:GetMapCount]
LobbyBHDLogic.GetMapCount = function(map)
  local count = 0
  if map then
    for _, item in pairs(map) do
      count = count + 1
    end
  end
  return count
end

-- Original source @LobbyBHDLogic.lua, lines 270-275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDLogic][string:StopBHDBGM]
LobbyBHDLogic.StopBHDBGM = function()
  if LobbyBHDLogic.bhdBGMAudioEvent then
    Facade.SoundManager:StopUIAudioEvent(LobbyBHDLogic.bhdBGMAudioEvent)
    LobbyBHDLogic.bhdBGMAudioEvent = nil
  end
end

-- Original source @LobbyBHDLogic.lua, lines 277-285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDLogic][string:IsChapterPlayed]
LobbyBHDLogic.IsChapterPlayed = function(chapterData)
  local isPlayed = false
  if chapterData then
    isPlayed = isPlayed or LobbyBHDLogic.IsMissionPlayed(chapterData.best_record)
    isPlayed = isPlayed or LobbyBHDLogic.IsMissionPlayed(chapterData.best_record_muti)
    isPlayed = isPlayed or LobbyBHDLogic.IsMissionPlayed(chapterData.best_record_solo)
  end
  return isPlayed
end

-- Original source @LobbyBHDLogic.lua, lines 287-294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDLogic][string:IsMissionPlayed]
LobbyBHDLogic.IsMissionPlayed = function(missionRecord)
  if missionRecord and missionRecord.finish_time ~= 0 then
    return true
  end
  return false
end

-- Original source @LobbyBHDLogic.lua, lines 331-369.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDLogic][string:SendPostInitData]
LobbyBHDLogic.SendPostInitData = function()
  local bChatValid = true
  if Facade.ModuleManager:IsModuleValid("Chat") then
    bChatValid = Module.Chat:CheckIfMinorChatAllowed(true)
  end
  local ueAppSetting = import("AppSetting").Get()
  local appSetting = {
    GVoiceURL = Server.SDKInfoServer:GetGVoiceURL(),
    GVoiceAppId = ueAppSetting.GVoiceId,
    GVoiceAppKey = ueAppSetting.GVoiceKey
  }
  local data = {
    AppSetting = appSetting,
    TeamInfo = SimplifyTeamInfo(Server.TeamServer:GetTeamInfos()),
    OpenId = Server.SDKInfoServer:GetOpenId(),
    Chat = {IsChatValid = bChatValid}
  }
  local bhdGameController = Facade.GameFlowManager:GetBHDGameController()
  if bhdGameController.bSingleProcBHD then
    local connectInfo = Server.SDKInfoServer:MakeConnectInfo()
    data.ConnectInfo = {
      Channel = connectInfo.Channel,
      Urls = connectInfo.Urls:AsTable(),
      OpenId = connectInfo.OpenId,
      Token = connectInfo.Token,
      AuthType = connectInfo.AuthType,
      Appid = connectInfo.Appid
    }
  end
  data.Type = "DF_SYNC_POSTINITDATA"
  Module.LobbyBHD:SendJsonToClient(data)
end

-- Original source @LobbyBHDLogic.lua, lines 376-456.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDLogic][string:CheckCPUVersion]
LobbyBHDLogic.CheckCPUVersion = function()
  loginfo("LobbyBHDEventLogic.CheckCPUVersion")
  local UVideoSettingHelper = import("VideoSettingHelper")
  local systemInfo = UVideoSettingHelper.GetSystemInfoHD()
  local cpuVersion = systemInfo.CPUBrand
  if bHasPoped then
    return
  end
  bHasPoped = true
  local bIgnore = Facade.ConfigManager:GetBoolean("SkipCPUNotice", false)
  if bIgnore then
    return
  end
  if cpuVersion == nil or cpuVersion == "" then
    logwarning("Get CPU Version Failed!")
    return
  end
  logerror("[CPU CPUBrand]", cpuVersion)
  if not string.find(cpuVersion, "Intel") then
    logerror("[CPU] not intel cpu, skip")
    return
  end
  local splitList = string.split(cpuVersion, " ")
  local finded = false
  local cpuVersionDetail = ""
  for _, splitStr in pairs(splitList) do
    if string.find(splitStr, "i3") or string.find(splitStr, "i5") or string.find(splitStr, "i7") or string.find(splitStr, "i9") then
      cpuVersionDetail = splitStr
      finded = true
    end
  end
  if not finded then
    logerror("[CPU] Not found version detail!", cpuVersion)
    return
  end
  logerror("[CPU Version]", cpuVersionDetail)
  if not string.find(cpuVersionDetail, "-") then
    return
  end
  local versionSplitList = string.split(cpuVersionDetail, "-")
  local cpuGeneration = versionSplitList[2]:sub(1, 2)
  logerror("[CPU Generation]", cpuGeneration)
  if cpuGeneration ~= "13" and cpuGeneration ~= "14" then
    return
  end

  local function OnConfirmClick(bIsChecked)
    loginfo("[CPU Notice] ischecked:", tostring(bIsChecked))
    Facade.ConfigManager:SetBoolean("SkipCPUNotice", bIsChecked)
  end

  local url = "https://df.qq.com/cp/a20240906main/newsdetail.html?id=10840098153648237184"
  if IsBuildRegionGlobal() then
    url = "https://www.playdeltaforce.com/en/detail.html?father_content_id=e97f6938a5425a4869a9e38af097de3f4152&content_id=e97f6938a5425a4869a9e38af097de3f4152"
  elseif IsBuildRegionGA() then
    url = "https://deltaforce.garena.com/en/news/all/5N6TQ4"
  end

  local function OnCancelClick()
    Module.GCloudSDK:LaunchURL(url)
  end

  local noticeText = NSLOCTEXT("LobbyBHDModule", "Lua_LobbyBHDModule_xtuDownloadNotice", "如果您的系统使用英特尔第 13 或 14 代解锁版桌面处理器，且在使用过程中遇到稳定性问题、显存不足或着色器编译时崩溃等情况，请安装英特尔® Extreme Tuning Utility以提高性能并解决这些问题。")
  local remindText = NSLOCTEXT("LobbyBHDModule", "Lua_LobbyBHDModule_xtuDownloadRemind", "下次不再提醒")
  local confirmText = NSLOCTEXT("LobbyBHDModule", "Lua_LobbyBHDModule_xtuDownloadNotice_Continue", "继续")
  local cancelText = NSLOCTEXT("LobbyBHDModule", "Lua_LobbyBHDModule_xtuDownloadNotice_ToMore", "点击查看详情")
  Facade.UIManager:AsyncShowUI(UIName2ID.ConfirmWindows, nil, nil, noticeText, nil, OnConfirmClick, OnCancelClick, cancelText, confirmText, confirmSound, cancelSound, stateInGuide, remindText, ignoreGc, true, false, false)
end

-- Original source @LobbyBHDLogic.lua, lines 459-490.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDLogic][string:StartDLCLicenseMonitor]
LobbyBHDLogic.StartDLCLicenseMonitor = function()
  if not ConsoleDlc then
    return
  end
  local dlcName = ConsoleDlc.BHDDlcName
  loginfo("[DLC License Monitor] 启动DLC授权状态监听器")
  if LobbyBHDLogic.dlcLicenseMonitorTimer then
    Timer.CancelDelay(LobbyBHDLogic.dlcLicenseMonitorTimer)
    LobbyBHDLogic.dlcLicenseMonitorTimer = nil
  end
  LobbyBHDLogic.dlcLicenseMonitorTimer = Timer.DelayCallSomeTimes(1.0, 0, function()
    local isAvailable = ConsoleDlc:IsDLCAvailable(dlcName)
    local isMounted = ConsoleDlc:IsDLCMounted(dlcName)
    local isRegistered = ConsoleDlc:IsDLCRegistered(dlcName)
    local isLicenseValid = ConsoleDlc:IsDLCLicenseValid(dlcName)
    logerror("[DLC License Monitor] IsDLCAvailable:", isAvailable, "isRegistered", isRegistered, "IsDLCMounted:", isMounted, "IsDLCLicenseValid:", isLicenseValid)
    if isAvailable and isRegistered and isMounted and not isLicenseValid then
      logerror("[DLC License Monitor] 检测到授权失效，触发重新加载并停止监听器")
      local mountResult = ConsoleDlc:MountDLC(dlcName)
      logerror("[DLC License Monitor] 重新挂载DLC结果:", mountResult)
      LobbyBHDLogic.StopDLCLicenseMonitor()
    end
  end, nil)
end

-- Original source @LobbyBHDLogic.lua, lines 492-498.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDLogic][string:StopDLCLicenseMonitor]
LobbyBHDLogic.StopDLCLicenseMonitor = function()
  if LobbyBHDLogic.dlcLicenseMonitorTimer then
    loginfo("[DLC License Monitor] 停止DLC授权状态监听器")
    Timer.CancelDelay(LobbyBHDLogic.dlcLicenseMonitorTimer)
    LobbyBHDLogic.dlcLicenseMonitorTimer = nil
  end
end

return LobbyBHDLogic
