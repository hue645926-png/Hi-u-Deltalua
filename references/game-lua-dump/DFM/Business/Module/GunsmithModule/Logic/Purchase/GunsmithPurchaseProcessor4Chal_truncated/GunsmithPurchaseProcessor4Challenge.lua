-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.Purchase.GunsmithPurchaseProcessor4Chal<truncated>
-- Debug sources: @GunsmithPurchaseProcessor4Challenge.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithPurchaseProcessor4Chal_truncated = {}

-- Original source @GunsmithPurchaseProcessor4Challenge.lua, lines 12-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Purchase.GunsmithPurchaseProcessor4Chal<truncated>][string:Ctor]
GunsmithPurchaseProcessor4Chal_truncated.Ctor = function(self)
end

-- Original source @GunsmithPurchaseProcessor4Challenge.lua, lines 15-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Purchase.GunsmithPurchaseProcessor4Chal<truncated>][string:ProcessSinglePartBuy]
GunsmithPurchaseProcessor4Chal_truncated.ProcessSinglePartBuy = function(self, itemUIData, socketGUID)
  local bIsValid = isvalid(itemUIData)
  if not bIsValid then
    return
  end
  local shopItemBuyInfoList = {}
  local cheapBuyScene = CSCheapBuyScene.CheapBuyScene_Gunsmith
  local shopItem = itemUIData:GetShopItem()
  shopItemBuyInfoList = self:_InternalProcessMallBuy4Challenge(shopItemBuyInfoList, shopItem, 1)
  local bIsEmpty = table.isempty(shopItemBuyInfoList)
  if bIsEmpty then
    logerror("GunsmithPurchaseProcessor4Challenge:ProcessSinglePartBuy --- shopItemBuyInfoList is empty!!!")
    return
  end
  Module.Shop:DoArenaShopMultiProp(shopItemBuyInfoList, cheapBuyScene, nil)
end

-- Original source @GunsmithPurchaseProcessor4Challenge.lua, lines 34-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Purchase.GunsmithPurchaseProcessor4Chal<truncated>][string:ProcessPartBuy]
GunsmithPurchaseProcessor4Chal_truncated.ProcessPartBuy = function(self, dataList, socketGUIDMap, fCallback)
  local shopItemBuyInfoList = {}
  local cheapBuyScene = CSCheapBuyScene.CheapBuyScene_Gunsmith
  local count = #dataList
  for i = 1, count do
    local itemData = dataList[i]
    local num = itemData:GetNum()
    if 0 < num then
      local shopItem = self:_GetShopItemFromPlanItems(itemData)
      self:_InternalProcessMallBuy4Challenge(shopItemBuyInfoList, shopItem, num)
    end
  end
  local bIsEmpty = table.isempty(shopItemBuyInfoList)
  if bIsEmpty then
    logerror("GunsmithPurchaseProcessor4Challenge:ProcessPartBuy ---shopItemBuyInfoList is empty!!!")
    if fCallback then
      fCallback(nil, true)
    end
    return
  end
  local fAdaptedCallback = fCallback and function(multiPropMsg)
    local code = multiPropMsg and multiPropMsg.result or nil
    local bIsAllPurchaseFailed = not multiPropMsg or not multiPropMsg.bSuccess
    fCallback(code, bIsAllPurchaseFailed)
  end or nil
  Module.Shop:DoArenaShopMultiProp(shopItemBuyInfoList, cheapBuyScene, fAdaptedCallback)
end

-- Original source @GunsmithPurchaseProcessor4Challenge.lua, lines 66-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Purchase.GunsmithPurchaseProcessor4Chal<truncated>][string:_InternalProcessMallBuy4Challenge]
GunsmithPurchaseProcessor4Chal_truncated.InternalProcessMallBuy4Challenge = function(self, shopItemBuyInfoList, shopItem, count)
  local bIsValid = isvalid(shopItem)
  if not bIsValid then
    return shopItemBuyInfoList
  end
  table.insert(shopItemBuyInfoList, {shopItem = shopItem, curBuyNum = count})
  return shopItemBuyInfoList
end

return GunsmithPurchaseProcessor4Chal_truncated
