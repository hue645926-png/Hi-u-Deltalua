-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.Logic.ShopArenaLogic
-- Debug sources: @ShopArenaLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopArenaLogic = {}

-- Original source @ShopArenaLogic.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopArenaLogic][string:RemoveListeners]
ShopArenaLogic.RemoveListeners = function()
end

-- Original source @ShopArenaLogic.lua, lines 17-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopArenaLogic][string:GetArenaGroupItems]
ShopArenaLogic.GetArenaGroupItems = function(shopItemList)
  if not shopItemList or #shopItemList == 0 then
    logerror("ShopArenaLogic.GetArenaGroupItems 商品列表不存在")
    return {}
  end
  local groupedShopItems = {}
  local mapGroup = {}
  for _, shopItem in ipairs(shopItemList) do
    local groupType = shopItem:GetArenaShopLimitType()
    if not mapGroup[groupType] then
      mapGroup[groupType] = {}
    end
    table.insert(mapGroup[groupType], shopItem)
  end
  local groupInfoList = {}
  for groupType, groupItems in pairs(mapGroup) do
    local firstItem = groupItems[1]
    local unlockRound = firstItem.unlockRound or 0
    table.insert(groupInfoList, {
      groupType = groupType,
      groupItems = groupItems,
      unlockRound = unlockRound
    })
    table.sort(groupItems, function(a, b)
      local isUnlockA = a:GetIsUnlock()
      local isUnlockB = b:GetIsUnlock()
      if isUnlockA ~= isUnlockB then
        return isUnlockA
      end
      if isUnlockA then
        return a.order < b.order
      end
      local roundA = a:GetUnlockRoundNum()
      local roundB = b:GetUnlockRoundNum()
      if roundA ~= roundB then
        return roundA < roundB
      end
      return a.order < b.order
    end)
  end
  table.sort(groupInfoList, function(a, b)
    return a.unlockRound < b.unlockRound
  end)
  for _, groupInfo in ipairs(groupInfoList) do
    local groupType = groupInfo.groupType
    local groupItems = groupInfo.groupItems
    local totalLimitNum = groupItems[1]:GetArenaShopLimitNum() or 0
    local totalBuyedNum = groupItems[1]:GetArenaShopGroupBuyedNum() or 0
    local unlockLimitGroup = groupItems[1]:GetIsUnlock()
    local maxItemsPerGroup = IsHD() and 3 or 2
    local isFirstGroup = true
    for i = 1, #groupItems, maxItemsPerGroup do
      local group = {
        items = {},
        bShowGroupName = isFirstGroup,
        groupType = groupType
      }
      group.totalNum = totalLimitNum
      group.curNum = totalBuyedNum
      group.isUnlock = unlockLimitGroup
      for j = i, math.min(i + maxItemsPerGroup - 1, #groupItems) do
        table.insert(group.items, groupItems[j])
      end
      table.insert(groupedShopItems, group)
      isFirstGroup = false
    end
  end
  return groupedShopItems
end

-- Original source @ShopArenaLogic.lua, lines 106-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopArenaLogic][string:CheckBeforeShopWithTips]
ShopArenaLogic.CheckBeforeShopWithTips = function(shopItem, curBuyNum, targetSlotType, fCallbackIns, bIgnoreEnoughBuy, bIgnoreSpace)
  local bCanBuy, reason = Server.ShopServer:CheckShopItemBuyableWithReason(shopItem, curBuyNum, targetSlotType, bIgnoreEnoughBuy, bIgnoreSpace)
  if reason == ECantBuyReason.NotOnSell then
    Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.PreseNotLaunchedText)
  elseif reason == ECantBuyReason.Locked then
    if shopItem:GetArenaShopLimitNum() == -1 then
      local unlockText = shopItem:GetUnlockLvRichText()
      Module.CommonTips:ShowSimpleTip(unlockText)
    else
      local group_config = Facade.TableManager:GetRowByKey("MallGroupArena", shopItem.arenaShopLimitType)
      local group_name = group_config and group_config.GroupName or "没有配置该限购组文本"
      local unlockTipStr = string.format(Module.Shop.Config.Loc.NotUnlockTip, group_name)
      Module.CommonTips:ShowSimpleTip(unlockTipStr)
    end
  elseif reason == ECantBuyReason.NotEnoughCost then
    ShopHelperTool.ShowNotEnoughTipByCurrencyId(ECurrencyItemId.SOLChallengeCoin)
  elseif reason == ECantBuyReason.GroupMaxLimit or reason == ECantBuyReason.SellOut then
    Module.CommonTips:ShowSimpleTip(Module.Shop.Config.Loc.LimitGroupMax)
  elseif reason == ECantBuyReason.NoSpace then
    local noSpaceForShopStr = string.format(Module.Shop.Config.Loc.NoSpaceForShop, shopItem.item.name)
    Module.CommonTips:ShowSimpleTip(noSpaceForShopStr)
  end
  return bCanBuy
end

-- Original source @ShopArenaLogic.lua, lines 135-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopArenaLogic][string:DoShopPropProcess]
ShopArenaLogic.DoShopPropProcess = function(shopItem, curBuyNum, cheapBuyScene, fCallback)
  loginfo("ShopArenaLogic.DoShopPropProcess", shopItem)
  local bCanBuyBuy = ShopArenaLogic.CheckBeforeShopWithTips(shopItem, curBuyNum)
  if not bCanBuyBuy then
    return
  end
  cheapBuyScene = cheapBuyScene or CSCheapBuyScene.CheapBuyScene_Mall
  Server.ShopArenaServer:ReqMallBatchBuy({
    {shopItem = shopItem, curBuyNum = curBuyNum}
  }, cheapBuyScene, fCallback)
end

-- Original source @ShopArenaLogic.lua, lines 148-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopArenaLogic][string:DoShopMultiPropProcess]
ShopArenaLogic.DoShopMultiPropProcess = function(shopItemBuyInfoList, cheapBuyScene, fCallbackIns)
  local bEnoughBuy, needCurrencyTypes, currencyType2NeedNum = Server.ShopServer:CheckEnoughBuyMultiProp(shopItemBuyInfoList)
  if bEnoughBuy then
    local all_can_buy = true
    if all_can_buy then
      cheapBuyScene = cheapBuyScene or CSCheapBuyScene.CheapBuyScene_Mall
      Server.ShopArenaServer:ReqMallBatchBuy(shopItemBuyInfoList, cheapBuyScene, fCallbackIns)
    end
  else
    ShopHelperTool.ShowNotEnoughTipByCurrencyId(ECurrencyItemId.SOLChallengeCoin)
  end
end

return ShopArenaLogic
