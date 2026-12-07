-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.Logic.ShopJumpLogic
-- Debug sources: @ShopJumpLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopJumpLogic = {}

-- Original source @ShopJumpLogic.lua, lines 14-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopJumpLogic][string:JumpProcess]
ShopJumpLogic.JumpProcess = function(eShopJumpType, mid, ...)
  eShopJumpType = setdefault(eShopJumpType, Module.Shop.Config.EShopJumpType.Shopping)
  mid = setdefault(mid, Module.Shop.Field:GetCurTargetMerchantId())
  local openUINavIdList = {}
  if eShopJumpType == Module.Shop.Config.EShopJumpType.Choose or mid == nil then
    Module.Shop:ShowChooseMerchantPanel()
    table.insert(openUINavIdList, UIName2ID.ShopChooseMerchantView)
  elseif eShopJumpType == Module.Shop.Config.EShopJumpType.Prestige then
    Module.Shop:ShowPrestigeUsagePanel(mid)
    table.insert(openUINavIdList, UIName2ID.ShowPrestigeUsagePanel)
  elseif eShopJumpType == Module.Shop.Config.EShopJumpType.Shopping then
    Module.Shop:ShowMainPanel(mid)
    table.insert(openUINavIdList, UIName2ID.ShopMainPanel)
  end
  return openUINavIdList
end

-- Original source @ShopJumpLogic.lua, lines 31-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopJumpLogic][string:GetJumpBuyDataByIdProcess]
ShopJumpLogic.GetJumpBuyDataByIdProcess = function(itemId)
  local shopItem = Server.ShopServer:GetPurchaseShopItemById(itemId)
  if shopItem == nil then
    loginfo("ShopJumpLogic.GetJumpBuyDataByIdProcess cant find any shopItem")
    return
  end
  local fOnJumpCallbackIns = SafeCallBack(function()
    return ShopJumpLogic.JumpToShopItemViewByExchangeIdProcess(shopItem.exchangeId)
  end)
  local forBuyData = {
    exchangeId = shopItem.exchangeId,
    fOnJumpCallbackIns = fOnJumpCallbackIns
  }
  return forBuyData
end

-- Original source @ShopJumpLogic.lua, lines 49-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopJumpLogic][string:GetJumpExchangeDataListByIdProcess]
ShopJumpLogic.GetJumpExchangeDataListByIdProcess = function(itemId)
  local shopItemList = Server.ShopServer:GetShopItemListById(itemId, function(shopItem)
    return shopItem:GetExchangeType() == EShopOptType.Exchange
  end)
  local shopJumpDataList = {}
  if not next(shopItemList) then
    loginfo("ShopJumpLogic.GetJumpExchangeDataListByIdProcess cant find any shopItem")
    return shopJumpDataList
  end
  for k, shopItem in pairs(shopItemList) do
    local fOnJumpCallbackIns = SafeCallBack(function()
      return ShopJumpLogic.JumpToShopItemViewByExchangeIdProcess(shopItem.exchangeId)
    end)
    local forExchangeData = {
      exchangeId = shopItem.exchangeId,
      fOnJumpCallbackIns = fOnJumpCallbackIns
    }
    table.insert(shopJumpDataList, forExchangeData)
  end
  return shopJumpDataList
end

-- Original source @ShopJumpLogic.lua, lines 73-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopJumpLogic][string:GetJumpBuyDataByItemProcess]
ShopJumpLogic.GetJumpBuyDataByItemProcess = function(item)
  local shopItem = Server.ShopServer:TryGetShopItemByItem(item, true)
  if shopItem == nil then
    loginfo("ShopJumpLogic.GetJumpBuyDataByItemProcess cant find any shopItem")
    return
  end
  local fOnJumpCallbackIns = SafeCallBack(function()
    return ShopJumpLogic.JumpToShopItemViewByExchangeIdProcess(shopItem.exchangeId)
  end)
  local forBuyData = {
    exchangeId = shopItem.exchangeId,
    fOnJumpCallbackIns = fOnJumpCallbackIns
  }
  return forBuyData
end

-- Original source @ShopJumpLogic.lua, lines 91-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopJumpLogic][string:GetCanExchangeIdListByIdProcess]
ShopJumpLogic.GetCanExchangeIdListByIdProcess = function(itemId)
  local exchangeIdList = ItemHelperTool.GetCanExchangeIdListById(itemId)
  return exchangeIdList
end

-- Original source @ShopJumpLogic.lua, lines 97-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopJumpLogic][string:JumpToShopItemViewByExchangeIdProcess]
ShopJumpLogic.JumpToShopItemViewByExchangeIdProcess = function(exchangeId, priorCostItemGid, bForceSelect, fCallback)
  local shopItem = Server.ShopServer:GetShopItemByExchangeId(exchangeId)
  local targetUIInst = Facade.UIManager:GetStackUIByUINavId(UIName2ID.ShopMainPanel)
  Module.Shop.Field:SetPriorCostItemGid(priorCostItemGid)
  if not targetUIInst then
    Module.Shop:ShowMainPanelByExchangeId(exchangeId, bForceSelect, fCallback)
  else
    Module.Shop.Field:SetTargetExchangeId(exchangeId, bForceSelect)
    if fCallback then
      fCallback()
    end
  end
  return {
    UIName2ID.ShopMainPanel
  }
end

-- Original source @ShopJumpLogic.lua, lines 112-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopJumpLogic][string:JumpToExchangeByItemIdProcess]
ShopJumpLogic.JumpToExchangeByItemIdProcess = function(itemId)
  local function fShopItemFilterFunc(shopItem)
    local exchangeIdList = ItemHelperTool.GetCanExchangeIdListById(itemId)
    
    if table.contains(exchangeIdList, shopItem.exchangeId) then
      return true
    else
      return false
    end
  end

  Module.Shop:ShowMainPanelByFlitFunc(fShopItemFilterFunc)
end

return ShopJumpLogic
