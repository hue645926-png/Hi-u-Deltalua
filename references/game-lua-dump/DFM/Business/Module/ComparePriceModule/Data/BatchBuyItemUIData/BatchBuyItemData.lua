-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ComparePriceModule.Data.BatchBuyItemUIData
-- Debug sources: @BatchBuyItemData.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BatchBuyItemUIData = {}

-- Original source @BatchBuyItemData.lua, lines 36-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.BatchBuyItemUIData][string:Reset]
BatchBuyItemUIData.Reset = function(self)
  self._id = 0
  self:OnReset()
end

-- Original source @BatchBuyItemData.lua, lines 41-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.BatchBuyItemUIData][string:OnReset]
BatchBuyItemUIData.OnReset = function(self)
  self._planItems = {}
  self:OnBatchBuyItemDataChildReset()
end

-- Original source @BatchBuyItemData.lua, lines 52-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.BatchBuyItemUIData][string:SetID]
BatchBuyItemUIData.SetID = function(self, id)
  self._id = id
end

-- Original source @BatchBuyItemData.lua, lines 56-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.BatchBuyItemUIData][string:GetID]
BatchBuyItemUIData.GetID = function(self)
  return self._id
end

-- Original source @BatchBuyItemData.lua, lines 66-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.BatchBuyItemUIData][string:AddPlanItem]
BatchBuyItemUIData.AddPlanItem = function(self, planItem)
  table.insert(self._planItems, planItem)
end

-- Original source @BatchBuyItemData.lua, lines 72-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.BatchBuyItemUIData][string:GetPlanItems]
BatchBuyItemUIData.GetPlanItems = function(self)
  return self._planItems
end

-- Original source @BatchBuyItemData.lua, lines 78-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.BatchBuyItemUIData][string:IsMixedSource]
BatchBuyItemUIData.IsMixedSource = function(self)
  local seenTypes = {}
  for _, pi in ipairs(self._planItems) do
    seenTypes[pi:GetProviderType()] = true
  end
  local count = 0
  for _ in pairs(seenTypes) do
    count = count + 1
    if 1 < count then
      return true
    end
  end
  return false
end

-- Original source @BatchBuyItemData.lua, lines 97-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.BatchBuyItemUIData][string:GetNum]
BatchBuyItemUIData.GetNum = function(self)
  local total = 0
  for _, pi in ipairs(self._planItems) do
    total = total + pi:GetAssignedCount()
  end
  return total
end

-- Original source @BatchBuyItemData.lua, lines 107-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.BatchBuyItemUIData][string:GetTotalPrice]
BatchBuyItemUIData.GetTotalPrice = function(self)
  local ItemAcquisitionType = ComparePriceConfig.ItemAcquisitionType
  local totalCost = 0
  for _, pi in ipairs(self._planItems) do
    local quote = pi:GetQuote()
    local provType = pi:GetProviderType()
    if quote and (provType == ItemAcquisitionType.Shop or provType == ItemAcquisitionType.Auction) then
      totalCost = totalCost + (quote.unitPrice or 0) * pi:GetAssignedCount()
    end
  end
  return totalCost
end

-- Original source @BatchBuyItemData.lua, lines 123-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.BatchBuyItemUIData][string:GetSinglePrice]
BatchBuyItemUIData.GetSinglePrice = function(self)
  local num = self:GetNum()
  if num <= 0 then
    return 0
  end
  local ItemAcquisitionType = ComparePriceConfig.ItemAcquisitionType
  for _, pi in ipairs(self._planItems) do
    if pi:GetProviderType() == ItemAcquisitionType.Exchange then
      return 0
    end
  end
  return math.round(self:GetTotalPrice() / num)
end

-- Original source @BatchBuyItemData.lua, lines 137-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.BatchBuyItemUIData][string:GetCurrencyClientType]
BatchBuyItemUIData.GetCurrencyClientType = function(self)
  local ItemAcquisitionType = ComparePriceConfig.ItemAcquisitionType
  for _, pi in ipairs(self._planItems) do
    local quote = pi:GetQuote()
    local provType = pi:GetProviderType()
    if quote and (provType == ItemAcquisitionType.Shop or provType == ItemAcquisitionType.Auction) then
      return quote.currencyType or ECurrencyClientType.OnlyUnBind
    end
  end
  return ECurrencyClientType.OnlyUnBind
end

-- Original source @BatchBuyItemData.lua, lines 152-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.BatchBuyItemUIData][string:GetSaleChannelType]
BatchBuyItemUIData.GetSaleChannelType = function(self)
  local uniqueType
  for _, pi in ipairs(self._planItems) do
    local provType = pi:GetProviderType()
    if uniqueType == nil then
      uniqueType = provType
    elseif uniqueType ~= provType then
      return 0
    end
  end
  return uniqueType or 0
end

-- Original source @BatchBuyItemData.lua, lines 167-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.BatchBuyItemUIData][string:GetExchangeID]
BatchBuyItemUIData.GetExchangeID = function(self)
  local ItemAcquisitionType = ComparePriceConfig.ItemAcquisitionType
  for _, pi in ipairs(self._planItems) do
    if pi:GetProviderType() == ItemAcquisitionType.Exchange then
      local quote = pi:GetQuote()
      return quote and quote.exchangeID
    end
  end
end

-- Original source @BatchBuyItemData.lua, lines 180-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.BatchBuyItemUIData][string:GetExchangeQuote]
BatchBuyItemUIData.GetExchangeQuote = function(self)
  local ItemAcquisitionType = ComparePriceConfig.ItemAcquisitionType
  for _, pi in ipairs(self._planItems) do
    if pi:GetProviderType() == ItemAcquisitionType.Exchange then
      return pi:GetQuote()
    end
  end
  return nil
end

-- Original source @BatchBuyItemData.lua, lines 192-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.BatchBuyItemUIData][string:GetExchangeCount]
BatchBuyItemUIData.GetExchangeCount = function(self)
  local ItemAcquisitionType = ComparePriceConfig.ItemAcquisitionType
  for _, pi in ipairs(self._planItems) do
    if pi:GetProviderType() == ItemAcquisitionType.Exchange then
      local ps = pi:GetProviderSpecific()
      return ps and ps.exchangeCount or 0
    end
  end
  return 0
end

-- Original source @BatchBuyItemData.lua, lines 205-207.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.BatchBuyItemUIData][string:GetPrice]
BatchBuyItemUIData.GetPrice = function(self)
  return self:GetTotalPrice()
end

-- Original source @BatchBuyItemData.lua, lines 217-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.BatchBuyItemUIData][string:GetExchangePrice]
BatchBuyItemUIData.GetExchangePrice = function(self)
  local ItemAcquisitionType = ComparePriceConfig.ItemAcquisitionType
  for _, pi in ipairs(self._planItems) do
    if pi:GetProviderType() == ItemAcquisitionType.Exchange then
      local ps = pi:GetProviderSpecific()
      return ps and ps.exchangePrice or 0
    end
  end
  return 0
end

-- Original source @BatchBuyItemData.lua, lines 232-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.BatchBuyItemUIData][string:GetExchangeBuyList]
BatchBuyItemUIData.GetExchangeBuyList = function(self)
  local ItemAcquisitionType = ComparePriceConfig.ItemAcquisitionType
  for _, pi in ipairs(self._planItems) do
    if pi:GetProviderType() == ItemAcquisitionType.Exchange then
      local ps = pi:GetProviderSpecific()
      return ps and ps.exchangeBuyList or {}
    end
  end
  return {}
end

return BatchBuyItemUIData
