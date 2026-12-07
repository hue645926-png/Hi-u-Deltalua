-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.Data.PrivateViewModel
-- Debug sources: @PrivateViewModel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PrivateViewModel = {}

-- Original source @PrivateViewModel.lua, lines 11-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.PrivateViewModel][string:Ctor]
PrivateViewModel.Ctor = function(self)
  self._chatPlayer = nil
  self._playerList = {}
  self._friendList = {}
  self._strangerList = {}
  self:AddLuaEvent(Server.FrontEndChatServer.Events.evtFriendListReqSucceed, self.OnInitFriendList, self)
  self:AddLuaEvent(Server.FrontEndChatServer.Events.evtStrangerListReqSucceed, self.OnInitStrangerList, self)
  if IsConsole() then
    self:AddLuaEvent(Server.FrontEndChatServer.Events.evtReceivePlayerInfoFromChat, self.OnReceivePlayerInfoFromChat, self)
    self._playerPlatMap = {}
  end
end

-- Original source @PrivateViewModel.lua, lines 30-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.PrivateViewModel][string:OnInitFriendList]
PrivateViewModel.OnInitFriendList = function(self, friendInfoList)
  loginfo("PrivateViewModel OnInitFriendList")
  local checkedList = {}
  if friendInfoList then
    for _, playerInfo in ipairs(friendInfoList) do
      if playerInfo then
        table.insert(checkedList, playerInfo)
      end
    end
  end
  self._playerList = checkedList
  self._friendList = checkedList
  self:BatchInitPlayerLevelInfo(self._friendList)
  Module.Chat.Config.evtChatFriendListUpdate:Invoke()
end

-- Original source @PrivateViewModel.lua, lines 49-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.PrivateViewModel][string:OnInitStrangerList]
PrivateViewModel.OnInitStrangerList = function(self, strangerInfoList)
  loginfo("PrivateViewModel OnInitStrangerList")
  local checkedList = {}
  if strangerInfoList then
    for _, playerInfo in ipairs(strangerInfoList) do
      local playerId = playerInfo.player_id
      local isStranger = not Module.Friend:CheckIsBlack(playerId) and not Module.Friend:CheckIsFriend(playerId)
      if playerInfo and isStranger then
        table.insert(checkedList, playerInfo)
      end
    end
  end
  self._playerList = checkedList
  self._strangerList = checkedList
  self:BatchInitPlayerLevelInfo(self._strangerList)
  Module.Chat.Config.evtChatStrangerListUpdate:Invoke()
end

-- Original source @PrivateViewModel.lua, lines 70-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.PrivateViewModel][string:OnUpdateFriendList]
PrivateViewModel.OnUpdateFriendList = function(self, addList, removeList)
  if IsHD() then
    for _, info in ipairs(removeList) do
      local found = false
      for _, strangeInfo in ipairs(self._strangerList) do
        if info.player_id == strangeInfo.player_id then
          found = true
        end
      end
      if not found then
        self:InsertStrangerInfo_PC(info)
      end
    end
  end
end

-- Original source @PrivateViewModel.lua, lines 106-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.PrivateViewModel][string:OnUpdateStrangerList]
PrivateViewModel.OnUpdateStrangerList = function(self)
end

-- Original source @PrivateViewModel.lua, lines 110-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.PrivateViewModel][string:BatchInitPlayerLevelInfo]
PrivateViewModel.BatchInitPlayerLevelInfo = function(self, playerList)
  for _, playerInfo in ipairs(playerList) do
    ChatLogic.InitPlayerLevelInfo(playerInfo)
  end
end

-- Original source @PrivateViewModel.lua, lines 116-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.PrivateViewModel][string:GetPlayerList]
PrivateViewModel.GetPlayerList = function(self)
  return self._playerList
end

-- Original source @PrivateViewModel.lua, lines 120-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.PrivateViewModel][string:GetFriendList]
PrivateViewModel.GetFriendList = function(self)
  return self._friendList
end

-- Original source @PrivateViewModel.lua, lines 124-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.PrivateViewModel][string:GetStrangerList]
PrivateViewModel.GetStrangerList = function(self)
  return self._strangerList
end

-- Original source @PrivateViewModel.lua, lines 128-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.PrivateViewModel][string:InsertStrangerInfo_PC]
PrivateViewModel.InsertStrangerInfo_PC = function(self, playerInfo)
  if IsConsole() and (not playerInfo.plat_id or playerInfo.plat_id == 0) and self._playerPlatMap[playerInfo.player_id] ~= nil then
    playerInfo.plat_id = self._playerPlatMap[playerInfo.player_id]
  end
  ChatLogic.InitPlayerLevelInfo(playerInfo)
  table.insert(self._strangerList, playerInfo)
end

-- Original source @PrivateViewModel.lua, lines 143-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.PrivateViewModel][string:GetSinglePlayerInfo]
PrivateViewModel.GetSinglePlayerInfo = function(self, playerId)
  for _, playerInfo in ipairs(self._strangerList) do
    if playerInfo.player_id == playerId then
      return playerInfo
    end
  end
  for _, playerInfo in ipairs(self._friendList) do
    if playerInfo.player_id == playerId then
      return playerInfo
    end
  end
  return nil
end

-- Original source @PrivateViewModel.lua, lines 161-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.PrivateViewModel][string:OnReceivePlayerInfoFromChat]
PrivateViewModel.OnReceivePlayerInfoFromChat = function(self, playerInfo)
  if self._playerPlatMap[playerInfo.player_id] == nil and playerInfo.plat then
    self._playerPlatMap[playerInfo.player_id] = playerInfo.plat
  end
end

-- Original source @PrivateViewModel.lua, lines 168-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.PrivateViewModel][string:Clear]
PrivateViewModel.Clear = function(self)
  self:RemoveAllLuaEvent()
end

return PrivateViewModel
