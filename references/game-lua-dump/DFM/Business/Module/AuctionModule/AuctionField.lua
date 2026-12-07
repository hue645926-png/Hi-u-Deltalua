-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.AuctionModule.AuctionField
-- Debug sources: @AuctionField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local AuctionField = {}

-- Original source @AuctionField.lua, lines 12-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionField][string:Ctor]
AuctionField.Ctor = function(self)
  self._shelveWindowItem = nil
  self._openShelveWindowAgain = false
  self._checkSaleListInfo = nil
  self._originalSaleListInfo = nil
  self._batchBuyList = nil
  self.mapMid2PageInfoList = {}
  self._collectionList = {}
  self._tabMainStartIndex = nil
  self._tabSubStartIndex = nil
  self._bDelayChangeCollection = nil
  self._textConvertMap = {}
end

-- Original source @AuctionField.lua, lines 26-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionField][string:SetShelveWindowItem]
AuctionField.SetShelveWindowItem = function(self, item)
  self._shelveWindowItem = item
end

-- Original source @AuctionField.lua, lines 30-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionField][string:GetShelveWindowItem]
AuctionField.GetShelveWindowItem = function(self)
  return self._shelveWindowItem
end

-- Original source @AuctionField.lua, lines 34-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionField][string:SetOpenShelveWindowAgain]
AuctionField.SetOpenShelveWindowAgain = function(self, value)
  self._openShelveWindowAgain = value
end

-- Original source @AuctionField.lua, lines 38-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionField][string:GetOpenShelveWindowAgain]
AuctionField.GetOpenShelveWindowAgain = function(self)
  return self._openShelveWindowAgain
end

-- Original source @AuctionField.lua, lines 42-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionField][string:SetCheckSaleListInfo]
AuctionField.SetCheckSaleListInfo = function(self, info)
  self._checkSaleListInfo = info
end

-- Original source @AuctionField.lua, lines 46-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionField][string:GetCheckSaleListInfo]
AuctionField.GetCheckSaleListInfo = function(self)
  return self._checkSaleListInfo
end

-- Original source @AuctionField.lua, lines 50-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionField][string:SetOriginalSaleListInfo]
AuctionField.SetOriginalSaleListInfo = function(self, info)
  self._originalSaleListInfo = info
end

-- Original source @AuctionField.lua, lines 54-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionField][string:GetOriginalSaleListInfo]
AuctionField.GetOriginalSaleListInfo = function(self)
  return self._originalSaleListInfo
end

-- Original source @AuctionField.lua, lines 58-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionField][string:SetBatchBuyList]
AuctionField.SetBatchBuyList = function(self, info)
  self._batchBuyList = info
end

-- Original source @AuctionField.lua, lines 62-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionField][string:GetBatchBuyList]
AuctionField.GetBatchBuyList = function(self)
  return self._batchBuyList
end

-- Original source @AuctionField.lua, lines 66-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionField][string:SetSplitSaleInfo]
AuctionField.SetSplitSaleInfo = function(self, info)
  self._splitSaleInfo = info
end

-- Original source @AuctionField.lua, lines 70-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionField][string:GetSplitSaleInfo]
AuctionField.GetSplitSaleInfo = function(self)
  return self._splitSaleInfo
end

-- Original source @AuctionField.lua, lines 74-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionField][string:SetSplitSaleItem]
AuctionField.SetSplitSaleItem = function(self, info)
  self._splitSaleItem = info
end

-- Original source @AuctionField.lua, lines 78-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionField][string:GetSplitSaleItem]
AuctionField.GetSplitSaleItem = function(self)
  return self._splitSaleItem
end

-- Original source @AuctionField.lua, lines 82-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionField][string:SetPriceTextBlockSize]
AuctionField.SetPriceTextBlockSize = function(self, info)
  self._priceTextBlockSize = info
end

-- Original source @AuctionField.lua, lines 86-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionField][string:GetPriceTextBlockSize]
AuctionField.GetPriceTextBlockSize = function(self)
  return self._priceTextBlockSize
end

-- Original source @AuctionField.lua, lines 93-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionField][string:GetPageInfoMap]
AuctionField.GetPageInfoMap = function(self)
  local AuctionPageTable = Module.Auction.Config.AuctionPageTable
  local mapMainId2PageInfoList = {}
  if AuctionPageTable then
    for _, pageInfoRow in pairs(AuctionPageTable) do
      declare_if_nil(mapMainId2PageInfoList, pageInfoRow.LabelNo1, {})
      table.insert(mapMainId2PageInfoList[pageInfoRow.LabelNo1], pageInfoRow)
    end
    for mainId, pageInfoList in pairs(mapMainId2PageInfoList) do
      table.sort(pageInfoList, function(row1, row2)
        return row1.SubPageOrder < row2.SubPageOrder
      end)
    end
  end
  return mapMainId2PageInfoList
end

-- Original source @AuctionField.lua, lines 110-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionField][string:SetCollectionProps]
AuctionField.SetCollectionProps = function(self, collectionList)
  self._collectionList = collectionList
end

-- Original source @AuctionField.lua, lines 114-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionField][string:GetCollectionProps]
AuctionField.GetCollectionProps = function(self)
  return self._collectionList
end

-- Original source @AuctionField.lua, lines 118-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionField][string:GetMainTabStartIndex]
AuctionField.GetMainTabStartIndex = function(self)
  return self._tabMainStartIndex
end

-- Original source @AuctionField.lua, lines 121-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionField][string:SetMainTabStartIndex]
AuctionField.SetMainTabStartIndex = function(self, tabMainStartIndex)
  self._tabMainStartIndex = tabMainStartIndex
end

-- Original source @AuctionField.lua, lines 125-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionField][string:GetSubTabStartIndex]
AuctionField.GetSubTabStartIndex = function(self)
  return self._tabSubStartIndex
end

-- Original source @AuctionField.lua, lines 129-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionField][string:SetSubTabStartIndex]
AuctionField.SetSubTabStartIndex = function(self, tabSubStartIndex)
  self._tabSubStartIndex = tabSubStartIndex
end

-- Original source @AuctionField.lua, lines 133-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionField][string:GetbDelayChangeCollection]
AuctionField.GetbDelayChangeCollection = function(self)
  return self._bDelayChangeCollection
end

-- Original source @AuctionField.lua, lines 137-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionField][string:SetbDelayChangeCollection]
AuctionField.SetbDelayChangeCollection = function(self, bDelayChangeCollection)
  self._bDelayChangeCollection = bDelayChangeCollection
end

-- Original source @AuctionField.lua, lines 141-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionField][string:GetRelatedSearchIds]
AuctionField.GetRelatedSearchIds = function(self)
  return self._relatedSearchIds
end

-- Original source @AuctionField.lua, lines 145-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionField][string:SetRelatedSearchIds]
AuctionField.SetRelatedSearchIds = function(self, relatedSearchIds)
  self._relatedSearchIds = relatedSearchIds
end

-- Original source @AuctionField.lua, lines 149-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionField][string:ResetTabStartIndex]
AuctionField.ResetTabStartIndex = function(self)
  self._tabMainStartIndex = nil
  self._tabSubStartIndex = nil
end

-- Original source @AuctionField.lua, lines 154-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionField][string:GetTextConvertMap]
AuctionField.GetTextConvertMap = function(self)
  return self._textConvertMap
end

-- Original source @AuctionField.lua, lines 158-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionField][string:SetTextConvertMap]
AuctionField.SetTextConvertMap = function(self, itemId, nameConvert)
  self._textConvertMap[itemId] = nameConvert
end

-- Original source @AuctionField.lua, lines 162-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.AuctionField][string:ResetTextConvertMap]
AuctionField.ResetTextConvertMap = function(self)
  self._textConvertMap = {}
end

return AuctionField
