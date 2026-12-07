-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4Challenge
-- Debug sources: @GunsmithPartProcessor4Challenge.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithPartProcessor4Challenge = {}

-- Original source @GunsmithPartProcessor4Challenge.lua, lines 17-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4Challenge][string:Ctor]
GunsmithPartProcessor4Challenge.Ctor = function(self)
end

-- Original source @GunsmithPartProcessor4Challenge.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4Challenge][string:GetInventoryPartItemIDList]
GunsmithPartProcessor4Challenge.GetInventoryPartItemIDList = function(self)
  return GunsmithUIContextLogic.GetAllWeaponParts(ESlotGroup.SOLChallenge)
end

-- Original source @GunsmithPartProcessor4Challenge.lua, lines 24-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4Challenge][string:HasInventoryPartItemIDList]
GunsmithPartProcessor4Challenge.HasInventoryPartItemIDList = function(self)
  return true
end

-- Original source @GunsmithPartProcessor4Challenge.lua, lines 28-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4Challenge][string:HasMission]
GunsmithPartProcessor4Challenge.HasMission = function(self)
  return false
end

-- Original source @GunsmithPartProcessor4Challenge.lua, lines 38-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4Challenge][string:ComputePartMainItemUIShowLockedDesc]
GunsmithPartProcessor4Challenge.ComputePartMainItemUIShowLockedDesc = function(self, itemUIData)
  return true
end

-- Original source @GunsmithPartProcessor4Challenge.lua, lines 43-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4Challenge][string:ComputePartMainItemUIShowPrice]
GunsmithPartProcessor4Challenge.ComputePartMainItemUIShowPrice = function(self, itemUIData)
  if not isvalid(itemUIData) then
    return false
  end
  local bUnlock4Inventory = itemUIData:GetIsUnlock4Inventory()
  local bLocked = itemUIData:GetStateLocked()
  return not bUnlock4Inventory and not bLocked
end

-- Original source @GunsmithPartProcessor4Challenge.lua, lines 63-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4Challenge][string:GetPartMainListUIDatas4ChallengeShop]
GunsmithPartProcessor4Challenge.GetPartMainListUIDatas4ChallengeShop = function(self, dataContainer, param, validListByFilter)
  local function fAddUIDataByShop(itemID)
    local shopList = Server.ShopServer:GetShopItemsByItermID(itemID)
    
    local bIsEmpty = table.isempty(shopList)
    if bIsEmpty then
      self:_InternalGetPartMainListUIDatas4ChallengeShop(dataContainer, param, itemID)
      return
    end
    local shopItem = shopList[1]
    local bIsValid = isvalid(shopItem) and isvalid(shopItem.item)
    if not bIsValid then
      return
    end
    local shopCurrencyClientType = shopItem:GetShopPropCurrencyClientType()
    local currencyClientType = GunsmithUIContextLogic.GetCurrencyClientType()
    if shopCurrencyClientType ~= currencyClientType then
      return
    end
    local itemBase = shopItem.item
    local adapterFeature = itemBase:GetFeature(EFeatureType.Adapter)
    local bIsAdapter = isvalid(adapterFeature) and adapterFeature.IsAdapter and adapterFeature:IsAdapter()
    if not bIsAdapter then
      return
    end
    self:_InternalGetPartMainListUIDatas4ChallengeShop(dataContainer, param, itemID, shopItem)
  end

  for _, itemID in ipairs(validListByFilter) do
    fAddUIDataByShop(itemID)
  end
end

-- Original source @GunsmithPartProcessor4Challenge.lua, lines 99-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4Challenge][string:_InternalOnProcessesitemUIData4LockedState]
GunsmithPartProcessor4Challenge.InternalOnProcessesitemUIData4LockedState = function(self, itemID, itemGUID, itemUIData)
  local bUnlock4Inventory = itemGUID and itemGUID ~= 0
  if bUnlock4Inventory then
    return
  end
  local shopItem = self:GetShopItemByItemID(itemID)
  local unlockText
  local bLock = not isvalid(shopItem)
  if not bLock then
    itemUIData:SetShopItem(shopItem)
    bLock = not shopItem:GetIsUnlock()
    if bLock then
      unlockText = shopItem:GetRoundUnlockText()
    end
    local currencyClientType = shopItem:GetShopPropCurrencyClientType()
    itemUIData:SetCurrencyClientType(currencyClientType)
    local price = shopItem:GetShopPropBuyPrice()
    itemUIData:SetPrice(price)
  else
    unlockText = Module.Gunsmith.Config.Loc.GunsmithPartMainUIUnableObtainText
  end
  itemUIData:SetLocked(bLock)
  itemUIData:SetUnlockText(unlockText)
end

-- Original source @GunsmithPartProcessor4Challenge.lua, lines 148-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4Challenge][string:_WriteUnlockBranch]
GunsmithPartProcessor4Challenge.WriteUnlockBranch = function(self, itemUIData)
  local bEnabledBuy = self:_ComputeUnlockBtnEnabled(itemUIData)
  local title
  if itemUIData:GetStateLocked() then
    title = Module.Gunsmith.Config.Loc.GunsmithPartMainUIButtonUnenabledText
  else
    title = self:_FormatBuyPriceText(itemUIData)
  end
  itemUIData:SetPurchaseBtn(true, bEnabledBuy, title)
end

-- Original source @GunsmithPartProcessor4Challenge.lua, lines 160-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4Challenge][string:_WriteUnlockTipsByMode]
GunsmithPartProcessor4Challenge.WriteUnlockTipsByMode = function(self, itemUIData)
  if itemUIData:GetStateLocked() then
    itemUIData:SetTips(true, 3, Module.Gunsmith.Config.Loc.GunsmithPartMainUIShopUnable)
    return
  end
  local valueTextFormatTable = {}
  valueTextFormatTable.Source = Module.Gunsmith.Config.Loc.GunsmithPartMainUIPriceSourceShopText
  local content = StringUtil.Key2StrFormat(Module.Gunsmith.Config.Loc.GunsmithPartMainUIPriceSourceTextFormat, valueTextFormatTable)
  itemUIData:SetTips(true, 3, content)
end

-- Original source @GunsmithPartProcessor4Challenge.lua, lines 171-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4Challenge][string:GetShopItemByItemID]
GunsmithPartProcessor4Challenge.GetShopItemByItemID = function(self, itemID)
  local shopList = Server.ShopServer:GetShopItemsByItermID(itemID)
  local bIsEmpty = table.isempty(shopList)
  if bIsEmpty then
    return nil
  end
  local shopItem = shopList[1]
  local bIsValid = isvalid(shopItem) and isvalid(shopItem.item)
  if not bIsValid then
    return nil
  end
  local shopCurrencyClientType = shopItem:GetShopPropCurrencyClientType()
  local currencyClientType = GunsmithUIContextLogic.GetCurrencyClientType()
  if shopCurrencyClientType ~= currencyClientType then
    return nil
  end
  local itemBase = shopItem.item
  local adapterFeature = itemBase:GetFeature(EFeatureType.Adapter)
  local bIsAdapter = isvalid(adapterFeature) and adapterFeature.IsAdapter and adapterFeature:IsAdapter()
  if not bIsAdapter then
    return nil
  end
  return shopItem
end

return GunsmithPartProcessor4Challenge
