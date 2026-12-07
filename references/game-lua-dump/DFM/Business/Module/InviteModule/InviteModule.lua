-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InviteModule.InviteModule
-- Debug sources: @InviteModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InviteModule = {}

-- Original source @InviteModule.lua, lines 20-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InviteModule.InviteModule][string:OnInitModule]
InviteModule.OnInitModule = function(self)
end

-- Original source @InviteModule.lua, lines 37-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InviteModule.InviteModule][string:OnDestroyModule]
InviteModule.OnDestroyModule = function(self)
  self:CloseMainPanel()
  self:RemoveAllLuaEvent()
end

-- Original source @InviteModule.lua, lines 43-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InviteModule.InviteModule][string:OnGameFlowChangeLeave]
InviteModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
end

-- Original source @InviteModule.lua, lines 62-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InviteModule.InviteModule][string:OnLoadingLogin2Frontend]
InviteModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
end

-- Original source @InviteModule.lua, lines 76-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InviteModule.InviteModule][string:ShowMainPanel]
InviteModule.ShowMainPanel = function(self, ...)
  return InviteLogic.ShowMainPanelProcess(...)
end

-- Original source @InviteModule.lua, lines 80-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InviteModule.InviteModule][string:CloseMainPanel]
InviteModule.CloseMainPanel = function(self)
  return InviteLogic.CloseMainPanelProcess()
end

-- Original source @InviteModule.lua, lines 84-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InviteModule.InviteModule][string:DoSomeThing]
InviteModule.DoSomeThing = function(self, ...)
  return InviteLogic.DoSomeThingProcess(...)
end

-- Original source @InviteModule.lua, lines 88-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InviteModule.InviteModule][string:ApplyNoTargetChannelInvite]
InviteModule.ApplyNoTargetChannelInvite = function(self, callback)
  local inviteCallbackIns = CreateCallBack(function()
    local loginChannel = Server.SDKInfoServer:GetChannel()
    if loginChannel == EChannelType.kChannelWechat then
      self:InviteByWeChat()
      Server.FrontEndChatServer:ReqReportShareLog(Module.Share.Config.ESocialShareSceneEnum.WechatNoTargetInvite, Module.Share.Config.EShareButtonType.WeChatFriend)
    elseif loginChannel == EChannelType.kChannelQQ then
      self:InviteByQQFromClient()
      Server.FrontEndChatServer:ReqReportShareLog(Module.Share.Config.ESocialShareSceneEnum.QQNoTargetInvite, Module.Share.Config.EShareButtonType.QQFriend)
    end
  end, self)
  if Server.AccountServer:IsInTeam() then
    inviteCallbackIns()
  else
    Module.Team:CreateTeam(1, function()
      inviteCallbackIns()
    end)
  end
  Module.Share:ApplyReceiveFirstShareReward()
end

-- Original source @InviteModule.lua, lines 115-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InviteModule.InviteModule][string:ApplyTargetChannelInvite]
InviteModule.ApplyTargetChannelInvite = function(self, playerId, callback)
  local inviteCallbackIns = CreateCallBack(function()
    local loginChannel = Server.SDKInfoServer:GetChannel()
    if loginChannel == EChannelType.kChannelWechat then
      self:InviteByWeChat(playerId)
      Server.FrontEndChatServer:ReqReportShareLog(Module.Share.Config.ESocialShareSceneEnum.WechatTargetInvite, Module.Share.Config.EShareButtonType.WeChatFriend)
    elseif loginChannel == EChannelType.kChannelQQ then
      self:InviteByQQ(playerId)
      Server.FrontEndChatServer:ReqReportShareLog(Module.Share.Config.ESocialShareSceneEnum.QQTargetInvite, Module.Share.Config.EShareButtonType.QQFriend)
    end
    Module.Invite.Field:AddInvitedId(playerId)
  end, self)
  if Server.AccountServer:IsInTeam() then
    inviteCallbackIns()
  else
    Module.Team:CreateTeam(1, function()
      inviteCallbackIns()
    end)
  end
  Module.Share:ApplyReceiveFirstShareReward()
end

-- Original source @InviteModule.lua, lines 143-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InviteModule.InviteModule][string:CanSupportInviteByPlayerId]
InviteModule.CanSupportInviteByPlayerId = function(self, playerId)
  return not Module.Invite.Field:IsPlayerInInvitedIds(playerId)
end

-- Original source @InviteModule.lua, lines 147-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InviteModule.InviteModule][string:ClearTargetChannelInviteIds]
InviteModule.ClearTargetChannelInviteIds = function(self)
  Module.Invite.Field:ClearInvitedIds()
end

-- Original source @InviteModule.lua, lines 151-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InviteModule.InviteModule][string:InviteByWeChat]
InviteModule.InviteByWeChat = function(self, playerId)
  local teamId = Server.TeamServer:GetTeamID() or 0
  logerror("[v_dzhanshen]111 InviteModule:InviteByWeChat playerId=" .. (playerId and tostring(LuaUint64.new(playerId)) or "nil") .. " teamId=" .. tostring(LuaUint64.new(teamId)))
  InviteLogic.InviteByWeChat(playerId, teamId)
end

-- Original source @InviteModule.lua, lines 157-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InviteModule.InviteModule][string:InviteByQQ]
InviteModule.InviteByQQ = function(self, playerId)
  local teamId = Server.TeamServer:GetTeamID() or 0
  logerror("[v_dzhanshen] InviteModule:InviteByQQ playerId=" .. (playerId and tostring(LuaUint64.new(playerId)) or "nil") .. " teamId=" .. tostring(LuaUint64.new(teamId)))
  InviteLogic.InviteByQQ(playerId, teamId)
end

-- Original source @InviteModule.lua, lines 163-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InviteModule.InviteModule][string:InviteByQQFromClient]
InviteModule.InviteByQQFromClient = function(self)
  local teamId = Server.TeamServer:GetTeamID() or 0
  logerror("[v_dzhanshen] InviteModule:InviteByQQFromClient teamId=" .. tostring(LuaUint64.new(teamId)))
  InviteLogic.InviteByQQFromClient(teamId)
end

return InviteModule
