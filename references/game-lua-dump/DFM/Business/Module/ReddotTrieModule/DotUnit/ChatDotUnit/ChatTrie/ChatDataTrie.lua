-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.ChatDotUnit.ChatTrie.ChatDataTrie
-- Debug sources: @ChatDataTrie.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ChatDataTrie = {}

-- Original source @ChatDataTrie.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.ChatDotUnit.ChatTrie.ChatDataTrie][string:InitTrie]
ChatDataTrie.InitTrie = function(self)
  self:GenerateSubTrie(ChatManifest)
end

-- Original source @ChatDataTrie.lua, lines 18-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.ChatDotUnit.ChatTrie.ChatDataTrie][string:CheckChatReceived]
ChatDataTrie.CheckChatReceived = function()
  local atRedDot = Server.FrontEndChatServer:HasNewAtChatMsg()
  local teamUnreadNum = Server.FrontEndChatServer:GetUnreadNumByChannel(ChatChannelType.TeamChat)
  local privateUnreadNum = Server.FrontEndChatServer:GetPrivateTotalUnreadNum()
  if atRedDot or 0 < teamUnreadNum + privateUnreadNum then
    return true
  else
    return false
  end
end

-- Original source @ChatDataTrie.lua, lines 32-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.ChatDotUnit.ChatTrie.ChatDataTrie][string:CheckUnreadChatNumByType]
ChatDataTrie.CheckUnreadChatNumByType = function(id)
  if not id then
    return false, 0
  end
  local num = 0
  if IsHD() then
    if Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.LobbyBHD then
      if id == 1 then
        num = Server.FrontEndChatServer:GetUnreadNumByChannel(ChatChannelType.TeamChat)
      elseif id == 2 then
        num = Server.FrontEndChatServer:GetPrivateTotalUnreadNum()
      end
      return num ~= 0
    end
    if Server.FrontEndChatServer:IsStudentPrivilege() then
      if id == 3 then
        num = Server.FrontEndChatServer:GetPrivateTotalUnreadNum()
      elseif id == 4 then
        num = Server.FrontEndChatServer:GetUnreadNumByChannel(ChatChannelType.TeamChat)
      end
    elseif id == 2 then
      num = Server.FrontEndChatServer:GetPrivateTotalUnreadNum()
    elseif id == 3 then
      num = Server.FrontEndChatServer:GetUnreadNumByChannel(ChatChannelType.TeamChat)
    end
  elseif Server.FrontEndChatServer:IsStudentPrivilege() then
    if id == 2 then
      num = Server.FrontEndChatServer:GetPrivateTotalUnreadNum()
    elseif id == 3 then
      num = Server.FrontEndChatServer:GetUnreadNumByChannel(ChatChannelType.TeamChat)
    end
  elseif id == 1 then
    num = Server.FrontEndChatServer:GetPrivateTotalUnreadNum()
  elseif id == 2 then
    num = Server.FrontEndChatServer:GetUnreadNumByChannel(ChatChannelType.TeamChat)
  end
  return num ~= 0, num
end

return ChatDataTrie
