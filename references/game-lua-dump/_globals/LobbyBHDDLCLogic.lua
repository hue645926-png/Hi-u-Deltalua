-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @LobbyBHDDLCLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LobbyBHDDLCLogic = {}

-- Original source @LobbyBHDDLCLogic.lua, lines 103-157.
-- First live path: PRIMARY.debug.registry[number:3866]
LobbyBHDDLCLogic.LobbyBHDDLCLogic = function(eventID, eventData)
  loginfo("LobbyBHDDLCLogic._OnWeGameDLCResult eventID = ", eventID)
  if eventID == UE.EWeGameDLCResultType.DlcInstallStart then
    if eventData.DLCID == VersionUtil.GetBHDDlcId() then
      if eventData.ErrorCode == 0 then
        LobbyBHDDLCLogic.isDownloading = true
        Module.LobbyBHD.Config.Events.evtBHDDLCDownloadStateChanged:Invoke(eventID)
      else
        LobbyBHDDLCLogic.isDownloading = false
        LobbyBHDDLCLogic.isPausing = false
        local errorCode = eventData.ErrorCode or -1
        Module.CommonTips:ShowSimpleTip(StringUtil.Key2StrFormat(Module.LobbyBHD.Config.Loc.DownloadFailedStr, {errCode = errorCode}))
        Module.LobbyBHD.Config.Events.evtBHDDLCDownloadStateChanged:Invoke(-1)
      end
    end
  elseif eventID == UE.EWeGameDLCResultType.DlcInstallProgress then
    if eventData.DLCID == VersionUtil.GetBHDDlcId() then
      LobbyBHDDLCLogic.isDownloading = true
      Module.LobbyBHD.Config.Events.evtBHDDLCDownloadStateChanged:Invoke(eventID)
      LobbyBHDDLCLogic.progress = eventData.Progress
      loginfo("LobbyBHDDLCLogic._OnWeGameDLCResult eventID = ", eventID, " progress = ", LobbyBHDDLCLogic.progress)
    end
  elseif eventID == UE.EWeGameDLCResultType.DlcInstallFinished then
    if eventData.DLCID == VersionUtil.GetBHDDlcId() then
      if eventData.ErrorCode == 0 then
        LobbyBHDDLCLogic.SendBHDVersion()
        Module.CommonTips:ShowSimpleTip(Module.LobbyBHD.Config.Loc.DownloadSuccessTip)
        Module.LobbyBHD.Config.Events.evtBHDDLCDownloadStateChanged:Invoke(eventID)
      else
        LobbyBHDDLCLogic.isDownloading = false
        LobbyBHDDLCLogic.isPausing = false
        local errorCode = eventData.ErrorCode or -1
        Module.CommonTips:ShowSimpleTip(StringUtil.Key2StrFormat(Module.LobbyBHD.Config.Loc.DownloadFailedStr, {errCode = errorCode}))
        Module.LobbyBHD.Config.Events.evtBHDDLCDownloadStateChanged:Invoke(-1)
      end
    end
  elseif eventID == UE.EWeGameDLCResultType.DlcPauseInstall then
    if eventData.DLCID == VersionUtil.GetBHDDlcId() then
      LobbyBHDDLCLogic.isDownloading = false
      LobbyBHDDLCLogic.isPausing = true
      Module.LobbyBHD.Config.Events.evtBHDDLCDownloadStateChanged:Invoke(eventID)
    end
  elseif eventID == UE.EWeGameDLCResultType.DlcResumeInstall then
    if eventData.DLCID == VersionUtil.GetBHDDlcId() then
      LobbyBHDDLCLogic.isPausing = false
      Module.LobbyBHD.Config.Events.evtBHDDLCDownloadStateChanged:Invoke(eventID)
    end
  elseif eventID == UE.EWeGameDLCResultType.DlcNeedUpdate and eventData.DLCID == VersionUtil.GetBHDDlcId() then
    logerror("LobbyBHDDLCLogic._OnWeGameDLCResult NeedUpdateStateChanged")
    Module.LobbyBHD.Config.Events.evtBHDDLCDownloadStateChanged:Invoke(eventID)
  end
end

return LobbyBHDDLCLogic
