-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ComparePriceModule.Data.FluctuationItemUIData
-- Debug sources: @FluctuationItemUIData.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FluctuationItemUIData = {}

-- Original source @FluctuationItemUIData.lua, lines 72-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.FluctuationItemUIData][string:Ctor]
FluctuationItemUIData.Ctor = function(self)
  self._id = 0
  self._sortID = 0
  self._num = 0
  self._singlePrice = 0
  self._totalPrice = 0
  self._currencyClientType = 0
  self._itemBase = nil
  self._saleChannelType = Module.ComparePrice.Config.ItemAcquisitionType.Shop
  self._sortType = nil
  self._title = nil
  self._bSelect = false
  self._buyResultsType = Module.ComparePrice.Config.BuyResultsType.Fail
  self._fluctuationRatio = 0
  self._originalFluctuationData = nil
end

-- Original source @FluctuationItemUIData.lua, lines 96-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.FluctuationItemUIData][string:Destroy]
FluctuationItemUIData.Destroy = function(self)
  self._itemBase = nil
  self._originalFluctuationData = nil
end

-- Original source @FluctuationItemUIData.lua, lines 102-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.FluctuationItemUIData][string:Reset]
FluctuationItemUIData.Reset = function(self)
  self._id = 0
  self._sortID = 0
  self:OnReset()
end

-- Original source @FluctuationItemUIData.lua, lines 108-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.FluctuationItemUIData][string:OnReset]
FluctuationItemUIData.OnReset = function(self)
  self._num = 0
  self._singlePrice = 0
  self._totalPrice = 0
  self._currencyClientType = 0
  self._itemBase = nil
  self._saleChannelType = Module.ComparePrice.Config.ItemAcquisitionType.Shop
  self._sortType = nil
  self._title = nil
  self._bSelect = false
  self._buyResultsType = Module.ComparePrice.Config.BuyResultsType.Fail
  self._fluctuationRatio = 0
  self._originalFluctuationData = nil
end

-- Original source @FluctuationItemUIData.lua, lines 125-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.FluctuationItemUIData][string:SetID]
FluctuationItemUIData.SetID = function(self, id)
  self._id = id
end

-- Original source @FluctuationItemUIData.lua, lines 129-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.FluctuationItemUIData][string:GetID]
FluctuationItemUIData.GetID = function(self)
  return self._id
end

-- Original source @FluctuationItemUIData.lua, lines 133-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.FluctuationItemUIData][string:SetSortID]
FluctuationItemUIData.SetSortID = function(self, id)
  self._sortID = id
end

-- Original source @FluctuationItemUIData.lua, lines 137-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.FluctuationItemUIData][string:GetSortID]
FluctuationItemUIData.GetSortID = function(self)
  return self._sortID
end

-- Original source @FluctuationItemUIData.lua, lines 147-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.FluctuationItemUIData][string:InitFromFluctuationRaw]
FluctuationItemUIData.InitFromFluctuationRaw = function(self, raw)
  raw.realPrice = setdefault(raw.realPrice, 0)
  self:SetID(raw.id)
  self._num = raw.num
  self._singlePrice = raw.singlePrice
  self._totalPrice = raw.totalPrice
  self._saleChannelType = raw.cheapBuyChannel
  self._currencyClientType = raw.currencyClientType
  self._fluctuationRatio = raw.fluctuationRatio
  self._originalFluctuationData = raw
end

-- Original source @FluctuationItemUIData.lua, lines 167-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.FluctuationItemUIData][string:SetNum]
FluctuationItemUIData.SetNum = function(self, num)
  self._num = num
end

-- Original source @FluctuationItemUIData.lua, lines 171-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.FluctuationItemUIData][string:SetSinglePrice]
FluctuationItemUIData.SetSinglePrice = function(self, singlePrice)
  self._singlePrice = singlePrice
end

-- Original source @FluctuationItemUIData.lua, lines 175-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.FluctuationItemUIData][string:SetTotalPrice]
FluctuationItemUIData.SetTotalPrice = function(self, totalPrice)
  self._totalPrice = totalPrice
end

-- Original source @FluctuationItemUIData.lua, lines 179-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.FluctuationItemUIData][string:SetCurrencyClientType]
FluctuationItemUIData.SetCurrencyClientType = function(self, currencyClientType)
  self._currencyClientType = currencyClientType
end

-- Original source @FluctuationItemUIData.lua, lines 184-186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.FluctuationItemUIData][string:SetItemBase]
FluctuationItemUIData.SetItemBase = function(self, itemBase)
  self._itemBase = itemBase
end

-- Original source @FluctuationItemUIData.lua, lines 188-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.FluctuationItemUIData][string:SetSaleChannelType]
FluctuationItemUIData.SetSaleChannelType = function(self, saleChannelType)
  self._saleChannelType = saleChannelType
end

-- Original source @FluctuationItemUIData.lua, lines 192-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.FluctuationItemUIData][string:SetSortType]
FluctuationItemUIData.SetSortType = function(self, sortType)
  self._sortType = sortType
end

-- Original source @FluctuationItemUIData.lua, lines 196-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.FluctuationItemUIData][string:SetTitle]
FluctuationItemUIData.SetTitle = function(self, title)
  self._title = title
end

-- Original source @FluctuationItemUIData.lua, lines 200-202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.FluctuationItemUIData][string:SetSelect]
FluctuationItemUIData.SetSelect = function(self, bSelect)
  self._bSelect = bSelect
end

-- Original source @FluctuationItemUIData.lua, lines 204-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.FluctuationItemUIData][string:SetBuyResultsType]
FluctuationItemUIData.SetBuyResultsType = function(self, buyResultsType)
  self._buyResultsType = buyResultsType
end

-- Original source @FluctuationItemUIData.lua, lines 208-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.FluctuationItemUIData][string:SetFluctuationRatio]
FluctuationItemUIData.SetFluctuationRatio = function(self, fluctuationRatio)
  self._fluctuationRatio = fluctuationRatio
end

-- Original source @FluctuationItemUIData.lua, lines 214-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.FluctuationItemUIData][string:SetSortTypeByID]
FluctuationItemUIData.SetSortTypeByID = function(self, sortType)
  if sortType then
    self._sortType = sortType
    return
  end
  local id = self:GetID()
  if id == nil then
    return
  end
  local itemMainType = ItemHelperTool.GetMainTypeById(id)
  self._sortType = SortTypeByItemMainType[itemMainType] or Module.ComparePrice.Config.SortType.Other
end

-- Original source @FluctuationItemUIData.lua, lines 228-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.FluctuationItemUIData][string:SetTitleBySortType]
FluctuationItemUIData.SetTitleBySortType = function(self)
  if self._sortType == nil then
    return
  end
  self._title = Module.ComparePrice.Config.Loc.SortTypeTitle[self._sortType]
end

-- Original source @FluctuationItemUIData.lua, lines 236-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.FluctuationItemUIData][string:SetTitleByBuyResultsType]
FluctuationItemUIData.SetTitleByBuyResultsType = function(self)
  if self._buyResultsType == nil then
    return
  end
  self._title = Module.ComparePrice.Config.Loc.BuyResultsTypeTitle[self._buyResultsType]
end

-- Original source @FluctuationItemUIData.lua, lines 244-246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.FluctuationItemUIData][string:SetSelectedByTotalPrice]
FluctuationItemUIData.SetSelectedByTotalPrice = function(self)
  self._bSelect = self._totalPrice > 0
end

-- Original source @FluctuationItemUIData.lua, lines 252-254.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.FluctuationItemUIData][string:GetNum]
FluctuationItemUIData.GetNum = function(self)
  return self._num
end

-- Original source @FluctuationItemUIData.lua, lines 256-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.FluctuationItemUIData][string:GetSinglePrice]
FluctuationItemUIData.GetSinglePrice = function(self)
  return self._singlePrice
end

-- Original source @FluctuationItemUIData.lua, lines 260-262.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.FluctuationItemUIData][string:GetTotalPrice]
FluctuationItemUIData.GetTotalPrice = function(self)
  return self._totalPrice
end

-- Original source @FluctuationItemUIData.lua, lines 264-266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.FluctuationItemUIData][string:GetCurrencyClientType]
FluctuationItemUIData.GetCurrencyClientType = function(self)
  return self._currencyClientType
end

-- Original source @FluctuationItemUIData.lua, lines 269-271.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.FluctuationItemUIData][string:GetItemBase]
FluctuationItemUIData.GetItemBase = function(self)
  return self._itemBase
end

-- Original source @FluctuationItemUIData.lua, lines 273-275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.FluctuationItemUIData][string:GetSaleChannelType]
FluctuationItemUIData.GetSaleChannelType = function(self)
  return self._saleChannelType
end

-- Original source @FluctuationItemUIData.lua, lines 277-279.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.FluctuationItemUIData][string:GetSortType]
FluctuationItemUIData.GetSortType = function(self)
  return self._sortType
end

-- Original source @FluctuationItemUIData.lua, lines 281-283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.FluctuationItemUIData][string:GetTitle]
FluctuationItemUIData.GetTitle = function(self)
  return self._title
end

-- Original source @FluctuationItemUIData.lua, lines 285-287.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.FluctuationItemUIData][string:GetSelect]
FluctuationItemUIData.GetSelect = function(self)
  return self._bSelect
end

-- Original source @FluctuationItemUIData.lua, lines 289-291.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.FluctuationItemUIData][string:GetBuyResultsType]
FluctuationItemUIData.GetBuyResultsType = function(self)
  return self._buyResultsType
end

-- Original source @FluctuationItemUIData.lua, lines 293-295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.FluctuationItemUIData][string:GetFluctuationRatio]
FluctuationItemUIData.GetFluctuationRatio = function(self)
  return self._fluctuationRatio
end

-- Original source @FluctuationItemUIData.lua, lines 298-300.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.FluctuationItemUIData][string:GetOriginalFluctuationData]
FluctuationItemUIData.GetOriginalFluctuationData = function(self)
  return self._originalFluctuationData
end

-- Original source @FluctuationItemUIData.lua, lines 303-305.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.FluctuationItemUIData][string:IsShowBigItemView]
FluctuationItemUIData.IsShowBigItemView = function(self)
  return self._sortType ~= nil and self._sortType <= Module.ComparePrice.Config.SortType.Equipment
end

-- Original source @FluctuationItemUIData.lua, lines 311-318.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.FluctuationItemUIData][string:BuildSortID]
FluctuationItemUIData.BuildSortID = function(self)
  local sortID = self:GetID()
  local sortType = 15 - (self._sortType or 0)
  sortID = self._buyResultsType << FluctuationItemUIDataSortBit.ResultType | sortType << FluctuationItemUIDataSortBit.SortType | sortID
  self:SetSortID(sortID)
end

return FluctuationItemUIData
