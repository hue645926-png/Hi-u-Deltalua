-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDDLCLogic
-- Debug sources: @LobbyBHDDLCLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LobbyBHDDLCLogic = {}

-- Original source @LobbyBHDDLCLogic.lua, lines 14-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDDLCLogic][string:AddDLCListeners]
LobbyBHDDLCLogic.AddDLCListeners = function()
  if IsWeGameEnabled() then
    if VersionUtil.IsGameChannelSteam() then
      LobbyBHDDLCLogic.AddSteamListeners()
    else
      LobbyBHDDLCLogic.AddWeGameListeners()
    end
  end
  if ConsoleDlc and not LobbyBHDDLCLogic.consoleHandle then
    local delegate = ConsoleDlc:GetDownloadStatusChangedDelegate()
    if delegate then
      LobbyBHDDLCLogic.consoleHandle = delegate:Add(LobbyBHDDLCLogic._OnConsoleDLCResult)
    end
  end
end

-- Original source @LobbyBHDDLCLogic.lua, lines 34-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDDLCLogic][string:RemoveDLCListeners]
LobbyBHDDLCLogic.RemoveDLCListeners = function()
  if IsWeGameEnabled() then
    if VersionUtil.IsGameChannelSteam() then
      LobbyBHDDLCLogic.RemoveSteamListeners()
    else
      LobbyBHDDLCLogic.RemoveWeGameListeners()
    end
  end
  if IsConsole() then
    LobbyBHDDLCLogic.RemoveConsoleListeners()
  end
end

-- Original source @LobbyBHDDLCLogic.lua, lines 50-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDDLCLogic][string:AddWeGameListeners]
LobbyBHDDLCLogic.AddWeGameListeners = function()
  local evtWeGameSDK = Module.WeGameSDK:GetWeGameDLCResultDelegate()
  if evtWeGameSDK then
    logerror("LobbyBHDEventLogic.AddWeGameSDKEvents evtWeGameSDK")
    LobbyBHDDLCLogic.weGameSDKHandle = evtWeGameSDK:Add(LobbyBHDDLCLogic._OnWeGameDLCResult)
  else
    logerror("LobbyBHDEventLogic.AddWeGameSDKEvents 没有找到事件 evtWeGameSDK")
  end
end

-- Original source @LobbyBHDDLCLogic.lua, lines 60-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDDLCLogic][string:AddSteamListeners]
LobbyBHDDLCLogic.AddSteamListeners = function()
  local evtSteamDelegate = Module.DFOnlineService:GetSteamDLCInstallDelegate()
  if evtSteamDelegate then
    logerror("LobbyBHDEventLogic.AddSteamListeners evtSteamDelegate")
    LobbyBHDDLCLogic.steamHandle = evtSteamDelegate:Add(LobbyBHDDLCLogic._OnSteamDLCResult)
  else
    logerror("LobbyBHDDLCLogic.AddSteamListeners 没有找到委托 evtSteamDelegate")
  end
end

-- Original source @LobbyBHDDLCLogic.lua, lines 70-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDDLCLogic][string:RemoveWeGameListeners]
LobbyBHDDLCLogic.RemoveWeGameListeners = function()
  local evtWeGameSDK = Module.WeGameSDK:GetWeGameDLCResultDelegate()
  if evtWeGameSDK then
    evtWeGameSDK:Remove(LobbyBHDDLCLogic._OnWeGameDLCResult)
    LobbyBHDDLCLogic.weGameSDKHandle = nil
  else
    logerror("LobbyBHDEventLogic.AddWeGameSDKEvents 没有找到事件 evtWeGameSDK")
  end
end

-- Original source @LobbyBHDDLCLogic.lua, lines 80-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDDLCLogic][string:RemoveSteamListeners]
LobbyBHDDLCLogic.RemoveSteamListeners = function()
  local evtSteamDelegate = Module.DFOnlineService:GetSteamDLCInstallDelegate()
  if evtSteamDelegate then
    evtSteamDelegate:Remove(LobbyBHDDLCLogic._OnSteamDLCResult)
    LobbyBHDDLCLogic.steamHandle = nil
  else
    logerror("LobbyBHDDLCLogic.AddSteamListeners 没有找到委托 evtSteamDelegate")
  end
end

-- Original source @LobbyBHDDLCLogic.lua, lines 91-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDDLCLogic][string:RemoveConsoleListeners]
LobbyBHDDLCLogic.RemoveConsoleListeners = function()
  if ConsoleDlc and LobbyBHDDLCLogic.consoleHandle then
    local delegate = ConsoleDlc:GetDownloadStatusChangedDelegate()
    if delegate then
      delegate:Remove(LobbyBHDDLCLogic.consoleHandle)
      LobbyBHDDLCLogic.consoleHandle = nil
    end
  end
end

-- Original source @LobbyBHDDLCLogic.lua, lines 159-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDDLCLogic][string:GetDLCDownloadProgress]
LobbyBHDDLCLogic.GetDLCDownloadProgress = function()
  if VersionUtil.IsGameChannelSteam() then
    local bIsDownloading, progress, downloaded, total = Module.DFOnlineService:AsyncGetBHDDlcDownloadProgress()
    if bIsDownloading then
      LobbyBHDDLCLogic.isDownloading = true
      logerror("LobbyBHDDLCLogic.GetDLCDownloadProgress downloaded = ", downloaded, " total = ", total, " progress = ", progress)
      return progress
    else
      LobbyBHDDLCLogic.isDownloading = false
      return 0
    end
  end
  LobbyBHDDLCLogic.progress = setdefault(LobbyBHDDLCLogic.progress, 0)
  return LobbyBHDDLCLogic.isDownloading and LobbyBHDDLCLogic.progress or 0
end

-- Original source @LobbyBHDDLCLogic.lua, lines 175-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDDLCLogic][string:_OnSteamDLCResult]
LobbyBHDDLCLogic.OnSteamDLCResult = function(DLCID)
  loginfo("LobbyBHDDLCLogic._OnSteamDLCResult " .. DLCID)
  if DLCID == VersionUtil.GetBHDDlcId() then
    LobbyBHDDLCLogic.SendBHDVersion()
    Module.LobbyBHD.Config.Events.evtBHDDLCDownloadStateChanged:Invoke()
  end
end

-- Original source @LobbyBHDDLCLogic.lua, lines 184-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDDLCLogic][string:_OnConsoleDLCResult]
LobbyBHDDLCLogic.OnConsoleDLCResult = function(DLCID, DownloadStatus)
  if ConsoleDlc then
    loginfo("LobbyBHDDLCLogic._OnConsoleDLCResult " .. DLCID)
    if DLCID == ConsoleDlc.BHDDlcName then
      if DownloadStatus == ConsoleDlc.EDownloadStatus.Mounted then
        LobbyBHDDLCLogic.SendBHDVersion()
      end
      Module.LobbyBHD.Config.Events.evtBHDDLCDownloadStateChanged:Invoke(DownloadStatus)
    end
  end
end

-- Original source @LobbyBHDDLCLogic.lua, lines 197-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDDLCLogic][string:GetIsDLCDownloading]
LobbyBHDDLCLogic.GetIsDLCDownloading = function()
  if VersionUtil.IsGameChannelSteam() then
    LobbyBHDDLCLogic.isDownloading = Module.DFOnlineService:AsyncGetBHDDlcDownloadProgress()
  end
  if ConsoleDlc then
    LobbyBHDDLCLogic.isDownloading = ConsoleDlc:IsDLCInstalling(ConsoleDlc.BHDDlcName)
  end
  return LobbyBHDDLCLogic.isDownloading or false
end

-- Original source @LobbyBHDDLCLogic.lua, lines 212-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDDLCLogic][string:GetIsDLCDownloadPausing]
LobbyBHDDLCLogic.GetIsDLCDownloadPausing = function()
  if IsPS5Family() and ConsoleDlc then
    LobbyBHDDLCLogic.isPausing = ConsoleDlc:IsDLCDownloadPausing(ConsoleDlc.BHDDlcName)
  end
  return LobbyBHDDLCLogic.isPausing or false
end

-- Original source @LobbyBHDDLCLogic.lua, lines 222-232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDDLCLogic][string:PauseDLCDownload]
LobbyBHDDLCLogic.PauseDLCDownload = function()
  if IsWeGameEnabled() and not VersionUtil.IsGameChannelSteam() and LobbyBHDDLCLogic.isDownloading and not LobbyBHDDLCLogic.GetIsDLCDownloadPausing() then
    local result = Module.WeGameSDK:AsyncPauseInstallBHDDLC()
    if not result then
      Module.CommonTips:ShowSimpleTip(Module.LobbyBHD.Config.Loc.PauseDownloadTip)
    end
    loginfo("LobbyBHDDLCLogic.PauseDLCDownload 暂停DLC下载")
  end
end

-- Original source @LobbyBHDDLCLogic.lua, lines 234-246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDDLCLogic][string:ResumeDLCDownload]
LobbyBHDDLCLogic.ResumeDLCDownload = function()
  if IsWeGameEnabled() and not VersionUtil.IsGameChannelSteam() then
    if LobbyBHDDLCLogic.isPausing and not LobbyBHDDLCLogic.isDownloading then
      local result = Module.WeGameSDK:AsyncResumeInstallBHDDLC()
      if not result then
        Module.CommonTips:ShowSimpleTip(Module.LobbyBHD.Config.Loc.ResumeDownloadTip)
      end
      loginfo("LobbyBHDDLCLogic.ResumeDLCDownload 恢复DLC下载")
    else
      loginfo("LobbyBHDDLCLogic.ResumeDLCDownload not Pausing")
    end
  end
end

-- Original source @LobbyBHDDLCLogic.lua, lines 248-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDDLCLogic][string:SendBHDVersion]
LobbyBHDDLCLogic.SendBHDVersion = function()
  if not LobbyBHDDLCLogic.bhdVersion or LobbyBHDDLCLogic.bhdVersion == "" then
    if IsWeGameEnabled() then
      if VersionUtil.IsGameChannelSteam() then
        if Module.DFOnlineService:GetIsBHDDLCInstalled() then
          LobbyBHDDLCLogic.bhdVersion = VersionUtil.GetBHDVersion()
          Server.BHDServer:DoReqBHDVersionUpdate(LobbyBHDDLCLogic.bhdVersion)
          loginfo("LobbyBHDDLCLogic.SendBHDVersion 更新BHD版本号", LobbyBHDDLCLogic.bhdVersion)
        end
      elseif Module.WeGameSDK:GetIsBHDDLCInstalled() then
        LobbyBHDDLCLogic.bhdVersion = VersionUtil.GetBHDVersion()
        Server.BHDServer:DoReqBHDVersionUpdate(LobbyBHDDLCLogic.bhdVersion)
        loginfo("LobbyBHDDLCLogic.SendBHDVersion 更新BHD版本号", LobbyBHDDLCLogic.bhdVersion)
      end
    end
    if ConsoleDlc and ConsoleDlc:IsDLCAvailable(ConsoleDlc.BHDDlcName) then
      LobbyBHDDLCLogic.bhdVersion = BHDHelperTool:GetLocalBHDClientVersion()
      Server.BHDServer:DoReqBHDVersionUpdate(LobbyBHDDLCLogic.bhdVersion)
      loginfo("LobbyBHDDLCLogic.SendBHDVersion 更新BHD版本号", LobbyBHDDLCLogic.bhdVersion)
    end
  end
end

-- Original source @LobbyBHDDLCLogic.lua, lines 276-283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDDLCLogic][string:GetIsNeedUpdate]
LobbyBHDDLCLogic.GetIsNeedUpdate = function()
  if IsWeGameEnabled() and not VersionUtil.IsGameChannelSteam() then
    local bNeedUpdate = Module.WeGameSDK:IsBHDDlcNeedUpdate()
    return bNeedUpdate
  end
  return false
end

return LobbyBHDDLCLogic
