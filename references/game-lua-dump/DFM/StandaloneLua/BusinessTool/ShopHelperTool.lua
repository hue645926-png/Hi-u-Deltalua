-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.StandaloneLua.BusinessTool.ShopHelperTool
-- Debug sources: @ShopHelperTool.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopHelperTool = {}

-- Original source @ShopHelperTool.lua, lines 19-32.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ShopHelperTool][string:GetCurrencyRichTextByClientType]
ShopHelperTool.GetCurrencyRichTextByClientType = function(currencyClientType, currencyValue, bForceDefault)
  currencyClientType = setdefault(currencyClientType, ECurrencyClientType.OnlyUnBind)
  currencyValue = setdefault(currencyValue, 0)
  bForceDefault = setdefault(bForceDefault, false)
  local currencyNotEnough = currencyValue > Server.InventoryServer:GetPlayerCurrencyNum(currencyClientType)
  local currencyIconRichTxt
  local currencyValueStr = MathUtil.GetNumberFormatStr(currencyValue)
  if not bForceDefault and currencyNotEnough then
    currencyIconRichTxt = ECurrencyClientType2RichIconTxt[currencyClientType] .. "<ItemView_Red>" .. currencyValueStr .. "</>"
  else
    currencyIconRichTxt = ECurrencyClientType2RichIconTxt[currencyClientType] .. "<ItemView_Default>" .. currencyValueStr .. "</>"
  end
  return currencyIconRichTxt
end

-- Original source @ShopHelperTool.lua, lines 38-48.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ShopHelperTool][string:GetShopBuyPriceRichTextByItem]
ShopHelperTool.GetShopBuyPriceRichTextByItem = function(item, buyNum, bForceDefault)
  buyNum = setdefault(buyNum, 1)
  bForceDefault = setdefault(bForceDefault, false)
  if item then
    local buyPrice, currencyClientType = Server.ShopServer:GetShopBuyPriceByItem(item)
    local currencyIconRichTxt = ShopHelperTool.GetCurrencyRichTextByClientType(currencyClientType, buyPrice, bForceDefault)
    return currencyIconRichTxt
  else
    return ""
  end
end

-- Original source @ShopHelperTool.lua, lines 55-65.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ShopHelperTool][string:GetShopBuyPriceRichTextByExchangeId]
ShopHelperTool.GetShopBuyPriceRichTextByExchangeId = function(exchangeId, buyNum, bForceDefault, customRichText, customPriceEndTxt)
  buyNum = setdefault(buyNum, 1)
  bForceDefault = setdefault(bForceDefault, false)
  if exchangeId then
    local shopItem = Server.ShopServer:GetPurchaseShopItemByExchangeId(exchangeId)
    local currencyIconRichTxt = ShopHelperTool._GetShopBuyPriceRichTextByShopItem(shopItem, buyNum, bForceDefault, customRichText, customPriceEndTxt)
    return currencyIconRichTxt
  else
    return ""
  end
end

-- Original source @ShopHelperTool.lua, lines 72-110.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ShopHelperTool][string:_GetShopBuyPriceRichTextByShopItem]
ShopHelperTool.GetShopBuyPriceRichTextByShopItem = function(shopItem, buyNum, bForceDefault, customRichText, customPriceEndTxt)
  bForceDefault = setdefault(bForceDefault, false)
  customPriceEndTxt = setdefault(customPriceEndTxt, "")
  local currencyIconRichTxt = ""
  if shopItem == nil then
    logwarning("shopItem is nil, but you try to get price")
    return currencyIconRichTxt
  end
  local buyNum = setdefault(buyNum, 1)
  local singlePrice = shopItem:GetShopPropBuyPrice() or 0
  local itemPrice = MathUtil.GetNumberFormatStr(singlePrice * buyNum)
  if customPriceEndTxt ~= "" then
    itemPrice = string.format("%s %s", itemPrice, customPriceEndTxt)
  end
  local bEnough = shopItem:GetIsCostEnough(buyNum)
  local normalRichText = "%s"
  local redRichText = "<customstyle color=\"Color_DarkNegative\">%s</>"
  if shopItem.item then
    local currencyClientType = Server.ShopServer:GetClientCurrencyTypeById(shopItem.item.id)
    if ECurrencyClientType2RichIconTxtV2[currencyClientType] == nil then
      currencyClientType = ECurrencyClientType.OnlyUnBind
    end
    if customRichText then
      local str = string.format(customRichText, itemPrice)
      currencyIconRichTxt = ECurrencyClientType2RichIconTxtV2[currencyClientType] .. str
    elseif bEnough or bForceDefault then
      local str = string.format(normalRichText, itemPrice)
      currencyIconRichTxt = ECurrencyClientType2RichIconTxtV2[currencyClientType] .. str
    else
      local str = string.format(redRichText, itemPrice)
      currencyIconRichTxt = ECurrencyClientType2RichIconTxtV2[currencyClientType] .. str
    end
  end
  return currencyIconRichTxt
end

-- Original source @ShopHelperTool.lua, lines 119-131.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ShopHelperTool][string:GetShopBuyPriceRichTextByItemV2]
ShopHelperTool.GetShopBuyPriceRichTextByItemV2 = function(item, buyNum, bUseShortNum, bForceDefault, customRichText, bThousands)
  buyNum = setdefault(buyNum, 1)
  bUseShortNum = setdefault(bUseShortNum, false)
  bForceDefault = setdefault(bForceDefault, false)
  if item then
    local buyPrice, currencyClientType = Server.ShopServer:GetShopBuyPriceByItem(item)
    local currencyIconRichTxt = ShopHelperTool.GetCurrencyRichTextByClientTypeV2(currencyClientType, buyPrice, bUseShortNum, bForceDefault, customRichText, bThousands)
    return currencyIconRichTxt
  else
    return ""
  end
end

-- Original source @ShopHelperTool.lua, lines 138-169.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ShopHelperTool][string:GetCurrencyRichTextByClientTypeV2]
ShopHelperTool.GetCurrencyRichTextByClientTypeV2 = function(currencyClientType, currencyValue, bUseShortNum, bForceDefault, customRichText, bThousands)
  currencyClientType = setdefault(currencyClientType, ECurrencyClientType.OnlyUnBind)
  currencyValue = setdefault(currencyValue, 0)
  bUseShortNum = setdefault(bUseShortNum, false)
  bForceDefault = setdefault(bForceDefault, false)
  local normalRichText = "<Color_LightNegative>%s</>"
  local currencyNotEnough = currencyValue > Server.InventoryServer:GetPlayerCurrencyNum(currencyClientType)
  local currencyIconRichTxt, currencyValueStr
  if not bThousands then
    currencyValueStr = MathUtil.GetNumberFormatStr(currencyValue)
  else
    currencyValueStr = tostring(currencyValue)
  end
  if bUseShortNum then
    currencyValueStr = ShopHelperTool._GetShortNumStr(currencyValue)
  end
  if customRichText then
    currencyValueStr = string.format(customRichText, currencyValueStr)
    currencyIconRichTxt = ECurrencyClientType2RichIconTxtV2[currencyClientType] .. currencyValueStr
  elseif not bForceDefault and currencyNotEnough then
    local normalStyleStr = string.format(normalRichText, currencyValueStr)
    currencyIconRichTxt = ECurrencyClientType2RichIconTxtV2[currencyClientType] .. normalStyleStr
  else
    currencyIconRichTxt = ECurrencyClientType2RichIconTxtV2[currencyClientType] .. currencyValueStr
  end
  return currencyIconRichTxt
end

-- Original source @ShopHelperTool.lua, lines 176-208.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ShopHelperTool][string:GetCurrencyRichTextByClientTypeV3]
ShopHelperTool.GetCurrencyRichTextByClientTypeV3 = function(currencyClientType, currencyValue, bUseShortNum, bForceDefault, customRichText, bThousands, FVec2D)
  currencyClientType = setdefault(currencyClientType, ECurrencyClientType.OnlyUnBind)
  currencyValue = setdefault(currencyValue, 0)
  bUseShortNum = setdefault(bUseShortNum, false)
  bForceDefault = setdefault(bForceDefault, false)
  FVec2D = setdefault(FVec2D, FVector2D(35, 35))
  local normalRichText = "<Color_LightNegative>%s</>"
  local currencyNotEnough = currencyValue > Server.InventoryServer:GetPlayerCurrencyNum(currencyClientType)
  local currencyIconRichTxt, currencyValueStr
  if bThousands then
    currencyValueStr = MathUtil.GetNumberFormatStr(currencyValue)
  else
    currencyValueStr = tostring(currencyValue)
  end
  if bUseShortNum then
    currencyValueStr = ShopHelperTool._GetShortNumStr(currencyValue)
  end
  if customRichText then
    currencyValueStr = string.format(customRichText, currencyValueStr)
    currencyIconRichTxt = ECurrencyClientType2RichIconTxtV3[currencyClientType] .. currencyValueStr
  elseif not bForceDefault and currencyNotEnough then
    local normalStyleStr = string.format(normalRichText, currencyValueStr)
    currencyIconRichTxt = string.format(ECurrencyClientType2RichIconTxtV3[currencyClientType], math.ceil(FVec2D.X), math.ceil(FVec2D.Y)) .. " " .. normalStyleStr
  else
    currencyIconRichTxt = string.format(ECurrencyClientType2RichIconTxtV3[currencyClientType], math.ceil(FVec2D.X), math.ceil(FVec2D.Y)) .. " " .. currencyValueStr
  end
  return currencyIconRichTxt
end

-- Original source @ShopHelperTool.lua, lines 213-223.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ShopHelperTool][string:GetShopBuyPriceRichTextByExchangeIdV2]
ShopHelperTool.GetShopBuyPriceRichTextByExchangeIdV2 = function(exchangeId, buyNum, bUseShortNum, bForceDefault, customRichText)
  buyNum = setdefault(buyNum, 1)
  bForceDefault = setdefault(bForceDefault, false)
  if exchangeId then
    local shopItem = Server.ShopServer:GetPurchaseShopItemByExchangeId(exchangeId)
    local currencyIconRichTxt = ShopHelperTool.GetShopBuyPriceRichTextByItemV2(shopItem.item, buyNum, bUseShortNum, bForceDefault, customRichText)
    return currencyIconRichTxt
  else
    return ""
  end
end

-- Original source @ShopHelperTool.lua, lines 225-235.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ShopHelperTool][string:_GetShortNumStr]
ShopHelperTool.GetShortNumStr = function(currencyValue)
  local currencyValueStr
  if 1000000 < currencyValue then
    currencyValueStr = string.format(ShopHelperTool.Loc.ShortNumENStrM, currencyValue / 1000000)
  elseif 1000 < currencyValue then
    currencyValueStr = string.format(ShopHelperTool.Loc.ShortNumENStrK, currencyValue / 1000)
  else
    currencyValueStr = tostring(currencyValue)
  end
  return currencyValueStr
end

-- Original source @ShopHelperTool.lua, lines 245-271.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ShopHelperTool][string:GetDynamicGuidePriceRichTextByItem]
ShopHelperTool.GetDynamicGuidePriceRichTextByItem = function(item, sellNum, bUseShortNum, bIncludeNum, customLabel)
  sellNum = setdefault(sellNum, 1)
  bUseShortNum = setdefault(bUseShortNum, false)
  bIncludeNum = setdefault(bIncludeNum, false)
  customLabel = setdefault(customLabel, "<ItemView_Default>")
  local txtLabel = customLabel
  local currencyIconRichTxt = ""
  local totalPrice = item:GetTotalSellPrice() * sellNum
  local currencyClientType = Server.ShopServer:GetRecycleCurrencyTypeByItem(item)
  local itemPriceStr = MathUtil.GetNumberFormatStr(totalPrice)
  if bUseShortNum then
    itemPriceStr = ShopHelperTool._GetShortNumStr(totalPrice)
  end
  if ECurrencyClientType2RichIconTxt[currencyClientType] then
    currencyIconRichTxt = ECurrencyClientType2RichIconTxt[currencyClientType] .. txtLabel .. itemPriceStr .. "</>"
  else
    currencyIconRichTxt = ECurrencyClientType2RichIconTxt[ECurrencyClientType.OnlyUnBind] .. txtLabel .. itemPriceStr .. "</>"
  end
  if 1 < item.num and bIncludeNum then
    currencyIconRichTxt = string.format("%s" .. txtLabel .. "(%d)</>", currencyIconRichTxt, item.num)
  end
  return currencyIconRichTxt
end

-- Original source @ShopHelperTool.lua, lines 274-306.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ShopHelperTool][string:GetDynamicGuidePriceRichTextByItem_ItemView]
ShopHelperTool.GetDynamicGuidePriceRichTextByItem_ItemView = function(item, sellNum, bUseShortNum, bIncludeNum)
  if not itemViewCurrencyType2RichIconTxt then
    itemViewCurrencyType2RichIconTxt = {
      [ECurrencyClientType.OnlyUnBind] = "<dfmrichtext type=\"img\" id=\"bankNote\"/>",
      [ECurrencyClientType.AimenGold] = "<dfmrichtext type=\"img\" id=\"god\"/>",
      [ECurrencyClientType.Coin] = "<dfmrichtext type=\"img\" id=\"god\"/>"
    }
  end
  local sellNum = setdefault(sellNum, 1)
  bUseShortNum = setdefault(bUseShortNum, false)
  bIncludeNum = setdefault(bIncludeNum, false)
  local currencyIconRichTxt
  local itemPrice = item:GetTotalSellPrice() * sellNum
  local itemPriceStr
  if bUseShortNum then
    itemPriceStr = ShopHelperTool._GetShortNumStr(itemPrice)
  end
  local currencyClientType = Server.ShopServer:GetRecycleCurrencyTypeByItem(item)
  if itemViewCurrencyType2RichIconTxt[currencyClientType] then
    currencyIconRichTxt = itemViewCurrencyType2RichIconTxt[currencyClientType] .. "<ItemView_Default>" .. itemPriceStr .. "</>"
  else
    currencyIconRichTxt = itemViewCurrencyType2RichIconTxt[ECurrencyClientType.OnlyUnBind] .. "<ItemView_Default>" .. itemPriceStr .. "</>"
  end
  if 1 < item.num and bIncludeNum then
    currencyIconRichTxt = string.format("%s<ItemView_Default>(%d)</>", currencyIconRichTxt, item.num)
  end
  return currencyIconRichTxt
end

-- Original source @ShopHelperTool.lua, lines 316-356.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ShopHelperTool][string:GetDynamicGuidePriceRichTextByItemV2]
ShopHelperTool.GetDynamicGuidePriceRichTextByItemV2 = function(item, sellNum, bUseShortNum, bIncludeNum, customRichText, bThousands)
  sellNum = setdefault(sellNum, 1)
  bUseShortNum = setdefault(bUseShortNum, false)
  bIncludeNum = setdefault(bIncludeNum, false)
  local currencyIconRichTxt = ""
  local totalPrice, currencyClientType, itemPriceStr
  currencyClientType = Server.ShopServer:GetRecycleCurrencyTypeByItem(item)
  totalPrice = item:GetSingleSellPrice()
  if not bThousands then
    itemPriceStr = MathUtil.GetNumberFormatStr(totalPrice)
  else
    itemPriceStr = tostring(totalPrice)
  end
  logwarning("item totalPrice", item.name, totalPrice)
  if bUseShortNum then
    itemPriceStr = ShopHelperTool._GetShortNumStr(totalPrice)
  end
  if customRichText then
    itemPriceStr = string.format(customRichText, itemPriceStr)
  end
  if ECurrencyClientType2RichIconTxtV2[currencyClientType] then
    currencyIconRichTxt = ECurrencyClientType2RichIconTxtV2[currencyClientType] .. itemPriceStr
  else
    currencyIconRichTxt = ECurrencyClientType2RichIconTxtV2[ECurrencyClientType.OnlyUnBind] .. itemPriceStr
  end
  if 1 < item.num and bIncludeNum then
    local numStr
    if customRichText then
      local str = string.format(customRichText, "%s(%d)")
      numStr = str
    else
      numStr = "%s(%d)"
    end
    currencyIconRichTxt = string.format(numStr, currencyIconRichTxt, item.num)
  end
  return currencyIconRichTxt
end

-- Original source @ShopHelperTool.lua, lines 363-404.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ShopHelperTool][string:GetDynamicGuidePriceRichTextByItemV3]
ShopHelperTool.GetDynamicGuidePriceRichTextByItemV3 = function(item, sellNum, bUseShortNum, bIncludeNum, customRichText, bThousands, FVec2D, price)
  sellNum = setdefault(sellNum, 1)
  bUseShortNum = setdefault(bUseShortNum, false)
  bIncludeNum = setdefault(bIncludeNum, false)
  FVec2D = setdefault(FVec2D, FVector2D(35, 35))
  local currencyIconRichTxt = ""
  local totalPrice, currencyClientType, itemPriceStr
  currencyClientType = Server.ShopServer:GetRecycleCurrencyTypeByItem(item)
  totalPrice = item:GetSingleSellPrice()
  if not bThousands then
    itemPriceStr = MathUtil.GetNumberFormatStr(totalPrice)
  else
    itemPriceStr = tostring(totalPrice)
  end
  logwarning("item totalPrice", item.name, totalPrice)
  if bUseShortNum then
    itemPriceStr = ShopHelperTool._GetShortNumStr(totalPrice)
  end
  if customRichText then
    itemPriceStr = string.format(customRichText, itemPriceStr)
  end
  itemPriceStr = price or itemPriceStr
  if ECurrencyClientType2RichIconTxtV3[currencyClientType] then
    currencyIconRichTxt = string.format(ECurrencyClientType2RichIconTxtV3[currencyClientType], math.ceil(FVec2D.X), math.ceil(FVec2D.Y)) .. " " .. itemPriceStr
  else
    currencyIconRichTxt = string.format(ECurrencyClientType2RichIconTxtV3[currencyClientType], math.ceil(FVec2D.X), math.ceil(FVec2D.Y)) .. itemPriceStr
  end
  if 1 < item.num and bIncludeNum then
    local numStr
    if customRichText then
      local str = string.format(customRichText, "%s(%d)")
      numStr = str
    else
      numStr = "%s(%d)"
    end
    currencyIconRichTxt = string.format(numStr, currencyIconRichTxt, item.num)
  end
  return currencyIconRichTxt
end

-- Original source @ShopHelperTool.lua, lines 406-447.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ShopHelperTool][string:GetMallPriceRichTextByItem]
ShopHelperTool.GetMallPriceRichTextByItem = function(item, sellNum, bUseShortNum, bIncludeNum, customRichText, bThousands, FVec2D)
  sellNum = setdefault(sellNum, 1)
  bUseShortNum = setdefault(bUseShortNum, false)
  bIncludeNum = setdefault(bIncludeNum, false)
  FVec2D = setdefault(FVec2D, FVector2D(35, 35))
  local currencyIconRichTxt = ""
  local totalPrice, currencyClientType, itemPriceStr
  currencyClientType = Server.ShopServer:GetRecycleCurrencyTypeByItem(item)
  totalPrice = item:GetSingleMallSellPrice() * sellNum
  if not bThousands then
    itemPriceStr = MathUtil.GetNumberFormatStr(totalPrice)
  else
    itemPriceStr = tostring(totalPrice)
  end
  logwarning("item totalPrice", item.name, totalPrice)
  if bUseShortNum then
    itemPriceStr = ShopHelperTool._GetShortNumStr(totalPrice)
  end
  if customRichText then
    itemPriceStr = string.format(customRichText, itemPriceStr)
  end
  if ECurrencyClientType2RichIconTxtV3[currencyClientType] then
    currencyIconRichTxt = string.format(ECurrencyClientType2RichIconTxtV3[currencyClientType], math.ceil(FVec2D.X), math.ceil(FVec2D.Y)) .. " " .. itemPriceStr
  else
    currencyIconRichTxt = string.format(ECurrencyClientType2RichIconTxtV3[currencyClientType], math.ceil(FVec2D.X), math.ceil(FVec2D.Y)) .. itemPriceStr
  end
  if 1 < item.num and bIncludeNum then
    local numStr
    if customRichText then
      local str = string.format(customRichText, "%s(%d)")
      numStr = str
    else
      numStr = "%s(%d)"
    end
    currencyIconRichTxt = string.format(numStr, currencyIconRichTxt, item.num)
  end
  return currencyIconRichTxt
end

-- Original source @ShopHelperTool.lua, lines 452-459.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ShopHelperTool][string:CheckIsCurrency]
ShopHelperTool.CheckIsCurrency = function(itemId)
  local currencyClientType = MapCurrencyId2ClientType[itemId]
  if currencyClientType then
    return currencyClientType
  else
    return false
  end
end

-- Original source @ShopHelperTool.lua, lines 464-466.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ShopHelperTool][string:CheckIsAllBankNote]
ShopHelperTool.CheckIsAllBankNote = function(currencyClientType)
  return currencyClientType == ECurrencyClientType.OnlyUnBind
end

-- Original source @ShopHelperTool.lua, lines 470-472.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ShopHelperTool][string:CheckIsCanMergeBankNote]
ShopHelperTool.CheckIsCanMergeBankNote = function(currencyClientType)
  return false
end

-- Original source @ShopHelperTool.lua, lines 474-487.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ShopHelperTool][string:GetIsCurrencyEnough]
ShopHelperTool.GetIsCurrencyEnough = function(itemId, needNum)
  local currencyClientType = MapCurrencyId2ClientType[itemId]
  if currencyClientType then
    local currencyNum = Server.InventoryServer:GetPlayerCurrencyNum(currencyClientType)
    if currencyNum then
      return needNum <= currencyNum, needNum, currencyNum
    else
      return false, needNum, 0
    end
  else
    return false, 0, 0
  end
end

-- Original source @ShopHelperTool.lua, lines 489-501.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ShopHelperTool][string:GetIsItemEnough]
ShopHelperTool.GetIsItemEnough = function(itemId, needNum)
  local itemMainType = ItemHelperTool.GetMainTypeById(itemId)
  if itemMainType == EItemType.Weapon then
    itemId = WeaponHelperTool.GetRecIdByWeaponPresetId(itemId)
  end
  local ownItemList = Server.InventoryServer:GetItemsById(itemId)
  local findTotalNum = 0
  for _, item in pairs(ownItemList) do
    findTotalNum = findTotalNum + item.num
  end
  print("道具够不够？type: ", itemId, "item: ", findTotalNum, "need: ", needNum)
  return needNum <= findTotalNum, needNum, findTotalNum
end

-- Original source @ShopHelperTool.lua, lines 503-509.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ShopHelperTool][string:GetCostItemGid]
ShopHelperTool.GetCostItemGid = function(itemId, num)
  local ownItemList = Server.InventoryServer:GetItemsById(itemId)
  if 0 < #ownItemList then
    return ownItemList[1].gid
  end
  return nil
end

-- Original source @ShopHelperTool.lua, lines 518-540.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ShopHelperTool][string:ShowNotEnoughConfirmByShopItem]
ShopHelperTool.ShowNotEnoughConfirmByShopItem = function(shopItem, buyNum, targetSlotType)
  local item = shopItem.item
  local targetSlotType = setdefault(targetSlotType, ESlotType.MainContainer)
  local currencyClientType = Server.ShopServer:GetClientCurrencyTypeById(item.id)
  local buyNum = setdefault(buyNum, 1)
  local itemPrice = shopItem:GetShopPropBuyPrice() * buyNum
  if currencyClientType ~= ECurrencyClientType.Coin then
    if ShopHelperTool.CheckIsAllBankNote(currencyClientType) then
      local needBankNoteNum = itemPrice - Server.InventoryServer:GetPlayerCurrencyNum(currencyClientType)
      
      local function fOnBuyBankNoteFin()
        local entranceType = LogAnalysisTool.EMallExtranceType.CurrencyExchange
        Module.Shop:DoShopProp(shopItem, buyNum, targetSlotType, entranceType)
      end
      
      ShopHelperTool.ConfirmExchangeBankNote(needBankNoteNum, fOnBuyBankNoteFin)
    elseif currencyClientType == ECurrencyClientType.AimenGold then
      Module.CommonTips:ShowSimpleTip(Module.Shop.Config.Loc.NotEnoughGold)
    end
  else
    Module.CommonTips:ShowSimpleTip(Module.Shop.Config.Loc.NotEnoughCoupon)
  end
end

-- Original source @ShopHelperTool.lua, lines 546-568.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ShopHelperTool][string:ShowNotEnoughConfirmByShopItemWithCallback]
ShopHelperTool.ShowNotEnoughConfirmByShopItemWithCallback = function(shopItem, buyNum, targetSlotType, fCallbackIns)
  local item = shopItem.item
  local targetSlotType = setdefault(targetSlotType, ESlotType.MainContainer)
  local currencyClientType = Server.ShopServer:GetClientCurrencyTypeById(item.id)
  local buyNum = setdefault(buyNum, 1)
  local itemPrice = shopItem:GetShopPropBuyPrice() * buyNum
  if currencyClientType ~= ECurrencyClientType.Coin then
    if ShopHelperTool.CheckIsAllBankNote(currencyClientType) then
      local needBankNoteNum = itemPrice - Server.InventoryServer:GetPlayerCurrencyNum(currencyClientType)
      
      local function fOnBuyBankNoteFin()
        local entranceType = LogAnalysisTool.EMallExtranceType.CurrencyExchange
        Module.Shop:DoShopPropWithCallback(shopItem, buyNum, targetSlotType, fCallbackIns, entranceType)
      end
      
      ShopHelperTool.ConfirmExchangeBankNote(needBankNoteNum, fOnBuyBankNoteFin)
    elseif currencyClientType == ECurrencyClientType.AimenGold then
      Module.CommonTips:ShowSimpleTip(Module.Shop.Config.Loc.NotEnoughGold)
    end
  else
    Module.CommonTips:ShowSimpleTip(Module.Shop.Config.Loc.NotEnoughCoupon)
  end
end

-- Original source @ShopHelperTool.lua, lines 571-582.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ShopHelperTool][string:ShowNotEnoughTipByCurrencyType]
ShopHelperTool.ShowNotEnoughTipByCurrencyType = function(currencyClientType)
  currencyClientType = setdefault(ECurrencyClientType.OnlyUnBind)
  if currencyClientType ~= ECurrencyClientType.Coin then
    if ShopHelperTool.CheckIsAllBankNote(currencyClientType) then
      Module.CommonTips:ShowSimpleTip(Module.Shop.Config.Loc.NotEnoughBankNote)
    elseif currencyClientType == ECurrencyClientType.AimenGold then
      Module.CommonTips:ShowSimpleTip(Module.Shop.Config.Loc.NotEnoughGold)
    end
  else
    Module.CommonTips:ShowSimpleTip(Module.Shop.Config.Loc.NotEnoughCoupon)
  end
end

-- Original source @ShopHelperTool.lua, lines 585-596.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ShopHelperTool][string:ShowNotEnoughTipByCurrencyId]
ShopHelperTool.ShowNotEnoughTipByCurrencyId = function(currencyClientId)
  local gameItemTable = Facade.TableManager:GetTable("GameItem")
  local currencyItem = gameItemTable[currencyClientId]
  if gameItemTable and currencyItem then
    local currencyName = currencyItem.Name
    if currencyName then
      Module.CommonTips:ShowSimpleTip(string.format(Module.Shop.Config.Loc.NotEnoughCurrency, currencyName))
      return
    end
  end
  Module.CommonTips:ShowSimpleTip(string.format(Module.Shop.Config.Loc.NotEnoughUnknown, currencyClientId))
end

-- Original source @ShopHelperTool.lua, lines 601-620.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ShopHelperTool][string:ShowNotEnoughConfirmByPrice]
ShopHelperTool.ShowNotEnoughConfirmByPrice = function(itemPrice, currencyClientType, fCallbackIns)
  itemPrice = setdefault(itemPrice, 0)
  currencyClientType = setdefault(ECurrencyClientType.OnlyUnBind)
  if currencyClientType ~= ECurrencyClientType.Coin then
    if ShopHelperTool.CheckIsAllBankNote(currencyClientType) then
      local needBankNoteNum = itemPrice - Server.InventoryServer:GetPlayerCurrencyNum(currencyClientType)
      
      local function fOnBuyBankNoteFin()
        if fCallbackIns then
          fCallbackIns()
        end
      end
      
      ShopHelperTool.ConfirmExchangeBankNote(needBankNoteNum, fOnBuyBankNoteFin)
    elseif currencyClientType == ECurrencyClientType.AimenGold then
      Module.CommonTips:ShowSimpleTip(Module.Shop.Config.Loc.NotEnoughGold)
    end
  else
    Module.CommonTips:ShowSimpleTip(Module.Shop.Config.Loc.NotEnoughCoupon)
  end
end

-- Original source @ShopHelperTool.lua, lines 622-646.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ShopHelperTool][string:ConfirmExchangeBankNote]
ShopHelperTool.ConfirmExchangeBankNote = function(needBankNoteNum, fOnBuyBankNoteFin)
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIWHSellError)
  Module.CommonTips:ShowSimpleTip(ServerTipCode.MaintainanceFail)
end

-- Original source @ShopHelperTool.lua, lines 652-669.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ShopHelperTool][string:ShowNotEnoughConfirmByAuctionProp]
ShopHelperTool.ShowNotEnoughConfirmByAuctionProp = function(saleProp, buyNum)
  local itemPrice = saleProp.price * buyNum
  local currencyClientType = MapCurrencyId2ClientType[saleProp.price_currency]
  assertlog(currencyClientType ~= ECurrencyClientType.OnlyUnBind)
  if currencyClientType == ECurrencyClientType.OnlyUnBind then
    local needBankNoteNum = itemPrice - Server.InventoryServer:GetPlayerCurrencyNum(ECurrencyClientType.OnlyUnBind)
    
    local function fOnBuyBankNoteFin()
      Module.Auction:DoBuyGood(saleProp, buyNum)
    end
    
    ShopHelperTool.ConfirmExchangeBankNote(needBankNoteNum, fOnBuyBankNoteFin)
  elseif currencyClientType == ECurrencyClientType.AimenGold then
    Module.CommonTips:ShowSimpleTip(Module.Shop.Config.Loc.NotEnoughGold)
  else
    Module.CommonTips:ShowSimpleTip(Module.Shop.Config.Loc.NotEnoughCoupon)
  end
end

-- Original source @ShopHelperTool.lua, lines 671-696.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ShopHelperTool][string:GetCurrencyNumFormatStr]
ShopHelperTool.GetCurrencyNumFormatStr = function(currencyNum)
  currencyNum = setdefault(currencyNum, 0)
  local result, t, count = trycall(type, currencyNum)
  if not result or t ~= "number" then
    logerror("ShopHelperTool.GetCurrencyNumFormatStr currencyNum = ", currencyNum)
    currencyNum = 0
  end
  local flag
  if 100000000 <= currencyNum then
    currencyNum = math.floor(currencyNum / 1000000)
    if 100000 <= currencyNum then
      currencyNum = 99999
    end
    flag = "M"
  elseif 1000000 <= currencyNum then
    currencyNum = math.floor(currencyNum / 1000)
    flag = "K"
  end
  local numStr = MathUtil.GetNumberFormatStr(currencyNum)
  if flag then
    numStr = numStr .. flag
  end
  return numStr
end

-- Original source @ShopHelperTool.lua, lines 698-711.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ShopHelperTool][string:CheckIsNeedPopRewardPanel]
ShopHelperTool.CheckIsNeedPopRewardPanel = function(shopItem)
  if ShopHelperTool.CheckSItemBelongToCollection(shopItem) then
    local item = shopItem.item
    if item then
      local itemMainType = item.itemMainType
      local itemSubType = item.itemSubType
      if itemMainType == EItemType.Gift and itemSubType == EGiftType.BlindBoxGift then
        return false
      end
    end
    return true
  end
  return false
end

-- Original source @ShopHelperTool.lua, lines 713-741.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ShopHelperTool][string:CheckSItemBelongToCollection]
ShopHelperTool.CheckSItemBelongToCollection = function(shopItem)
  if shopItem then
    local item = shopItem.item
    local socialDataTable = Facade.TableManager:GetTable("SocialAvatarDataTable")
    local isAvatar = socialDataTable[item.id] and socialDataTable[item.id].AvatarType == 1
    local isBrand = socialDataTable[item.id] and socialDataTable[item.id].AvatarType == 2
    if item and item.itemMainType == EItemType.WeaponSkin or isAvatar or item.itemMainType == EItemType.VehicleSkin or item.itemMainType == EItemType.HeroAccessory and item.itemSubType == EHeroAccessroy.SparyPaint or item.itemMainType == EItemType.Adapter and item.itemSubType == ECollectableType.WeaponPendant or isBrand or item.itemMainType == EItemType.HeroAccessory and item.itemSubType == EHeroAccessroy.Watch or item.itemMainType == EItemType.Gift and item.itemSubType == EGiftType.BlindBoxGift or item.itemMainType == EItemType.CollectionProp then
      return true
    end
  end
  return false
end

-- Original source @ShopHelperTool.lua, lines 744-763.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ShopHelperTool][string:GetTraderPageLabelConfig]
ShopHelperTool.GetTraderPageLabelConfig = function(datatable_name)
  local mapMainId2LimitTime = {}
  local traderPageMainTable = Facade.TableManager:GetTable(datatable_name or "TraderPage")
  for pageMainId, pageMainInfoRow in pairs(traderPageMainTable) do
    local startTimeStemp = 0
    local endTimeStemp = 0
    if startTimeStemp and endTimeStemp then
      mapMainId2LimitTime[pageMainInfoRow.LabelNo1] = {
        bIsLimitTime = 0,
        startTime = startTimeStemp,
        endTime = endTimeStemp
      }
    end
  end
  return mapMainId2LimitTime
end

-- Original source @ShopHelperTool.lua, lines 766-778.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ShopHelperTool][string:CheckLabelNo1Valid]
ShopHelperTool.CheckLabelNo1Valid = function(labelNo1, datatable_name)
  local traderPageTable = Module.Shop.Config.TraderPageTable
  traderPageTable = traderPageTable or Facade.TableManager:GetTable(datatable_name or "TraderPage")
  for pageId, pageInfoRow in pairs(traderPageTable) do
    if pageInfoRow.LabelNo1 == labelNo1 then
      return true
    end
  end
  logerror("ShopHelperTool.CheckLabelNo1Valid labelNo1 = ", labelNo1, "not found in TraderPageTable")
  return false
end

-- Original source @ShopHelperTool.lua, lines 781-796.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ShopHelperTool][string:CheckIsExtendItem]
ShopHelperTool.CheckIsExtendItem = function(shopItem)
  local item = shopItem.item
  local costItemIdList = shopItem:GetCostItemIdList()
  if item then
    local itemMainType = item.itemMainType
    if itemMainType == EItemType.ExtendItem then
      for _, itemId in ipairs(costItemIdList) do
        local item_main_type = ItemHelperTool.GetMainTypeById(itemId)
        if item_main_type == EItemType.ExtendItem then
          return true
        end
      end
    end
  end
  return false
end

return ShopHelperTool
