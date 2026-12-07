-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LobbyBHDModule.LobbyBHDModule
-- Debug sources: @LobbyBHDModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LobbyBHDModule = {}

-- Original source @LobbyBHDModule.lua, lines 19-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDModule][string:Ctor]
LobbyBHDModule.Ctor = function(self)
end

-- Original source @LobbyBHDModule.lua, lines 27-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDModule][string:OnInitModule]
LobbyBHDModule.OnInitModule = function(self)
  loginfo("[ GameFlow Debug ] ******* LobbyBHDModule OnInitModule")
  self:AddLuaEvent(Module.Reconnect.Config.evtReconnectToBHD, self._StartReconnectToBHDWithArgs, self)
  if IsWeGameEnabled() or IsConsole() then
    LobbyBHDDLCLogic.AddDLCListeners()
    LobbyBHDDLCLogic.SendBHDVersion()
  end
  self:AddLuaEvent(Module.LobbyBHD.Config.Events.evtBHDDLCDownloadStateChanged, self._OnBHDDLCDownloadStateChanged, self)
  if IsConsole() then
    self:AddLuaEvent(Module.GVoice.Config.Events.evtOnGVoiceApplicationActive, self._OnApplicationActive, self)
  end
end

-- Original source @LobbyBHDModule.lua, lines 46-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDModule][string:OnLoadModule]
LobbyBHDModule.OnLoadModule = function(self)
  loginfo("LobbyBHDModule:OnLoadModule")
end

-- Original source @LobbyBHDModule.lua, lines 58-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDModule][string:OnDestroyModule]
LobbyBHDModule.OnDestroyModule = function(self)
  if IsWeGameEnabled() or IsConsole() then
    LobbyBHDDLCLogic.RemoveDLCListeners()
  end
  if IsConsole() then
    self:RemoveLuaEvent(Module.GVoice.Config.Events.evtOnGVoiceApplicationActive, self)
    LobbyBHDLogic.StopDLCLicenseMonitor()
  end
  self:RemoveAllLuaEvent()
end

-- Original source @LobbyBHDModule.lua, lines 73-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDModule][string:OnGameFlowChangeLeave]
LobbyBHDModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
    logwarning("[ GameFlow Debug ] ******* LobbyBHDModule Leave gameFlowType", gameFlowType)
    if gameFlowType == EGameFlowStageType.LobbyBHD then
      LobbyBHDEventLogic.RemoveLobbyListeners()
      LobbyBHDEventLogic.StartLeaveLobbyBHD()
    end
  end
end

-- Original source @LobbyBHDModule.lua, lines 85-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDModule][string:OnGameFlowChangeEnter]
LobbyBHDModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.ModeHall then
    Timer.DelayCall(2, function()
      if LobbyBHDLogic.GetIsBHDDownloaded() then
        LobbyBHDPSOLogic.CheckAndShowDriverWarningTipOnce()
      end
    end, self)
  end
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
    logwarning("[ GameFlow Debug ] ******* LobbyBHDModule Enter gameFlowType", gameFlowType)
    if gameFlowType == EGameFlowStageType.LobbyBHD then
      if self.Field:GetIsNeedReconnect() then
        loginfo("[LobbyBHDModule - BHD断线重连] 开始重连 *** 已进入GameFlow LobbyBHD")
      end
      LobbyBHDEventLogic.AddLobbyListeners()
      LobbyBHDEventLogic.StartEnterLobbyBHD()
    elseif Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) or gameFlowType == EGameFlowStageType.Lobby or gameFlowType == EGameFlowStageType.ModeHall then
      LobbyBHDLogic.StopBHDBGM()
    end
    if IsWeGameEnabled() and self.bPausingDownload and not VersionUtil.IsGameChannelSteam() then
      loginfo("LobbyBHDModule:OnGameFlowChangeEnter 进入GameFlow FrontEnd")
      LobbyBHDDLCLogic.ResumeDLCDownload()
      self.bPausingDownload = false
    end
  elseif not Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
    loginfo("LobbyBHDModule:OnGameFlowChangeEnter 进入GameFlow FrontIn")
    if IsWeGameEnabled() and not self.bPausingDownload and LobbyBHDDLCLogic.GetIsDLCDownloading() and not VersionUtil.IsGameChannelSteam() then
      LobbyBHDDLCLogic.PauseDLCDownload()
      self.bPausingDownload = true
    end
  end
  if gameFlowType == EGameFlowStageType.LobbyToLogin then
    LobbyBHDLogic.StopBHDBGM()
  end
end

-- Original source @LobbyBHDModule.lua, lines 130-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDModule][string:_StartReconnectToBHDWithArgs]
LobbyBHDModule.StartReconnectToBHDWithArgs = function(self, bhdArgs)
  loginfo("[ GameFlow Debug ] ******* LobbyBHDModule _StartReconnectToBHDWithArgs")
  LobbyBHDReconnectLogic._StartReconnectArgsProcess(bhdArgs)
end

-- Original source @LobbyBHDModule.lua, lines 141-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDModule][string:OnLoadingLogin2Frontend]
LobbyBHDModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
  Facade.UIManager:PreloadLoadingUIAssetListObsolete({
    UIName2ID.LobbyBHDMainPanel,
    UIName2ID.LobbyBHDTeamPanel
  })
end

-- Original source @LobbyBHDModule.lua, lines 146-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDModule][string:OnLoadingGame2Frontend]
LobbyBHDModule.OnLoadingGame2Frontend = function(self, gameFlowType)
end

-- Original source @LobbyBHDModule.lua, lines 156-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDModule][string:ShowMainPanel]
LobbyBHDModule.ShowMainPanel = function(self, ...)
  return LobbyBHDViewLogic.ShowMainPanelProcess(...)
end

-- Original source @LobbyBHDModule.lua, lines 160-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDModule][string:CloseMainPanel]
LobbyBHDModule.CloseMainPanel = function(self)
  return LobbyBHDViewLogic.CloseMainPanelProcess()
end

-- Original source @LobbyBHDModule.lua, lines 164-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDModule][string:DoSomeThing]
LobbyBHDModule.DoSomeThing = function(self, ...)
  return LobbyBHDLogic.DoSomeThingProcess(...)
end

-- Original source @LobbyBHDModule.lua, lines 168-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDModule][string:SendJsonToClient]
LobbyBHDModule.SendJsonToClient = function(self, JsonTable)
  local bhdGameController = Facade.GameFlowManager:GetBHDGameController()
  bhdGameController:SendJsonToClient(JsonTable)
end

-- Original source @LobbyBHDModule.lua, lines 173-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDModule][string:KillUE5]
LobbyBHDModule.KillUE5 = function(self, eDFKillBHDReason)
  local bhdGameController = Facade.GameFlowManager:GetBHDGameController()
  bhdGameController:KillUE5(eDFKillBHDReason)
end

-- Original source @LobbyBHDModule.lua, lines 178-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDModule][string:ShowChatPanel]
LobbyBHDModule.ShowChatPanel = function(self)
  return LobbyBHDViewLogic.ShowChatPanel()
end

-- Original source @LobbyBHDModule.lua, lines 183-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDModule][string:ShowSystemSettingMainView]
LobbyBHDModule.ShowSystemSettingMainView = function(self, openTabType)
  local function LoadDoneCallback(uiIns)
  end

  Facade.UIManager:AsyncShowUI(UIName2ID.LobbyBHDSystemSettingMainView, LoadDoneCallback, nil, openTabType)
end

-- Original source @LobbyBHDModule.lua, lines 190-229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDModule][string:SetBtnList]
LobbyBHDModule.SetBtnList = function(self, pos, playerInfo)
  local channel = Module.Chat:GetChannel()
  local btnTypeList = {}
  local playerState = Module.Social:GetOnlinePlayerStateFromStateCode(playerInfo.state)
  local teamsource = TeamInviteSource.FromFriend
  local bIsFriend = Module.Friend:CheckIsFriend(playerInfo.player_id)
  if bIsFriend then
    if playerState == GlobalPlayerStateEnums.EPlayerState_Online then
      table.insert(btnTypeList, Module.LobbyBHD.Config.FriendInfoButtonType.DelFriend)
      table.insert(btnTypeList, Module.LobbyBHD.Config.FriendInfoButtonType.PrivateChat)
    elseif playerState == GlobalPlayerStateEnums.EPlayerState_InTeam then
      table.insert(btnTypeList, Module.LobbyBHD.Config.FriendInfoButtonType.InviteAppTeam)
      table.insert(btnTypeList, Module.LobbyBHD.Config.FriendInfoButtonType.DelFriend)
      table.insert(btnTypeList, Module.LobbyBHD.Config.FriendInfoButtonType.PrivateChat)
    elseif playerState == GlobalPlayerStateEnums.EPlayerState_InMatch then
      table.insert(btnTypeList, Module.LobbyBHD.Config.FriendInfoButtonType.DelFriend)
      table.insert(btnTypeList, Module.LobbyBHD.Config.FriendInfoButtonType.PrivateChat)
    elseif playerState == GlobalPlayerStateEnums.EPlayerState_Offline then
      table.insert(btnTypeList, Module.LobbyBHD.Config.FriendInfoButtonType.DelFriend)
    end
  elseif playerState == GlobalPlayerStateEnums.EPlayerState_Online then
    table.insert(btnTypeList, Module.LobbyBHD.Config.FriendInfoButtonType.AddFriend)
    table.insert(btnTypeList, Module.LobbyBHD.Config.FriendInfoButtonType.AddBlack)
    table.insert(btnTypeList, Module.LobbyBHD.Config.FriendInfoButtonType.PrivateChat)
  elseif playerState == GlobalPlayerStateEnums.EPlayerState_InTeam then
    teamsource = TeamInviteSource.FromRecent
    table.insert(btnTypeList, Module.LobbyBHD.Config.FriendInfoButtonType.InviteAppTeam)
    table.insert(btnTypeList, Module.LobbyBHD.Config.FriendInfoButtonType.AddFriend)
    table.insert(btnTypeList, Module.LobbyBHD.Config.FriendInfoButtonType.AddBlack)
    table.insert(btnTypeList, Module.LobbyBHD.Config.FriendInfoButtonType.PrivateChat)
  elseif playerState == GlobalPlayerStateEnums.EPlayerState_InMatch then
    table.insert(btnTypeList, Module.LobbyBHD.Config.FriendInfoButtonType.AddBlack)
    table.insert(btnTypeList, Module.LobbyBHD.Config.FriendInfoButtonType.PrivateChat)
  elseif playerState == GlobalPlayerStateEnums.EPlayerState_Offline then
    table.insert(btnTypeList, Module.LobbyBHD.Config.FriendInfoButtonType.AddBlack)
  end
  Module.LobbyBHD:OpenSimpleBtnListPanel(btnTypeList, pos, playerInfo, channel, teamsource)
end

-- Original source @LobbyBHDModule.lua, lines 232-262.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDModule][string:OpenSimpleBtnListPanel]
LobbyBHDModule.OpenSimpleBtnListPanel = function(self, btnTypeList, alignPosition, playerInfo, friendSource, teamSource)
  local finalBtnInfoList = {}
  local handle = Module.LobbyBHD.Field:GetFriendBtnHandle()
  if handle then
    Facade.UIManager:CloseUIByHandle(handle)
  end
  for _, btnInfo in ipairs(btnTypeList) do
    local function fOnClick()
      if btnInfo.fOnClick then
        LogAnalysisTool.DoSendItemOperateReport(ItemOperateActionMethod.ItemOperateActionMethod_SimpleList)
        
        btnInfo.fOnClick(playerInfo, friendSource, teamSource)
        BHDBtnListLogic.CloseSimpleBtnListPanel()
      end
    end
    
    local function fGetTxt()
      return btnInfo.txt
    end
    
    local newBtnInfo = {}
    newBtnInfo.btnType = btnInfo.simpleBtnType
    newBtnInfo.txt = fGetTxt()
    newBtnInfo.pcRightIcon = btnInfo.pcRightIcon
    newBtnInfo.fOnClick = fOnClick
    table.insert(finalBtnInfoList, newBtnInfo)
  end

  local function onBgClickCallback()
    BHDBtnListLogic.CloseSimpleBtnListPanel()
  end

  handle = Module.CommonWidget:OpenSimpleBtnListPanel(nil, finalBtnInfoList, nil, onBgClickCallback, alignPosition)
  Module.LobbyBHD.Field:SetFriendBtnHandle(handle)
end

-- Original source @LobbyBHDModule.lua, lines 264-267.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDModule][string:GMSetBHDDownloaded]
LobbyBHDModule.GMSetBHDDownloaded = function(self, bDownloaded)
  LobbyBHDLogic.GMTestSetDownloaded(bDownloaded)
  self:RefreshBHDMainPanel()
end

-- Original source @LobbyBHDModule.lua, lines 269-278.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDModule][string:RefreshBHDMainPanel]
LobbyBHDModule.RefreshBHDMainPanel = function(self)
  local bhdMainPanelHandle = Module.LobbyBHD.Field:GetMainPanelHandle()
  if bhdMainPanelHandle then
    local bhdMainPanelIns = bhdMainPanelHandle:GetUIIns()
    if bhdMainPanelIns then
      bhdMainPanelIns:OnInitExtraData()
      bhdMainPanelIns:RefreshMainPanel()
    end
  end
end

-- Original source @LobbyBHDModule.lua, lines 280-282.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDModule][string:IsPSODone]
LobbyBHDModule.IsPSODone = function(self)
  return LobbyBHDPSOLogic.IsPSODone()
end

-- Original source @LobbyBHDModule.lua, lines 284-286.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDModule][string:IsDriverCompatible]
LobbyBHDModule.IsDriverCompatible = function(self)
  return LobbyBHDPSOLogic.IsDriverCompatible()
end

-- Original source @LobbyBHDModule.lua, lines 288-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDModule][string:CheckAndShowDriverWarningTipOnce]
LobbyBHDModule.CheckAndShowDriverWarningTipOnce = function(self, bForce)
  return LobbyBHDPSOLogic.CheckAndShowDriverWarningTipOnce(bForce)
end

-- Original source @LobbyBHDModule.lua, lines 292-306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDModule][string:_OnBHDDLCDownloadStateChanged]
LobbyBHDModule.OnBHDDLCDownloadStateChanged = function(self, event)
  if IsWeGameEnabled() then
    if VersionUtil.IsGameChannelSteam() then
      self:CheckAndShowDriverWarningTipOnce()
    elseif eventID == UE.EWeGameDLCResultType.DlcInstallFinished then
      self:CheckAndShowDriverWarningTipOnce()
    end
  elseif ConsoleDlc and eventID == ConsoleDlc.EDownloadStatus.Mounted then
    self:CheckAndShowDriverWarningTipOnce()
  end
end

-- Original source @LobbyBHDModule.lua, lines 310-318.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.LobbyBHDModule][string:_OnApplicationActive]
LobbyBHDModule.OnApplicationActive = function(self, bActive)
  if bActive and ConsoleDlc then
    logerror("[DLC License Check] 应用恢复到前台，启动DLC授权状态监听器")
    LobbyBHDLogic.StartDLCLicenseMonitor()
  elseif not bActive and ConsoleDlc then
    loginfo("[DLC License Check] 应用进入后台，停止DLC授权状态监听器")
    LobbyBHDLogic.StopDLCLicenseMonitor()
  end
end

return LobbyBHDModule
