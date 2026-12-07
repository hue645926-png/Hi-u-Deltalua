-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.InviteMsgCell
-- Debug sources: @InviteMsgCell.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InviteMsgCell = {}

-- Original source @InviteMsgCell.lua, lines 7-9.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.InviteMsgCell][string:_AcceptCallback].<upvalue:log>
InviteMsgCell.AcceptCallback = function(...)
  print("", "[InviteMsgCell]", ...)
end

-- Original source @InviteMsgCell.lua, lines 19-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.InviteMsgCell][string:Ctor]
InviteMsgCell.Ctor = function(self)
  log("InviteMsgCell:Ctor")
  self._msgType = EMsgPanelType.kConvenientChat
  self._msg = ""
  self._inviteMsgsIndex = 0
  self._inviteInfo = {}
  self._wtContentTB = self:Wnd("ContentTB", UITextBlock)
  self._wtTeamPanel = self:Wnd("TeamPanel", UIWidgetBase)
end

-- Original source @InviteMsgCell.lua, lines 51-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.InviteMsgCell][string:OnInitExtraData]
InviteMsgCell.OnInitExtraData = function(self, inviteInfo, inviteMsgsIndex)
  log("InviteMsgCell:OnInitExtraData")
  self._inviteMsgsIndex = inviteMsgsIndex
  self:SetTeamInviteMsg(inviteInfo)
end

-- Original source @InviteMsgCell.lua, lines 57-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.InviteMsgCell][string:SetTeamInviteMsg]
InviteMsgCell.SetTeamInviteMsg = function(self, inviteInfo)
  log("InviteMsgCell:SetTeamInviteMsg")
  self._msgType = EMsgPanelType.kTeamInvite
  self._inviteInfo = inviteInfo
  local inviterNickName = inviteInfo.senderName
  local inviterId = inviteInfo.senderId
  local bAns = self._inviteInfo.bAns
  local content = string.format(Module.Chat.Config.Loc.InviteYouNextGame, inviterNickName)
  log("InviteMsgCell:SetTeamInviteMsg", content)
  self._wtContentTB:SetText(content)
  self._wtRefuseBtn = self:Wnd("WBP_CommonButtonV2S2_91", CommonButton)
  self._wtRefuseBtn:BindClickEvent(self._RefuseCallback, self)
  self._wtAcceptBtn = self:Wnd("WBP_CommonButtonV2S1_89", CommonButton)
  self._wtAcceptBtn:BindClickEvent(self._AcceptCallback, self)
  if bAns then
    self._wtTeamPanel:Collapsed()
  else
    self._wtTeamPanel:Visible()
  end
end

-- Original source @InviteMsgCell.lua, lines 82-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.InviteMsgCell][string:_RefuseCallback]
InviteMsgCell.RefuseCallback = function(self)
  local inviteInfo = self._inviteInfo
  local inviterNickName = inviteInfo.senderName
  local inviterId = inviteInfo.senderId
  local teamId = inviteInfo.teamId

  local function fOnCSTeamResponseInviteTRes(res)
    Server.ChatServer:AnsTeamInvite(self._inviteMsgsIndex)
    Server.TeamServer:Response2InviteReq(teamId, inviterId, false)
    self._wtTeamPanel:Collapsed()
  end

  log("_RefuseCallback", inviterId, inviterNickName)
  Server.TeamServer:Response2InviteReq(teamId, inviterId, false, fOnCSTeamResponseInviteTRes)
  Module.Chat.Config.evtOnChatMsgCellClicked:Invoke()
end

-- Original source @InviteMsgCell.lua, lines 99-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.InviteMsgCell][string:_AcceptCallback]
InviteMsgCell.AcceptCallback__L99_116 = function(self)
  local inviteInfo = self._inviteInfo
  local inviterNickName = inviteInfo.SenderName
  local inviterId = inviteInfo.SenderId
  local teamId = inviteInfo.TeamId

  local function fOnCSTeamResponseInviteTRes(res)
    Server.ChatServer:AnsTeamInvite(self._inviteMsgsIndex)
    Server.TeamServer:Response2InviteReq(teamId, inviterId, true)
    self._wtTeamPanel:Collapsed()
  end

  log("_AcceptCallback", inviterId, inviterNickName)
  Server.TeamServer:Response2InviteReq(teamId, inviterId, true, fOnCSTeamResponseInviteTRes)
  Module.Chat.Config.evtOnChatMsgCellClicked:Invoke()
end

return InviteMsgCell
