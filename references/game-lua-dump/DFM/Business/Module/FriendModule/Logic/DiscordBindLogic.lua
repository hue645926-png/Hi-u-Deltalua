-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.FriendModule.Logic.DiscordBindLogic
-- Debug sources: @DiscordBindLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DiscordBindLogic = {}

-- Original source @DiscordBindLogic.lua, lines 19-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.DiscordBindLogic][string:InitDiscordBindLogic]
DiscordBindLogic.InitDiscordBindLogic = function()
  if GameFriendMgr and IsBuildRegionGlobal() and not IsInEditor() then
    Module.Login.Config.Events.evtOnLoginSuccess:AddListener(DiscordBindLogic.QueryUserInfo)
    UGameLoginIns.OnLoginQueryUserInfoRetDelegate:Add(DiscordBindLogic.CheckDiscordBindInfo)
    GameFriendMgr.OnDiscordBaseResultNotifyEvent:Add(DiscordBindLogic.OnDiscordFriendAuthorizeResult)
  end
end

-- Original source @DiscordBindLogic.lua, lines 28-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.DiscordBindLogic][string:DeInitDiscordBindLogic]
DiscordBindLogic.DeInitDiscordBindLogic = function()
  if GameFriendMgr and IsBuildRegionGlobal() then
    UGameLoginIns.OnLoginQueryUserInfoRetDelegate:Clear()
    GameFriendMgr.OnDiscordBaseResultNotifyEvent:Clear()
  end
end

-- Original source @DiscordBindLogic.lua, lines 39-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.DiscordBindLogic][string:QueryUserInfo]
DiscordBindLogic.QueryUserInfo = function()
  return UGameLoginIns:QueryUserInfo()
end

-- Original source @DiscordBindLogic.lua, lines 73-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.DiscordBindLogic][string:DiscordBindFriend]
DiscordBindLogic.DiscordBindFriend = function()
  loginfo("DiscordBindLogic.DiscordBindFriend Manual Bind")
  Module.Friend.Field:SetIsManulBindDiscordFriend(true)
  Module.Friend.Field:SetIsBindingDiscord(true)
  DiscordBindLogic.evtDiscordBindFriendSuccess:Invoke()
  return UGameFriend.DiscordAuthorize()
end

-- Original source @DiscordBindLogic.lua, lines 82-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.DiscordBindLogic][string:CheckDiscordFriendBindState]
DiscordBindLogic.CheckDiscordFriendBindState = function()
  local bIsDiscordBinded = Module.Friend.Field:GetIsDiscordBinded()
  local bIsFriendBinded = Module.Friend.Field:GetIsDiscordFriendBinded()
  loginfo("DiscordBindLogic.CheckDiscordFriendBindState bIsDiscordBinded:", bIsDiscordBinded)
  loginfo("DiscordBindLogic.CheckDiscordFriendBindState bIsFriendBinded:", bIsFriendBinded)
  if bIsDiscordBinded and not bIsFriendBinded then
    loginfo("DiscordBindLogic.CheckDiscordFriendBindState Auto Bind")
    Module.Friend.Field:SetIsBindingDiscord(true)
    return UGameFriend.DiscordAuthorize()
  end
end

return DiscordBindLogic
