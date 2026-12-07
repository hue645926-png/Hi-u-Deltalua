-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GVoiceModule.GVoiceModule
-- Debug sources: @GVoiceModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GVoiceModule = {}

-- Original source @GVoiceModule.lua, lines 7-9.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:OpenMicPanel].<upvalue:log>
GVoiceModule.OpenMicPanel = function(...)
  loginfo("[GVoiceModule]", ...)
end

-- Original source @GVoiceModule.lua, lines 16-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:Ctor]
GVoiceModule.Ctor = function(self)
end

-- Original source @GVoiceModule.lua, lines 19-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:OnInitModule]
GVoiceModule.OnInitModule = function(self)
  GVoiceLogic.AddListener()
end

-- Original source @GVoiceModule.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:OnDestroyModule]
GVoiceModule.OnDestroyModule = function(self)
  GVoiceLogic.RemoveListener()
end

-- Original source @GVoiceModule.lua, lines 28-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:OnGameFlowChangeEnter]
GVoiceModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  loginfo("[GVoiceModule] OnGameFlowChangeEnter gameFlowType:", tostring(gameFlowType))
  if gameFlowType == EGameFlowStageType.ModeHall then
    if PLATFORM_ANDROID then
      local DFPermissionType = import("EDFPermissionType")
      if Module.Permission:IsFirstTimeRequest(DFPermissionType.BlueTooth) then
        GVoiceLogic._RequestBlueToothPermission()
      else
        loginfo("[GVoiceModule] OnGameFlowChangeEnter not IsFirstTimeRequest BlueTooth")
      end
    end
  elseif Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) then
    GVoiceLogic.OnOpenLobby()
  elseif gameFlowType == EGameFlowStageType.GameToLobby then
    GVoiceLogic.OnQuitGame()
  elseif gameFlowType == EGameFlowStageType.GameToSafeHouse then
    GVoiceLogic.OnQuitGame()
  elseif gameFlowType == EGameFlowStageType.GameToLobbySOLChallenge then
    GVoiceLogic.OnQuitGame()
  elseif gameFlowType == EGameFlowStageType.Lobby then
    GVoiceLogic.OnOpenLobby()
  elseif gameFlowType == EGameFlowStageType.Game then
    GVoiceLogic.OnEnterGame()
  elseif gameFlowType == EGameFlowStageType.LobbyToLogin then
    GVoiceLogic.OnBackToLogin()
  end
  if gameFlowType == EGameFlowStageType.LobbyToGame then
    Module.GVoice.Field._microphoneButtonType = Module.GVoice:GetMicrophoneButtonType()
  end
end

-- Original source @GVoiceModule.lua, lines 65-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:OnGameFlowChangeLeave]
GVoiceModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  loginfo("[GVoiceModule] OnGameFlowChangeLeave gameFlowType:", tostring(gameFlowType))
  if gameFlowType == EGameFlowStageType.GameSettlement then
    GVoiceLogic.OnQuitGame()
  end
end

-- Original source @GVoiceModule.lua, lines 76-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:IsEnable]
GVoiceModule.IsEnable = function(self)
  return GVoiceLogic.IsEnable()
end

-- Original source @GVoiceModule.lua, lines 80-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:Invoke]
GVoiceModule.Invoke = function(self, nCmd, nParam1, nParam2, pOutput)
  GVoiceLogic.Invoke(nCmd, nParam1, nParam2, pOutput)
end

-- Original source @GVoiceModule.lua, lines 84-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:IsLocalASREnable]
GVoiceModule.IsLocalASREnable = function(self)
  return GVoiceLogic.IsLocalASREnable()
end

-- Original source @GVoiceModule.lua, lines 88-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:GMSetLocalASREnable]
GVoiceModule.GMSetLocalASREnable = function(self, bEnable)
  GVoiceLogic.GMSetLocalASREnable(bEnable)
end

-- Original source @GVoiceModule.lua, lines 92-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:SetLocalASREnable]
GVoiceModule.SetLocalASREnable = function(self, bEnable)
  GVoiceLogic.SetLocalASREnable(bEnable)
end

-- Original source @GVoiceModule.lua, lines 96-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:DownloadMossAIResource]
GVoiceModule.DownloadMossAIResource = function(self, url, hash, savePath)
  GVoiceLogic.DownloadMossAIResource(url, hash, savePath)
end

-- Original source @GVoiceModule.lua, lines 101-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:IsMicrophoneAvailable]
GVoiceModule.IsMicrophoneAvailable = function(self, bRequestMicrophonePermission, bShowTips, bTestMic)
  return GVoiceLogic.IsMicrophoneAvailable(bRequestMicrophonePermission, bShowTips, bTestMic)
end

-- Original source @GVoiceModule.lua, lines 108-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:IsMicrophoneOpen]
GVoiceModule.IsMicrophoneOpen = function(self)
  return GVoiceLogic.IsMicrophoneOpen()
end

-- Original source @GVoiceModule.lua, lines 113-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:IsSpeakerOpen]
GVoiceModule.IsSpeakerOpen = function(self)
  return GVoiceLogic.IsSpeakerOpen()
end

-- Original source @GVoiceModule.lua, lines 121-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:JoinRoom]
GVoiceModule.JoinRoom = function(self, roomName, roomChannel, roomType)
  GVoiceLogic.JoinRoom(roomName, roomChannel, roomType)
end

-- Original source @GVoiceModule.lua, lines 127-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:QuitRoom]
GVoiceModule.QuitRoom = function(self, roomName)
  GVoiceLogic.QuitRoom(roomName)
end

-- Original source @GVoiceModule.lua, lines 132-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:QuitAllRoom]
GVoiceModule.QuitAllRoom = function(self)
  GVoiceLogic.QuitAllRoom()
end

-- Original source @GVoiceModule.lua, lines 138-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:IsSpeaking]
GVoiceModule.IsSpeaking = function(self)
  return GVoiceLogic.IsSpeaking()
end

-- Original source @GVoiceModule.lua, lines 144-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:SetMicrophoneButtonType]
GVoiceModule.SetMicrophoneButtonType = function(self, buttonType, bFromSettingSystem, bCheckMicrophonePermission)
  GVoiceLogic.SetMicrophoneButtonType(buttonType, bFromSettingSystem, bCheckMicrophonePermission)
end

-- Original source @GVoiceModule.lua, lines 150-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:GetMicrophoneButtonType]
GVoiceModule.GetMicrophoneButtonType = function(self)
  return GVoiceLogic.GetMicrophoneButtonType()
end

-- Original source @GVoiceModule.lua, lines 156-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:SetSpeakerButtonType]
GVoiceModule.SetSpeakerButtonType = function(self, buttonType, bFromSettingSystem)
  GVoiceLogic.SetSpeakerButtonType(buttonType, bFromSettingSystem)
end

-- Original source @GVoiceModule.lua, lines 162-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:GetSpeakerButtonType]
GVoiceModule.GetSpeakerButtonType = function(self)
  return GVoiceLogic.GetSpeakerButtonType()
end

-- Original source @GVoiceModule.lua, lines 168-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:IsPressButtonType]
GVoiceModule.IsPressButtonType = function(self, buttonType)
  return GVoiceLogic.IsPressButtonType(buttonType)
end

-- Original source @GVoiceModule.lua, lines 174-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:SetMicrophoneButtonPress]
GVoiceModule.SetMicrophoneButtonPress = function(self, bPress)
  GVoiceLogic.SetMicrophoneButtonPress(bPress)
end

-- Original source @GVoiceModule.lua, lines 180-182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:SetMicrophoneVolume]
GVoiceModule.SetMicrophoneVolume = function(self, volume)
  GVoiceLogic.SetMicrophoneVolume(volume)
end

-- Original source @GVoiceModule.lua, lines 186-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:SetSpeakerVolume]
GVoiceModule.SetSpeakerVolume = function(self, volume)
  GVoiceLogic.SetSpeakerVolume(volume)
end

-- Original source @GVoiceModule.lua, lines 193-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:SetRoomMemberVolume]
GVoiceModule.SetRoomMemberVolume = function(self, openId, volume)
  GVoiceLogic.SetRoomMemberVolume(openId, volume)
end

-- Original source @GVoiceModule.lua, lines 200-202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:GetRoomMemberVolume]
GVoiceModule.GetRoomMemberVolume = function(self, openId)
  return GVoiceLogic.GetRoomMemberVolume(openId)
end

-- Original source @GVoiceModule.lua, lines 210-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:StartRecording]
GVoiceModule.StartRecording = function(self)
  GVoiceLogic.StartRecording()
end

-- Original source @GVoiceModule.lua, lines 215-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:StopRecording]
GVoiceModule.StopRecording = function(self)
  GVoiceLogic.StopRecording()
end

-- Original source @GVoiceModule.lua, lines 220-222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:UploadRecordedFile]
GVoiceModule.UploadRecordedFile = function(self)
  GVoiceLogic.UploadRecordedFile()
end

-- Original source @GVoiceModule.lua, lines 226-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:DownloadRecordedFile]
GVoiceModule.DownloadRecordedFile = function(self, fileId)
  GVoiceLogic.DownloadRecordedFile(fileId)
end

-- Original source @GVoiceModule.lua, lines 232-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:PlayRecordedFile]
GVoiceModule.PlayRecordedFile = function(self, fileId)
  GVoiceLogic.PlayRecordedFile(fileId)
end

-- Original source @GVoiceModule.lua, lines 237-239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:StopPlayRecordFile]
GVoiceModule.StopPlayRecordFile = function(self)
  GVoiceLogic.StopPlayRecordFile()
end

-- Original source @GVoiceModule.lua, lines 241-243.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:_ConvertButtonType]
GVoiceModule.ConvertButtonType = function(self, MicrophoneButtonType, SpeakingChanel)
  GVoiceLogic._ConvertButtonType(MicrophoneButtonType, SpeakingChanel)
end

-- Original source @GVoiceModule.lua, lines 252-255.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:OpenMicPanel]
GVoiceModule.OpenMicPanel__L252_255 = function(self, parentWidget, fLoadedCallback, target, anchor, center, offset, fOnCloseCallback)
  log("GVoiceModule:OpenMicPanel")
  return Facade.UIManager:AsyncShowUI(UIName2ID.MicPanel, fLoadedCallback, target, parentWidget, anchor, center, offset, fOnCloseCallback)
end

-- Original source @GVoiceModule.lua, lines 262-265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:OpenSpeakerPanel]
GVoiceModule.OpenSpeakerPanel = function(self, parentWidget, fLoadedCallback, target, anchor, center, offset, fOnCloseCallback)
  log("GVoiceModule:OpenSpeakerPanel")
  return Facade.UIManager:AsyncShowUI(UIName2ID.SpeakerPanel, fLoadedCallback, target, parentWidget, anchor, center, offset, fOnCloseCallback)
end

-- Original source @GVoiceModule.lua, lines 267-277.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:OpenMsgPanel]
GVoiceModule.OpenMsgPanel = function(self, parentWidget, fLoadedCallback, target, anchor, center, offset, fOnCloseCallback)
  log("GVoiceModule:OpenMsgPanel")
  if Server.SDKInfoServer:GetShouldBlockGAMinorChat() then
    logwarning("GVoiceModule:OpenMsgPanel should block minor chat")
    return
  end
  return Facade.UIManager:AsyncShowUI(UIName2ID.MsgPanel, fLoadedCallback, target, parentWidget, anchor, center, offset, fOnCloseCallback)
end

-- Original source @GVoiceModule.lua, lines 281-283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:GetMicrophoneButtonImagePath]
GVoiceModule.GetMicrophoneButtonImagePath = function(self, buttonType)
  return GVoiceUILogic.GetMicrophoneButtonImagePath(buttonType)
end

-- Original source @GVoiceModule.lua, lines 287-289.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:GetSpeakerButtonImagePath]
GVoiceModule.GetSpeakerButtonImagePath = function(self, buttonType)
  return GVoiceUILogic.GetSpeakerButtonImagePath(buttonType)
end

-- Original source @GVoiceModule.lua, lines 293-295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:GetButtonText]
GVoiceModule.GetButtonText = function(self, buttonType)
  return GVoiceUILogic.GetButtonText(buttonType)
end

-- Original source @GVoiceModule.lua, lines 301-303.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:OnToggleMicrophone_PC_CPP]
GVoiceModule.OnToggleMicrophone_PC_CPP = function(self)
  GVoiceLogic.OnToggleMicrophone_PC()
end

-- Original source @GVoiceModule.lua, lines 306-308.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:OnToggleMicrophoneRoomChannel_PC_CPP]
GVoiceModule.OnToggleMicrophoneRoomChannel_PC_CPP = function(self)
  GVoiceLogic.OnToggleMicrophoneRoomChannel_PC()
end

-- Original source @GVoiceModule.lua, lines 312-315.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:OnButtonMicrophonePress_PC_CPP]
GVoiceModule.OnButtonMicrophonePress_PC_CPP = function(self, bPress)
  GVoiceLogic.OnButtonMicrophonePress_PC(bPress)
  self.Config.Events.evtOnButtonMicroPressed:Invoke(bPress)
end

-- Original source @GVoiceModule.lua, lines 318-320.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:OnToggleMuteAll_PC_CPP]
GVoiceModule.OnToggleMuteAll_PC_CPP = function(self)
  GVoiceLogic.OnToggleMuteAll_PC()
end

-- Original source @GVoiceModule.lua, lines 322-327.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:OnPlayerStateTeamId]
GVoiceModule.OnPlayerStateTeamId = function(self, uin, teamId)
  logerror("GVoiceModule:OnPlayerStateTeamId ", uin, " -", teamId)
  if GVoiceLogic.IsDebugMode() then
    GVoiceLogic.DebugLocalDS(uin, teamId)
  end
end

-- Original source @GVoiceModule.lua, lines 329-331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:UECall_InitGVoice]
GVoiceModule.UECall_InitGVoice = function(self, playerId, teamId)
  logwarning("UECall_InitGVoice:", debug.traceback())
end

-- Original source @GVoiceModule.lua, lines 340-342.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:ReportPlayer]
GVoiceModule.ReportPlayer = function(self, playerList, info)
  GVoiceLogic.ReportPlayer(playerList, info)
end

-- Original source @GVoiceModule.lua, lines 353-355.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:GetDeviceCount]
GVoiceModule.GetDeviceCount = function(self, deviceType)
  return GVoiceLogic.GetDeviceCount(deviceType)
end

-- Original source @GVoiceModule.lua, lines 362-364.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:DescribleDevice]
GVoiceModule.DescribleDevice = function(self, deviceType, index)
  return GVoiceLogic.DescribleDevice(deviceType, index)
end

-- Original source @GVoiceModule.lua, lines 369-371.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:SelectDevice]
GVoiceModule.SelectDevice = function(self, deviceType, deviceId)
  GVoiceLogic.SelectDevice(deviceType, deviceId)
end

-- Original source @GVoiceModule.lua, lines 376-378.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:GetSelectDeviceIndex]
GVoiceModule.GetSelectDeviceIndex = function(self, deviceType)
  return GVoiceLogic.GetSelectDeviceIndex(deviceType)
end

-- Original source @GVoiceModule.lua, lines 380-382.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:GetRoomMemberMicroState]
GVoiceModule.GetRoomMemberMicroState = function(self, openId)
  return GVoiceLogic.GetRoomMemberMicroState(openId)
end

-- Original source @GVoiceModule.lua, lines 390-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:GetTeamMemberList]
GVoiceModule.GetTeamMemberList = function(self, buttonType)
  return GVoiceLogic.GetTeamMemberList(buttonType)
end

-- Original source @GVoiceModule.lua, lines 396-398.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:GetTeamMemberName]
GVoiceModule.GetTeamMemberName = function(self, openId)
  return GVoiceLogic.GetTeamMemberName(openId)
end

-- Original source @GVoiceModule.lua, lines 401-403.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:GetMemberIdentityInfo]
GVoiceModule.GetMemberIdentityInfo = function(self, openId)
  return GVoiceLogic.GetMemberIdentityInfo(openId)
end

-- Original source @GVoiceModule.lua, lines 406-408.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:IsCommanderGameMode]
GVoiceModule.IsCommanderGameMode = function(self)
  return GVoiceLogic.IsInGame() and GVoiceLogic.IsCommanderGameMode()
end

-- Original source @GVoiceModule.lua, lines 410-412.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:IsMicrophoneChannelAvailable]
GVoiceModule.IsMicrophoneChannelAvailable = function(self, channel)
  return GVoiceLogic.IsMicrophoneChannelAvailable(channel)
end

-- Original source @GVoiceModule.lua, lines 415-417.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:IsCampChannelEnable]
GVoiceModule.IsCampChannelEnable = function(self)
  return GVoiceLogic.IsCampChannelEnable()
end

-- Original source @GVoiceModule.lua, lines 420-422.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:ConvertPressButtonTypeToNormal]
GVoiceModule.ConvertPressButtonTypeToNormal = function(self, buttonType)
  return GVoiceLogic.ConvertPressButtonTypeToNormal(buttonType)
end

-- Original source @GVoiceModule.lua, lines 427-433.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:ShowSwitchVoiceAuthorityTipBeforeFighting]
GVoiceModule.ShowSwitchVoiceAuthorityTipBeforeFighting = function(self, bIsCommanderChannel)
  if bIsCommanderChannel then
    Module.CommonTips:ShowSimpleTip(Module.GVoice.Config.Loc.GVoiceChangeMicChannel_Camp_HD)
  else
    Module.CommonTips:ShowSimpleTip(Module.GVoice.Config.Loc.GVoiceChangeMicChannel_All_HD)
  end
end

-- Original source @GVoiceModule.lua, lines 440-442.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceModule][string:SendMessageToMossAI]
GVoiceModule.SendMessageToMossAI = function(self, requestId, context)
  GVoiceLogic.SendMessageToMossAI(requestId, context)
end

return GVoiceModule
