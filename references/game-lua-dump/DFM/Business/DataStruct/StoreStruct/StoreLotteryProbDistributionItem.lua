-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.StoreStruct.StoreLotteryProbDistributionItem
-- Debug source: @StoreLotteryProbDistributionItem.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/StoreStruct/StoreLotteryProbDistributionItem.lua
-- Native chunk: module_bytecode/000112_StoreLotteryProbDistributionItem.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local StoreLotteryProbDistributionItem = class("StoreLotteryProbDistributionItem", LuaObject)

function StoreLotteryProbDistributionItem:Ctor(serverInfo, clientInfo)
  self:InitClientInfo(clientInfo)
  self:RefreshServerInfo(serverInfo)
  self._bIsDrawn = false
end

function StoreLotteryProbDistributionItem:InitClientInfo(clientInfo)
  if clientInfo == nil then
    logerror("[StoreLotteryProbDistributionItem] InitClientInfo clientInfo is nil")
    return
  end
  self.ID = clientInfo.ID
  self.LotteryId = clientInfo.LotteryId
  self.SpecialItem = clientInfo.SpecialItem
  self.SortIndex = clientInfo.SortIndex
  self.IsGreatMP4 = clientInfo.IsGreatMP4
end

function StoreLotteryProbDistributionItem:RefreshServerInfo(serverInfo)
  if serverInfo == nil then
    logerror("[StoreLotteryProbDistributionItem] RefreshServerInfo serverInfo is nil")
    return
  end
  self.prob = serverInfo.prob
  self.props = serverInfo.props
  self.Is_great_reward = serverInfo.Is_great_reward
  local rewardItem = ""
  for _, prop in pairs(serverInfo.props) do
    rewardItem = rewardItem .. prop.id .. ","
  end
  rewardItem = string.sub(rewardItem, 1, -2)
  self.RewardItem = rewardItem
end

function StoreLotteryProbDistributionItem:SetIsDrawn(bIsDrawn)
  self._bIsDrawn = bIsDrawn
end

return StoreLotteryProbDistributionItem
