-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.ChatStruct.PrivatePlayerStruct
-- Debug source: @PrivatePlayerStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/ChatStruct/PrivatePlayerStruct.lua
-- Native chunk: module_bytecode/000016_PrivatePlayerStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local PrivatePlayerStruct = class("PrivatePlayerStruct", LuaObject)

function PrivatePlayerStruct:Ctor()
  self._friendInfoList = {}
  self._StrangerInfoList = {}
  self._newStrangers = {}
end

local function SorFunction(A, B)
  local AIsOffLine = A.state & GlobalPlayerStateEnums.EPlayerState_Online == 0
  local BIsOffLine = B.state & GlobalPlayerStateEnums.EPlayerState_Online == 0
  if not AIsOffLine and BIsOffLine then
    return true
  end
  if AIsOffLine and not BIsOffLine then
    return false
  end
  local AIsFriend = Server.FriendServer:CheckIsFriend(A.player_id)
  local BIsFriend = Server.FriendServer:CheckIsFriend(B.player_id)
  local AChatTime = Server.FrontEndChatServer:GetLastestChatTime(A.player_id, AIsFriend)
  local BChatTime = Server.FrontEndChatServer:GetLastestChatTime(B.player_id, BIsFriend)
  if AChatTime ~= BChatTime then
    return AChatTime > BChatTime
  end
  if not AIsFriend then
    return A.player_id < B.player_id
  end
  local AFav = Server.FriendServer:GetFriendFav(A.player_id)
  local BFav = Server.FriendServer:GetFriendFav(B.player_id)
  if AFav ~= BFav then
    return AFav > BFav
  end
  return A.player_id < B.player_id
end

function PrivatePlayerStruct:ClearAllStrangerData()
  self:SetStrangerListData({})
end

function PrivatePlayerStruct:SetStrangerListData(strangerList)
  self._StrangerInfoList = {}
  for _, info in ipairs(strangerList) do
    local playerInfo = info.player_info
    playerInfo.state = info.state
    playerInfo.member_num = info.team_member_num
    table.insert(self._StrangerInfoList, playerInfo)
    self:ClearSingleNewStranger(playerInfo.player_id)
  end
  table.sort(self._StrangerInfoList, SorFunction)
end

function PrivatePlayerStruct:UpdateLocalStrangerState(playerInfo)
  local addList = self:GetSortedNewStrangerList()
  
  local function OnUpdateNewStrangerInfo()
    for _, info in ipairs(playerInfo) do
      for _, stranger in ipairs(addList) do
        if stranger.player_id == info.player_id then
          stranger.state = info.state
          stranger.member_num = info.member_num
        end
      end
    end
  end
  
  local function OnUpdateStrangerInfo()
    for _, info in ipairs(addList) do
      local bFind = false
      for i = 1, #self._StrangerInfoList do
        if self._StrangerInfoList[i].player_id == info.player_id then
          self._StrangerInfoList[i] = info
          bFind = true
        end
      end
      if not bFind then
        table.insert(self._StrangerInfoList, 1, info)
      end
    end
  end
  
  OnUpdateNewStrangerInfo()
  OnUpdateStrangerInfo()
end

function PrivatePlayerStruct:ClearAllNewStranger()
  self._newStrangers = {}
end

function PrivatePlayerStruct:ClearSingleNewStranger(playerId)
  if self._newStrangers[playerId] then
    self._newStrangers[playerId] = nil
  end
end

function PrivatePlayerStruct:AddSingleNewStranger(playerInfo)
  local newStranger = playerInfo
  newStranger.state = GlobalPlayerStateEnums.EPlayerState_Online
  newStranger.addTime = os.time()
  newStranger.season_lvl = playerInfo.level
  newStranger.level = playerInfo.level
  self._newStrangers[newStranger.player_id] = newStranger
end

function PrivatePlayerStruct:GetSortedNewStrangerList()
  local sortedList = {}
  for _, info in pairs(self._newStrangers) do
    table.insert(sortedList, info)
  end
  table.sort(sortedList, function(a, b)
    return a.addTime < b.addTime
  end)
  return sortedList
end

function PrivatePlayerStruct:GetStrangerList()
  return self._StrangerInfoList
end

function PrivatePlayerStruct:ClearAllFriendData()
  self._friendInfoList = {}
end

function PrivatePlayerStruct:SetFriendListData(playerList)
  self._friendInfoList = playerList or {}
  table.sort(self._friendInfoList, SorFunction)
end

function PrivatePlayerStruct:GetFriendList()
  return self._friendInfoList
end

function PrivatePlayerStruct:ClearAllData()
  self:ClearAllFriendData()
  self:ClearAllStrangerData()
  self:ClearAllNewStranger()
end

function PrivatePlayerStruct:GetChangedFriendListByCompare(oldFriendList, newFriendList)
  local addedList = {}
  local removedList = {}
  for _, friend in ipairs(oldFriendList) do
    local found = false
    for _, newFriend in ipairs(newFriendList) do
      if friend == newFriend then
        found = true
        break
      end
    end
    if not found then
      table.insert(removedList, friend)
    end
  end
  for _, newFriend in ipairs(newFriendList) do
    local found = false
    for _, friend in ipairs(oldFriendList) do
      if newFriend == friend then
        found = true
        break
      end
    end
    if not found then
      table.insert(addedList, newFriend)
    end
  end
  return addedList, removedList
end

return PrivatePlayerStruct
