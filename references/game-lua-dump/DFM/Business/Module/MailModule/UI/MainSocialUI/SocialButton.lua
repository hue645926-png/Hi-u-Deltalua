-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.MailModule.UI.MainSocialUI.SocialButton
-- Debug sources: @SocialButton.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SocialButton = {}

-- Original source @SocialButton.lua, lines 24-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.UI.MainSocialUI.SocialButton][string:Ctor]
SocialButton.Ctor = function(self)
  self._wtFriendBtn = self:Wnd("wtFriendBtn", UIButton)
  self._wtMailBtn = self:Wnd("wtMailBtn", UIButton)
  self._wtBtnChat = self:Wnd("wtChatButton", UIButton)
  self._wtBtnChat:Event("OnClicked", self._OnBtnChatClick, self)
  self._wtRedDotFriend = self:Wnd("wtPointFriend", UIWidgetBase)
  self._wtRedDotMail = self:Wnd("wtPointMail", UIWidgetBase)
  self._wtRedDotAt = self:Wnd("wtAtPoint", UIWidgetBase)
  self._wtRedDotAt:Collapsed()
  self._wtBtnPrivateChat = self:Wnd("DFButton_76", UIWidgetBase)
  self._wtTxtPrivateChat = self:Wnd("DFTextBlock_94", UIWidgetBase)
  self._wtBtnPrivateChat:Collapsed()
  self._wtBtnPrivateChat:Event("OnClicked", self._OnBtnPrivateChatClick, self)
  self._wtTxtContent = self:Wnd("RichTextBlock_0", UITextBlock)
  self._wtTxtContentChannel = self:Wnd("RichTextBlock", UITextBlock)
  self._wtTxtContentName = self:Wnd("RichTextBlock_1", UITextBlock)
  self._lastAtTime = 0
  self._remainTime = 5
  self._wtVoiceAni = self:Wnd("wtVoiceAni", UIImage)
  self._swWave = self._wtVoiceAni:GetDynamicMaterial(self._wtVoiceAni)
  self._wtDFTextBlock_42 = self:Wnd("DFTextBlock_42", UITextBlock)
  self._wtRoleActionBtn = self:Wnd("wtVoiceBtn_1", UIButton)
  self._wtRoleActionBtn:Event("OnClicked", self._OnRoleActionClicked, self)
  self._wtImgSplit = self:Wnd("Image_1", UIImage)
  self:AddLuaEvent(Server.MailServer.Events.evtReceiveNewMail, self._RefreshRedDot, self)
  self:AddLuaEvent(Module.Mail.Config.evtSocialPanelClose, self._RefreshRedDot, self)
  self:AddLuaEvent(Server.FriendServer.Events.evtFetchRedDot, self._RefreshRedDot, self)
  self:AddLuaEvent(Server.FrontEndChatServer.Events.evtAtNumChange, self._RefreshChatRedDot, self)
  self:AddLuaEvent(Server.FrontEndChatServer.Events.evtPrivateUnreadNumChange, self._RefreshChatRedDot, self)
  self:AddLuaEvent(Server.FrontEndChatServer.Events.evtTeamUnreadNumChange, self._RefreshChatRedDot, self)
  self:AddLuaEvent(Server.FrontEndChatServer.Events.evtReceiveNewChat, self._RefreshChat, self)
  self:AddLuaEvent(Module.GVoice.Config.Events.evtGVoiceSpeakStateChange, self._OnGVoiceSpeakStateChange, self)
  self._chatSetting = UClientChatSetting.Get(GetWorld())
end

-- Original source @SocialButton.lua, lines 88-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.UI.MainSocialUI.SocialButton][string:TxtContentEmpty]
SocialButton.TxtContentEmpty = function(self)
  self._wtTxtContentChannel:SetText("")
  self._wtTxtContentName:SetText("")
end

-- Original source @SocialButton.lua, lines 93-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.UI.MainSocialUI.SocialButton][string:OnOpen]
SocialButton.OnOpen = function(self)
  if not IsHD() then
    Module.Chat:ReqWorldChannelChat()
    Module.Chat:StartReqWorldChat("Tip")
  end
  self._wtTxtContent:SetText("")
  self:TxtContentEmpty()
  self:_RefreshRedDot()
  self:_RefreshChat()
  self:InitGVoiceBtns()
  self._wtTxtContent:SetVisibility(ESlateVisibility.HitTestInvisible)
  self._wtTxtContentChannel:SetVisibility(ESlateVisibility.HitTestInvisible)
  self._wtTxtContentName:SetVisibility(ESlateVisibility.HitTestInvisible)
end

-- Original source @SocialButton.lua, lines 109-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.UI.MainSocialUI.SocialButton][string:_OnGVoiceSpeakStateChange]
SocialButton.OnGVoiceSpeakStateChange = function(self, isSpeaking)
  if isSpeaking then
    self:SetToIntenseSoundWave()
  else
    self:SetToPeaceSoundWave()
  end
end

-- Original source @SocialButton.lua, lines 117-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.UI.MainSocialUI.SocialButton][string:_RefreshRedDot]
SocialButton.RefreshRedDot = function(self)
  local totalNewMail = Server.MailServer:GetNewMailTotalNum()
  local applyNewFriend = Module.Friend:GetNewFriendApplyNum()
  self:_RefreshChatRedDot()
end

-- Original source @SocialButton.lua, lines 127-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.UI.MainSocialUI.SocialButton][string:_SetLabelRedDot]
SocialButton.SetLabelRedDot = function(self, num, dotWidget, showNum)
  showNum = setdefault(showNum, true)
  dotWidget:Visible()
  if not showNum then
    if num <= 0 then
      dotWidget:Collapsed()
      return
    end
    dotWidget:BpSetReddotType(1)
    return
  else
    dotWidget:BpSetReddotType(3)
  end
  if num <= 0 then
    dotWidget:Collapsed()
  elseif 99 <= num then
    local numTxt = dotWidget:Wnd("wReddotText", UITextBlock)
    numTxt:SetText("99")
  else
    local numTxt = dotWidget:Wnd("wReddotText", UITextBlock)
    numTxt:SetText(num)
  end
end

-- Original source @SocialButton.lua, lines 152-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.UI.MainSocialUI.SocialButton][string:_RefreshChatRedDot]
SocialButton.RefreshChatRedDot = function(self)
  local atRedDot = Server.FrontEndChatServer:HasNewAtChatMsg()
  local teamUnreadNum = Server.FrontEndChatServer:GetUnreadNumByChannel(ChatChannelType.TeamChat)
  if atRedDot or 0 < teamUnreadNum then
    self._wtRedDotAt:HitTestInvisible()
  else
    self._wtRedDotAt:Collapsed()
  end
  local privateUnreadNum = Server.FrontEndChatServer:GetPrivateTotalUnreadNum()
  if 0 < privateUnreadNum then
    self._wtBtnPrivateChat:Visible()
    local n = privateUnreadNum < 10 and privateUnreadNum or "n"
    self._wtTxtPrivateChat:SetText(string.format(Module.Mail.Config.Loc.PrivateChatNum, n))
  else
    self._wtBtnPrivateChat:Collapsed()
  end
end

-- Original source @SocialButton.lua, lines 171-229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.UI.MainSocialUI.SocialButton][string:_RefreshChat]
SocialButton.RefreshChat = function(self, bEmpty)
  self._wtBtnChat:SetRenderOpacity(0.3)
  if bEmpty then
    self._wtTxtContent:SetText("")
    self:TxtContentEmpty()
    self._wtDFTextBlock_42:SetVisibility(ESlateVisibility.HitTestInvisible)
    return
  end
  local chatInfo = Server.FrontEndChatServer:GetNewestChat()
  if not chatInfo or not self:_ShowChatMsg(chatInfo) then
    self._wtDFTextBlock_42:SetVisibility(ESlateVisibility.HitTestInvisible)
    return
  end
  if not chatInfo.content or table.isempty(chatInfo.content) then
    self._wtTxtContent:SetText("")
    self:TxtContentEmpty()
    self._wtDFTextBlock_42:SetVisibility(ESlateVisibility.HitTestInvisible)
    return
  end
  local bAtMe = false
  local text = " " .. Module.Mail.Config.Loc.chatVoiceMsg
  if chatInfo.content.msg_type ~= ChatMsgType.Voice then
    text = Module.Chat:CombineTextAndEmoji(chatInfo.content, true)
    text = " " .. text
  end
  if bAtMe or os.time() - self._lastAtTime > self._remainTime then
    if chatInfo.channel == ChatChannelType.CollegeChat then
      local channelTxt = Module.Chat.Config.EChannel2CNName[chatInfo.channel]
      channelTxt = string.format("[%s] ", channelTxt)
      channelTxt = string.format(Module.Chat.Config.EChatChannel2XML[chatInfo.channel], channelTxt)
      self._wtTxtContentChannel:SetText(channelTxt)
    else
      self._wtTxtContentChannel:SetText(EChatChannel2XML[chatInfo.channel])
    end
    local chatNameText = self:GetChatNameText(chatInfo)
    self._wtTxtContentName:SetText(string.format("<Chat_Default> [%s]</>:", chatNameText))
    self._wtTxtContent:SetText(text)
    self._wtBtnChat:SetRenderOpacity(1)
    self._wtDFTextBlock_42:Collapsed()
  end
end

-- Original source @SocialButton.lua, lines 231-240.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.UI.MainSocialUI.SocialButton][string:GetChatNameText]
SocialButton.GetChatNameText = function(self, chatInfo)
  local chatNameText = chatInfo.sender.nick_name
  if chatInfo.channel == ChatChannelType.PrivateChatFriend then
    local remarkName = Server.FriendServer:GetFriendRemarkById(chatInfo.sender.player_id)
    if remarkName ~= "" then
      chatNameText = ChatLogic.FullRemarkNameText(chatNameText, remarkName)
    end
  end
  return chatNameText
end

-- Original source @SocialButton.lua, lines 242-259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.UI.MainSocialUI.SocialButton][string:_ShowChatMsg]
SocialButton.ShowChatMsg = function(self, chatInfo)
  if chatInfo.channel == ChatChannelType.WorldChat then
    return self._chatSetting.bShowWorld
  end
  if chatInfo.channel == ChatChannelType.CollegeChat then
    return true
  end
  if chatInfo.channel == ChatChannelType.PrivateChatFriend then
    return self._chatSetting.bShowPrivate
  end
  if chatInfo.channel == ChatChannelType.PrivateChatStanger then
    return self._chatSetting.bShowPrivate
  end
  if chatInfo.channel == ChatChannelType.TeamChat then
    return self._chatSetting.bShowTeam
  end
end

-- Original source @SocialButton.lua, lines 271-279.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.UI.MainSocialUI.SocialButton][string:_OnMailBtnClick]
SocialButton.OnMailBtnClick = function(self)
end

-- Original source @SocialButton.lua, lines 312-329.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.UI.MainSocialUI.SocialButton][string:OnClose]
SocialButton.OnClose = function(self)
  self:RemoveAllLuaEvent()
  Module.Chat:StopReqWorldChat("Tip")
  if self._switchChatWindowHandle then
    UDFMGameplayDelegates.Get(GetGameInstance()).OnSwitchChatWindow:Remove(self._switchChatWindowHandle)
    self._switchChatWindowHandle = nil
  end
  if self.__tempVoicePanel then
    self.__tempVoicePanel:TryClose(true)
    self.__tempVoicePanel = nil
  end
  if self.__tempMicroPanel then
    self.__tempMicroPanel:TryClose(true)
    self.__tempMicroPanel = nil
  end
end

-- Original source @SocialButton.lua, lines 331-333.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.UI.MainSocialUI.SocialButton][string:Destroy]
SocialButton.Destroy = function(self)
  self:DestroyGVoiceVar()
end

-- Original source @SocialButton.lua, lines 335-390.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.UI.MainSocialUI.SocialButton][string:InitGVoiceBtns]
SocialButton.InitGVoiceBtns = function(self)
  self._wtVoiceBtn = self:Wnd("wtVoiceBtn", UIButton)
  self._wtVoiceBtn:Event("OnClicked", self._OnVoiceBtnClicked, self)
  self._wtVoiceBtnIcon = self:Wnd("DFMImage_51", UIImage)
  self._wtMicroBtn = self:Wnd("wtMicroBtn", LongPressButton)
  self._wtMicroBtn:Event("OnPressed", self._OnDFMButtonPressed, self)
  self._wtMicroBtn:Event("OnReleased", self._OnDFMButtonReleased, self)
  self._wtMicroBtnIcon = self:Wnd("DFMImage_192", UIImage)
  self:InitSoundWave()
  self._shouldSetTeamPressMic = false
  local parent = self

  function self._wtMicroBtn:OnReleasePress(bIsLongPress)
    if not bIsLongPress then
      logwarning("SocialButton open mic panel")
    elseif parent._shouldSetTeamPressMic then
      logwarning("SocialButton longpress end, close mic")
      Module.GVoice:SetMicrophoneButtonPress(false)
      parent._shouldSetTeamPressMic = false
      parent._wtVoiceAni:Collapsed()
    end
  end

  function self._wtMicroBtn:OnLongPress()
    if Module.GVoice:IsPressButtonType(Module.GVoice:GetMicrophoneButtonType()) then
      logwarning("SocialButton OpenMic by longpress")
      parent._shouldSetTeamPressMic = true
      Module.GVoice:SetMicrophoneButtonPress(true)
      parent._wtVoiceAni:Visible()
    end
  end

  self:AddLuaEvent(Module.GVoice.Config.Events.evtSpeakerButtonTypeChange, self.OnSelectSpeakerStateUI, self)
  self:AddLuaEvent(Module.GVoice.Config.Events.evtMicrophoneButtonTypeChange, self.OnSelectMicStateUI, self)
  self:AddLuaEvent(Module.Team.Config.evtIsInTeamChanged, self.RefreshGVoiceBtn, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtJoinTeam, self.RefreshGVoiceBtn, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtTeamInfosUpdated, self.RefreshGVoiceBtn, self)
  self:UpdateSpeakerState()
  self:UpdateMicState()
  self._wtVoiceAni:Collapsed()
  self:RefreshGVoiceBtn()
end

-- Original source @SocialButton.lua, lines 392-395.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.UI.MainSocialUI.SocialButton][string:DestroyGVoiceVar]
SocialButton.DestroyGVoiceVar = function(self)
  self._swWave = nil
  self._wtVoiceAni = nil
end

-- Original source @SocialButton.lua, lines 397-401.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.UI.MainSocialUI.SocialButton][string:_OnDFMButtonPressed]
SocialButton.OnDFMButtonPressed = function(self)
  self.bHandleLongPressTimerHandle = Timer:NewIns(0.5, 1)
  self.bHandleLongPressTimerHandle:AddListener(self._CheckIsLongPress, self)
  self.bHandleLongPressTimerHandle:Start()
end

-- Original source @SocialButton.lua, lines 403-416.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.UI.MainSocialUI.SocialButton][string:_OnDFMButtonReleased]
SocialButton.OnDFMButtonReleased = function(self)
  if self.bHandleLongPressTimerHandle then
    self.bHandleLongPressTimerHandle:Release()
    self.bHandleLongPressTimerHandle = nil
  end
  if not self.bHandleLongPress then
    self:_OnMicroBtnClicked()
  end
  self.bHandleLongPress = false
  if Module.GVoice:IsPressButtonType(self._micButtonType) then
    Module.GVoice:SetMicrophoneButtonPress(false)
  end
end

-- Original source @SocialButton.lua, lines 419-422.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.UI.MainSocialUI.SocialButton][string:_CheckIsLongPress]
SocialButton.CheckIsLongPress = function(self)
  self.bHandleLongPress = true
  self:_BeginPressSpeaking()
end

-- Original source @SocialButton.lua, lines 424-428.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.UI.MainSocialUI.SocialButton][string:_BeginPressSpeaking]
SocialButton.BeginPressSpeaking = function(self)
  if Module.GVoice:IsPressButtonType(self._micButtonType) then
    Module.GVoice:SetMicrophoneButtonPress(true)
  end
end

-- Original source @SocialButton.lua, lines 430-435.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.UI.MainSocialUI.SocialButton][string:InitSoundWave]
SocialButton.InitSoundWave = function(self)
  self._swWave:SetScalarParameterValue("Numb", 24.0)
  self._swWave:SetScalarParameterValue("Speed", 8.0)
  self._swWave:SetScalarParameterValue("Width", 0.4)
  self:SetToPeaceSoundWave()
end

-- Original source @SocialButton.lua, lines 437-439.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.UI.MainSocialUI.SocialButton][string:SetToPeaceSoundWave]
SocialButton.SetToPeaceSoundWave = function(self)
  self._swWave:SetVectorParameterValue("RangeLength", Facade.ColorManager:GetLinerColor("LightPositive"))
end

-- Original source @SocialButton.lua, lines 441-443.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.UI.MainSocialUI.SocialButton][string:SetToIntenseSoundWave]
SocialButton.SetToIntenseSoundWave = function(self)
  self._swWave:SetVectorParameterValue("RangeLength", Facade.ColorManager:GetLinerColor("LightNegative"))
end

-- Original source @SocialButton.lua, lines 445-449.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.UI.MainSocialUI.SocialButton][string:OnSelectSpeakerStateUI]
SocialButton.OnSelectSpeakerStateUI = function(self, eSpeakerWidgetState)
  self:UpdateSpeakerState()
  self.__tempMicroPanel = nil
  self.__tempVoicePanel = nil
end

-- Original source @SocialButton.lua, lines 451-455.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.UI.MainSocialUI.SocialButton][string:OnSelectMicStateUI]
SocialButton.OnSelectMicStateUI = function(self, eMicWidgetState)
  self:UpdateMicState()
  self.__tempMicroPanel = nil
  self.__tempVoicePanel = nil
end

-- Original source @SocialButton.lua, lines 457-496.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.UI.MainSocialUI.SocialButton][string:RefreshGVoiceBtn]
SocialButton.RefreshGVoiceBtn = function(self)
  local _img = self:Wnd("Image", UIImage)
  if Module.GVoice:IsEnable() and Server.TeamServer:IsInTeam() and Server.TeamServer:GetTeamNum() > 1 then
    self._wtVoiceBtn:SetVisibility(ESlateVisibility.Visible)
    self._wtMicroBtn:SetVisibility(ESlateVisibility.Visible)
    local micbuttonType = Module.GVoice:GetMicrophoneButtonType()
    local speakerbuttonType = Module.GVoice:GetSpeakerButtonType()
    local microIcon = Module.GVoice:GetMicrophoneButtonImagePath(micbuttonType)
    local voiceIcon = Module.GVoice:GetSpeakerButtonImagePath(speakerbuttonType)
    self._wtMicroBtnIcon:AsyncSetImagePath(microIcon)
    self._wtVoiceBtnIcon:AsyncSetImagePath(voiceIcon)
  else
    self._wtVoiceBtn:SetVisibility(ESlateVisibility.Collapsed)
    self._wtMicroBtn:SetVisibility(ESlateVisibility.Collapsed)
    if self.__tempVoicePanel then
      self.__tempVoicePanel:TryClose(true)
      self.__tempVoicePanel = nil
    end
    if self.__tempMicroPanel then
      self.__tempMicroPanel:TryClose(true)
      self.__tempMicroPanel = nil
    end
    if _img then
      _img:Collapsed()
    end
  end
  if self:IsInTeamWithOthers() then
    self._wtRoleActionBtn:Visible()
    self._wtImgSplit:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self._wtRoleActionBtn:Collapsed()
    self._wtImgSplit:Collapsed()
  end
end

-- Original source @SocialButton.lua, lines 503-505.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.UI.MainSocialUI.SocialButton][string:UpdateMicState]
SocialButton.UpdateMicState = function(self)
  self:RefreshGVoiceBtn()
end

-- Original source @SocialButton.lua, lines 507-530.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.UI.MainSocialUI.SocialButton][string:_OnVoiceBtnClicked]
SocialButton.OnVoiceBtnClicked = function(self)
  logwarning("SocialButton:_OnVoiceBtnClicked")
  self.__tempMicroPanel = nil
  if self.__tempVoicePanel then
    self.__tempVoicePanel:TryClose(true)
    self.__tempVoicePanel = nil
    return
  end
  local anchor, center, offset = self:GetCorretSpeakPanelParam()
  Module.GVoice:OpenSpeakerPanel(self._wtVoiceBtn, function(_, uiIns)
    self.__tempVoicePanel = uiIns
    self._wtVoiceBtn:SetVisibility(ESlateVisibility.HitTestInvisible)
  end, self, anchor, center, offset, function()
    self:OnSelectSpeakerStateUI()
  end)
  if Module.BattlefieldEntry:IsInMPLobby() then
  end
end

-- Original source @SocialButton.lua, lines 546-568.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.UI.MainSocialUI.SocialButton][string:_OnMicroBtnClicked]
SocialButton.OnMicroBtnClicked = function(self)
  logwarning("SocialButton:_OnMicroBtnClicked")
  self.__tempVoicePanel = nil
  if self.__tempMicroPanel then
    self.__tempMicroPanel:TryClose(true)
    self.__tempMicroPanel = nil
    return
  end
  local anchor, center, offset = self:GetCorretMicPanelParam()
  Module.GVoice:OpenMicPanel(self._wtMicroBtn, function(_, uiIns)
    self.__tempMicroPanel = uiIns
    self._wtMicroBtn:SetVisibility(ESlateVisibility.HitTestInvisible)
  end, self, anchor, center, offset, function()
    self:OnSelectMicStateUI()
  end)
  if Module.BattlefieldEntry:IsInMPLobby() then
  end
end

-- Original source @SocialButton.lua, lines 572-583.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.UI.MainSocialUI.SocialButton][string:GetCorretMicPanelParam]
SocialButton.GetCorretMicPanelParam = function(self)
  local anchor = LuaGlobalConst.BOTTOM_RIGHT_VECTOR
  local center = LuaGlobalConst.TOP_RIGHT_VECTOR
  local offset = FVector2D(5, 5)
  anchor = self.ChatVoiceBtnAnchor or anchor
  center = self.ChatVoiceBtnCenter or center
  offset = self.ChatVoiceBtnOffset or offset
  return anchor, center, offset
end

-- Original source @SocialButton.lua, lines 585-592.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.UI.MainSocialUI.SocialButton][string:IsInTeamWithOthers]
SocialButton.IsInTeamWithOthers = function(self)
  local resultValue = false
  if Server.TeamServer and Server.TeamServer.IsInTeam and Server.TeamServer.GetTeamMatesNum then
    resultValue = Server.TeamServer:IsInTeam() and Server.TeamServer:GetTeamMatesNum() > 1
  end
  return resultValue
end

-- Original source @SocialButton.lua, lines 594-596.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.UI.MainSocialUI.SocialButton][string:_OnRoleActionClicked]
SocialButton.OnRoleActionClicked = function(self)
  Module.Chat.Config.evtChatHallActionSwitch:Invoke()
end

return SocialButton
