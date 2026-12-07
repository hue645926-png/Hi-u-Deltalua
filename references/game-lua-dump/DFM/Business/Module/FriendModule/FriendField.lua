-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.FriendModule.FriendField
-- Debug sources: @FriendField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FriendField = {}

-- Original source @FriendField.lua, lines 10-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendField][string:Ctor]
FriendField.Ctor = function(self)
  self._coldDownInvitePlayerList = {}
  self._timerHandleList = {}
  self._mainPanel = nil
  self._dynamicData = nil
  self._existHeroIds = nil
end

-- Original source @FriendField.lua, lines 22-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendField][string:ClearCoolDownPlayerList]
FriendField.ClearCoolDownPlayerList = function(self)
  loginfo("FriendField:ClearCoolDownPlayerList")
  self._coldDownInvitePlayerList = {}
end

-- Original source @FriendField.lua, lines 28-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendField][string:AddCoolDownPlayerList]
FriendField.AddCoolDownPlayerList = function(self, playerId, coolDownTime)
  loginfo("FriendField:AddCoolDownPlayerList")
  coolDownTime = setdefault(coolDownTime, Module.Friend.Config.DEFAULT_COLD_TIME)
  self._coldDownInvitePlayerList[playerId] = {playerId = playerId, coolDownTime = coolDownTime}
  self:_StartTimer(playerId, coolDownTime)
end

-- Original source @FriendField.lua, lines 36-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendField][string:GetCoolDownPlayerTime]
FriendField.GetCoolDownPlayerTime = function(self, playerId)
  loginfo("FriendField:GetCoolDownPlayerTime")
  if playerId and self._coldDownInvitePlayerList[playerId] then
    return self._coldDownInvitePlayerList[playerId].coolDownTime
  end
  return 0
end

-- Original source @FriendField.lua, lines 45-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendField][string:ReduceCoolDownTime]
FriendField.ReduceCoolDownTime = function(self, playerId)
  loginfo("FriendField:ReduceCoolDownTime")
  if self:GetCoolDownPlayerTime(playerId) > 0 then
    self._coldDownInvitePlayerList[playerId].coolDownTime = self._coldDownInvitePlayerList[playerId].coolDownTime - 1
    Module.Friend.Config.Events.evtOnFriendCoolDownTimeRefresh:Invoke(playerId)
  end
end

-- Original source @FriendField.lua, lines 54-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendField][string:_StartTimer]
FriendField.StartTimer = function(self, playerId, totalTime)
  loginfo("FriendField:_StartTimer")
  if self._timerHandleList[playerId] then
    self._timerHandleList[playerId]:Release()
  end
  self._timerHandleList[playerId] = Timer:NewIns(1, totalTime, playerId)
  self._timerHandleList[playerId]:AddListener(self.ReduceCoolDownTime, self)
  self._timerHandleList[playerId]:Start()
end

-- Original source @FriendField.lua, lines 65-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendField][string:GetPlayerCoolDownTimer]
FriendField.GetPlayerCoolDownTimer = function(self, playerId)
  loginfo("FriendField:GetPlayerCoolDownTimer")
  return self._timerHandleList[playerId]
end

-- Original source @FriendField.lua, lines 70-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendField][string:SetMainPanel]
FriendField.SetMainPanel = function(self, mainPanel)
  self._mainPanel = mainPanel
end

-- Original source @FriendField.lua, lines 74-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendField][string:GetMainPanel]
FriendField.GetMainPanel = function(self)
  return self._mainPanel
end

-- Original source @FriendField.lua, lines 79-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendField][string:OnClearField]
FriendField.OnClearField = function(self)
  self._mainPanel = nil
end

-- Original source @FriendField.lua, lines 84-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendField][string:OnDestroyField]
FriendField.OnDestroyField = function(self)
end

-- Original source @FriendField.lua, lines 88-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendField][string:GetIsDiscordBinded]
FriendField.GetIsDiscordBinded = function(self)
  return self._bIsDiscordBinded or false
end

-- Original source @FriendField.lua, lines 92-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendField][string:SetIsDiscordBinded]
FriendField.SetIsDiscordBinded = function(self, bIsDiscordBinded)
  self._bIsDiscordBinded = bIsDiscordBinded or false
end

-- Original source @FriendField.lua, lines 97-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendField][string:GetIsDiscordFriendBinded]
FriendField.GetIsDiscordFriendBinded = function(self)
  return self._bIsDiscordFriendBinded or false
end

-- Original source @FriendField.lua, lines 101-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendField][string:SetIsDiscordFriendBinded]
FriendField.SetIsDiscordFriendBinded = function(self, bIsDiscordFriendBinded)
  self._bIsDiscordFriendBinded = bIsDiscordFriendBinded or false
end

-- Original source @FriendField.lua, lines 106-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendField][string:GetIsManulBindDiscordFriend]
FriendField.GetIsManulBindDiscordFriend = function(self)
  return self.IsManulBindDiscordFriend or false
end

-- Original source @FriendField.lua, lines 110-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendField][string:SetIsManulBindDiscordFriend]
FriendField.SetIsManulBindDiscordFriend = function(self, IsManulBindDiscordFriend)
  self.IsManulBindDiscordFriend = IsManulBindDiscordFriend
end

-- Original source @FriendField.lua, lines 115-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendField][string:GetIsBindingDiscord]
FriendField.GetIsBindingDiscord = function(self)
  return self.IsBindingDiscord or false
end

-- Original source @FriendField.lua, lines 119-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendField][string:SetIsBindingDiscord]
FriendField.SetIsBindingDiscord = function(self, IsBindingDiscord)
  self.IsBindingDiscord = IsBindingDiscord
end

-- Original source @FriendField.lua, lines 124-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendField][string:GetDynamicData]
FriendField.GetDynamicData = function(self)
  return self._dynamicData
end

-- Original source @FriendField.lua, lines 128-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendField][string:SetDynamicData]
FriendField.SetDynamicData = function(self, dynamicData)
  self._dynamicData = dynamicData
end

-- Original source @FriendField.lua, lines 133-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendField][string:GetExistHeroIds]
FriendField.GetExistHeroIds = function(self)
  return self._existHeroIds
end

-- Original source @FriendField.lua, lines 137-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendField][string:SetExistHeroIds]
FriendField.SetExistHeroIds = function(self, existHeroIds)
  self._existHeroIds = existHeroIds
end

return FriendField
