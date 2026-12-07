-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.Children.ChatAppoint
-- Debug sources: @ChatAppoint.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ChatAppoint = {}

-- Original source @ChatAppoint.lua, lines 10-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatAppoint][string:Ctor]
ChatAppoint.Ctor = function(self)
  self._wtTextName = self:Wnd("DFTextBlock_399", UITextBlock)
  self._wtTextState = self:Wnd("DFTextBlock", UITextBlock)
  self._wtPlayerIcon = self:Wnd("WBP_CommonHeadIcon", CommonHeadIcon)
  self._wtBtnTeam = self:Wnd("WBP_CommonButtonV2S1_85", DFCommonButtonOnly)
  self._wtBtnTeam:Event("OnClicked", self._OnBtnTeamClick, self)
end

-- Original source @ChatAppoint.lua, lines 19-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatAppoint][string:OnOpen]
ChatAppoint.OnOpen = function(self)
  self:AddLuaEvent(Module.Chat.Config.evtFriendStateUpdate, self._UpdateInfo, self)
end

-- Original source @ChatAppoint.lua, lines 23-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatAppoint][string:SetInfo]
ChatAppoint.SetInfo = function(self, chatMsg, playerInfo)
  self._chatMsg = chatMsg
  self._playerInfo = playerInfo
  self._wtTextName:SetText(self._playerInfo.nick_name)
  self._wtPlayerIcon:InitPortrait(self._playerInfo, HeadIconType.HeadNore)
  self:RefreshMapInfo()
  self._wtBtnTeam:SetIsEnabledStyle(not chatMsg.bHandle)
end

-- Original source @ChatAppoint.lua, lines 33-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatAppoint][string:_UpdateInfo]
ChatAppoint.UpdateInfo = function(self, playerInfo)
  if not self._playerInfo or playerInfo.player_id ~= self._playerInfo.player_id then
    return
  end
  self._playerInfo = playerInfo
  self:RefreshMapInfo()
end

-- Original source @ChatAppoint.lua, lines 41-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatAppoint][string:RefreshMapInfo]
ChatAppoint.RefreshMapInfo = function(self)
  self._state = Module.Social:GetOnlinePlayerStateFromStateCode(self._playerInfo.state)
  if self._state == GlobalPlayerStateEnums.EPlayerState_InMatch or self._state == GlobalPlayerStateEnums.EPlayerState_InTeam and self._playerInfo.member_num > 1 then
    if self._state == GlobalPlayerStateEnums.EPlayerState_InMatch then
      self._wtTextState:SetText(Module.Chat.Config.Loc.InMatch)
    else
      self._wtTextState:SetText(Module.Chat.Config.Loc.InTeam)
    end
  elseif self._state == GlobalPlayerStateEnums.EPlayerState_Offline then
    self._wtTextState:SetText(Module.Chat.Config.Loc.OffLine)
  else
    self._wtTextState:SetText(Module.Chat.Config.Loc.OnLine)
  end
  self._wtTextState:SetColorAndOpacity(Module.Social:GetPlayerStateColor(self._state))
end

-- Original source @ChatAppoint.lua, lines 57-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatAppoint][string:SetMapName]
ChatAppoint.SetMapName = function(self)
  local duration = math.ceil((os.time() - self._playerInfo.fighting_time) / 60.0)
  local modeName = Module.Social:GetMapNameByMatchModes(self._playerInfo.mode_info_array)
  self._wtTextState:SetText(string.format(Module.Social.Config.Loc.PlayerState_InMatch, modeName, duration))
end

-- Original source @ChatAppoint.lua, lines 63-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatAppoint][string:_OnBtnTeamClick]
ChatAppoint.OnBtnTeamClick = function(self)
  local content = tostring(Module.Chat.Config.Loc.AppointContent)
  Server.FrontEndChatServer:ChatAppointSend(self._playerInfo.player_id, content)
  self._wtBtnTeam:SetIsEnabledStyle(false)
  self._chatMsg.bHandle = true
end

-- Original source @ChatAppoint.lua, lines 70-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatAppoint][string:OnClose]
ChatAppoint.OnClose = function(self)
end

return ChatAppoint
