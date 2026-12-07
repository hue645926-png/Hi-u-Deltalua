-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.Logic.MerchantLogic
-- Debug sources: @MerchantLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MerchantLogic = {}

-- Original source @MerchantLogic.lua, lines 14-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.MerchantLogic][string:DoSendGiftProcess]
MerchantLogic.DoSendGiftProcess = function(targetMerchantId, itemStuct, curSliderNum)
  local itemGiftTable = Facade.TableManager:GetTable("TraderGift")
  local traderGiftRow = itemGiftTable[tostring(itemStuct.id)]
  local traderInfoStr = traderGiftRow["Trader" .. Module.Shop.Field:GetCurTargetMerchantId()]
  local traderInfo = StringUtil.StringSplit(traderInfoStr, ",")
  local maxDelta = traderInfo[2]
  local merchant = Module.Shop.Field:GetTargetMerchant()
  local merchantConfig = Module.Shop.Config.TraderTable[tostring(merchant.id)]
  if MerchantLogic.IsMerchantIntimacyFullById(merchant.id) then
    Module.CommonTips:ShowSimpleTip(string.format(Module.Shop.Config.Loc.FullMaxIntimacy, merchantConfig.TraderName))
  elseif merchant.today_intimacy + maxDelta >= Module.Shop.Config.DailyMaxFavorabilityIncrease then
    if merchant.today_intimacy >= Module.Shop.Config.DailyMaxFavorabilityIncrease then
      Module.CommonTips:ShowSimpleTip(string.format(Module.Shop.Config.Loc.FullIntimacy, merchantConfig.TraderName))
    else
      local function confirmCallback()
        Server.ShopServer:DoGiveSingleItemReq(targetMerchantId, itemStuct, curSliderNum)
        
        Module.ItemDetail:CloseItemDetailPanel()
      end
      
      local function cancelCallback()
        Module.ItemDetail:CloseItemDetailPanel()
      end
      
      Module.CommonTips:ShowConfirmWindow(string.format(Module.Shop.Config.Loc.ConfirmTodayFull, merchantConfig.TraderName), confirmCallback, cancelCallback, Module.Shop.Config.Loc.CancelGift, Module.Shop.Config.Loc.ConfirmGift)
    end
  else
    Server.ShopServer:DoGiveSingleItemReq(targetMerchantId, itemStuct, curSliderNum)
    Module.ItemDetail:CloseItemDetailPanel()
  end
end

-- Original source @MerchantLogic.lua, lines 58-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.MerchantLogic][string:GetIntimacyPercent]
MerchantLogic.GetIntimacyPercent = function(merchant, specifyIntimacy)
  local merchantConfig = Module.Shop.Config.TraderTable[tostring(merchant.id)]
  local intimacy = specifyIntimacy or merchant.intimacy
  if 0 <= intimacy then
    local intimacyLvlNext = merchant.intimacy_lvl + 1
    if intimacyLvlNext <= Module.Shop.Config.IntimacyMax then
      local curMax = merchantConfig["Lv" .. intimacyLvlNext .. "Favorability"] or 0
      local preMax = merchantConfig["Lv" .. merchant.intimacy_lvl .. "Favorability"] or 0
      local stepIntimacy = 0
      local stepPercent = 0
      if intimacy > preMax then
        stepIntimacy = intimacy - preMax
        stepPercent = stepIntimacy / (curMax - preMax) * 0.1
      else
        stepIntimacy = preMax
        stepPercent = 0
      end
      local percent = math.abs(merchant.intimacy_lvl / Module.Shop.Config.IntimacyMax) / 2 + 0.5 + stepPercent
      print("Merchant Intimacy Percent", percent, intimacy)
      return percent
    else
      print("已满", intimacy)
      return 1
    end
  else
    local intimacyLvlNext = merchant.intimacy_lvl - 1
    if intimacyLvlNext >= -1 * Module.Shop.Config.IntimacyMax then
      local curMax = merchantConfig["LvN" .. math.abs(intimacyLvlNext) .. "Favorability"] or 0
      local preMax = merchantConfig["LvN" .. math.abs(merchant.intimacy_lvl) .. "Favorability"] or 0
      local stepIntimacy = 0
      local stepPercent = 0
      if intimacy < preMax then
        stepIntimacy = intimacy - preMax
        stepPercent = stepIntimacy / (curMax - preMax) * 0.1
      else
        stepIntimacy = preMax
        stepPercent = 0
      end
      local percent = (1 - math.abs(merchant.intimacy_lvl / Module.Shop.Config.IntimacyMax)) / 2 - stepPercent
      print("Merchant Intimacy Percent", percent, intimacy)
      return percent
    else
      print("已负数满", intimacy)
      return 0
    end
  end
end

-- Original source @MerchantLogic.lua, lines 106-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.MerchantLogic][string:GetIntimacyMax]
MerchantLogic.GetIntimacyMax = function(merchant)
  local merchantConfig = Module.Shop.Config.TraderTable[tostring(merchant.id)]
  local total = merchantConfig["Lv" .. Module.Shop.Config.IntimacyMax .. "Favorability"]
  return total
end

-- Original source @MerchantLogic.lua, lines 112-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.MerchantLogic][string:GetGiftBtnTxt]
MerchantLogic.GetGiftBtnTxt = function(itemStuct, curSliderNum)
  curSliderNum = setdefault(curSliderNum, 1)
  local itemGiftTable = Facade.TableManager:GetTable("TraderGift")
  local traderGiftRow = itemGiftTable[tostring(itemStuct.id)]
  if traderGiftRow and traderGiftRow.CanBeGift then
    return string.format(Module.Shop.Config.Loc.CanBeGift, curSliderNum)
  else
    return Module.Shop.Config.Loc.CannotBeGift
  end
end

-- Original source @MerchantLogic.lua, lines 123-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.MerchantLogic][string:IsGiftBtnEnable]
MerchantLogic.IsGiftBtnEnable = function(itemStuct)
  local itemGiftTable = Facade.TableManager:GetTable("TraderGift")
  local traderGiftRow = itemGiftTable[tostring(itemStuct.id)]
  if traderGiftRow and traderGiftRow.CanBeGift then
    return true
  else
    return false
  end
end

-- Original source @MerchantLogic.lua, lines 133-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.MerchantLogic][string:IsMerchantIntimacyFullById]
MerchantLogic.IsMerchantIntimacyFullById = function(merchant_id)
  local merchant = Server.ShopServer:GetMerchantDataById(merchant_id)
  if merchant.intimacy >= Module.Shop.Config.TotalMaxFavorabilityIncrease then
    return true
  else
    return false
  end
end

-- Original source @MerchantLogic.lua, lines 142-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.MerchantLogic][string:GetIsMerchantUnlocked]
MerchantLogic.GetIsMerchantUnlocked = function(merchantId)
  local moduleUnlockInfo = Module.ModuleUnlock:GetModuleUnlockInfoById(Module.Shop.Config.EUnlockId2MerchantId[merchantId])
  return moduleUnlockInfo and moduleUnlockInfo.bIsUnlocked
end

-- Original source @MerchantLogic.lua, lines 147-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.MerchantLogic][string:GetMerchantUnlockStringByMId]
MerchantLogic.GetMerchantUnlockStringByMId = function(merchantId)
  local moduleUnlockInfo = Module.ModuleUnlock:GetModuleUnlockInfoById(Module.Shop.Config.EUnlockId2MerchantId[merchantId])
  if moduleUnlockInfo then
    return StringUtil.Key2StrFormat(Module.Shop.Config.Loc.MerchantUnlockSeasonLvStr, {
      unlockLv = moduleUnlockInfo.unlock1Condition
    }) or ""
  end
  return ""
end

-- Original source @MerchantLogic.lua, lines 155-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.MerchantLogic][string:GetMerchantUnlockTipsByMId]
MerchantLogic.GetMerchantUnlockTipsByMId = function(merchantId)
  local moduleUnlockInfo = Module.ModuleUnlock:GetModuleUnlockInfoById(Module.Shop.Config.EUnlockId2MerchantId[merchantId])
  if moduleUnlockInfo then
    return StringUtil.Key2StrFormat(Module.Shop.Config.Loc.MerchantUnlockTip, {
      seasonLevel = moduleUnlockInfo.unlock1Condition
    }) or ""
  end
  return ""
end

return MerchantLogic
