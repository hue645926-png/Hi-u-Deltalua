-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.AuctionModule.AuctionModule
-- Debug sources: @AuctionModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local AuctionModule = {}

-- Original source @AuctionModule.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionModule][string:Ctor]
AuctionModule.Ctor = function(self)
  self._bAutoSortFlag = true
end

-- Original source @AuctionModule.lua, lines 17-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionModule][string:OnInitModule]
AuctionModule.OnInitModule = function(self)
  Module.Auction:SwitchAutoSortMode(ClientSolSetting.Get(GetWorld()).bIsAuctionAutoOrganize)
  AuctionLogic.AddListeners()
end

-- Original source @AuctionModule.lua, lines 22-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionModule][string:OnLoadModule]
AuctionModule.OnLoadModule = function(self)
  loginfo("AuctionModule:OnLoadModule")
end

-- Original source @AuctionModule.lua, lines 26-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionModule][string:OnDestroyModule]
AuctionModule.OnDestroyModule = function(self)
  AuctionLogic.RemoveListeners()
end

-- Original source @AuctionModule.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionModule][string:OnLoadingLogin2Frontend]
AuctionModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
  AuctionLoadLogic.OnLoadingLogin2FrontendProcess(gameFlowType)
end

-- Original source @AuctionModule.lua, lines 40-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionModule][string:OnLoadingGame2Frontend]
AuctionModule.OnLoadingGame2Frontend = function(self, gameFlowType)
  AuctionLoadLogic.OnLoadingGame2FrontendProcess(gameFlowType)
end

-- Original source @AuctionModule.lua, lines 45-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionModule][string:OnLoadingFrontend2Game]
AuctionModule.OnLoadingFrontend2Game = function(self, gameFlowType)
  AuctionLoadLogic.OnLoadingFrontend2GameProcess(gameFlowType)
end

-- Original source @AuctionModule.lua, lines 52-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionModule][string:SwitchAutoSortMode]
AuctionModule.SwitchAutoSortMode = function(self, flag)
  self._bAutoSortFlag = flag
end

-- Original source @AuctionModule.lua, lines 56-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionModule][string:GetAutoSortMode]
AuctionModule.GetAutoSortMode = function(self)
  return self._bAutoSortFlag
end

-- Original source @AuctionModule.lua, lines 67-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionModule][string:DoBuyGood]
AuctionModule.DoBuyGood = function(self, propInfo, buyNum, equipPos)
  return AuctionLogic.DoBuyGoodProcess(propInfo, buyNum, equipPos)
end

-- Original source @AuctionModule.lua, lines 77-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionModule][string:DoMultiPriceBuy]
AuctionModule.DoMultiPriceBuy = function(self, itemId, buyNum, ...)
  return AuctionLogic.DoMultiPriceBuyProcess(itemId, buyNum, ...)
end

-- Original source @AuctionModule.lua, lines 85-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionModule][string:DoBatchBuyGood]
AuctionModule.DoBatchBuyGood = function(self, buyList)
  return AuctionLogic.DoBatchBuyGoodReq(buyList)
end

-- Original source @AuctionModule.lua, lines 94-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionModule][string:ShowMainPanel]
AuctionModule.ShowMainPanel = function(self, subViewType)
  subViewType = setdefault(subViewType, EAuctionSubViewType.TypeList)
  return AuctionLogic.JumpToMainPanelProcess(subViewType)
end

-- Original source @AuctionModule.lua, lines 103-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionModule][string:ShowPagePanel]
AuctionModule.ShowPagePanel = function(self, pageSubId)
  return AuctionLogic.JumpToPagePanelProcess(pageSubId)
end

-- Original source @AuctionModule.lua, lines 111-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionModule][string:ShowRelatedSearchPanel]
AuctionModule.ShowRelatedSearchPanel = function(self, itemId)
  return AuctionLogic.JumpToRelatedSearchPanelProcess(itemId)
end

-- Original source @AuctionModule.lua, lines 119-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionModule][string:GetRelatedItemIds]
AuctionModule.GetRelatedItemIds = function(self, itemId)
  return AuctionLogic.SearchRelatedItemIds(itemId)
end

-- Original source @AuctionModule.lua, lines 127-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionModule][string:Jump]
AuctionModule.Jump = function(self, ...)
  return AuctionLogic.JumpToBuyDetailViewProcess(...)
end

-- Original source @AuctionModule.lua, lines 135-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionModule][string:GetJumpInfoByItemId]
AuctionModule.GetJumpInfoByItemId = function(self, itemId, durabilityLvl)
  return AuctionLogic.GetJumpInfoByItemId(itemId, durabilityLvl)
end

-- Original source @AuctionModule.lua, lines 145-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionModule][string:JumpToBuyPage]
AuctionModule.JumpToBuyPage = function(self, itemId, equipPos, callback)
  return AuctionLogic.JumpToBuyDetailViewProcess(itemId, equipPos, callback)
end

-- Original source @AuctionModule.lua, lines 154-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionModule][string:JumpToSellPage]
AuctionModule.JumpToSellPage = function(self, item)
  return AuctionLogic.SellGoodBeforeProcess(item)
end

-- Original source @AuctionModule.lua, lines 163-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionModule][string:GetMinPrice]
AuctionModule.GetMinPrice = function(self, itemId, fResultCallback)
  AuctionLogic.GetMinPrice(itemId, fResultCallback)
end

-- Original source @AuctionModule.lua, lines 172-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionModule][string:GetMinPriceBatch]
AuctionModule.GetMinPriceBatch = function(self, itemIds, fResultCallback)
  AuctionLogic.GetMinPriceBatch(itemIds, fResultCallback)
end

-- Original source @AuctionModule.lua, lines 186-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionModule][string:CheckSaleList]
AuctionModule.CheckSaleList = function(self, itemList, fCallback)
  AuctionLogic.DoCheckSaleList(itemList, fCallback)
end

-- Original source @AuctionModule.lua, lines 192-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionModule][string:GetSaleListByPrefixs]
AuctionModule.GetSaleListByPrefixs = function(self, prefixs)
  return AuctionLogic.GetSaleListByPrefixs(prefixs)
end

return AuctionModule
