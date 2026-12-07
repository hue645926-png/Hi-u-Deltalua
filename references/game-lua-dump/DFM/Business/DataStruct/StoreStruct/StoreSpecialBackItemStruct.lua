-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.StoreStruct.StoreSpecialBackItemStruct
-- Debug source: @StoreSpecialBackItemStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/StoreStruct/StoreSpecialBackItemStruct.lua
-- Native chunk: module_bytecode/000115_StoreSpecialBackItemStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local StoreSpecialBackItemStruct = class("StoreSpecialBackItemStruct", LuaObject)

function StoreSpecialBackItemStruct:Ctor(serverInfo, clientInfo)
  self:InitClientInfo(clientInfo)
  self:RefreshServerInfo(serverInfo)
end

function StoreSpecialBackItemStruct:InitClientInfo(clientInfo)
  if clientInfo == nil then
    return
  end
  self.IsDiscountIntensity = clientInfo.IsDiscountIntensity
  self.IamgeSource = clientInfo.ItemBg
  self.ImageSourceLogo = clientInfo.ImageSourceLogo
  self.SceneBGPath = clientInfo.SceneBGPath
  self.SortIndex = clientInfo.SortIndex
end

function StoreSpecialBackItemStruct:RefreshServerInfo(serverInfo)
  if serverInfo == nil then
    logerror("[StoreSpecialBackItemStruct] RefreshServerInfo serverInfo is nil")
    return
  end
  self.SpecialBackId = serverInfo.SpecialBackId
  self.RewardItem = serverInfo.RewardItem
  self.WeightDefault = serverInfo.WeightDefault
  self.WeightDown = serverInfo.WeightDown
  self.IsDiscountIntensity = serverInfo.IsDiscountIntensity
  self.CurrencyType = serverInfo.CurrencyType
  self.Price = serverInfo.Price
  self.PricePreDis = serverInfo.PricePreDis
  self.CurWeight = serverInfo.CurWeight
end

return StoreSpecialBackItemStruct
