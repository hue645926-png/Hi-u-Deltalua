-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.MailModule.MailModule
-- Debug sources: @MailModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MailModule = {}

-- Original source @MailModule.lua, lines 13-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.MailModule][string:Ctor]
MailModule.Ctor = function(self)
end

-- Original source @MailModule.lua, lines 17-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.MailModule][string:OnInitModule]
MailModule.OnInitModule = function(self)
  self:AddLuaEvent(Server.MailServer.Events.evtFetchMailTipsDuration, self.FetchMailTips, self)
end

-- Original source @MailModule.lua, lines 29-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.MailModule][string:OnLoadingLogin2Frontend]
MailModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
  MailLoadLogic.OnLoadingLogin2FrontendProcess(gameFlowType)
  Server.MailServer:FetchServerData()
  LocalizeTool.GetTransStr("LOC_SystemMail,xxx")
end

-- Original source @MailModule.lua, lines 36-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.MailModule][string:OnLoadingGame2Frontend]
MailModule.OnLoadingGame2Frontend = function(self, gameFlowType)
  MailLoadLogic.OnLoadingGame2FrontendProcess(gameFlowType)
end

-- Original source @MailModule.lua, lines 41-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.MailModule][string:OnLoadingFrontend2Game]
MailModule.OnLoadingFrontend2Game = function(self, gameFlowType)
  MailLoadLogic.OnLoadingFrontend2GameProcess(gameFlowType)
end

-- Original source @MailModule.lua, lines 46-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.MailModule][string:NotifyNewInvite]
MailModule.NotifyNewInvite = function(self, inviteInfo)
  Server.MailServer:AddMsgInfo(inviteInfo)
end

-- Original source @MailModule.lua, lines 50-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.MailModule][string:ShowMainPanel]
MailModule.ShowMainPanel = function(self, socialType)
  local function onSocialMainCreated(uiIns)
    Module.Mail.Field:SetSocialMainUIins(uiIns)
  end

  if socialType == Module.Mail.Config.ESocialType.Friend then
    Module.Recruit:ShowMainPanel()
  elseif IsHD() then
    loginfo("MailModule_ShowMainPanel:evtOpenPCChatPanelByEnter broadcast")
    Module.Chat.Config.evtOpenPCChatPanelByEnter:Invoke()
  else
    Facade.UIManager:AsyncShowUI(UIName2ID.SocialMainPanel, onSocialMainCreated, nil, socialType)
  end
end

-- Original source @MailModule.lua, lines 67-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.MailModule][string:ShowPrivateChatPanel]
MailModule.ShowPrivateChatPanel = function(self)
  local uiIns = Module.Mail.Field:GetSocialMainUIins()
  if uiIns then
    uiIns:UnregisterReddot()
    uiIns:ChangeToPrivateChat()
    return
  end

  local function onSocialMainCreated(uiIns)
    uiIns:ChangeToPrivateChat()
    Module.Mail.Field:SetSocialMainUIins(uiIns)
  end

  local socialType = Module.Mail.Config.ESocialType.Chat
  Facade.UIManager:AsyncShowUI(UIName2ID.SocialMainPanel, onSocialMainCreated, nil, socialType, 1)
end

-- Original source @MailModule.lua, lines 83-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.MailModule][string:GetSocialMainUIins]
MailModule.GetSocialMainUIins = function(self)
  return self.Field:GetSocialMainUIins()
end

-- Original source @MailModule.lua, lines 87-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.MailModule][string:FetchMailTips]
MailModule.FetchMailTips = function(self, duration)
  loginfo("MailModule FetchMailTips after", duration, "s")
  duration = math.min(duration, 600)
  Timer.DelayCall(duration, function()
    Server.MailServer:FetchServerData()
  end)
end

-- Original source @MailModule.lua, lines 95-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.MailModule][string:OnDestroyModule]
MailModule.OnDestroyModule = function(self)
  self:RemoveLuaEvent(Server.MailServer.Events.evtFetchMailTipsDuration)
end

-- Original source @MailModule.lua, lines 99-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.MailModule][string:ShowMailPanel]
MailModule.ShowMailPanel = function(self)
  MailLogic.ShowMailPanel()
end

-- Original source @MailModule.lua, lines 103-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.MailModule][string:ShowFriendPanel]
MailModule.ShowFriendPanel = function(self)
  MailLogic.ShowFriendPanel()
end

-- Original source @MailModule.lua, lines 108-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.MailModule][string:ShowChatPanel]
MailModule.ShowChatPanel = function(self)
  MailLogic.ShowChatPanel()
end

-- Original source @MailModule.lua, lines 112-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.MailModule][string:PreProcess]
MailModule.PreProcess = function(self, url)
  return MailLogic.PreProcess(url)
end

-- Original source @MailModule.lua, lines 116-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.MailModule][string:ReceiveAll]
MailModule.ReceiveAll = function(self, mailType, bIsAuction)
  return MailOparetionLogic.OnReceiveAllGiftsClick(true, mailType, bIsAuction)
end

return MailModule
