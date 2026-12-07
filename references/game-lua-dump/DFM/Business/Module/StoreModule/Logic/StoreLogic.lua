-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.StoreModule.Logic.StoreLogic
-- Debug sources: @StoreLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local StoreLogic = {}

-- Original source @StoreLogic.lua, lines 14-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:DoSomeThingProcess]
StoreLogic.DoSomeThingProcess = function(...)
end

-- Original source @StoreLogic.lua, lines 20-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:ShowMainPanelProcess]
StoreLogic.ShowMainPanelProcess = function(...)
  Module.ModuleSwitcher:ModuleOpenByCheck(SwitchSystemID.SwitchSyetemStore, UIName2ID.StoreMainPanel, nil, StoreLogic.OnMainPanelCreateFinished, nil, ...)
end

-- Original source @StoreLogic.lua, lines 38-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:OnMainPanelCreateFinished]
StoreLogic.OnMainPanelCreateFinished = function(uiIns)
  Module.Store.Field:SetMainPanel(uiIns)
end

-- Original source @StoreLogic.lua, lines 42-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:CloseMainPanelProcess]
StoreLogic.CloseMainPanelProcess = function()
  local mainPanel = Module.Store.Field:GetMainPanel()
  if mainPanel then
    Facade.UIManager:CloseUI(mainPanel)
    Module.Store.Field:SetMainPanel(nil)
  end
end

-- Original source @StoreLogic.lua, lines 51-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:ShowStoreRechargeMainPanle]
StoreLogic.ShowStoreRechargeMainPanle = function(...)
  Facade.UIManager:AsyncShowUI(UIName2ID.StoreRechargeMainPanle, StoreLogic.OnMainPanelCreateFinished, nil, ...)
end

-- Original source @StoreLogic.lua, lines 55-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:ShowStoreMandelOnlyPanle]
StoreLogic.ShowStoreMandelOnlyPanle = function(...)
  local first = select(1, ...)
  local second = select(2, ...)
  loginfo("StoreLogic.ShowStoreMandelOnlyPanel first param", first, "second", second)
  if first and StoreLogic.IsActivityMandelBrick(first) or second == 1 then
    Facade.UIManager:AsyncShowUI(UIName2ID.StoreActivityMandelDrawOnly2, nil, nil, ...)
  else
    if Server.SDKInfoServer:GetShouldBlockBrazilLootBox(true) then
      return
    end
    Facade.UIManager:AsyncShowUI(UIName2ID.StoreMandelDrawOnly, nil, nil, ...)
  end
end

-- Original source @StoreLogic.lua, lines 74-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:ShowModel]
StoreLogic.ShowModel = function(data, bMagnify)
  if data == nil then
    return
  end
  local mainTabId = Module.Store.Field:GetSelectMainTabId()
  local subTabId = Module.Store.Field:GetSelectSubTabId()
  if mainTabId == EStoreMainTab.Hero or mainTabId == EStoreMainTab.Appearance then
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMall, "ResetCharacterRotation")
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMall, "SetDisplayType", "CharacterR")
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMall, "SetCharacterAvatar", data.avatarId, data.bAvatarWithSuit)
    Facade.HallSceneManager:CallSceneCharacterAvatarFunctionBySubstage(ESubStage.HallMall, "SetActorHiddenInGame", false)
  elseif mainTabId == EStoreMainTab.Gun then
    if subTabId == EStoreSpecialSubTab.GunTheme then
      Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMall, "SetDisplayType", "WeaponR")
    else
      Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMall, "SetDisplayType", "WeaponR2")
    end
    local item = ItemBase:NewIns(data.itemId)
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMall, "SetDisplayWeapon", item:GetRawDescObj(), true)
  else
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMall, "SetDisplayType", "ItemR")
    local item = ItemBase:NewIns(data.itemId)
    if item.itemMainType == EItemType.Hero then
      Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMall, "SetDisplayType", "CharacterR")
      Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMall, "SetCharacterAvatar", data.avatarId, data.bAvatarWithSuit)
    elseif item.itemMainType == EItemType.WeaponSkin or item.itemMainType == EItemType.Weapon then
      Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMall, "SetDisplayWeapon", item:GetRawDescObj(), true)
    else
      Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMall, "SetDisplayItem", tostring(data.itemId))
    end
  end
end

-- Original source @StoreLogic.lua, lines 109-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:ShowBoxModel]
StoreLogic.ShowBoxModel = function(id)
  if id == nil then
    return
  end
  local item = ItemBase:NewIns(id)
  if not item then
    return
  end
  if item.itemMainType == EItemType.WeaponSkin or item.itemMainType == EItemType.Weapon then
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMall, "SetDisplayType", "Weapon")
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMall, "SetDisplayWeapon", item:GetRawDescObj(), true)
  else
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMall, "SetDisplayType", "ItemR")
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMall, "SetDisplayItem", tostring(id))
  end
end

-- Original source @StoreLogic.lua, lines 127-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:HideModel]
StoreLogic.HideModel = function()
  local mainTabId = Module.Store.Field:GetSelectMainTabId()
  if mainTabId == EStoreMainTab.Hero or mainTabId == EStoreMainTab.Appearance then
    Facade.HallSceneManager:CallSceneCharacterAvatarFunctionBySubstage(ESubStage.HallMall, "SetActorHiddenInGame", true)
  elseif mainTabId == EStoreMainTab.Gun then
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMall, "ResetDisplayWeapon")
  else
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMall, "ResetDisplayWeapon")
    Facade.HallSceneManager:CallSceneCharacterAvatarFunctionBySubstage(ESubStage.HallMall, "SetActorHiddenInGame", true)
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMall, "ResetDisplayItem")
  end
end

-- Original source @StoreLogic.lua, lines 142-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:DisplayMagnifyModel]
StoreLogic.DisplayMagnifyModel = function(bMagnify)
  local mainTabId = Module.Store.Field:GetSelectMainTabId()
  local subTabId = Module.Store.Field:GetSelectSubTabId()
  if mainTabId == EStoreMainTab.Hero or mainTabId == EStoreMainTab.Appearance then
    if bMagnify then
      Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMall, "SetDisplayType", "Character")
    else
      Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMall, "SetDisplayType", "CharacterR")
    end
  else
    if mainTabId == EStoreMainTab.Gun then
      if bMagnify then
        Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMall, "SetDisplayType", "Weapon")
      elseif subTabId == EStoreSpecialSubTab.GunTheme then
        Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMall, "SetDisplayType", "WeaponR")
      else
        Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMall, "SetDisplayType", "WeaponR2")
      end
    else
    end
  end
end

-- Original source @StoreLogic.lua, lines 168-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:GetSubstituteCurrencyItemID]
StoreLogic.GetSubstituteCurrencyItemID = function()
  return ECurrencyItemId.Diamond
end

-- Original source @StoreLogic.lua, lines 172-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:GetMallGiftIsBuyLimitedByShopData]
StoreLogic.GetMallGiftIsBuyLimitedByShopData = function(shopData)
  local ret = false
  if shopData == nil or shopData.GoodsId == nil then
    return ret
  end
  local buyRecord = Server.StoreServer:GetGetMallGiftRecordByGoodsId(shopData.GoodsId)
  if buyRecord ~= nil then
    if shopData.LimitType ~= nil and shopData.LimitType > 0 and 0 < shopData.LimitAmount then
      local timeStamp = Server.StoreServer:GetBuyLimitResetTimeByLimitType(shopData.LimitType)
      if timeStamp ~= 0 and buyRecord.num >= shopData.LimitAmount and timeStamp < buyRecord.buy_time then
        ret = true
      end
    else
      ret = true
    end
  else
    ret = false
  end
  return ret
end

-- Original source @StoreLogic.lua, lines 199-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:GetDisplayPriceByPriceAndOrder]
StoreLogic.GetDisplayPriceByPriceAndOrder = function(priceStr, cashConf)
  if cashConf.ShowType == PriceDisplayOrder.NumAbbr then
    return priceStr .. cashConf.CurrencyShort
  elseif cashConf.ShowType == PriceDisplayOrder.AbbrNum then
    return cashConf.CurrencyShort .. priceStr
  elseif cashConf.ShowType == PriceDisplayOrder.NumSymbol then
    return priceStr .. cashConf.CurrencySign
  elseif cashConf.ShowType == PriceDisplayOrder.SymbolNum then
    return cashConf.CurrencySign .. priceStr
  elseif cashConf.ShowType == PriceDisplayOrder.NumSymbolAbbr then
    return priceStr .. cashConf.CurrencySign .. cashConf.CurrencyShort
  elseif cashConf.ShowType == PriceDisplayOrder.NumAbbrSymbol then
    return priceStr .. cashConf.CurrencyShort .. cashConf.CurrencySign
  elseif cashConf.ShowType == PriceDisplayOrder.SymbolNumAbbr then
    return cashConf.CurrencySign .. priceStr .. cashConf.CurrencyShort
  elseif cashConf.ShowType == PriceDisplayOrder.SymbolAbbrNum then
    return cashConf.CurrencySign .. cashConf.CurrencyShort .. priceStr
  elseif cashConf.ShowType == PriceDisplayOrder.AbbrNumSymbol then
    return cashConf.CurrencyShort .. priceStr .. cashConf.CurrencySign
  elseif cashConf.ShowType == PriceDisplayOrder.AbbrSymbolNum then
    return cashConf.CurrencyShort .. cashConf.CurrencySign .. priceStr
  end
end

-- Original source @StoreLogic.lua, lines 223-267.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:GetDisplayPriceByProductItemData]
StoreLogic.GetDisplayPriceByProductItemData = function(productItemData, Discount)
  if productItemData == nil then
    return
  end
  loginfo("GetDisplayPriceByProductItemData:", productItemData)
  local cashConf
  local precision = 2
  local realPrice, origPrice
  local original_price_multiplier = 100
  if productItemData.decimal_point then
    original_price_multiplier = 10 ^ productItemData.decimal_point
  elseif IsMobile() or Server.PayServer:IsGoogleEnable() then
    original_price_multiplier = 1000000
  end
  cashConf = Server.StoreServer:GetStoreCashAreaDiffByCurrencyCode(productItemData.currency_code)
  if cashConf == nil then
    logerror("GetDisplayPriceByProductItemData cashConf is nil")
    return productItemData.currency_code .. MathUtil.GetNumberFormatStr(productItemData.original_price / original_price_multiplier, precision), productItemData.currency_code .. MathUtil.GetNumberFormatStr(math.ceil(productItemData.original_price / original_price_multiplier / Discount))
  end
  precision = cashConf.precision
  realPrice = MathUtil.GetNumberFormatStr(productItemData.original_price / original_price_multiplier, precision)
  origPrice = MathUtil.GetNumberFormatStr(math.ceil(productItemData.original_price / original_price_multiplier / Discount))
  return StoreLogic.GetDisplayPriceByPriceAndOrder(realPrice, cashConf), StoreLogic.GetDisplayPriceByPriceAndOrder(origPrice, cashConf)
end

-- Original source @StoreLogic.lua, lines 269-292.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:GetStrLength]
StoreLogic.GetStrLength = function(idx, history, info, strType)
  if info == nil or idx == nil or strType == nil then
    return
  end
  local showStr = ""
  local length = 0
  local item = ItemBase:New(info.id)
  if item and item.quality then
    local qualityColorIDx = item.quality - 1
    if 0 <= qualityColorIDx then
      showStr = string.format(Module.Store.Config.Loc.MandelDrawSweepHistoryWithColor, idx, qualityColorIDx, item.name)
      if strType == 1 then
        showStr = string.format(Module.Store.Config.Loc.LogistMandelDrawSweepHistoryWithColor, idx, qualityColorIDx, item.name)
      end
      length = string.len("<customstyle color=\"Color_Quality0\"></>") + string.len(tostring(qualityColorIDx))
    else
      showStr = string.format(Module.Store.Config.Loc.MandelDrawSweepHistoryNormal, idx, item.name)
      if strType == 1 then
        showStr = string.format(Module.Store.Config.Loc.LogistMandelDrawSweepHistoryNormal, idx, item.name)
      end
    end
  end
  return string.len(showStr) - length
end

-- Original source @StoreLogic.lua, lines 295-305.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:EnterSubLevel]
StoreLogic.EnterSubLevel = function(itemId, subStageType, fAllLevelFinishCallback)
  subStageType = setdefault(subStageType, ESubStage.HallMall)

  local function levelFinishCallBack()
    local curSubStage = Facade.GameFlowManager:GetCurrentSubStage()
    if curSubStage ~= subStageType then
      Facade.GameFlowManager:EnterSubStage(subStageType)
    end
    fAllLevelFinishCallback()
  end

  Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(subStageType, true, nil, levelFinishCallBack, false, 30)
end

-- Original source @StoreLogic.lua, lines 309-316.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:GetLotteryMusic]
StoreLogic.GetLotteryMusic = function(lotteryId)
  local StoreLottery = Facade.TableManager:GetTable("StoreLottery")
  local musicName = ""
  if lotteryId and StoreLottery and StoreLottery[tostring(lotteryId)].MusicName then
    musicName = StoreLottery[tostring(lotteryId)].MusicName
  end
  return musicName
end

-- Original source @StoreLogic.lua, lines 319-326.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:GetCanPassVideoNormal]
StoreLogic.GetCanPassVideoNormal = function(lotteryId)
  local StoreLottery = Facade.TableManager:GetTable("StoreLottery")
  local canPass = true
  if lotteryId and StoreLottery then
    canPass = StoreLottery[tostring(lotteryId)].PassVideoNormal
  end
  return canPass
end

-- Original source @StoreLogic.lua, lines 333-353.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:SetLotteryUIBackground]
StoreLogic.SetLotteryUIBackground = function(lotteryId, uiIns, parentUISlot, uiTextureImage)
  local LotteryUIBackground = Facade.TableManager:GetTable("LotteryUIBackground")
  local weakUIIns, instanceId = nil, 0
  if lotteryId and LotteryUIBackground and LotteryUIBackground[lotteryId] then
    local UIName = LotteryUIBackground[lotteryId].LotteryUIName
    local LotteryImagePath = LotteryUIBackground[lotteryId].LotteryImagePath
    if parentUISlot then
      Facade.UIManager:RemoveSubUIByParent(uiIns, parentUISlot)
      weakUIIns, instanceId = Facade.UIManager:AddSubUI(uiIns, UIName2ID[UIName], parentUISlot)
    end
    if uiTextureImage and LotteryImagePath then
      uiTextureImage:AsyncSetImagePath(LotteryImagePath)
    end
  end
  return weakUIIns, instanceId
end

-- Original source @StoreLogic.lua, lines 358-382.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:SetLotteryUIArtLogo]
StoreLogic.SetLotteryUIArtLogo = function(lotteryId, uiTextureImage, isAutoCtrlHide)
  if not uiTextureImage then
    return
  end
  local LotteryRow = Facade.TableManager:GetTable("StoreLottery")
  local bIsHide = false
  if lotteryId and LotteryRow and uiTextureImage then
    local ImageSourceLogo = LotteryRow[lotteryId] and LotteryRow[lotteryId].ImageSourceLogo
    if ImageSourceLogo then
      uiTextureImage:AsyncSetImagePath(ImageSourceLogo)
    else
      bIsHide = true
    end
  else
    bIsHide = true
  end
  if isAutoCtrlHide then
    if bIsHide then
      uiTextureImage:Collapsed()
    else
      uiTextureImage:Visible()
    end
  end
end

-- Original source @StoreLogic.lua, lines 387-400.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:SetMandelDrawMediaBG]
StoreLogic.SetMandelDrawMediaBG = function(lotteryId, mediaComponent)
  local StoreLotteryDataTable = Facade.TableManager:GetTable("StoreLottery")
  if StoreLotteryDataTable then
    local dataRow = StoreLotteryDataTable[lotteryId]
    if dataRow and dataRow.BGVideoName then
      local MandelMediaName = StoreLotteryDataTable[lotteryId].BGVideoName
      mediaComponent:HitTestInvisible()
      mediaComponent:Play(MandelMediaName)
    else
      mediaComponent:Hidden()
      logerror("StoreLogic.SetMandelDrawMediaBG: MandelMediaName is nil. lotteryId:" .. tostring(lotteryId))
    end
  end
end

-- Original source @StoreLogic.lua, lines 404-413.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:IsMandelBrick]
StoreLogic.IsMandelBrick = function(id)
  local numStr = tostring(id)
  if numStr:sub(1, 6) == "161100" and numStr:sub(1, 6) ~= "161109" then
    return true
  end
  return false
end

-- Original source @StoreLogic.lua, lines 415-434.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:IsActivityMandelBrick]
StoreLogic.IsActivityMandelBrick = function(id)
  return Server.RewardServer:IsActivityMandelBrick(id)
end

-- Original source @StoreLogic.lua, lines 438-471.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:GetIsItemOwned]
StoreLogic.GetIsItemOwned = function(VideoName, IDList, isSoldOut)
  local StorePvConfig = StorePvConfigTable[VideoName]
  local bOwned = false
  if StorePvConfig == nil then
    return false
  end
  if isSoldOut then
    bOwned = true
    return bOwned
  end
  for key, idListStr in pairs(StorePvConfig.ItemIdList) do
    local result = {}
    for value in string.gmatch(idListStr, "[^" .. "," .. "]+") do
      table.insert(result, value)
    end
    local count = 0
    local ItemIdStr = ""
    for key, ItemId in pairs(IDList) do
      ItemIdStr = tostring(ItemId)
      if ItemIdStr then
        if table.contains(result, ItemIdStr) then
          count = count + 1
        end
        if count == #result then
          bOwned = true
          break
        end
      end
    end
  end
  return bOwned
end

-- Original source @StoreLogic.lua, lines 474-476.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:OpenStorePrizePopPanel]
StoreLogic.OpenStorePrizePopPanel = function(fOnCreatePanelFunc, ...)
  Facade.UIManager:AsyncShowUI(UIName2ID.StorePrizesPop, fOnCreatePanelFunc, nil, ...)
end

-- Original source @StoreLogic.lua, lines 479-481.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:OpenStorePrizeOverviewPanel]
StoreLogic.OpenStorePrizeOverviewPanel = function(fOnCreatePanelFunc, ...)
  Facade.UIManager:AsyncShowUI(UIName2ID.StorePrizeOverview, fOnCreatePanelFunc, nil, ...)
end

-- Original source @StoreLogic.lua, lines 483-546.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:GetDownloadCategary]
StoreLogic.GetDownloadCategary = function(iItemID)
  local tItem = ItemBase:NewIns(iItemID)
  if tItem.itemMainType == EItemType.WeaponSkin then
    return "WeaponSkin"
  elseif tItem.itemMainType == EItemType.Adapter and tItem.itemSubType == ItemConfig.EAdapterItemType.Pendant then
    return "OtherWeapon"
  elseif tItem.itemMainType == EItemType.HeroAccessory and tItem.itemSubType == EHeroAccessroy.SparyPaint then
    return "OtherCharacter"
  elseif tItem.itemMainType == EItemType.HeroAccessory and tItem.itemSubType == EHeroAccessroy.Gesture then
    return "OtherCharacter"
  elseif tItem.itemMainType == EItemType.SocialAppearance and tItem.itemSubType == ESocialAppearanceType.SocialAvatarTab then
    return "OtherCharacter"
  elseif tItem.itemMainType == EItemType.SocialAppearance and tItem.itemSubType == ESocialAppearanceType.SocialMilitaryTab then
    return "OtherCharacter"
  elseif tItem.itemMainType == EItemType.HeroAccessory and tItem.itemSubType == EHeroAccessroy.Card then
    return "OtherCharacter"
  elseif tItem.itemMainType == EItemType.Hero then
    return "Character"
  elseif tItem.itemMainType == EItemType.Fashion then
    return "Fashion"
  elseif tItem.itemMainType == EItemType.HeroAccessory and tItem.itemSubType == EHeroAccessroy.AnimShow then
    return "OtherCharacter"
  elseif tItem.itemMainType == EItemType.VehicleSkin then
    return "VehiclesFashion"
  elseif tItem.itemMainType == EItemType.CollectionProp then
    return "None"
  elseif tItem.itemMainType == EItemType.Equipment and tItem.itemSubType == EEquipmentType.Helmet then
    return "OtherEquipment"
  elseif tItem.itemMainType == EItemType.Medicine then
    return "OtherProp"
  elseif tItem.itemMainType == EItemType.Equipment and tItem.itemSubType == EEquipmentType.BreastPlate then
    return "OtherEquipment"
  elseif tItem.itemMainType == EItemType.Equipment and tItem.itemSubType == EEquipmentType.ChestHanging then
    return "OtherEquipment"
  elseif tItem.itemMainType == EItemType.Equipment and tItem.itemSubType == EEquipmentType.Bag then
    return "OtherEquipment"
  elseif iItemID == 17888808889 then
    return "None"
  elseif StoreLogic.IsActivityMandelBrick(iItemID) then
    return "None"
  else
    return "None"
  end
end

-- Original source @StoreLogic.lua, lines 548-550.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:OpenStoreMandelBuyKeysPanel]
StoreLogic.OpenStoreMandelBuyKeysPanel = function(fOnPanelCreatedCallback, ...)
  Facade.UIManager:AsyncShowUI(UIName2ID.StoreMandelBuyKeys, fOnPanelCreatedCallback, nil, ...)
end

-- Original source @StoreLogic.lua, lines 552-572.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:RegisterBottomAction]
StoreLogic.RegisterBottomAction = function(uiIns, isHide)
  local summaryList = {}
  table.insert(summaryList, {
    actionName = "Back",
    func = function()
      Facade.UIManager:CloseUI(uiIns)
    end,
    caller = uiIns,
    bUIOnly = false,
    bHideIcon = false
  })
  if isHide then
    table.insert(summaryList, {
      actionName = "HidePanel",
      func = function(isBool)
        if isBool then
          uiIns:Collapsed()
          summaryList = {}
          table.insert(summaryList, {
            actionName = "BackList",
            func = function()
              uiIns:Visible()
              StoreLogic.RegisterBottomAction(uiIns, true)
            end,
            caller = uiIns,
            bUIOnly = false,
            bHideIcon = false
          })
          Module.CommonBar:SetBottomBarTempInputSummaryList(summaryList, true, true)
        end
      end,
      caller = uiIns,
      bUIOnly = false,
      bHideIcon = false
    })
  end
  Module.CommonBar:SetBottomBarTempInputSummaryList(summaryList, true, true)
end

-- Original source @StoreLogic.lua, lines 574-580.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:GetMandelTopBarIDByItemID]
StoreLogic.GetMandelTopBarIDByItemID = function(iItemID)
  local currencyID = Server.CurrencyServer:ConvertCurrencyIdByItemId(iItemID)
  if currencyID ~= 0 then
    return currencyID
  end
  return nil
end

-- Original source @StoreLogic.lua, lines 583-590.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:GetConsumerCouponNum]
StoreLogic.GetConsumerCouponNum = function()
  local consumerCouponNum = 0
  local item = Server.CollectionServer:GetCollectionItemById(Server.StoreServer:GetTimeLimitComsumeCouponId(), nil, true)
  if item and item.num then
    consumerCouponNum = item.num
  end
  return consumerCouponNum
end

-- Original source @StoreLogic.lua, lines 593-619.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:GetConsumerCouponInfoStr]
StoreLogic.GetConsumerCouponInfoStr = function()
  local ConsumeTicketsShowInfo = Server.CollectionServer:GetConsumeTicketsShowInfo()
  local currentTimestamp = Facade.ClockManager:GetLocalTimestamp()
  if ConsumeTicketsShowInfo then
    if currentTimestamp > ConsumeTicketsShowInfo.end_time then
      return nil
    else
      local countDownTimestamp = ConsumeTicketsShowInfo.end_time - currentTimestamp
      local day, hour, min, sec = TimeUtil.GetSecondsFormatDDHHMMSS(countDownTimestamp)
      local countDownStr = ""
      if day == 0 and hour == 0 then
        countDownStr = string.format(Module.Market.Config.Loc.MinuteSecond, min, sec)
      elseif day == 0 and 0 < hour then
        countDownStr = string.format(Module.Market.Config.Loc.HourMinute, hour, min)
      elseif 0 < day then
        countDownStr = string.format(Module.Market.Config.Loc.DayHour, day, hour)
      end
      return countDownStr
    end
  end
  return nil
end

-- Original source @StoreLogic.lua, lines 623-625.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:IsPaymentFlexibilityLimitByTypeList]
StoreLogic.IsPaymentFlexibilityLimitByTypeList = function(tTypeList)
  return Server.StoreServer:IsPaymentFlexibilityLimitByTypeList(tTypeList)
end

-- Original source @StoreLogic.lua, lines 627-629.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:IsPaymentFlexibilityLimitByType]
StoreLogic.IsPaymentFlexibilityLimitByType = function(iType)
  return Server.StoreServer:IsPaymentFlexibilityLimit(iType)
end

-- Original source @StoreLogic.lua, lines 631-633.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:IsPaymentFlexibilityLimit]
StoreLogic.IsPaymentFlexibilityLimit = function()
  return Server.StoreServer:IsPaymentFlexibilityLimit()
end

-- Original source @StoreLogic.lua, lines 635-651.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:GetPaymentFlexibilityLimitDetailTxt]
StoreLogic.GetPaymentFlexibilityLimitDetailTxt = function(solNum, solTotalNum, mpNum, mpTotalNum)
  local sTask = ""
  if solNum < solTotalNum then
    sTask = sTask .. string.format(Module.Store.Config.Loc.PaymentFlexibilityLimitSOLTaskDoing, solNum, solTotalNum, solTotalNum) .. "\n"
  else
    sTask = sTask .. string.format(Module.Store.Config.Loc.PaymentFlexibilityLimitSOLTaskDone, solNum, solTotalNum, solTotalNum) .. "\n"
  end
  if mpNum < mpTotalNum then
    sTask = sTask .. string.format(Module.Store.Config.Loc.PaymentFlexibilityLimitMPTaskDoing, mpNum, mpTotalNum, mpTotalNum)
  else
    sTask = sTask .. string.format(Module.Store.Config.Loc.PaymentFlexibilityLimitMPTaskDone, mpNum, mpTotalNum, mpTotalNum)
  end
  return sTask
end

-- Original source @StoreLogic.lua, lines 653-680.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:ShowPaymentFlexibilityLimitConfirmWindow]
StoreLogic.ShowPaymentFlexibilityLimitConfirmWindow = function(level, solNum, solTotalNum, mpNum, mpTotalNum, cond)
  logerror("[StoreLogic] ShowPaymentFlexibilityLimitConfirmWindow, level", level, "solNum", solNum, "solTotalNum", solTotalNum, "mpNum", mpNum, "mpTotalNum", mpTotalNum, "cond", cond)
  if 0 < level then
    local function fConfirmWindowProcess()
      local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
      
      if armedForceMode == EArmedForceMode.SOL then
        Module.Jump:JumpByID(1700003, nil, nil, nil, Module.Jump.Config.EJumpSourceType.Store)
      elseif armedForceMode == EArmedForceMode.MP then
        Module.Jump:JumpByID(2000001, nil, nil, nil, Module.Jump.Config.EJumpSourceType.Store)
      else
        Module.Jump:JumpByID(2000001, nil, nil, nil, Module.Jump.Config.EJumpSourceType.Store)
      end
    end
    
    local sTitle = ""
    if cond == 0 then
      sTitle = Module.Store.Config.Loc.PaymentFlexibilityLimitOrTitle
    elseif cond == 1 then
      sTitle = Module.Store.Config.Loc.PaymentFlexibilityLimitAndTitle
    else
      logerror("[StoreLogic] ShowPaymentFlexibilityLimitConfirmWindow cond error, cond", cond)
      return
    end
    Module.CommonTips:ShowConfirmWindow(sTitle, fConfirmWindowProcess, nil, nil, Module.Store.Config.Loc.PaymentFlexibilityLimitGotoBtnText, nil, nil, nil, nil, nil, true, StoreLogic.GetPaymentFlexibilityLimitDetailTxt(solNum, solTotalNum, mpNum, mpTotalNum))
  end
end

-- Original source @StoreLogic.lua, lines 686-692.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:GetMandelContinuousRewardCount]
StoreLogic.GetMandelContinuousRewardCount = function(boxID)
  local info = Server.StoreServer:GetBoxInfoByBoxID(boxID)
  if info == nil then
    return 0
  end
  return #info.info_list
end

-- Original source @StoreLogic.lua, lines 694-717.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:GetMandelContinuousRewardList]
StoreLogic.GetMandelContinuousRewardList = function(boxID)
  local list = {}
  local info = Server.StoreServer:GetBoxInfoByBoxID(boxID)
  if info == nil then
    return 0
  end
  for _, reward in pairs(info.info_list) do
    local listReward = {
      countLevel = reward.approve_count,
      reward = {}
    }
    for _, prop in pairs(reward.props) do
      table.insert(listReward.reward, {
        id = prop.id,
        count = prop.num
      })
    end
    table.insert(list, listReward)
  end
  return list
end

-- Original source @StoreLogic.lua, lines 719-725.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:GetMandelCurrContinuousRewardCount]
StoreLogic.GetMandelCurrContinuousRewardCount = function(boxID)
  local info = Server.StoreServer:GetBoxInfoByBoxID(boxID)
  if info == nil or info.last_core_reward_approve_num == nil then
    return 0
  end
  return info.core_open_count
end

-- Original source @StoreLogic.lua, lines 727-733.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:GetMandelContinuousRewardReceiveCount]
StoreLogic.GetMandelContinuousRewardReceiveCount = function(boxID)
  local info = Server.StoreServer:GetBoxInfoByBoxID(boxID)
  if info == nil or info.core_open_count == nil then
    return 0
  end
  return info.last_core_reward_approve_num
end

-- Original source @StoreLogic.lua, lines 735-737.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:IsMandelContinuousRewardBtnRedDot]
StoreLogic.IsMandelContinuousRewardBtnRedDot = function(boxID)
  return Server.StoreServer:IsMandelContinuousRewardBtnRedDot(boxID)
end

-- Original source @StoreLogic.lua, lines 741-751.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:ReplaceBetween]
StoreLogic.ReplaceBetween = function(text, newContent)
  local colonPos, colonEnd = string.find(text, "%s*：")
  if not colonPos then
    return text
  end
  local semicolonPos = string.find(text, "；", colonEnd + 1)
  if semicolonPos then
    return string.sub(text, 1, colonEnd) .. newContent .. string.sub(text, semicolonPos)
  else
    return string.sub(text, 1, colonEnd) .. newContent
  end
end

-- Original source @StoreLogic.lua, lines 753-755.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:StaffLotteryPurchasePop]
StoreLogic.StaffLotteryPurchasePop = function(fOnCreatePanelFunc, ...)
  Facade.UIManager:AsyncShowUI(UIName2ID.StaffLotteryPurchasePop, fOnCreatePanelFunc, nil, ...)
end

-- Original source @StoreLogic.lua, lines 757-873.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:SetRichText]
StoreLogic.SetRichText = function(RichTextBlock, consumerCouponId, consumerCouponNum, currency_type, currecny, currency_type_sub, currecny_sub, price)
  local riangularCoinNum, timeLimitTriangularRoll, triangularRoll = 0, 0, 0
  local StoreConfig = Module.Store.Config
  if consumerCouponNum == nil or price == nil or currecny == nil or currecny_sub == nil then
    return
  end
  if consumerCouponNum <= 0 or currency_type == ECurrencyItemId.Diamond then
    if price <= currecny then
      local priceStr = string.format(StoreConfig.Loc.BundlePurchaseTipMoneyEnough, Module.Currency:GetRichTxtImgByItemId(currency_type), MathUtil.GetNumberFormatStr(price))
      RichTextBlock:SetText(priceStr)
      triangularRoll = price
    else
      if currency_type ~= currency_type_sub then
        if price <= currecny + currecny_sub then
          local priceStr = string.format(StoreConfig.Loc.BundlePurchaseTipMoneyAndBindEnough, Module.Currency:GetRichTxtImgByItemId(currency_type), MathUtil.GetNumberFormatStr(currecny), Module.Currency:GetRichTxtImgByItemId(currency_type_sub), MathUtil.GetNumberFormatStr(price - currecny))
          RichTextBlock:SetText(priceStr)
        else
          local priceStrNotEnough = string.format(StoreConfig.Loc.BundlePurchaseTipBindMoneyNotEnough, Module.Currency:GetRichTxtImgByItemId(currency_type), MathUtil.GetNumberFormatStr(currecny), Module.Currency:GetRichTxtImgByItemId(currency_type_sub), MathUtil.GetNumberFormatStr(price - currecny), Module.Currency:GetRichTxtImgByItemId(currency_type_sub), MathUtil.GetNumberFormatStr(price - currecny - currecny_sub))
          RichTextBlock:SetText(priceStrNotEnough)
        end
      else
        local priceStrNotEnough = string.format(StoreConfig.Loc.BundlePurchaseTipMoneyNotEnough, Module.Currency:GetRichTxtImgByItemId(currency_type), MathUtil.GetNumberFormatStr(price), Module.Currency:GetRichTxtImgByItemId(currency_type), MathUtil.GetNumberFormatStr(price - currecny))
        RichTextBlock:SetText(priceStrNotEnough)
      end
      triangularRoll = currecny
      riangularCoinNum = price - currecny
    end
  elseif currency_type == ECurrencyItemId.BindDiamond then
    if price <= consumerCouponNum then
      local priceStr = string.format(StoreConfig.Loc.BundlePurchaseTipMoneyEnough, "ConsumerCoupon", MathUtil.GetNumberFormatStr(price))
      RichTextBlock:SetText(priceStr)
      timeLimitTriangularRoll = price
    elseif price <= consumerCouponNum + currecny then
      local priceStr = string.format(StoreConfig.Loc.BundlePurchaseTipMoneyAndBindEnough, "ConsumerCoupon", MathUtil.GetNumberFormatStr(consumerCouponNum), Module.Currency:GetRichTxtImgByItemId(currency_type), MathUtil.GetNumberFormatStr(price - consumerCouponNum))
      RichTextBlock:SetText(priceStr)
      timeLimitTriangularRoll = consumerCouponNum
      triangularRoll = price - consumerCouponNum
    else
      if currency_type ~= currency_type_sub then
        if price <= consumerCouponNum + currecny + currecny_sub then
          local priceStr = string.format(StoreConfig.Loc.BundlePurchaseTipMoneyAndBindAndCouponEnough, "ConsumerCoupon", MathUtil.GetNumberFormatStr(consumerCouponNum), Module.Currency:GetRichTxtImgByItemId(currency_type), MathUtil.GetNumberFormatStr(currecny), Module.Currency:GetRichTxtImgByItemId(currency_type_sub), MathUtil.GetNumberFormatStr(price - consumerCouponNum - currecny))
          RichTextBlock:SetText(priceStr)
        else
          local priceStrNotEnough = string.format(StoreConfig.Loc.BundlePurchaseTipBindMoneyCouponNotEnough, "ConsumerCoupon", MathUtil.GetNumberFormatStr(consumerCouponNum), Module.Currency:GetRichTxtImgByItemId(currency_type), MathUtil.GetNumberFormatStr(currecny), Module.Currency:GetRichTxtImgByItemId(currency_type_sub), MathUtil.GetNumberFormatStr(price - consumerCouponNum - currecny), Module.Currency:GetRichTxtImgByItemId(currency_type_sub), MathUtil.GetNumberFormatStr(price - consumerCouponNum - currecny - currecny_sub))
          RichTextBlock:SetText(priceStrNotEnough)
        end
      else
        local priceStrNotEnough = string.format(StoreConfig.Loc.BundlePurchaseTipBindMoneyNotEnough, "ConsumerCoupon", MathUtil.GetNumberFormatStr(consumerCouponNum), Module.Currency:GetRichTxtImgByItemId(currency_type), MathUtil.GetNumberFormatStr(currecny), Module.Currency:GetRichTxtImgByItemId(currency_type), MathUtil.GetNumberFormatStr(price - consumerCouponNum - currecny))
        RichTextBlock:SetText(priceStrNotEnough)
      end
      riangularCoinNum = price - consumerCouponNum - currecny
      timeLimitTriangularRoll = consumerCouponNum
      triangularRoll = currecny
    end
  end
  return riangularCoinNum, timeLimitTriangularRoll, triangularRoll
end

-- Original source @StoreLogic.lua, lines 875-895.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:isLowMobile]
StoreLogic.isLowMobile = function()
  if not IsHD() then
    return false
  end
  local APMLevel = 0
  UDFMGameGPM.Get(GetWorld())
  if PLATFORM_IOS then
    APMLevel = UDFMGameGPM.GetDeviceLevelByQcc("level6")
  elseif PLATFORM_ANDROID then
    APMLevel = UDFMGameGPM.GetDeviceLevelByQcc("level6")
  else
    APMLevel = 4
  end
  if APMLevel <= HD_DOWNLOAD_MODEL_LEVEL then
    return true
  end
  return false
end

-- Original source @StoreLogic.lua, lines 897-899.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:OpenStaffLotteryDownloadTipsPop]
StoreLogic.OpenStaffLotteryDownloadTipsPop = function(fOnCreatePanelFunc, ...)
  Facade.UIManager:AsyncShowUI(UIName2ID.StaffLotteryDownloadTipsPop, fOnCreatePanelFunc, nil, ...)
end

-- Original source @StoreLogic.lua, lines 901-922.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:GetMandelWeaponPakDownloadPak]
StoreLogic.GetMandelWeaponPakDownloadPak = function(MandelID)
  if not MandelID or MandelID <= 0 then
    logerror("GetMandelWeaponPakDownloadPak MandelID is nil or invalid", MandelID)
    return
  end
  local WeaponIDList = Module.Store.Config.MandelID2WeaponID[MandelID]
  if not WeaponIDList then
    logerror("GetMandelWeaponPakDownloadPak WeaponIDList is nil for MandelID", MandelID)
    return
  end
  local Categary = Module.ExpansionPackCoordinator:GetDownloadCategary(WeaponIDList[1])
  if not Categary then
    logerror("GetMandelWeaponPakDownloadPak Categary is nil for WeaponID", WeaponIDList[1])
    return
  end
  logerror("GetMandelWeaponPakDownloadPak Categary", Categary, "for MandelID", MandelID, "WeaponID", WeaponIDList[1])
  return Categary
end

-- Original source @StoreLogic.lua, lines 924-939.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:GetWeaponPakDownloadPak]
StoreLogic.GetWeaponPakDownloadPak = function(WeaponID)
  if not WeaponID or WeaponID <= 0 then
    logerror("GetWeaponPakDownloadPak WeaponID is nil or invalid", WeaponID)
    return
  end
  local Categary = Module.ExpansionPackCoordinator:GetDownloadCategary(WeaponID)
  if not Categary then
    logerror("GetWeaponPakDownloadPak Categary is nil for WeaponID", WeaponID)
    return
  end
  logerror("GetWeaponPakDownloadPak Categary", Categary, "for WeaponID", WeaponID)
  return Categary
end

-- Original source @StoreLogic.lua, lines 941-959.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:DownloadWeaponPak]
StoreLogic.DownloadWeaponPak = function(WeaponID)
  local Categary = StoreLogic.GetWeaponPakDownloadPak(WeaponID)
  if not Categary then
    logerror("DownloadWeaponPak Categary is nil for WeaponID", WeaponID)
    return
  end
  logerror("DownloadWeaponPak Categary", Categary, "for WeaponID", WeaponID)
  local IsDownloaded = Module.ExpansionPackCoordinator:IsDownloadedByModuleName(Categary)
  local IsDownloading = Module.ExpansionPackCoordinator:IsDownloadingByModuleName(Categary)
  logerror("DownloadWeaponPak IsDownloaded", IsDownloaded, "IsDownloading", IsDownloading, "for Categary", Categary)
  if not IsDownloaded and not IsDownloading then
    logerror("DownloadWeaponPak start download for Categary", Categary)
    Module.ExpansionPackCoordinator:DownloadByModuleName(Categary)
  end
end

-- Original source @StoreLogic.lua, lines 961-970.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:IsMandelWeaponPakDownloaded]
StoreLogic.IsMandelWeaponPakDownloaded = function(MandelID)
  local Categary = StoreLogic.GetMandelWeaponPakDownloadPak(MandelID)
  if not Categary then
    logerror("IsMandelWeaponPakDownloaded Categary is nil for MandelID", MandelID)
    return true
  end
  local IsDownloaded = LiteDownloadManager:GetModuleStateByModuleName(Categary) == 1
  return IsDownloaded
end

-- Original source @StoreLogic.lua, lines 972-986.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:IsWeaponPakDownloaded]
StoreLogic.IsWeaponPakDownloaded = function(WeaponID)
  local Categary = StoreLogic.GetWeaponPakDownloadPak(WeaponID)
  if not Categary then
    logerror("IsWeaponPakDownloaded Categary is nil for WeaponID", WeaponID)
    return true
  end
  logerror("IsWeaponPakDownloaded Categary", Categary, "for WeaponID", WeaponID)
  local IsDownloaded = Module.ExpansionPackCoordinator:IsDownloadedByModuleName(Categary)
  logerror("IsWeaponPakDownloaded IsDownloaded", IsDownloaded, "for Categary", Categary)
  return IsDownloaded
end

-- Original source @StoreLogic.lua, lines 988-994.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:GetDownloadModuleKeyByItemId]
StoreLogic.GetDownloadModuleKeyByItemId = function(itemId)
  local moduleKey = "WeaponSkin"
  moduleKey = itemId and Module.ExpansionPackCoordinator:GetDownloadCategary(itemId) or moduleKey
  return moduleKey
end

-- Original source @StoreLogic.lua, lines 996-1003.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:CheckDownloadedByItemId]
StoreLogic.CheckDownloadedByItemId = function(itemId)
  local moduleKey = StoreLogic.GetDownloadModuleKeyByItemId(itemId)
  if IsMobile() then
    return LiteDownloadManager:GetModuleStateByModuleName(moduleKey) == 1
  else
    return Module.ExpansionPackCoordinator:IsDownloadedByModuleName(moduleKey)
  end
end

-- Original source @StoreLogic.lua, lines 1043-1103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:SortStoreItemsInPlace]
StoreLogic.SortStoreItemsInPlace = function(goodsItem, itemSortIndex, bMallGift)
  local itemSortInfo = _getItemSortInfo(itemSortIndex)
  if goodsItem == nil or #goodsItem <= 1 then
    return
  end
  local nosortidx = 9999
  for i, v in ipairs(goodsItem) do
    v.sort = nosortidx
    for idx, sortinfo in ipairs(itemSortInfo) do
      if v.id == sortinfo.id then
        v.sort = sortinfo.sort
      end
    end
  end
  if bMallGift then
    table.sort(goodsItem, function(a, b)
      local sortA = a.sort
      local sortB = b.sort
      if sortA ~= sortB then
        return sortA < sortB
      else
        return a.id < b.id
      end
    end)
  else
    table.sort(goodsItem, function(a, b)
      local feeA = a.price
      local feeB = b.price
      local sortA = a.sort
      local sortB = b.sort
      if feeA == 0 and feeB == 0 then
        if sortA ~= sortB then
          return sortA < sortB
        else
          return a.id < b.id
        end
      elseif 0 < feeA and 0 < feeB then
        if sortA ~= sortB then
          return sortA < sortB
        elseif feeA == feeB then
          return a.id < b.id
        else
          return feeA > feeB
        end
      else
        return feeA > feeB
      end
    end)
  end
end

-- Original source @StoreLogic.lua, lines 1105-1143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:SetMandelArtText]
StoreLogic.SetMandelArtText = function(mandelId, imageWidget)
  logwarning("[jobsjunlin][StoreModule.SetMandelArtText]  mandelId = " .. tostring(mandelId))
  local isActivityMandel = StoreLogic.IsActivityMandelBrick(mandelId)
  local artTextImagePath
  if isActivityMandel then
    local FreeMandelBrickDataTable = Facade.TableManager:GetTable("FreeMandelBrick")
    if not FreeMandelBrickDataTable or not FreeMandelBrickDataTable[mandelId] then
      logerror("[jobsjunlin][StoreModule.SetMandelArtText]  mandelBrickDataTable is nil or mandelBrickDataTable[mandelId] is nil. mandelId = " .. tostring(mandelId))
      return
    end
    local mandelRow = FreeMandelBrickDataTable[mandelId]
    artTextImagePath = mandelRow.ImageSourceLogo
  else
    local ShopLotteryDataTable = Facade.TableManager:GetTable("StoreLottery")
    local dataRow
    if not ShopLotteryDataTable then
      logerror("[jobsjunlin][StoreModule.SetMandelArtText]  ShopLotteryDataTable is nil")
      return
    end
    for _, v in pairs(ShopLotteryDataTable) do
      if v.MandelItemId == mandelId then
        dataRow = v
        break
      end
    end
    if not dataRow then
      logerror("[jobsjunlin][StoreModule.SetMandelArtText]  ShopLotteryDataTable has no row with MandelItemId = " .. tostring(mandelId))
      return
    end
    artTextImagePath = dataRow.ImageSourceLogo
  end
  if imageWidget and imageWidget.AsyncSetImagePath then
    imageWidget:AsyncSetImagePath(artTextImagePath)
  end
end

-- Original source @StoreLogic.lua, lines 1145-1173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLogic][string:StopMediaResAudio]
StoreLogic.StopMediaResAudio = function(mediaName)
  if not mediaName or mediaName == "" or mediaName == "None" then
    logwarning("StoreLogic:StopMediaResAudio mediaName is invalid")
    return
  end
  local MediaResTable = Facade.TableManager:GetTable("MediaResTable")
  if MediaResTable then
    local data = MediaResTable[mediaName]
    if data then
      for _, mediaResItem in ipairs(data.MediaResList) do
        local curConfig = mediaResItem
        if curConfig then
          local musicName = curConfig.AudioAssetKey
          Facade.SoundManager:StopUIAudioEvent(musicName)
          local audioResTable = Facade.TableManager:GetTable("Audio/UIAudioTable")
          if audioResTable then
            local stopEvent = audioResTable[musicName] and audioResTable[musicName].AudioStopSP or nil
            loginfo("StoreLogic:StopMediaResAudio StopUIAudioEvent stopEvent =  " .. tostring(stopEvent) .. " for musicName " .. tostring(musicName))
          end
          loginfo("StoreLogic:StopMediaResAudio StopUIAudioEvent " .. tostring(musicName) .. " for mediaName " .. tostring(mediaName))
        end
      end
    else
      logerror("StoreLogic:StopMediaResAudio MediaResTable has no row with mediaName = " .. mediaName)
    end
  else
    logerror("StoreLogic:StopMediaResAudio MediaResTable is nil")
  end
end

return StoreLogic
