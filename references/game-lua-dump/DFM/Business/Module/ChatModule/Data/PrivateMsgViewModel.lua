-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.Data.PrivateMsgViewModel
-- Debug sources: @PrivateMsgViewModel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PrivateMsgViewModel = {}

-- Original source @PrivateMsgViewModel.lua, lines 11-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.PrivateMsgViewModel][string:Ctor]
PrivateMsgViewModel.Ctor = function(self)
  self._mOrderedCache = {}
  self._msgCache = {}
  self._chatPlayerId = nil
  self._mCacheMax = 3
  self._mCacheIds = {}
  self.mMaxMsgNum = 200
  self:AddListeners()
end

-- Original source @PrivateMsgViewModel.lua, lines 21-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.PrivateMsgViewModel][string:AddListeners]
PrivateMsgViewModel.AddListeners = function(self)
  self:AddLuaEvent(Server.FrontEndChatServer.Events.evtChatFriendChange, self.OnChatFriendChange, self)
  self:AddLuaEvent(Server.FrontEndChatServer.Events.evtPrivateMsgUpdateSucceed, self.AddSingleCache, self)
  self:AddLuaEvent(Server.FrontEndChatServer.Events.evtReceiveNewChatPrivate, self.AppendNewMsgForCache, self)
  self:AddLuaEvent(Server.FrontEndChatServer.Events.evtChatRemoveSpeech, self.RemoveAllSingleCache, self)
  self:AddLuaEvent(Server.FrontEndChatServer.Events.evtPrivateMsgRemove, self.RemoveSingleCache, self)
  if IsHD() then
    self:AddLuaEvent(Server.FrontEndChatServer.Events.evtPrivatePCFirstGetSucceed, self.OnPrivateMsgFirstGetSucceed, self)
  end
end

-- Original source @PrivateMsgViewModel.lua, lines 34-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.PrivateMsgViewModel][string:OnChatFriendChange]
PrivateMsgViewModel.OnChatFriendChange = function(self, info, isClickChat)
  if info ~= nil then
    self._chatPlayerId = info.player_id
    if isClickChat then
      self:AddPrivateInfoCache_PC(info.player_id, info)
    else
      self:AddPrivateInfoCache_PC(info.player_id)
    end
  end
  Module.Chat.Config.evtChatFriendModelChange:Invoke(info)
end

-- Original source @PrivateMsgViewModel.lua, lines 46-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.PrivateMsgViewModel][string:AddSingleCache]
PrivateMsgViewModel.AddSingleCache = function(self, playerId, cacheData)
  self:RemoveSingleCache(playerId)
  if cacheData then
    self._msgCache[playerId] = {}
    for _, value in ipairs(cacheData) do
      table.insert(self._msgCache[playerId], value)
    end
  end
  Module.Chat.Config.evtPrivateMsgUpdateSucceed:Invoke(playerId)
end

-- Original source @PrivateMsgViewModel.lua, lines 59-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.PrivateMsgViewModel][string:AppendNewMsgForCache]
PrivateMsgViewModel.AppendNewMsgForCache = function(self, playerId, newMsg, playerInfo)
  if not IsHD() then
    if self._msgCache[playerId] == nil then
      self._msgCache[playerId] = {}
    end
    table.insert(self._msgCache[playerId], newMsg)
  else
    newMsg.custom_chat_channel = ChatChannelType.PrivateChatFriend
    table.insert(self._mOrderedCache, newMsg)
    self._mOrderedCache = ChatLogic.ExtractLastNMsgList_PC(self._mOrderedCache, self.mMaxMsgNum)
    ChatLogic.RefreshPCTimeTipFlags(self._mOrderedCache)
  end
  self:AddPrivateInfoCache_PC(playerId, playerInfo)
  if playerInfo then
    self:CheckIsTheNewStrangerAndInit_PC(playerInfo)
  end
  self._msgCache = ChatLogic.ExtractLastNMsgList_PC(self._msgCache, self.mMaxMsgNum)
  Module.Chat.Config.evtModelReceiveNewChatPrivate:Invoke(playerId)
end

-- Original source @PrivateMsgViewModel.lua, lines 86-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.PrivateMsgViewModel][string:RemoveAllSingleCache]
PrivateMsgViewModel.RemoveAllSingleCache = function(self, playerIdList)
  for playerId, _ in ipairs(playerIdList) do
    self:RemoveSingleCache(playerId)
  end
  Module.Chat.Config.evtModelChatRemoveSpeech:Invoke(playerIdList)
end

-- Original source @PrivateMsgViewModel.lua, lines 94-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.PrivateMsgViewModel][string:RemoveSingleCache]
PrivateMsgViewModel.RemoveSingleCache = function(self, playerId)
  if not IsHD() then
    if self._msgCache[playerId] ~= nil then
      self._msgCache[playerId] = nil
    end
  else
    local result = {}
    local tempRecord = {}
    for index, _ in ipairs(self._mOrderedCache) do
      tempRecord[index] = 1
    end
    for index, value in ipairs(self._mOrderedCache) do
      if not tempRecord[index] then
        table.insert(result, value)
      end
    end
    self._mOrderedCache = result
  end
end

-- Original source @PrivateMsgViewModel.lua, lines 117-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.PrivateMsgViewModel][string:OnPrivateMsgFirstGetSucceed]
PrivateMsgViewModel.OnPrivateMsgFirstGetSucceed = function(self, chatinfoList)
  self._mOrderedCache = {}
  for _, value in ipairs(chatinfoList) do
    local msg = value.content
    msg.custom_chat_channel = ChatChannelType.PrivateChatFriend
    table.insert(self._mOrderedCache, msg)
    self:AddPrivateInfoCache_PC(value.sender.player_id, value.sender)
  end
  self._mOrderedCache = ChatLogic.ExtractLastNMsgList_PC(self._mOrderedCache, self.mMaxMsgNum)
  ChatLogic.RefreshPCTimeTipFlags(self._mOrderedCache)
  Module.Chat.Config.evtPrivateMsgFirstGetSucceed:Invoke()
end

-- Original source @PrivateMsgViewModel.lua, lines 136-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.PrivateMsgViewModel][string:GetChatListById]
PrivateMsgViewModel.GetChatListById = function(self, playerId)
  if self._msgCache[playerId] == nil then
    self._msgCache[playerId] = {}
  end
  return self._msgCache[playerId]
end

-- Original source @PrivateMsgViewModel.lua, lines 143-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.PrivateMsgViewModel][string:GetOrderedCacheChat]
PrivateMsgViewModel.GetOrderedCacheChat = function(self)
  return self._mOrderedCache
end

-- Original source @PrivateMsgViewModel.lua, lines 147-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.PrivateMsgViewModel][string:GetCurChatPlayerId]
PrivateMsgViewModel.GetCurChatPlayerId = function(self)
  return self._chatPlayerId
end

-- Original source @PrivateMsgViewModel.lua, lines 152-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.PrivateMsgViewModel][string:AddPrivateInfoCache_PC]
PrivateMsgViewModel.AddPrivateInfoCache_PC = function(self, playerId, playerInfo)
  if not IsHD() then
    return
  end
  if playerId == Server.AccountServer:GetPlayerId() then
    return
  end
  if self:IsTheRepeatedPlayer_PC(playerId) then
    return
  end
  self:CheckIsTheNewStrangerAndInit_PC(playerInfo)
  table.insert(self._mCacheIds, playerId)
  if #self._mCacheIds > self._mCacheMax then
    table.remove(self._mCacheIds, 1)
  end
  self:PresetTheChatPlayer_PC(playerId)
end

-- Original source @PrivateMsgViewModel.lua, lines 176-202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.PrivateMsgViewModel][string:CheckIsTheNewStrangerAndInit_PC]
PrivateMsgViewModel.CheckIsTheNewStrangerAndInit_PC = function(self, playerInfo)
  local playerId = playerInfo.player_id
  local getPlayerInfo = Module.Chat.Field.PrivateViewModel:GetSinglePlayerInfo(playerId)
  if not playerId or getPlayerInfo then
    return
  end
  local isFriend = Module.Friend:CheckIsFriend(playerId)
  if isFriend then
    return
  end
  local tempPlayerInfo = {
    player_id = playerId,
    nick_name = playerInfo.nick_name,
    gender = playerInfo.gender,
    level = playerInfo.level,
    pic_url = playerInfo.pic_url or "",
    safehouse_degree = playerInfo.safehouse_degree or 0
  }
  Module.Chat.Field.PrivateViewModel:InsertStrangerInfo_PC(tempPlayerInfo)
end

-- Original source @PrivateMsgViewModel.lua, lines 204-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.PrivateMsgViewModel][string:IsTheRepeatedPlayer_PC]
PrivateMsgViewModel.IsTheRepeatedPlayer_PC = function(self, playerId)
  for _, value in ipairs(self._mCacheIds) do
    if value == playerId then
      return true
    end
  end
  return false
end

-- Original source @PrivateMsgViewModel.lua, lines 215-229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.PrivateMsgViewModel][string:PresetTheChatPlayer_PC]
PrivateMsgViewModel.PresetTheChatPlayer_PC = function(self, playerId, theFirst)
  theFirst = setdefault(theFirst, false)
  if theFirst and #self._mCacheIds > 0 then
    playerId = self._mCacheIds[1]
  end
  local lastChatplayerInfo = Server.FrontEndChatServer:GetChatPlayerInfo()
  if #self._mCacheIds > 0 and not lastChatplayerInfo then
    local playerInfo = Module.Chat.Field.PrivateViewModel:GetSinglePlayerInfo(playerId)
    if playerInfo then
      Server.FrontEndChatServer:SetChatPlayerInfo(playerInfo)
    end
  end
end

-- Original source @PrivateMsgViewModel.lua, lines 232-265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.PrivateMsgViewModel][string:OnTabSwitchChatPlayer_PC]
PrivateMsgViewModel.OnTabSwitchChatPlayer_PC = function(self)
  if #self._mCacheIds <= 0 then
    return
  end
  local findIndex = 0
  local lastChatplayerInfo = Server.FrontEndChatServer:GetChatPlayerInfo()
  for index, playerId in ipairs(self._mCacheIds) do
    if lastChatplayerInfo.player_id == playerId then
      findIndex = index
      break
    end
  end
  if findIndex == 0 then
    self:PresetTheChatPlayer_PC(nil, true)
    return
  end
  local targetIndex = (findIndex + 1) % (self._mCacheMax + 1)
  if findIndex == #self._mCacheIds then
    targetIndex = 1
  end
  if targetIndex <= #self._mCacheIds then
    local playerId = self._mCacheIds[targetIndex]
    local playerInfo = Module.Chat.Field.PrivateViewModel:GetSinglePlayerInfo(playerId)
    if playerInfo then
      Server.FrontEndChatServer:SetChatPlayerInfo(playerInfo)
    end
  end
end

-- Original source @PrivateMsgViewModel.lua, lines 267-291.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.PrivateMsgViewModel][string:RemoveCacheIdsForBlackList_PC]
PrivateMsgViewModel.RemoveCacheIdsForBlackList_PC = function(self, blackList)
  if not IsHD() then
    return
  end
  local targetList = {}
  for _, playerId in ipairs(self._mCacheIds) do
    local sign = false
    for _, info in ipairs(blackList) do
      if playerId == info.player_id then
        sign = true
        break
      end
    end
    if not sign then
      table.insert(targetList, playerId)
    end
  end
  self._mCacheIds = targetList
end

-- Original source @PrivateMsgViewModel.lua, lines 293-295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.PrivateMsgViewModel][string:GetPrivateInfoCache_PC]
PrivateMsgViewModel.GetPrivateInfoCache_PC = function(self)
  return self._mCacheIds
end

-- Original source @PrivateMsgViewModel.lua, lines 297-299.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.PrivateMsgViewModel][string:Clear]
PrivateMsgViewModel.Clear = function(self)
  self:RemoveAllLuaEvent()
end

return PrivateMsgViewModel
