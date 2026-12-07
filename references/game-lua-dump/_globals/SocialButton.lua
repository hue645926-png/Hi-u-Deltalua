-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @SocialButton.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SocialButton = {}

-- Original source @SocialButton.lua, lines 281-300.
-- First live path: PRIMARY.debug.registry[number:24589]
SocialButton.SocialButton = function(self)
  local function onSocialMainCreated(uiIns)
    Module.Mail.Field:SetSocialMainUIins(uiIns)
  end

  local chatInfo = Server.FrontEndChatServer:GetNewestChat()
  if chatInfo and chatInfo.sender.player_id ~= Server.AccountServer:GetPlayerId() and self:_ShowChatMsg(chatInfo) and (chatInfo.channel == ChatChannelType.PrivateChatFriend or chatInfo.channel == ChatChannelType.PrivateChatStanger) then
    Module.Chat.Field:SetChannel(chatInfo.channel)
    Module.Chat:ChatWithPlayer(chatInfo.sender)
  else
    Facade.UIManager:AsyncShowUI(UIName2ID.SocialMainPanel, onSocialMainCreated, nil, Module.Mail.Config.ESocialType.Chat)
  end
  if Module.BattlefieldEntry:IsInMPLobby() then
  else
  end
end

-- Original source @SocialButton.lua, lines 302-310.
-- First live path: PRIMARY.debug.registry[number:24591]
SocialButton.SocialButton__L302_310 = function(self)
  local player = Server.FrontEndChatServer:GetPrivateUnreadTopPlayer()
  if not player then
    self._wtBtnPrivateChat:Collapsed()
    return
  end
  local playerId = {
    player_id = player.player_id
  }
  Module.Chat:ChatWithPlayer(playerId)
end

-- Original source @SocialButton.lua, lines 351-365.
-- First live path: PRIMARY.debug.registry[number:24651][string:OnReleasePress]
SocialButton.OnReleasePress = function(self, bIsLongPress)
  if not bIsLongPress then
    logwarning("SocialButton open mic panel")
  elseif parent._shouldSetTeamPressMic then
    logwarning("SocialButton longpress end, close mic")
    Module.GVoice:SetMicrophoneButtonPress(false)
    parent._shouldSetTeamPressMic = false
    parent._wtVoiceAni:Collapsed()
  end
end

-- Original source @SocialButton.lua, lines 366-374.
-- First live path: PRIMARY.debug.registry[number:24651][string:OnLongPress]
SocialButton.OnLongPress = function(self)
  if Module.GVoice:IsPressButtonType(Module.GVoice:GetMicrophoneButtonType()) then
    logwarning("SocialButton OpenMic by longpress")
    parent._shouldSetTeamPressMic = true
    Module.GVoice:SetMicrophoneButtonPress(true)
    parent._wtVoiceAni:Visible()
  end
end

return SocialButton
