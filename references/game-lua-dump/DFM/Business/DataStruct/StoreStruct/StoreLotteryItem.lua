-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.StoreStruct.StoreLotteryItem
-- Debug source: @StoreLotteryItem.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/StoreStruct/StoreLotteryItem.lua
-- Native chunk: module_bytecode/000111_StoreLotteryItem.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local StoreLotteryItem = class("StoreLotteryItem", LuaObject)

function StoreLotteryItem:Ctor(serverInfo, clientInfo)
  self.CostNum = 0
  self:RefreshServerInfo(serverInfo)
  self:InitClientInfo(clientInfo)
end

function StoreLotteryItem:InitClientInfo(clientInfo)
  self.LotteryName = clientInfo.LotteryName
  self.MoviesRowName = clientInfo.MoviesRowName
  self.MoviesAuto = clientInfo.MoviesAuto
  self.LotteryText1 = clientInfo.LotteryText1
  self.LotteryText2 = clientInfo.LotteryText2
  self.VedioGreat = clientInfo.VedioGreat
  self.VedioNormal = clientInfo.VedioNormal
  self.DetailBg = clientInfo.DetailBg
  self.ImageSourceLogo = clientInfo.ImageSourceLogo
  self.LotteryIcon = clientInfo.LotteryIcon
  self.LotteryUIName = clientInfo.LotteryUIName
  self.LotteryImagePath = clientInfo.LotteryImagePath
end

function StoreLotteryItem:RefreshServerInfo(serverInfo)
  if serverInfo == nil then
    logerror("[StoreLotteryItem] RefreshServerInfo serverInfo is nil")
    return
  end
  self.LotteryId = serverInfo.lottery_id
  self.LotteryType = serverInfo.lottery_type
  self.BeginTime = serverInfo.begin_time
  self.EndTime = serverInfo.end_time
  self.MandelItemId = tonumber(serverInfo.mandel_item_id)
  self.LotteryKeyId = serverInfo.lottery_key_id
  self.RedDotType = serverInfo.red_dot_type
  self.RedDotKey = serverInfo.red_dot_key
  self.IsDisplayCountdown = serverInfo.IsDisplayCountdown
  self.SortIndex = serverInfo.SortIndex
  self.IsCollaboration = serverInfo.IsCollaboration
end

function StoreLotteryItem:SetNextDrawCost(costNum)
  self.CostNum = costNum or 0
end

return StoreLotteryItem
