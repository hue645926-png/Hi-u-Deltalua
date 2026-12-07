-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ComparePriceModule.Data.BatchBuyItemUIData
-- Debug sources: @BatchBuyItemUIData.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BatchBuyItemUIData = {}

-- Original source @BatchBuyItemUIData.lua, lines 38-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.BatchBuyItemUIData][string:Ctor]
BatchBuyItemUIData.Ctor = function(self)
  self._sortID = 0
  self._sortType = nil
  self._title = nil
  self._bSelect = false
  self._itemBase = nil
end

-- Original source @BatchBuyItemUIData.lua, lines 49-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.BatchBuyItemUIData][string:Destroy]
BatchBuyItemUIData.Destroy = function(self)
  self._itemBase = nil
end

-- Original source @BatchBuyItemUIData.lua, lines 63-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.BatchBuyItemUIData][string:SetSortID]
BatchBuyItemUIData.SetSortID = function(self, id)
  self._sortID = id
end

-- Original source @BatchBuyItemUIData.lua, lines 67-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.BatchBuyItemUIData][string:GetSortID]
BatchBuyItemUIData.GetSortID = function(self)
  return self._sortID
end

-- Original source @BatchBuyItemUIData.lua, lines 72-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.BatchBuyItemUIData][string:InternalLeftMovementBit]
BatchBuyItemUIData.InternalLeftMovementBit = function(self, src, value, bit)
  src = src | value << bit
  return src
end

-- Original source @BatchBuyItemUIData.lua, lines 82-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.BatchBuyItemUIData][string:SetItemBase]
BatchBuyItemUIData.SetItemBase = function(self, itemBase)
  self._itemBase = itemBase
end

-- Original source @BatchBuyItemUIData.lua, lines 86-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.BatchBuyItemUIData][string:SetSortType]
BatchBuyItemUIData.SetSortType = function(self, sortType)
  self._sortType = sortType
end

-- Original source @BatchBuyItemUIData.lua, lines 90-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.BatchBuyItemUIData][string:SetTitle]
BatchBuyItemUIData.SetTitle = function(self, title)
  self._title = title
end

-- Original source @BatchBuyItemUIData.lua, lines 94-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.BatchBuyItemUIData][string:SetSelect]
BatchBuyItemUIData.SetSelect = function(self, bSelect)
  self._bSelect = bSelect
end

-- Original source @BatchBuyItemUIData.lua, lines 100-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.BatchBuyItemUIData][string:SetSortTypeByID]
BatchBuyItemUIData.SetSortTypeByID = function(self, sortType)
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

-- Original source @BatchBuyItemUIData.lua, lines 114-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.BatchBuyItemUIData][string:SetTitleBySortType]
BatchBuyItemUIData.SetTitleBySortType = function(self)
  if self._sortType == nil then
    return
  end
  self._title = Module.ComparePrice.Config.Loc.SortTypeTitle[self._sortType]
end

-- Original source @BatchBuyItemUIData.lua, lines 122-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.BatchBuyItemUIData][string:SetSelectedByTotalPrice]
BatchBuyItemUIData.SetSelectedByTotalPrice = function(self)
  self._bSelect = self:GetTotalPrice() > 0
end

-- Original source @BatchBuyItemUIData.lua, lines 131-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.BatchBuyItemUIData][string:GetItemBase]
BatchBuyItemUIData.GetItemBase = function(self)
  return self._itemBase
end

-- Original source @BatchBuyItemUIData.lua, lines 135-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.BatchBuyItemUIData][string:GetSortType]
BatchBuyItemUIData.GetSortType = function(self)
  return self._sortType
end

-- Original source @BatchBuyItemUIData.lua, lines 139-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.BatchBuyItemUIData][string:GetTitle]
BatchBuyItemUIData.GetTitle = function(self)
  return self._title
end

-- Original source @BatchBuyItemUIData.lua, lines 143-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.BatchBuyItemUIData][string:GetSelect]
BatchBuyItemUIData.GetSelect = function(self)
  return self._bSelect
end

-- Original source @BatchBuyItemUIData.lua, lines 148-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.BatchBuyItemUIData][string:IsShowBigItemView]
BatchBuyItemUIData.IsShowBigItemView = function(self)
  return self._sortType ~= nil and self._sortType <= Module.ComparePrice.Config.SortType.Equipment
end

-- Original source @BatchBuyItemUIData.lua, lines 154-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.BatchBuyItemUIData][string:GetCalculatePrice]
BatchBuyItemUIData.GetCalculatePrice = function(self)
  if not self._bSelect then
    return 0
  end
  return self:GetPrice()
end

-- Original source @BatchBuyItemUIData.lua, lines 165-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.BatchBuyItemUIData][string:BuildSortID]
BatchBuyItemUIData.BuildSortID = function(self)
  local sortID = self:GetID()
  local sortType = 15 - (self._sortType or 0)
  sortID = sortType << BatchBuyItemUIDataSortBit.SortType | sortID
  self:SetSortID(sortID)
end

return BatchBuyItemUIData
