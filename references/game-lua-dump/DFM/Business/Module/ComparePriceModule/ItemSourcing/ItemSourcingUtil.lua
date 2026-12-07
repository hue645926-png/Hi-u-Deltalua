-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ComparePriceModule.ItemSourcing.ItemSourcingUtil
-- Debug sources: @ItemSourcingUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemSourcingUtil = {}

-- Original source @ItemSourcingUtil.lua, lines 25-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ItemSourcing.ItemSourcingUtil][string:FilterAvailable]
ItemSourcingUtil.FilterAvailable = function(providers)
  local active = {}
  for _, provider in ipairs(providers) do
    if provider:IsAvailable() then
      table.insert(active, provider)
    end
  end
  return active
end

-- Original source @ItemSourcingUtil.lua, lines 37-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ItemSourcing.ItemSourcingUtil][string:ResetProviders]
ItemSourcingUtil.ResetProviders = function(providers)
  for _, provider in ipairs(providers) do
    provider:Reset()
  end
end

-- Original source @ItemSourcingUtil.lua, lines 49-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ItemSourcing.ItemSourcingUtil][string:RefreshProviders]
ItemSourcingUtil.RefreshProviders = function(providers, ids)
  if #providers == 0 then
    return Promise2.NewResolved()
  end
  local refreshPromises = {}
  for _, provider in ipairs(providers) do
    table.insert(refreshPromises, provider:RefreshData(ids))
  end
  return Promise2.Combine(refreshPromises, "all")
end

-- Original source @ItemSourcingUtil.lua, lines 69-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ItemSourcing.ItemSourcingUtil][string:ResolvePlan]
ItemSourcingUtil.ResolvePlan = function(demands, providers, policyFn)
  local resolve = policyFn or SourcingGreedyPlanResolve
  return resolve(demands, providers)
end

-- Original source @ItemSourcingUtil.lua, lines 81-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ItemSourcing.ItemSourcingUtil][string:BuildPurchaseEntries]
ItemSourcingUtil.BuildPurchaseEntries = function(plan, providers, context)
  local groupedByProvider = {}
  for _, planItem in ipairs(plan) do
    local providerType = planItem:GetProviderType()
    if providerType and 0 < providerType then
      if not groupedByProvider[providerType] then
        groupedByProvider[providerType] = {}
      end
      table.insert(groupedByProvider[providerType], planItem)
    end
  end
  local allEntries = {}
  for _, provider in ipairs(providers) do
    local providerType = provider:GetProviderType()
    local items = groupedByProvider[providerType]
    if items and 0 < #items then
      local entries = provider:BuildPurchaseEntries(items, context)
      for _, entry in ipairs(entries) do
        table.insert(allEntries, entry)
      end
    end
  end
  return allEntries
end

-- Original source @ItemSourcingUtil.lua, lines 126-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ItemSourcing.ItemSourcingUtil][string:ResolveExchangeMaterialCost]
ItemSourcingUtil.ResolveExchangeMaterialCost = function(exchangeID, exchangeCount)
  local shopItem = Server.ShopServer:GetShopItemByExchangeId(exchangeID)
  if not shopItem then
    return 0, {}
  end
  local costList = shopItem:GetCostList()
  if not costList or #costList == 0 then
    return 0, {}
  end
  local requiredMap, _ = shopItem:GetItemCostNotEnoughList(exchangeCount)
  local exchangeBuyList = {}
  for _, costItem in ipairs(costList) do
    local requiredNum = requiredMap[costItem.itemId] or 0
    if 0 < requiredNum then
      table.insert(exchangeBuyList, {
        id = costItem.itemId,
        num = requiredNum
      })
    end
  end
  local ComparePriceLogic = require("DFM.Business.Module.ComparePriceModule.ComparePriceLogic")
  local exchangePrice = ComparePriceLogic.GetCheapBuyItemsCost(exchangeBuyList)
  return exchangePrice, exchangeBuyList
end

return ItemSourcingUtil
