-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.HD.ChatText_PC
-- Debug sources: @ChatText_PC.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ChatText_PC = {}

-- Original source @ChatText_PC.lua, lines 18-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.ChatText_PC][string:Ctor]
ChatText_PC.Ctor = function(self)
  self._wtText = self:Wnd("RichTextBlock_1", UITextBlock)
  self._lastSocketTime = nil
end

-- Original source @ChatText_PC.lua, lines 25-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.ChatText_PC][string:OnShow]
ChatText_PC.OnShow = function(self)
  local function f()
    local geometry = self:GetCachedGeometry()
    
    local size = geometry:GetLocalSize()
    if size.Y > 1 then
      Module.Chat.Field:SetChatTextHeight(size.Y)
    end
  end

  Timer.DelayCall(0.1, f, self)
end

-- Original source @ChatText_PC.lua, lines 37-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.ChatText_PC][string:OnHide]
ChatText_PC.OnHide = function(self)
  self:RemoveLuaEvent(Module.Chat.Config.evtInGameTeamInviteUpdate, self.UpdateTeamInviteState)
end

-- Original source @ChatText_PC.lua, lines 41-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.ChatText_PC][string:UpdateTeamInviteState]
ChatText_PC.UpdateTeamInviteState = function(self, reason, startIndexVal)
  if self.mMapIndex == nil then
    return
  end
  self:SetTeamInviteStateTxt()
end

-- Original source @ChatText_PC.lua, lines 52-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.ChatText_PC][string:SetInfo]
ChatText_PC.SetInfo = function(self, txtInfo, msgPanel)
  if txtInfo.msgType == ChatMsgType.TeamInvite then
    local shouldDisplayQuick = true
    if msgPanel and msgPanel.bInOperation then
      shouldDisplayQuick = false
    end
    self:SetTeamInviteInfo(txtInfo, shouldDisplayQuick)
    if isvalid(msgPanel) then
      self:AddLuaEvent(msgPanel.evtHideOperationPanel, self._OnHideOperationPanel, self)
      self.showTime = msgPanel.newMsgShowTime
      if msgPanel.bInOperation then
        self:BP_ManualAnimShowText(99999, 10)
      else
        self:BP_ManualAnimShowText(self.showTime, self:GetAnimShowTextDiff())
      end
    end
    return
  else
    self.mMapIndex = nil
    self:RemoveLuaEvent(Module.Chat.Config.evtInGameTeamInviteUpdate, self.UpdateTeamInviteState)
  end
  self.txtInfoTable = txtInfo
  local showTxt = ""
  local content = txtInfo.content
  if txtInfo.msg and txtInfo.msg.msg_type == ChatMsgType.PresetStr then
    content = ChatLogic.ResolvePresetChat(txtInfo.msg.preset_msg)
  end
  if IsPS5Family() then
    local playerOnlineId = self:GetPS5OnlineIdByOpenId(self.txtInfoTable.senderId)
    if playerOnlineId ~= nil and self.txtInfoTable.senderName ~= nil then
      self.txtInfoTable.senderName = playerOnlineId
    end
  end
  if ChatLogic.IsInGameStage() then
    local name = ChatLogic.GetPlayerName(self.txtInfoTable.senderId)
    if name ~= "" then
      self.txtInfoTable.senderName = ChatLogic.GetPlayerName(self.txtInfoTable.senderId)
    end
  end
  if isvalid(msgPanel) then
    showTxt = self:SetInfoStyle_PCGame(content)
  else
    showTxt = self:SetInfoStyle_PC(content)
  end
  local bChangeTxt = self.showTxt ~= nil and self.showTxt ~= showTxt
  self.showTxt = showTxt
  self._wtText:SetText(self.showTxt)
  if isvalid(msgPanel) then
    self:AddLuaEvent(msgPanel.evtHideOperationPanel, self._OnHideOperationPanel, self)
    self.showTime = msgPanel.newMsgShowTime
    if msgPanel.bInOperation then
      self:BP_ManualAnimShowText(99999, 10)
    else
      self:BP_ManualAnimShowText(self.showTime, self:GetAnimShowTextDiff())
    end
  end
end

-- Original source @ChatText_PC.lua, lines 136-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.ChatText_PC][string:SetTeamInviteInfo]
ChatText_PC.SetTeamInviteInfo = function(self, txtInfo, shouldDisplayQuick)
  self.mMapIndex = txtInfo.mapIndex
  self:AddLuaEvent(Module.Chat.Config.evtInGameTeamInviteUpdate, self.UpdateTeamInviteState, self)
  self:SetTeamInviteStateTxt(shouldDisplayQuick)
end

-- Original source @ChatText_PC.lua, lines 142-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.ChatText_PC][string:SetTeamInviteStateTxt]
ChatText_PC.SetTeamInviteStateTxt = function(self, shouldDisplayQuick)
  local dataValue = Module.Team.Field.GameTeamInviteViewModel:GetCacheData(self.mMapIndex)
  if dataValue and self._wtText then
    shouldDisplayQuick = dataValue.custom_invitestate == Module.Team.Config.InGameInviteStateEnum.PendingRes and shouldDisplayQuick or false
    self._wtText:SetText(ChatLogic.InGameInviteChatMsgMake(dataValue, false, shouldDisplayQuick))
  end
end

-- Original source @ChatText_PC.lua, lines 150-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.ChatText_PC][string:SetInfoStyle_PCGame]
ChatText_PC.SetInfoStyle_PCGame = function(self, content)
  local chatType = self.txtInfoTable.chatType or DSChatType.DSChatTeam
  local showTxt = ""
  local senderName = ChatLogic.GetNameWithTeamPrefixInCommander(self.txtInfoTable.senderId, self.txtInfoTable.senderName, chatType == DSChatType.DSChatCamp)
  if chatType == DSChatType.DSChatCamp then
    showTxt = string.format("<customstyle color=\"Color_CampNPC\">%s：</>%s", senderName, content)
  else
    showTxt = string.format("<customstyle color=\"Color_Chat_Team\">%s：</>%s", senderName, content)
  end
  showTxt = ChatLogic.AddCommanderPrefix(self.txtInfoTable.senderId, showTxt, chatType == DSChatType.DSChatCamp)
  return showTxt
end

-- Original source @ChatText_PC.lua, lines 169-186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.ChatText_PC][string:SetInfoStyle_PC]
ChatText_PC.SetInfoStyle_PC = function(self, content)
  local showTxt = ""
  if self.txtInfoTable.senderId == Server.AccountServer:GetPlayerId() then
    showTxt = string.format("<customstyle color=\"Color_Highlight01\">%s：</>%s", self.txtInfoTable.senderName, content)
  elseif self.txtInfoTable.senderName then
    if self.txtInfoTable.channel then
      showTxt = string.format(EChatChannel2XML[self.txtInfoTable.channel], self.txtInfoTable.senderName, content)
    else
      showTxt = string.format("%s：%s", self.txtInfoTable.senderName, content)
    end
  else
    showTxt = content
  end
  return showTxt
end

-- Original source @ChatText_PC.lua, lines 188-191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.ChatText_PC][string:_OnHideOperationPanel]
ChatText_PC.OnHideOperationPanel = function(self)
  self:BP_ManualAnimShowText(self.showTime, self:GetAnimShowTextDiff())
end

-- Original source @ChatText_PC.lua, lines 193-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.ChatText_PC][string:GetAnimShowTextDiff]
ChatText_PC.GetAnimShowTextDiff = function(self)
  local function SpecialHandle()
    if self._lastSocketTime and self.txtInfoTable and self.txtInfoTable.recvTime then
      return self._lastSocketTime - self.txtInfoTable.recvTime
    else
      return 0
    end
  end

  self._lastSocketTime = TimeUtil:GetCurrentTime()
  return SpecialHandle()
end

-- Original source @ChatText_PC.lua, lines 224-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.ChatText_PC][string:GetPS5OnlineIdByOpenId]
ChatText_PC.GetPS5OnlineIdByOpenId = function(self, openId)
  if IsPS5Family() then
    local UDFMOnlineIdentityManager = import("DFMOnlineIdentityManager")
    local DFMOnlineIdentityManager = UDFMOnlineIdentityManager.Get(GetGameInstance())
    if DFMOnlineIdentityManager then
      local PS5OnlineId = DFMOnlineIdentityManager:GetPlayerPlatformIdByOpenId(openId)
      if not string.isempty(PS5OnlineId) then
        return PS5OnlineId
      end
    end
  end
  return nil
end

return ChatText_PC
