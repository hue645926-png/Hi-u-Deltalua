-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.Logic.Mystery.MysteryShopLogic
-- Debug sources: @MysteryShopLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MysteryShopLogic = {}

-- Original source @MysteryShopLogic.lua, lines 10-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.Mystery.MysteryShopLogic][string:DoMysteryShopPropProcess]
MysteryShopLogic.DoMysteryShopPropProcess = function(mysteryItem)
  if MysteryShopLogic.CheckMysteryItemBeforeBuyWithTips(mysteryItem) then
    Server.ShopMysteryServer:DoMysteryShopBuyReq(mysteryItem)
  end
end

-- Original source @MysteryShopLogic.lua, lines 17-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.Mystery.MysteryShopLogic][string:CheckMysteryItemBeforeBuyWithTips]
MysteryShopLogic.CheckMysteryItemBeforeBuyWithTips = function(mysteryItem, fCallbackIns)
  local bCanBuy, reason = Server.ShopMysteryServer:CheckMysteryItemBuyableWithReason(mysteryItem)
  if reason == ECantBuyReason.NotOnSell then
    Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.PreseNotLaunchedText)
  elseif reason == ECantBuyReason.NotEnoughCost then
    local notEnoughCostTipStr = Module.Shop.Config.Loc.NotEnoughExThing
    Module.CommonTips:ShowSimpleTip(notEnoughCostTipStr)
  elseif reason == ECantBuyReason.SellOut then
    local sellOutTipStr = string.format(Module.Shop.Config.Loc.SellOutTip, mysteryItem.item.name)
    Module.CommonTips:ShowSimpleTip(sellOutTipStr)
  elseif reason == ECantBuyReason.NoSpace then
    local noSpaceForShopStr = string.format(Module.Shop.Config.Loc.NoSpaceForShop, mysteryItem.item.name)
    Module.CommonTips:ShowSimpleTip(noSpaceForShopStr)
  end
  return bCanBuy
end

-- Original source @MysteryShopLogic.lua, lines 37-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.Mystery.MysteryShopLogic][string:CheckBeforeShopWithTips]
MysteryShopLogic.CheckBeforeShopWithTips = function(mysteryItem, fCallbackIns)
  local bCanBuy, reason = Server.ShopMysteryServer:CheckMysteryItemBuyableWithReason(mysteryItem)
  if reason == ECantBuyReason.NotOnSell then
    Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.PreseNotLaunchedText)
  elseif reason == ECantBuyReason.Locked then
    local unlockTipStr = string.format(Module.Shop.Config.Loc.NotUnlockTip, mysteryItem.item.name)
    Module.CommonTips:ShowSimpleTip(unlockTipStr)
  elseif reason == ECantBuyReason.NotEnoughCost then
    local notEnoughCostTipStr
    if shopItem:GetExchangeType() == EShopOptType.Exchange then
      notEnoughCostTipStr = Module.Shop.Config.Loc.NotEnoughExThing
      Module.CommonTips:ShowSimpleTip(notEnoughCostTipStr)
    end
  elseif reason == ECantBuyReason.SellOut then
    local sellOutTipStr = string.format(Module.Shop.Config.Loc.SellOutTip, mysteryItem.item.name)
    Module.CommonTips:ShowSimpleTip(sellOutTipStr)
  else
    if reason == ECantBuyReason.NoSpace then
      local noSpaceForShopStr = string.format(Module.Shop.Config.Loc.NoSpaceForShop, mysteryItem.item.name)
      Module.CommonTips:ShowSimpleTip(noSpaceForShopStr)
    else
    end
  end
  return bCanBuy
end

return MysteryShopLogic
