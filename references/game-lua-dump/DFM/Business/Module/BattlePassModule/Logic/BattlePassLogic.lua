-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic
-- Debug sources: @BattlePassLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BattlePassLogic = {}

-- Original source @BattlePassLogic.lua, lines 25-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:DoSomeThingProcess]
BattlePassLogic.DoSomeThingProcess = function(...)
end

-- Original source @BattlePassLogic.lua, lines 32-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:OnStackCreateFinished]
BattlePassLogic.OnStackCreateFinished = function(uiIns)
  Module.BattlePass.Field:SetStackPanel(uiIns)
end

-- Original source @BattlePassLogic.lua, lines 37-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:CloseBattleProcess]
BattlePassLogic.CloseBattleProcess = function()
  local StackPanel = Module.BattlePass.Field:GetStackPanel()
  if StackPanel then
    Facade.UIManager:CloseUI(StackPanel)
    Module.BattlePass.Field:SetStackPanel(nil)
  end
end

-- Original source @BattlePassLogic.lua, lines 46-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:SetItemViewComp]
BattlePassLogic.SetItemViewComp = function(wtItemView, bFree, bPay, bGet, bMP, bSOL)
  if nil == wtItemView then
    logerror("wtItemView nil")
    return
  end
  if wtItemView.EnableComponent == nil then
    logerror("wtItemView.EnableComponent nil")
    return
  end
  wtItemView:EnableComponent(EComp.BPFree, false)
  wtItemView:EnableComponent(EComp.BPLock, false)
  wtItemView:EnableComponent(EComp.TipMask, false)
  wtItemView:EnableComponent(EComp.BPMp, false)
  wtItemView:EnableComponent(EComp.BPSol, false)
  if bFree then
    wtItemView:FindOrAdd(EComp.BPFree, UIName2ID.IVFreeComponent, EIVSlotPos.MaskLayer, EIVCompOrder.Order1)
    wtItemView:EnableComponent(EComp.BPFree, true)
  end
  if bPay then
    local wtComp = wtItemView:FindOrAdd(EComp.BPLock, UIName2ID.IVMaskSmallLockComponent, EIVSlotPos.MaskLayer, EIVCompOrder.Order2)
    if nil == wtComp then
      logerror("wtComp nil")
    else
      local wtCompImage = wtComp:Wnd("DFImage_Red", UIImage)
      if nil == wtCompImage then
        logerror("wtItemView nil")
      else
        wtCompImage:Collapsed()
      end
      local wtCompImage2 = wtComp:Wnd("Image_WarningLine", UIImage)
      if nil == wtCompImage2 then
        logerror("wtItemView nil")
      else
        wtCompImage2:Collapsed()
      end
      local wtCompLockImageUp = wtComp:Wnd("Image_Lock_Up", UIImage)
      if nil == wtCompLockImageUp then
        logerror("wtCompLockImageUp nil")
      else
        wtCompLockImageUp:SetColorAndOpacity(Facade.ColorManager:GetLinerColor("Basic_White"))
      end
      local wtCompLockImageDown = wtComp:Wnd("Image_Lock_Down", UIImage)
      if nil == wtCompLockImageDown then
        logerror("wtCompLockImageDown nil")
      else
        wtCompLockImageDown:SetColorAndOpacity(Facade.ColorManager:GetLinerColor("Basic_White"))
      end
    end
    wtItemView:EnableComponent(EComp.BPLock, true)
  end
  if bGet then
    wtItemView:FindOrAdd(EComp.TipMask, UIName2ID.IVGetMaskComponent, EIVSlotPos.MaskLayer, EIVCompOrder.Order1)
    wtItemView:EnableComponent(EComp.TipMask, true)
  end
  if bMP then
    wtItemView:FindOrAdd(EComp.BPMp, UIName2ID.IVMpComponent, EIVSlotPos.MaskLayer, EIVCompOrder.Order2)
    wtItemView:EnableComponent(EComp.BPMp, true)
  end
  if bSOL then
    wtItemView:FindOrAdd(EComp.BPSol, UIName2ID.IVSolComponent, EIVSlotPos.MaskLayer, EIVCompOrder.Order2)
    wtItemView:EnableComponent(EComp.BPSol, true)
  end
end

-- Original source @BattlePassLogic.lua, lines 119-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:ClearItemViewComp]
BattlePassLogic.ClearItemViewComp = function(wtItemView)
  wtItemView:EnableComponent(EComp.BPFree, false)
  wtItemView:EnableComponent(EComp.BPLock, false)
  wtItemView:EnableComponent(EComp.TipMask, false)
  wtItemView:EnableComponent(EComp.BPMp, false)
  wtItemView:EnableComponent(EComp.BPSol, false)
  wtItemView:ClearComponent(EComp.BPFree)
  wtItemView:ClearComponent(EComp.BPLock)
  wtItemView:ClearComponent(EComp.TipMask)
  wtItemView:ClearComponent(EComp.BPMp)
  wtItemView:ClearComponent(EComp.BPSol)
end

-- Original source @BattlePassLogic.lua, lines 135-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:PayBindProcess]
BattlePassLogic.PayBindProcess = function(iTotalPrice, sBuyTitle, wtUI, fEnoughProcess, ...)
  local tArg = {
    ...
  }
  local BattlePassConfig = Module.BattlePass.Config
  if iTotalPrice == nil or fEnoughProcess == nil or sBuyTitle == nil then
    logerror("[BattlePassLogic] PayProcess param nil")
    return
  end
  local iBindCurrencyItemID = Server.BattlePassServer:GetBindCurrencyItemID()
  local iCurrencyItemID = Server.BattlePassServer:GetCurrencyItemID()
  local iNeedBindCurrency = 0
  local iNeedCurrency = 0
  local bMoneyEnough = 0
  local iCurrencyMiss = 0
  iNeedBindCurrency, iNeedCurrency, bMoneyEnough, iCurrencyMiss = BattlePassLogic.CalculateBindCurrency(iTotalPrice)

  local function PriceBtnConfirmMoneyNotEnoughHandle()
    Module.Store:ShowStoreRechargeMainPanle()
  end

  if bMoneyEnough and 0 <= iNeedBindCurrency then
    if sBuyTitle == nil or wtUI == nil or wtUI == nil then
      fEnoughProcess(wtUI, iNeedBindCurrency, iNeedCurrency, tArg)
    else
      local sTitle = ""
      if iNeedCurrency <= 0 then
        sTitle = string.format(BattlePassConfig.Loc.BuyBindCurrency, Module.Currency:GetRichTxtImgByItemId(iBindCurrencyItemID), MathUtil.GetNumberFormatStr(iNeedBindCurrency), sBuyTitle)
      else
        sTitle = string.format(BattlePassConfig.Loc.BuyCombineCurrency, Module.Currency:GetRichTxtImgByItemId(iBindCurrencyItemID), MathUtil.GetNumberFormatStr(iNeedBindCurrency), Module.Currency:GetRichTxtImgByItemId(iCurrencyItemID), MathUtil.GetNumberFormatStr(iNeedCurrency), sBuyTitle)
      end
      
      local function fConfirmWindowProcess()
        fEnoughProcess(wtUI, iNeedBindCurrency, iNeedCurrency, tArg)
      end
      
      Module.CommonTips:ShowConfirmWindow(sTitle, fConfirmWindowProcess, nil, nil, nil, nil, nil, nil, nil, nil, true)
    end
  else
    local sTitle = string.format(BattlePassConfig.Loc.BuyCharge, Module.Currency:GetRichTxtImgByItemId(iCurrencyItemID), MathUtil.GetNumberFormatStr(iCurrencyMiss))
    Module.CommonTips:ShowConfirmWindow(sTitle, PriceBtnConfirmMoneyNotEnoughHandle)
  end
end

-- Original source @BattlePassLogic.lua, lines 199-261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:PayProcess]
BattlePassLogic.PayProcess = function(iTotalPrice, sBuyTitle, wtUI, fEnoughProcess, ...)
  local tArg = {
    ...
  }
  local BattlePassConfig = Module.BattlePass.Config
  if iTotalPrice == nil or fEnoughProcess == nil or wtUI == nil then
    logerror("[BattlePassLogic] PayProcess param nil")
    return
  end
  local iBindCurrencyItemID = Server.BattlePassServer:GetBindCurrencyItemID()
  local iCurrencyItemID = Server.BattlePassServer:GetCurrencyItemID()
  local iNeedBindCurrency = 0
  local iNeedCurrency = 0
  local bMoneyEnough = 0
  local iCurrencyMiss = 0
  iNeedBindCurrency, iNeedCurrency, bMoneyEnough, iCurrencyMiss = BattlePassLogic.CalculateCurrency(iTotalPrice)

  local function PriceBtnConfirmMoneyNotEnoughHandle()
    if BattlePassLogic.SeasonEndBuyPrompt() then
      return
    end
    Module.Store:ShowStoreRechargeMainPanle()
    Server.BattlePassServer.Events.evtBattlePassCloseBuyClue:Invoke()
  end

  if bMoneyEnough and 0 <= iNeedCurrency then
    if sBuyTitle == nil or wtUI == nil then
      fEnoughProcess(wtUI, iNeedBindCurrency, iNeedCurrency, tArg)
    else
      local sTitle = ""
      sTitle = string.format(BattlePassConfig.Loc.BuyCurrency, Module.Currency:GetRichTxtImgByItemId(iCurrencyItemID), MathUtil.GetNumberFormatStr(iNeedCurrency), sBuyTitle)
      
      local function fConfirmWindowProcess()
        if BattlePassLogic.SeasonEndBuyPrompt() then
          return
        end
        fEnoughProcess(wtUI, iNeedBindCurrency, iNeedCurrency, tArg)
      end
      
      Module.CommonTips:ShowConfirmWindow(sTitle, fConfirmWindowProcess, nil, nil, nil, nil, nil, nil, nil, nil, true)
    end
  else
    local sTitle = string.format(BattlePassConfig.Loc.BuyCharge, Module.Currency:GetRichTxtImgByItemId(iCurrencyItemID), MathUtil.GetNumberFormatStr(iCurrencyMiss))
    Module.CommonTips:ShowConfirmWindow(sTitle, PriceBtnConfirmMoneyNotEnoughHandle)
  end
end

-- Original source @BattlePassLogic.lua, lines 265-295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:ShowExpBonusTips]
BattlePassLogic.ShowExpBonusTips = function(tTipsHandler, tTipsAnchor)
  if tTipsHandler.tTipsHandler then
    Module.CommonTips:RemoveAssembledTips(tTipsHandler.tTipsHandler)
    tTipsHandler.tTipsHandler = nil
  end
  local BattlePassConfig = Module.BattlePass.Config
  local sExpBonusUpContent = ""
  if Server.BattlePassServer:IsExpBonusValid() then
    sExpBonusUpContent = string.format(BattlePassConfig.Loc.ExpTipsContentUp, Server.BattlePassServer:GetExpBonusRate(), MathUtil.GetNumberFormatStr(Server.BattlePassServer:GetWeekExprLimit()), Server.BattlePassServer:GetMaxPlayerSeasonLevel())
  else
    sExpBonusUpContent = string.format(BattlePassConfig.Loc.ExpTipsContentNormal, MathUtil.GetNumberFormatStr(Server.BattlePassServer:GetWeekExprLimit()), Server.BattlePassServer:GetMaxPlayerSeasonLevel())
  end
  tTipsHandler.tTipsHandler = Module.CommonTips:ShowAssembledTips({
    {
      id = UIName2ID.Assembled_CommonMessageTips_V1,
      data = {
        textContent = BattlePassConfig.Loc.ExpTipsTitle
      }
    },
    {
      id = UIName2ID.Assembled_CommonMessageTips_V2,
      data = {textContent = sExpBonusUpContent}
    }
  }, tTipsAnchor)
end

-- Original source @BattlePassLogic.lua, lines 299-305.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:HideExpBonusTips]
BattlePassLogic.HideExpBonusTips = function(tTipsHandler, tTipsAnchor, wtBtn)
  if tTipsHandler.tTipsHandler then
    Module.CommonTips:RemoveAssembledTips(tTipsHandler.tTipsHandler)
    tTipsHandler.tTipsHandler = nil
    wtBtn:SetSelectState(false)
  end
end

-- Original source @BattlePassLogic.lua, lines 307-328.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:GetQualityIconColorByNum]
BattlePassLogic.GetQualityIconColorByNum = function(iQuality)
  if iQuality == nil then
    logerror("[BattlePassMain] iQuality nil")
    return Facade.ColorManager:GetLinerColor("Quality_Light_White")
  end
  if iQuality == 1 then
    return Facade.ColorManager:GetLinerColor("Quality_Light_White")
  elseif iQuality == 2 then
    return Facade.ColorManager:GetLinerColor("Quality_Light_Green")
  elseif iQuality == 3 then
    return Facade.ColorManager:GetLinerColor("Quality_Light_Blue")
  elseif iQuality == 4 then
    return Facade.ColorManager:GetLinerColor("Quality_Light_Purple")
  elseif iQuality == 5 then
    return Facade.ColorManager:GetLinerColor("Quality_Light_Orange")
  elseif iQuality == 6 then
    return Facade.ColorManager:GetLinerColor("Quality_Light_Red")
  else
    return Facade.ColorManager:GetLinerColor("Quality_Light_White")
  end
end

-- Original source @BattlePassLogic.lua, lines 332-361.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:CalculateBindCurrency]
BattlePassLogic.CalculateBindCurrency = function(iTotalBindCurrency)
  local iBindCurrencyItemID = Server.BattlePassServer:GetBindCurrencyItemID()
  local iBindCurrencyNum = Module.Currency:GetNumByItemId(iBindCurrencyItemID)
  local iCurrencyItemID = Server.BattlePassServer:GetCurrencyItemID()
  local iCurrencyItemNum = Module.Currency:GetNumByItemId(iCurrencyItemID)
  local iNeedBindCurrency = 0
  local iNeedCurrency = 0
  local bMoneyEnough = false
  local iCurrencyMiss = 0
  if iTotalBindCurrency <= iBindCurrencyNum then
    bMoneyEnough = true
    iNeedBindCurrency = iTotalBindCurrency
  elseif iBindCurrencyItemID ~= iCurrencyItemID then
    if iTotalBindCurrency <= iBindCurrencyNum + iCurrencyItemNum then
      bMoneyEnough = true
      iNeedBindCurrency = iBindCurrencyNum
      iNeedCurrency = iTotalBindCurrency - iBindCurrencyNum
    else
      iNeedBindCurrency = iBindCurrencyNum
      iNeedCurrency = iCurrencyItemNum
      iCurrencyMiss = iTotalBindCurrency - (iBindCurrencyNum + iCurrencyItemNum)
    end
  end
  return iNeedBindCurrency, iNeedCurrency, bMoneyEnough, iCurrencyMiss
end

-- Original source @BattlePassLogic.lua, lines 363-384.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:CalculateCurrency]
BattlePassLogic.CalculateCurrency = function(iTotalCurrency)
  local iBindCurrencyItemID = Server.BattlePassServer:GetBindCurrencyItemID()
  local iBindCurrencyNum = Module.Currency:GetNumByItemId(iBindCurrencyItemID)
  local iCurrencyItemID = Server.BattlePassServer:GetCurrencyItemID()
  local iCurrencyItemNum = Module.Currency:GetNumByItemId(iCurrencyItemID)
  local iNeedBindCurrency = 0
  local iNeedCurrency = 0
  local bMoneyEnough = false
  local iCurrencyMiss = 0
  if iTotalCurrency <= iCurrencyItemNum then
    bMoneyEnough = true
    iNeedCurrency = iTotalCurrency
  else
    bMoneyEnough = false
    iNeedCurrency = iCurrencyItemNum
    iCurrencyMiss = iTotalCurrency - iCurrencyItemNum
  end
  return iNeedBindCurrency, iNeedCurrency, bMoneyEnough, iCurrencyMiss
end

-- Original source @BattlePassLogic.lua, lines 387-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:IsRewardCanShow]
BattlePassLogic.IsRewardCanShow = function(iItemID)
  local tItem = ItemBase:NewIns(iItemID)
  if tItem.itemMainType == EItemType.VehicleSkin and not Module.Vehicle:IsCouldChangeVehicleByPak() then
    return false
  end
  return true
end

-- Original source @BattlePassLogic.lua, lines 400-483.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:ShowReward]
BattlePassLogic.ShowReward = function(iItemID, iUINameID, wtUI, bPlayerClick)
  Module.BattlePass.Field:SetWillShowRewardID(iItemID)
  Module.BattlePass.Field:SetWillShowRewardUINameID(iUINameID)
  Module.BattlePass.Field:SetWillShowRewardUI(wtUI)
  if bPlayerClick then
    local nowClcikTime = Facade.ClockManager:GetLocalTimestamp()
    local timeSpan = nowClcikTime - Module.BattlePass.Field:GetLastClickItemTime()
    if timeSpan < 0.5 then
      loginfo("[BattlePassLogic] ShowReward timeSpan < 0.5")
      Timer.DelayCall(0.6, function()
        if Module.BattlePass.Field:GetWillShowRewardID() == nil then
          loginfo("[BattlePassLogic] ShowReward delay call reward id nil")
          return
        end
        loginfo("[BattlePassLogic] ShowReward delay call", Module.BattlePass.Field:GetWillShowRewardID(), Module.BattlePass.Field:GetWillShowRewardUINameID())
        BattlePassLogic.ShowReward(Module.BattlePass.Field:GetWillShowRewardID(), Module.BattlePass.Field:GetWillShowRewardUINameID(), Module.BattlePass.Field:GetWillShowRewardUI(), true)
      end)
      return
    end
    Module.BattlePass.Field:SetLastClickItemTime(nowClcikTime)
    Module.BattlePass.Field:SetWillShowRewardID(nil)
    Module.BattlePass.Field:SetWillShowRewardUINameID(nil)
    Module.BattlePass.Field:SetWillShowRewardUI(nil)
  end
  Module.BattlePass.Field:SetCurrShowItem(iItemID)
  Module.BattlePass.Field:SetCurrShowUI(wtUI)
  Module.BattlePass.Field:SetCurrUINameID(iUINameID)
  BattlePassLogic.CloseCollectionUI(wtUI)
  local tLastSelectRewardDisplayType = Module.BattlePass.Field:GetLastSelectRewardDisplayType()
  if tLastSelectRewardDisplayType == nil then
    BattlePassLogic.ShowRewardSub(iItemID, iUINameID, wtUI, false)
  else
    local sLastType = Module.BattlePass.Field:GetLastSelectRewardDisplayType()
    local sCurrType = BattlePassLogic.GetRewardDisplayType(iItemID, iUINameID)
    if sLastType == sCurrType then
      BattlePassLogic.ShowRewardSub(iItemID, iUINameID, wtUI, false)
      if not Module.BattlePass.Field:IsCameraMoving() then
        BattlePassLogic.ShowRewardAfterCameraMoveDone()
      end
    else
      BattlePassLogic.ShowRewardSub(iItemID, iUINameID, wtUI, false)
    end
  end
  BattlePassLogic.MobileLightChange(iItemID)
  BattlePassLogic.RefreshDownload(iItemID, iUINameID, wtUI)
end

-- Original source @BattlePassLogic.lua, lines 486-511.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:ShowRewardAfterCameraMoveDone]
BattlePassLogic.ShowRewardAfterCameraMoveDone = function()
  loginfo("[BattlePassLogic] ShowRewardAfterCameraMoveDone")
  local tShowItemID = Module.BattlePass.Field:GetCurrShowItem()
  local tShowUI = Module.BattlePass.Field:GetCurrShowUI()
  local tShowUINameID = Module.BattlePass.Field:GetCurrUINameID()
  if not BattlePassLogic.IsItemShowAfterCameraMove(tShowItemID, tShowUINameID) then
    loginfo("[BattlePassLogic] ShowRewardAfterCameraMoveDone not item after camera move")
    return
  end
  BattlePassLogic.ShowRewardSub(tShowItemID, tShowUINameID, tShowUI, true)
end

-- Original source @BattlePassLogic.lua, lines 513-587.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:ShowRewardSub]
BattlePassLogic.ShowRewardSub = function(iItemID, iUINameID, wtUI, bMoveDone)
  loginfo("[BattlePassLogic] ShowRewardSub", iItemID, iUINameID, "bMoveDone", bMoveDone)
  local tItem = ItemBase:NewIns(iItemID)
  Module.Hero:ResetOperatorSequence()
  if tItem.itemMainType == EItemType.WeaponSkin and tItem.itemSubType ~= ItemConfig.EWeaponItemType.HeroProp then
    BattlePassLogic.ShowRewardWeaponSkin(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  elseif tItem.itemMainType == EItemType.Adapter and tItem.itemSubType == ItemConfig.EAdapterItemType.Pendant then
    BattlePassLogic.ShowRewardPendant(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  elseif tItem.itemMainType == EItemType.HeroAccessory and tItem.itemSubType == EHeroAccessroy.SparyPaint then
    BattlePassLogic.ShowRewardSparyPaint(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  elseif tItem.itemMainType == EItemType.HeroAccessory and tItem.itemSubType == EHeroAccessroy.Gesture then
    BattlePassLogic.ShowRewardGesture(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  elseif tItem.itemMainType == EItemType.SocialAppearance and tItem.itemSubType == ESocialAppearanceType.SocialAvatarTab then
    BattlePassLogic.ShowRewardSocialAvatarTab(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  elseif tItem.itemMainType == EItemType.SocialAppearance and tItem.itemSubType == ESocialAppearanceType.SocialMilitaryTab then
    BattlePassLogic.ShowRewardSocialMilitaryTab(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  elseif tItem.itemMainType == EItemType.HeroAccessory and tItem.itemSubType == EHeroAccessroy.Card then
    BattlePassLogic.ShowRewardCard(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  elseif tItem.itemMainType == EItemType.Hero then
    BattlePassLogic.ShowRewardHero(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  elseif tItem.itemMainType == EItemType.Fashion then
    BattlePassLogic.ShowRewardFashion(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  elseif tItem.itemMainType == EItemType.HeroAccessory and tItem.itemSubType == EHeroAccessroy.AnimShow then
    BattlePassLogic.ShowRewardAnimShow(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  elseif tItem.itemMainType == EItemType.VehicleSkin then
    BattlePassLogic.ShowRewardVehicleSkin(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  elseif tItem.itemMainType == EItemType.CollectionProp then
    BattlePassLogic.ShowRewardCollectionProp(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  elseif tItem.itemMainType == EItemType.Equipment and tItem.itemSubType == EEquipmentType.Helmet then
    BattlePassLogic.ShowRewardHelmet(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  elseif tItem.itemMainType == EItemType.Medicine then
    BattlePassLogic.ShowRewardMedicine(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  elseif tItem.itemMainType == EItemType.Equipment and tItem.itemSubType == EEquipmentType.BreastPlate then
    BattlePassLogic.ShowRewardBreastPlate(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  elseif tItem.itemMainType == EItemType.Equipment and tItem.itemSubType == EEquipmentType.ChestHanging then
    BattlePassLogic.ShowRewardChestHanging(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  elseif tItem.itemMainType == EItemType.Equipment and tItem.itemSubType == EEquipmentType.Bag then
    BattlePassLogic.ShowRewardBag(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  elseif iItemID == 17888808889 then
    BattlePassLogic.ShowRewardCash(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  elseif StoreLogic.IsActivityMandelBrick(iItemID) then
    BattlePassLogic.ShowRewardMandelActivity(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  elseif tItem.itemMainType == EItemType.WeaponSkin and tItem.itemSubType == ItemConfig.EWeaponItemType.HeroProp then
    BattlePassLogic.ShowRewardHeroProp(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  elseif iItemID == 35010000001 then
    BattlePassLogic.ShowRewardLogisticsDocument(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  else
    BattlePassLogic.ShowRewardOthers(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  end
end

-- Original source @BattlePassLogic.lua, lines 589-778.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:GetRewardDisplayType]
BattlePassLogic.GetRewardDisplayType = function(iItemID, iUINameID)
  local tItem = ItemBase:NewIns(iItemID)
  iUINameID = iUINameID or UIName2ID.BattlePassMain
  local sLastDisplayType = Module.BattlePass.Field:GetLastSelectRewardDisplayType()
  if tItem.itemMainType == EItemType.WeaponSkin and tItem.itemSubType ~= ItemConfig.EWeaponItemType.HeroProp then
    if iUINameID == UIName2ID.BattlePassReward then
      return "WeaponSkin_Reward"
    end
    if BattlePassLogic.IsLastTypeMainInstant(tItem, sLastDisplayType) then
      return "WeaponSkin_Instant"
    else
      return "WeaponSkin"
    end
  elseif tItem.itemMainType == EItemType.Adapter and tItem.itemSubType == ItemConfig.EAdapterItemType.Pendant then
    if iUINameID == UIName2ID.BattlePassReward then
      return "Pendant_Reward"
    end
    if BattlePassLogic.IsLastTypeMainInstant(tItem, sLastDisplayType) then
      return "Pendant_Instant"
    else
      return "Pendant"
    end
  elseif tItem.itemMainType == EItemType.HeroAccessory and tItem.itemSubType == EHeroAccessroy.SparyPaint then
    if iUINameID == UIName2ID.BattlePassReward then
      if IsHD() then
        return "Plat_Reward"
      else
        return "Spray_Reward"
      end
    end
    if BattlePassLogic.IsLastTypeMainInstant(tItem, sLastDisplayType) then
      return "Plat_Instant"
    else
      return "Plat"
    end
  elseif tItem.itemMainType == EItemType.HeroAccessory and tItem.itemSubType == EHeroAccessroy.Gesture then
    if iUINameID == UIName2ID.BattlePassReward then
      return "Computer_Reward"
    end
    if BattlePassLogic.IsLastTypeMainInstant(tItem, sLastDisplayType) then
      return "Computer_Instant"
    else
      return "Computer"
    end
  elseif tItem.itemMainType == EItemType.SocialAppearance and tItem.itemSubType == ESocialAppearanceType.SocialAvatarTab then
    if iUINameID == UIName2ID.BattlePassReward then
      return "Plat_Reward"
    end
    if BattlePassLogic.IsLastTypeMainInstant(tItem, sLastDisplayType) then
      return "Plat_Instant"
    else
      return "Plat"
    end
  elseif tItem.itemMainType == EItemType.SocialAppearance and tItem.itemSubType == ESocialAppearanceType.SocialMilitaryTab then
    if iUINameID == UIName2ID.BattlePassReward then
      return "Plat_Reward"
    end
    if BattlePassLogic.IsLastTypeMainInstant(tItem, sLastDisplayType) then
      return "Plat_Instant"
    else
      return "Plat"
    end
  elseif tItem.itemMainType == EItemType.HeroAccessory and tItem.itemSubType == EHeroAccessroy.Card then
    if iUINameID == UIName2ID.BattlePassReward then
      return "Plat_Reward"
    end
    if BattlePassLogic.IsLastTypeMainInstant(tItem, sLastDisplayType) then
      return "Plat_Instant"
    else
      return "Plat"
    end
  elseif tItem.itemMainType == EItemType.Hero then
    return "OtherScene"
  elseif tItem.itemMainType == EItemType.Fashion then
    return "OtherScene"
  elseif tItem.itemMainType == EItemType.HeroAccessory and tItem.itemSubType == EHeroAccessroy.AnimShow then
    return "OtherScene"
  elseif tItem.itemMainType == EItemType.VehicleSkin then
    return "OtherScene"
  elseif tItem.itemMainType == EItemType.CollectionProp then
    return "OtherScene"
  elseif tItem.itemMainType == EItemType.Equipment and tItem.itemSubType == EEquipmentType.Helmet then
    if iUINameID == UIName2ID.BattlePassReward then
      return "Helmet_Reward"
    end
    if BattlePassLogic.IsLastTypeMainInstant(tItem, sLastDisplayType) then
      return "Helmet_Instant"
    else
      return "Helmet"
    end
  elseif tItem.itemMainType == EItemType.Medicine then
    if iUINameID == UIName2ID.BattlePassReward then
      return "Medicine_Reward"
    end
    if BattlePassLogic.IsLastTypeMainInstant(tItem, sLastDisplayType) then
      return "Medicine_Instant"
    else
      return "Medicine"
    end
  elseif tItem.itemMainType == EItemType.Equipment and tItem.itemSubType == EEquipmentType.BreastPlate then
    if iUINameID == UIName2ID.BattlePassReward then
      return "BreastPlate_Reward"
    end
    if BattlePassLogic.IsLastTypeMainInstant(tItem, sLastDisplayType) then
      return "BreastPlate_Instant"
    else
      return "BreastPlate"
    end
  elseif tItem.itemMainType == EItemType.Equipment and tItem.itemSubType == EEquipmentType.ChestHanging then
    if iUINameID == UIName2ID.BattlePassReward then
      return "ChestHanging_Reward"
    end
    if BattlePassLogic.IsLastTypeMainInstant(tItem, sLastDisplayType) then
      return "ChestHanging_Instant"
    else
      return "ChestHanging"
    end
  elseif tItem.itemMainType == EItemType.Equipment and tItem.itemSubType == EEquipmentType.Bag then
    if iUINameID == UIName2ID.BattlePassReward then
      return "Bag_Reward"
    end
    if BattlePassLogic.IsLastTypeMainInstant(tItem, sLastDisplayType) then
      return "Bag_Instant"
    else
      return "Bag"
    end
  elseif iItemID == 17888808889 then
    if iUINameID == UIName2ID.BattlePassReward then
      return "Cash_Reward"
    end
    if BattlePassLogic.IsLastTypeMainInstant(tItem, sLastDisplayType) then
      return "Cash_Instant"
    else
      return "Cash"
    end
  elseif StoreLogic.IsActivityMandelBrick(iItemID) then
    if iUINameID == UIName2ID.BattlePassReward then
      return "Medicine_Reward"
    end
    if BattlePassLogic.IsLastTypeMainInstant(tItem, sLastDisplayType) then
      return "Medicine_Instant"
    else
      return "Medicine"
    end
  elseif iItemID == 35010000001 then
    if iUINameID == UIName2ID.BattlePassReward then
      return "Cash_Reward"
    end
    if BattlePassLogic.IsLastTypeMainInstant(tItem, sLastDisplayType) then
      return "Cash_Instant"
    else
      return "Cash"
    end
  elseif tItem.itemMainType == EItemType.WeaponSkin and tItem.itemSubType == ItemConfig.EWeaponItemType.HeroProp then
    if iUINameID == UIName2ID.BattlePassReward then
      return "HeroProp_Reward"
    end
    if BattlePassLogic.IsLastTypeMainInstant(tItem, sLastDisplayType) then
      return "HeroProp_Instant"
    else
      return "HeroProp"
    end
  else
    return "Main"
  end
end

-- Original source @BattlePassLogic.lua, lines 780-847.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:GetSubStageByItemID]
BattlePassLogic.GetSubStageByItemID = function(iItemID)
  local tItem = ItemBase:NewIns(iItemID)
  if tItem.itemMainType == EItemType.WeaponSkin and tItem.itemSubType ~= ItemConfig.EWeaponItemType.HeroProp then
    return ESubStage.HallBattlePass
  elseif tItem.itemMainType == EItemType.Adapter and tItem.itemSubType == ItemConfig.EAdapterItemType.Pendant then
    return ESubStage.HallBattlePass
  elseif tItem.itemMainType == EItemType.HeroAccessory and tItem.itemSubType == EHeroAccessroy.SparyPaint then
    return ESubStage.HallBattlePass
  elseif tItem.itemMainType == EItemType.HeroAccessory and tItem.itemSubType == EHeroAccessroy.Gesture then
    return ESubStage.HallBattlePass
  elseif tItem.itemMainType == EItemType.SocialAppearance and tItem.itemSubType == ESocialAppearanceType.SocialAvatarTab then
    return ESubStage.HallBattlePass
  elseif tItem.itemMainType == EItemType.SocialAppearance and tItem.itemSubType == ESocialAppearanceType.SocialMilitaryTab then
    return ESubStage.HallBattlePass
  elseif tItem.itemMainType == EItemType.HeroAccessory and tItem.itemSubType == EHeroAccessroy.Card then
    return ESubStage.HallBattlePass
  elseif tItem.itemMainType == EItemType.Hero then
    return ESubStage.HallHero
  elseif tItem.itemMainType == EItemType.Fashion then
    return ESubStage.HallHero
  elseif tItem.itemMainType == EItemType.HeroAccessory and tItem.itemSubType == EHeroAccessroy.AnimShow then
    return ESubStage.HallHero
  elseif tItem.itemMainType == EItemType.VehicleSkin then
    return ESubStage.HallVehicle
  elseif tItem.itemMainType == EItemType.CollectionProp then
    return ESubStage.HallCollectionNew
  elseif tItem.itemMainType == EItemType.Equipment and tItem.itemSubType == EEquipmentType.Helmet then
    return ESubStage.HallBattlePass
  elseif tItem.itemMainType == EItemType.Medicine then
    return ESubStage.HallBattlePass
  elseif tItem.itemMainType == EItemType.Equipment and tItem.itemSubType == EEquipmentType.BreastPlate then
    return ESubStage.HallBattlePass
  elseif tItem.itemMainType == EItemType.Equipment and tItem.itemSubType == EEquipmentType.ChestHanging then
    return ESubStage.HallBattlePass
  elseif tItem.itemMainType == EItemType.Equipment and tItem.itemSubType == EEquipmentType.Bag then
    return ESubStage.HallBattlePass
  elseif iItemID == 17888808889 then
    return ESubStage.HallBattlePass
  elseif StoreLogic.IsActivityMandelBrick(iItemID) then
    return ESubStage.HallBattlePass
  elseif tItem.itemMainType == EItemType.WeaponSkin and tItem.itemSubType == ItemConfig.EWeaponItemType.HeroProp then
    return ESubStage.HallBattlePass
  else
    return ESubStage.HallBattlePass
  end
end

-- Original source @BattlePassLogic.lua, lines 850-946.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:IsLastTypeMainInstant]
BattlePassLogic.IsLastTypeMainInstant = function(tItem, sLastDisplayType)
  if sLastDisplayType == "Computer_Reward" or sLastDisplayType == "Pendant_Reward" or sLastDisplayType == "Plat_Reward" or sLastDisplayType == "Spray_Reward" or sLastDisplayType == "WeaponSkin_Reward" or sLastDisplayType == "Helmet_Reward" or sLastDisplayType == "Medicine_Reward" or sLastDisplayType == "BreastPlate_Reward" or sLastDisplayType == "ChestHanging_Reward" or sLastDisplayType == "Cash_Reward" or sLastDisplayType == "Bag_Reward" or sLastDisplayType == "Branch" or sLastDisplayType == "Branch_Begin" or sLastDisplayType == "HeroProp_Reward" then
    return true
  end
  if tItem.itemMainType == EItemType.WeaponSkin and tItem.itemSubType ~= ItemConfig.EWeaponItemType.HeroProp then
    if sLastDisplayType == "WeaponSkin_Instant" then
      return true
    end
  elseif tItem.itemMainType == EItemType.Adapter and tItem.itemSubType == ItemConfig.EAdapterItemType.Pendant then
    if sLastDisplayType == "Pendant_Instant" then
      return true
    end
  elseif tItem.itemMainType == EItemType.HeroAccessory and tItem.itemSubType == EHeroAccessroy.SparyPaint then
    if sLastDisplayType == "Plat_Instant" then
      return true
    end
  elseif tItem.itemMainType == EItemType.HeroAccessory and tItem.itemSubType == EHeroAccessroy.Gesture then
    if sLastDisplayType == "Computer_Instant" then
      return true
    end
  elseif tItem.itemMainType == EItemType.SocialAppearance and tItem.itemSubType == ESocialAppearanceType.SocialAvatarTab then
    if sLastDisplayType == "Plat_Instant" then
      return true
    end
  elseif tItem.itemMainType == EItemType.SocialAppearance and tItem.itemSubType == ESocialAppearanceType.SocialMilitaryTab then
    if sLastDisplayType == "Plat_Instant" then
      return true
    end
  elseif tItem.itemMainType == EItemType.HeroAccessory and tItem.itemSubType == EHeroAccessroy.Card then
    if sLastDisplayType == "Plat_Instant" then
      return true
    end
  elseif tItem.itemMainType == EItemType.Equipment and tItem.itemSubType == EEquipmentType.Helmet then
    if sLastDisplayType == "Helmet_Instant" then
      return true
    end
  elseif tItem.itemMainType == EItemType.Medicine then
    if sLastDisplayType == "Medicine_Instant" then
      return true
    end
  elseif tItem.itemMainType == EItemType.Equipment and tItem.itemSubType == EEquipmentType.BreastPlate then
    if sLastDisplayType == "BreastPlate_Instant" then
      return true
    end
  elseif tItem.itemMainType == EItemType.Equipment and tItem.itemSubType == EEquipmentType.ChestHanging then
    if sLastDisplayType == "ChestHanging_Instant" then
      return true
    end
  elseif tItem.itemMainType == EItemType.Equipment and tItem.itemSubType == EEquipmentType.Bag then
    if sLastDisplayType == "Bag_Instant" then
      return true
    end
  elseif tItem.id == 17888808889 then
    if sLastDisplayType == "Cash_Instant" then
      return true
    end
  elseif StoreLogic.IsActivityMandelBrick(tItem.id) then
    if sLastDisplayType == "Medicine_Reward" then
      return true
    end
  elseif tItem.itemMainType == EItemType.WeaponSkin and tItem.itemSubType == ItemConfig.EWeaponItemType.HeroProp and sLastDisplayType == "HeroProp_Instant" then
    return true
  end
  return false
end

-- Original source @BattlePassLogic.lua, lines 949-951.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:SetCameraDefault]
BattlePassLogic.SetCameraDefault = function(iItemID, wtImage)
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallBattlePass, "SetDisplayType", "Main")
end

-- Original source @BattlePassLogic.lua, lines 954-973.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:SetCamera]
BattlePassLogic.SetCamera = function(SDisplayType)
  loginfo("[BattlePassLogic] SetCamera", SDisplayType)
  if SDisplayType ~= "OtherScene" then
    Module.BattlePass.Field:SetLastSelectRewardDisplayType(SDisplayType)
  end
  local sCurrDisplayType = Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallBattlePass, "GetDisplayType")
  if SDisplayType ~= sCurrDisplayType then
    Module.BattlePass.Field:SetCameraMoving(true)
    Module.BattlePass.Field:SetCameraLastMoveProcess(true)
    loginfo("[BattlePassStack] OnCameraMoveDone SetCameraLastMoveProcess true, old type", sCurrDisplayType, "now type", SDisplayType)
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallBattlePass, "SetDisplayType", SDisplayType)
  else
    loginfo("[BattlePassLogic] SetCamera display type same", SDisplayType)
  end
end

-- Original source @BattlePassLogic.lua, lines 976-986.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:IsItemShowAfterCameraMove]
BattlePassLogic.IsItemShowAfterCameraMove = function(iItemID, iUINameID)
  local tItem = ItemBase:NewIns(iItemID)
  if tItem.itemMainType == EItemType.HeroAccessory and tItem.itemSubType == EHeroAccessroy.SparyPaint or tItem.itemMainType == EItemType.SocialAppearance and tItem.itemSubType == ESocialAppearanceType.SocialAvatarTab or tItem.itemMainType == EItemType.SocialAppearance and tItem.itemSubType == ESocialAppearanceType.SocialMilitaryTab or tItem.itemMainType == EItemType.HeroAccessory and tItem.itemSubType == EHeroAccessroy.Card then
    return true
  end
  return false
end

-- Original source @BattlePassLogic.lua, lines 989-1012.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:ShowRewardWeaponSkin]
BattlePassLogic.ShowRewardWeaponSkin = function(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  local function fAllLevelFinishCallback()
    if not Module.BattlePass.Field:GetStackShowReward() then
      logerror("[BattlePassLogic] ShowRewardWeaponSkin not in show reward stage, return", iItemID, iUINameID)
      
      return
    end
    Facade.GameFlowManager:EnterSubStage(ESubStage.HallBattlePass)
    local NameIDParam = 0
    if iUINameID == UIName2ID.BattlePassMain then
      NameIDParam = 1
    elseif iUINameID == UIName2ID.BattlePassReward then
      NameIDParam = 2
    end
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallBattlePass, "SetDisplayWeapon", tItem:GetRawDescObj(), true, NameIDParam)
    Module.BattlePass.Field:SetCurrShowWeaponSkinID(iItemID)
    BattlePassLogic.SetCamera(BattlePassLogic.GetRewardDisplayType(iItemID, iUINameID))
  end

  Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(ESubStage.HallBattlePass, true, nil, fAllLevelFinishCallback, false, 30)
end

-- Original source @BattlePassLogic.lua, lines 1015-1029.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:ShowRewardPendant]
BattlePassLogic.ShowRewardPendant = function(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  local function fAllLevelFinishCallback()
    if not Module.BattlePass.Field:GetStackShowReward() then
      logerror("[BattlePassLogic] ShowRewardPendant not in show reward stage, return", iItemID, iUINameID)
      
      return
    end
    Facade.GameFlowManager:EnterSubStage(ESubStage.HallBattlePass)
    BattlePassLogic.SetCamera(BattlePassLogic.GetRewardDisplayType(iItemID, iUINameID))
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallBattlePass, "SetDisplayItemPendant", tostring(iItemID))
  end

  Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(ESubStage.HallBattlePass, true, nil, fAllLevelFinishCallback, false, 30)
end

-- Original source @BattlePassLogic.lua, lines 1034-1074.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:ShowRewardSparyPaint]
BattlePassLogic.ShowRewardSparyPaint = function(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  if not bMoveDone then
    local function fAllLevelFinishCallback()
      if not Module.BattlePass.Field:GetStackShowReward() then
        logerror("[BattlePassLogic] ShowRewardSparyPaint not in show reward stage, return", iItemID, iUINameID)
        
        return
      end
      Facade.GameFlowManager:EnterSubStage(ESubStage.HallBattlePass)
      BattlePassLogic.HidePlatReward()
      BattlePassLogic.SetBGActorShow("BPSpray01", true)
      local SprayPaintData = HeroHelperTool.GetAllSprayPaintData()
      local sSprayPaint = SprayPaintData[iItemID].SprayPaintImage
      Facade.HallSceneManager:SetSceneBackgroundAssetBySwitchTextureByPath(0, "BPSpray01", "Texture_Flipbook", sSprayPaint)
      BattlePassLogic.SetCamera(BattlePassLogic.GetRewardDisplayType(iItemID, iUINameID))
    end
    
    Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(ESubStage.HallBattlePass, true, nil, fAllLevelFinishCallback, false, 30)
  end
  if bMoveDone then
    Module.BattlePass.Field:StartSprayTick()
  end
end

-- Original source @BattlePassLogic.lua, lines 1076-1086.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:SetSparyPaintTexture]
BattlePassLogic.SetSparyPaintTexture = function(wtUI, wtImage, iItemID, wtUIArg, imageAsset, bAutoResize)
  local DynamicMatIns = wtImage:GetDynamicMaterial()
  if DynamicMatIns then
    DynamicMatIns:SetTextureParameterValue("Texture_Flipbook", imageAsset)
    local SprayPaintData = HeroHelperTool.GetAllSprayPaintData()
    if SprayPaintData then
      DynamicMatIns:SetScalarParameterValue("X_Flipbook", SprayPaintData[iItemID].SprayPaintOffset[1])
      DynamicMatIns:SetScalarParameterValue("Y_Flipbook", SprayPaintData[iItemID].SprayPaintOffset[2])
    end
  end
end

-- Original source @BattlePassLogic.lua, lines 1089-1103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:ShowRewardGesture]
BattlePassLogic.ShowRewardGesture = function(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  local function fAllLevelFinishCallback()
    if not Module.BattlePass.Field:GetStackShowReward() then
      logerror("[BattlePassLogic] ShowRewardGesture not in show reward stage, return", iItemID, iUINameID)
      
      return
    end
    Facade.GameFlowManager:EnterSubStage(ESubStage.HallBattlePass)
    BattlePassLogic.SetCamera(BattlePassLogic.GetRewardDisplayType(iItemID, iUINameID))
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallBattlePass, "PlayVideo", tostring(iItemID) .. "_BP")
  end

  Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(ESubStage.HallBattlePass, true, nil, fAllLevelFinishCallback, false, 30)
end

-- Original source @BattlePassLogic.lua, lines 1108-1140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:ShowRewardSocialAvatarTab]
BattlePassLogic.ShowRewardSocialAvatarTab = function(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  if not bMoveDone then
    local function fAllLevelFinishCallback()
      if not Module.BattlePass.Field:GetStackShowReward() then
        logerror("[BattlePassLogic] ShowRewardSocialAvatarTab not in show reward stage, return", iItemID, iUINameID)
        
        return
      end
      Facade.GameFlowManager:EnterSubStage(ESubStage.HallBattlePass)
      BattlePassLogic.HidePlatReward()
      BattlePassLogic.SetBGActorShow("BPSpray04", true)
      BattlePassLogic.SetBGActorShow("BPSpray05", true)
      local res = headIconTbl[iItemID].ResourceName
      if res then
        Facade.HallSceneManager:SetSceneBackgroundAssetBySwitchTextureByPath(0, "BPSpray05", "Texture_Flipbook", res)
      end
      BattlePassLogic.SetCamera(BattlePassLogic.GetRewardDisplayType(iItemID, iUINameID))
    end
    
    Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(ESubStage.HallBattlePass, true, nil, fAllLevelFinishCallback, false, 30)
  end
end

-- Original source @BattlePassLogic.lua, lines 1150-1181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:ShowRewardSocialMilitaryTab]
BattlePassLogic.ShowRewardSocialMilitaryTab = function(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  if not bMoveDone then
    local function fAllLevelFinishCallback()
      if not Module.BattlePass.Field:GetStackShowReward() then
        logerror("[BattlePassLogic] ShowRewardSocialMilitaryTab not in show reward stage, return", iItemID, iUINameID)
        
        return
      end
      Facade.GameFlowManager:EnterSubStage(ESubStage.HallBattlePass)
      BattlePassLogic.HidePlatReward()
      BattlePassLogic.SetBGActorShow("BPSpray02", true)
      local res = headIconTbl[iItemID].ResourceName
      if res then
        Facade.HallSceneManager:SetSceneBackgroundAssetBySwitchTextureByPath(1, "BPSpray02", "Texture_Flipbook", res)
      end
      BattlePassLogic.SetCamera(BattlePassLogic.GetRewardDisplayType(iItemID, iUINameID))
    end
    
    Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(ESubStage.HallBattlePass, true, nil, fAllLevelFinishCallback, false, 30)
  end
end

-- Original source @BattlePassLogic.lua, lines 1183-1188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:SetSocialMilitaryTabTexture]
BattlePassLogic.SetSocialMilitaryTabTexture = function(wtUI, wtImage, iItemID, wtUIArg, imageAsset, bAutoResize)
  local DynamicMatIns = wtImage:GetDynamicMaterial()
  if DynamicMatIns then
    DynamicMatIns:SetTextureParameterValue("Texture_Flipbook", imageAsset)
  end
end

-- Original source @BattlePassLogic.lua, lines 1191-1223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:ShowRewardCard]
BattlePassLogic.ShowRewardCard = function(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  if not bMoveDone then
    local function fAllLevelFinishCallback()
      if not Module.BattlePass.Field:GetStackShowReward() then
        logerror("[BattlePassLogic] ShowRewardCard not in show reward stage, return", iItemID, iUINameID)
        
        return
      end
      Facade.GameFlowManager:EnterSubStage(ESubStage.HallBattlePass)
      BattlePassLogic.HidePlatReward()
      BattlePassLogic.SetBGActorShow("BPSpray03", true)
      local CardData = HeroHelperTool.GetHeroCardData()
      local res = CardData[iItemID].CardPath
      Facade.HallSceneManager:SetSceneBackgroundAssetBySwitchTextureByPath(1, "BPSpray03", "Texture_Flipbook", res)
      BattlePassLogic.SetCamera(BattlePassLogic.GetRewardDisplayType(iItemID, iUINameID))
    end
    
    Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(ESubStage.HallBattlePass, true, nil, fAllLevelFinishCallback, false, 30)
  end
end

-- Original source @BattlePassLogic.lua, lines 1233-1248.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:ShowRewardHero]
BattlePassLogic.ShowRewardHero = function(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  local function fAllLevelFinishCallback()
    if not Module.BattlePass.Field:GetStackShowReward() then
      logerror("[BattlePassLogic] ShowRewardHero not in show reward stage, return", iItemID, iUINameID)
      
      return
    end
    local defFashionId = Server.HeroServer:GetHeroDefFashionID(iItemID)
    Facade.GameFlowManager:EnterSubStage(ESubStage.HallHero)
    Module.Hero:PlayCharacterAnimSeq(tostring(iItemID), false, "None")
  end

  Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(ESubStage.HallHero, true, nil, fAllLevelFinishCallback, false, 30)
end

-- Original source @BattlePassLogic.lua, lines 1251-1274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:ShowRewardFashion]
BattlePassLogic.ShowRewardFashion = function(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  local function fAllLevelFinishCallback()
    if not Module.BattlePass.Field:GetStackShowReward() then
      logerror("[BattlePassLogic] ShowRewardFashion not in show reward stage, return", iItemID, iUINameID)
      
      return
    end
    Facade.GameFlowManager:EnterSubStage(ESubStage.HallHero)
    local HeroId = Server.HeroServer:GetBelongedHeroIdByHeroFashionId(tostring(iItemID))
    Module.Hero:SetCurShowHeroById(HeroId)
    Module.Hero:PlayCharacterAnimSeqByFashionId(tostring(HeroId), iItemID, false, "None", true)
  end

  Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(ESubStage.HallHero, true, nil, fAllLevelFinishCallback, false, 30)
end

-- Original source @BattlePassLogic.lua, lines 1277-1309.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:ShowRewardAnimShow]
BattlePassLogic.ShowRewardAnimShow = function(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  local function fAllLevelFinishCallback()
    if not Module.BattlePass.Field:GetStackShowReward() then
      logerror("[BattlePassLogic] ShowRewardAnimShow not in show reward stage, return", iItemID, iUINameID)
      
      return
    end
    Facade.GameFlowManager:EnterSubStage(ESubStage.HallHero)
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallHero, "ResetCharacterSequence")
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallHero, "StopCameraFade")
    local HeroActionAnimData = HeroHelperTool.GetAllAnimShowData()
    if HeroActionAnimData[iItemID] then
      local belongedHeorIds = HeroActionAnimData[iItemID].BelongedHeroIDs
      local defFashionId = Server.HeroServer:GetHeroDefFashionID(belongedHeorIds[1])
      if defFashionId == 0 then
        defFashionId = 30000020002
      end
      local HeroId = Server.HeroServer:GetBelongedHeroIdByHeroFashionId(tostring(defFashionId))
      Module.Hero:PlayActionShowAnim(tostring(HeroId), iItemID)
    end
  end

  Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(ESubStage.HallHero, true, nil, fAllLevelFinishCallback, false, 30)
end

-- Original source @BattlePassLogic.lua, lines 1312-1335.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:ShowRewardVehicleSkin]
BattlePassLogic.ShowRewardVehicleSkin = function(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  local function fAllLevelFinishCallback()
    if not Module.BattlePass.Field:GetStackShowReward() then
      logerror("[BattlePassLogic] ShowRewardVehicleSkin not in show reward stage, return", iItemID, iUINameID)
      
      return
    end
    Facade.GameFlowManager:EnterSubStage(ESubStage.HallVehicle)
    local vehicleId = VehicleHelperTool.GetItemIdBySkinID(iItemID)
    if iUINameID == UIName2ID.BattlePassMain then
      Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallVehicle, "SetVehicleDisplayType", vehicleId, 2)
    else
      Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallVehicle, "SetVehicleDisplayType", vehicleId, 1)
    end
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallVehicle, "LoadVehicleLevel", iItemID, vehicleId)
    Module.Vehicle:ProcessDisposeByActorID(1)
    Module.Vehicle:SetQualityEnv(iItemID)
    Module.Vehicle:LoadVehicleFromSkinID(iItemID, 1)
  end

  Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(ESubStage.HallVehicle, true, nil, fAllLevelFinishCallback, false, 30)
end

-- Original source @BattlePassLogic.lua, lines 1340-1355.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:ShowRewardCollectionProp]
BattlePassLogic.ShowRewardCollectionProp = function(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  local gameItemRow = ItemConfigTool.GetItemConfigById(iItemID)
  if gameItemRow then
    BattlePassLogic.ShowCollectionByParam(wtUI, gameItemRow.Pictures, gameItemRow.PictureTransforms)
  end

  local function fAllLevelFinishCallback()
    if not Module.BattlePass.Field:GetStackShowReward() then
      logerror("[BattlePassLogic] ShowRewardCollectionProp not in show reward stage, return", iItemID, iUINameID)
      return
    end
    Facade.GameFlowManager:EnterSubStage(ESubStage.HallCollectionNew)
  end

  Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(ESubStage.HallCollectionNew, true, nil, fAllLevelFinishCallback, false, 30)
end

-- Original source @BattlePassLogic.lua, lines 1358-1373.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:ShowRewardHelmet]
BattlePassLogic.ShowRewardHelmet = function(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  local function fAllLevelFinishCallback()
    if not Module.BattlePass.Field:GetStackShowReward() then
      logerror("[BattlePassLogic] ShowRewardHelmet not in show reward stage, return", iItemID, iUINameID)
      
      return
    end
    Facade.GameFlowManager:EnterSubStage(ESubStage.HallBattlePass)
    BattlePassLogic.ShowActorPlat(iItemID, tItem, iUINameID, wtUI, bMoveDone)
    BattlePassLogic.SetCamera(BattlePassLogic.GetRewardDisplayType(iItemID, iUINameID))
  end

  Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(ESubStage.HallBattlePass, true, nil, fAllLevelFinishCallback, false, 30)
end

-- Original source @BattlePassLogic.lua, lines 1376-1393.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:ShowRewardBreastPlate]
BattlePassLogic.ShowRewardBreastPlate = function(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  local function fAllLevelFinishCallback()
    if not Module.BattlePass.Field:GetStackShowReward() then
      logerror("[BattlePassLogic] ShowRewardBreastPlate not in show reward stage, return", iItemID, iUINameID)
      
      return
    end
    Facade.GameFlowManager:EnterSubStage(ESubStage.HallBattlePass)
    BattlePassLogic.SetCamera(BattlePassLogic.GetRewardDisplayType(iItemID, iUINameID))
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallBattlePass, "SetDisplayBreastPlate", tostring(iItemID))
    Module.BattlePass.Field:SetCurrShowWeaponSkinID(-1)
  end

  Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(ESubStage.HallBattlePass, true, nil, fAllLevelFinishCallback, false, 30)
end

-- Original source @BattlePassLogic.lua, lines 1396-1413.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:ShowRewardChestHanging]
BattlePassLogic.ShowRewardChestHanging = function(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  local function fAllLevelFinishCallback()
    if not Module.BattlePass.Field:GetStackShowReward() then
      logerror("[BattlePassLogic] ShowRewardChestHanging not in show reward stage, return", iItemID, iUINameID)
      
      return
    end
    Facade.GameFlowManager:EnterSubStage(ESubStage.HallBattlePass)
    BattlePassLogic.SetCamera(BattlePassLogic.GetRewardDisplayType(iItemID, iUINameID))
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallBattlePass, "SetDisplayChestHanging", tostring(iItemID))
    Module.BattlePass.Field:SetCurrShowWeaponSkinID(-1)
  end

  Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(ESubStage.HallBattlePass, true, nil, fAllLevelFinishCallback, false, 30)
end

-- Original source @BattlePassLogic.lua, lines 1416-1433.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:ShowRewardBag]
BattlePassLogic.ShowRewardBag = function(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  local function fAllLevelFinishCallback()
    if not Module.BattlePass.Field:GetStackShowReward() then
      logerror("[BattlePassLogic] ShowRewardBag not in show reward stage, return", iItemID, iUINameID)
      
      return
    end
    Facade.GameFlowManager:EnterSubStage(ESubStage.HallBattlePass)
    BattlePassLogic.SetCamera(BattlePassLogic.GetRewardDisplayType(iItemID, iUINameID))
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallBattlePass, "SetDisplayBag", tostring(iItemID))
    Module.BattlePass.Field:SetCurrShowWeaponSkinID(-1)
  end

  Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(ESubStage.HallBattlePass, true, nil, fAllLevelFinishCallback, false, 30)
end

-- Original source @BattlePassLogic.lua, lines 1436-1451.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:ShowRewardMedicine]
BattlePassLogic.ShowRewardMedicine = function(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  local function fAllLevelFinishCallback()
    if not Module.BattlePass.Field:GetStackShowReward() then
      logerror("[BattlePassLogic] ShowRewardMedicine not in show reward stage, return", iItemID, iUINameID)
      
      return
    end
    Facade.GameFlowManager:EnterSubStage(ESubStage.HallBattlePass)
    BattlePassLogic.ShowActorPlat(iItemID, tItem, iUINameID, wtUI, bMoveDone)
    BattlePassLogic.SetCamera(BattlePassLogic.GetRewardDisplayType(iItemID, iUINameID))
  end

  Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(ESubStage.HallBattlePass, true, nil, fAllLevelFinishCallback, false, 30)
end

-- Original source @BattlePassLogic.lua, lines 1454-1469.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:ShowRewardCash]
BattlePassLogic.ShowRewardCash = function(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  local function fAllLevelFinishCallback()
    if not Module.BattlePass.Field:GetStackShowReward() then
      logerror("[BattlePassLogic] ShowRewardCash not in show reward stage, return", iItemID, iUINameID)
      
      return
    end
    Facade.GameFlowManager:EnterSubStage(ESubStage.HallBattlePass)
    BattlePassLogic.SetCamera(BattlePassLogic.GetRewardDisplayType(iItemID, iUINameID))
    BattlePassLogic.ShowActorPlat(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  end

  Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(ESubStage.HallBattlePass, true, nil, fAllLevelFinishCallback, false, 30)
end

-- Original source @BattlePassLogic.lua, lines 1472-1487.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:ShowRewardMandelActivity]
BattlePassLogic.ShowRewardMandelActivity = function(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  local function fAllLevelFinishCallback()
    if not Module.BattlePass.Field:GetStackShowReward() then
      logerror("[BattlePassLogic] ShowRewardMandelActivity not in show reward stage, return", iItemID, iUINameID)
      
      return
    end
    Facade.GameFlowManager:EnterSubStage(ESubStage.HallBattlePass)
    BattlePassLogic.SetCamera(BattlePassLogic.GetRewardDisplayType(iItemID, iUINameID))
    BattlePassLogic.ShowActorPlat(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  end

  Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(ESubStage.HallBattlePass, true, nil, fAllLevelFinishCallback, false, 30)
end

-- Original source @BattlePassLogic.lua, lines 1490-1504.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:ShowRewardHeroProp]
BattlePassLogic.ShowRewardHeroProp = function(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  local function fAllLevelFinishCallback()
    if not Module.BattlePass.Field:GetStackShowReward() then
      logerror("[BattlePassLogic] ShowRewardHeroProp not in show reward stage, return", iItemID, iUINameID)
      
      return
    end
    Facade.GameFlowManager:EnterSubStage(ESubStage.HallBattlePass)
    BattlePassLogic.ShowActorPlat(iItemID, tItem, iUINameID, wtUI, bMoveDone)
    BattlePassLogic.SetCamera(BattlePassLogic.GetRewardDisplayType(iItemID, iUINameID))
  end

  Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(ESubStage.HallBattlePass, true, nil, fAllLevelFinishCallback, false, 30)
end

-- Original source @BattlePassLogic.lua, lines 1507-1522.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:ShowRewardLogisticsDocument]
BattlePassLogic.ShowRewardLogisticsDocument = function(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  local function fAllLevelFinishCallback()
    if not Module.BattlePass.Field:GetStackShowReward() then
      logerror("[BattlePassLogic] ShowRewardLogisticsDocument not in show reward stage, return", iItemID, iUINameID)
      
      return
    end
    Facade.GameFlowManager:EnterSubStage(ESubStage.HallBattlePass)
    BattlePassLogic.SetCamera(BattlePassLogic.GetRewardDisplayType(iItemID, iUINameID))
    BattlePassLogic.ShowActorPlat(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  end

  Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(ESubStage.HallBattlePass, true, nil, fAllLevelFinishCallback, false, 30)
end

-- Original source @BattlePassLogic.lua, lines 1525-1533.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:ShowCollectionByParam]
BattlePassLogic.ShowCollectionByParam = function(wtUI, imagePaths, imageTransforms)
  local wtImg1 = wtUI:GetCollectionImage1()
  local wtImg2 = wtUI:GetCollectionImage2()
  local wtImg3 = wtUI:GetCollectionImage3()
  local wtImg2Box = wtUI:GetCollectionImage2Box()
  local wtImgPanel = wtUI:GetCollectionPanel()
  wtImgPanel:SelfHitTestInvisible()
  Module.Collection:SetBackgroundImg({
    wtImg1,
    wtImg2,
    wtImg3
  }, true, Module.CDNIcon.Config.ECdnTagEnum.BattlePass, nil, imagePaths, wtImg2Box, imageTransforms)
end

-- Original source @BattlePassLogic.lua, lines 1536-1549.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:ShowRewardOthers]
BattlePassLogic.ShowRewardOthers = function(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  local function fAllLevelFinishCallback()
    if not Module.BattlePass.Field:GetStackShowReward() then
      logerror("[BattlePassLogic] ShowRewardOthers not in show reward stage, return", iItemID, iUINameID)
      
      return
    end
    Facade.GameFlowManager:EnterSubStage(ESubStage.HallBattlePass)
    BattlePassLogic.SetCamera(BattlePassLogic.GetRewardDisplayType(iItemID, iUINameID))
  end

  Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(ESubStage.HallBattlePass, true, nil, fAllLevelFinishCallback, false, 30)
end

-- Original source @BattlePassLogic.lua, lines 1551-1594.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:ShowActorPlat]
BattlePassLogic.ShowActorPlat = function(iItemID, tItem, iUINameID, wtUI, bMoveDone)
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallBattlePass, "DestroyItemHelmet")
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallBattlePass, "DestroyItemMedicine")
  BattlePassLogic.SetBGActorShow("BPSpray06", false)
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallBattlePass, "SetActorHiddenInGameByTag", "BattlePassMandelActivity", true)
  BattlePassLogic.SetBGActorShow("BPSprayLogisticsDocument", false)
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallBattlePass, "DestroyItemHeroProp")
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallBattlePass, "ResetDisplayHeroWeapon")
  if tItem.itemMainType == EItemType.Equipment and tItem.itemSubType == EEquipmentType.Helmet then
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallBattlePass, "SetDisplayItemHelmet", tostring(iItemID))
  elseif tItem.itemMainType == EItemType.Medicine then
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallBattlePass, "SetDisplayItemMedicinel", tostring(iItemID))
  elseif iItemID == 17888808889 then
    BattlePassLogic.SetBGActorShow("BPSpray06", true)
  elseif StoreLogic.IsActivityMandelBrick(iItemID) then
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallBattlePass, "SetActorHiddenInGameByTag", "BattlePassMandelActivity", false)
  elseif iItemID == 35010000001 then
    BattlePassLogic.SetBGActorShow("BPSprayLogisticsDocument", true)
  elseif tItem.itemMainType == EItemType.WeaponSkin and tItem.itemSubType == ItemConfig.EWeaponItemType.HeroProp then
    local NameIDParam = 0
    if iUINameID == UIName2ID.BattlePassMain then
      NameIDParam = 1
    elseif iUINameID == UIName2ID.BattlePassReward then
      NameIDParam = 2
    end
    local ItemSkin = ItemHelperTool.MPSkinItemToItemSkin(tItem)
    local weaponDesc = WeaponAssemblyTool.PropInfo_To_Desc(ItemSkin.rawPropInfo)
    if not weaponDesc then
      logerror("BattlepassLogic ShowRewardHeroProp weaponDesc is nil! item id=" .. ItemSkin.id)
      return
    end
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallBattlePass, "SetDisplayHeroWeapon", weaponDesc, true, NameIDParam)
    Module.BattlePass.Field:SetCurrShowWeaponSkinID(iItemID)
  end
end

-- Original source @BattlePassLogic.lua, lines 1598-1604.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:GetBPDisplayCtrl]
BattlePassLogic.GetBPDisplayCtrl = function()
  return Facade.HallSceneManager:GetSceneCtrlBySubStage(ESubStage.HallBattlePass)
end

-- Original source @BattlePassLogic.lua, lines 1607-1616.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:CloseCollectionUI]
BattlePassLogic.CloseCollectionUI = function(wtUI)
  local wtImg1 = wtUI:GetCollectionImage1()
  local wtImg2 = wtUI:GetCollectionImage2()
  local wtImg3 = wtUI:GetCollectionImage3()
  local wtImgPanel = wtUI:GetCollectionPanel()
  wtImg1:Collapsed()
  wtImg2:Collapsed()
  wtImg3:Collapsed()
  wtImgPanel:Collapsed()
end

-- Original source @BattlePassLogic.lua, lines 1619-1631.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:SeasonEndBuyPrompt]
BattlePassLogic.SeasonEndBuyPrompt = function()
  if Server.BattlePassServer:IsSeasonEnd() then
    Module.CommonTips:ShowSimpleTip(Module.BattlePass.Config.Loc.SeasonEnd)
    return true
  end
  if Server.BattlePassServer:IsSeasonEndAfter5M() then
    Module.CommonTips:ShowSimpleTip(Module.BattlePass.Config.Loc.SeasonEndAfter5MBanBuy)
    return true
  end
  return false
end

-- Original source @BattlePassLogic.lua, lines 1634-1641.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:SeasonEndPrompt]
BattlePassLogic.SeasonEndPrompt = function()
  if Server.BattlePassServer:IsSeasonEnd() then
    Module.CommonTips:ShowSimpleTip(Module.BattlePass.Config.Loc.SeasonEnd)
    return true
  end
  return false
end

-- Original source @BattlePassLogic.lua, lines 1645-1675.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:ShowSpecialRewardGet]
BattlePassLogic.ShowSpecialRewardGet = function(tRewardList)
  local vehicleSkinList = {}
  local vehilceList = {}
  for index, tReward in pairs(tRewardList) do
    if tReward then
      local tItem = ItemBase:NewIns(tReward.iID)
      if not tItem or tItem.itemMainType == EItemType.Hero then
      elseif tItem.itemMainType == EItemType.Fashion then
      elseif tItem.itemMainType == EItemType.HeroAccessory and tItem.itemSubType == EHeroAccessroy.Card then
      elseif tItem.itemMainType == EItemType.VehicleSkin then
        table.insert(vehicleSkinList, tItem)
      elseif tItem.itemMainType == EItemType.Vehicle then
        table.insert(vehilceList, tItem)
      end
    end
  end
  if vehicleSkinList and next(vehicleSkinList) then
    Module.Reward:OpenVehicleSkinGainPop(vehicleSkinList)
  end
  if vehilceList and next(vehilceList) then
    Module.Reward:OpenVehicleSkinGainPop(vehilceList)
  end
end

-- Original source @BattlePassLogic.lua, lines 1679-1693.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:IsShowSpecialRewardGet]
BattlePassLogic.IsShowSpecialRewardGet = function(iID, iType)
  local tItem = ItemBase:NewIns(iID)
  if tItem and (tItem.itemMainType == EItemType.Hero or tItem.itemMainType == EItemType.HeroAccessory and tItem.itemSubType == EHeroAccessroy.Card and iType == 1 or tItem.itemMainType == EItemType.Fashion or tItem.itemMainType == EItemType.VehicleSkin) then
    return true
  end
  return false
end

-- Original source @BattlePassLogic.lua, lines 1697-1721.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:ShowLevelRewardGeneral]
BattlePassLogic.ShowLevelRewardGeneral = function(iLevelBegin, iLevenEnd)
  local tRewardSpecialShow = {}
  local itemList = {}
  local tRewardSummary = BattlePassLogic.GetRewardSummaryByCurrPayType(iLevelBegin + 1, iLevenEnd)
  for iID, iCount in pairs(tRewardSummary) do
    if iID ~= nil and iCount ~= nil then
      local item = ItemBase:New(iID, iCount)
      table.insert(itemList, item)
      if BattlePassLogic.IsShowSpecialRewardGet(iID) then
        table.insert(tRewardSpecialShow, {iID = iID})
      end
    end
  end
  BattlePassLogic.ShowSpecialRewardGet(tRewardSpecialShow)
end

-- Original source @BattlePassLogic.lua, lines 1728-1750.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:GetRewardSummaryByCurrPayType]
BattlePassLogic.GetRewardSummaryByCurrPayType = function(iLevelA, iLevelB, bLevel)
  local tRewardSummary
  local ePayType = Server.BattlePassServer:GetPayType()
  if ePayType == BattlePassType.BATTLE_PASS_TYPE_BASE then
    tRewardSummary = Server.BattlePassServer:GetRewardSummary(iLevelA, iLevelB, {
      [EBattlePassRewardType.Free] = 1
    }, bLevel)
  end
  if ePayType == BattlePassType.BATTLE_PASS_TYPE_SOL then
    tRewardSummary = Server.BattlePassServer:GetRewardSummary(iLevelA, iLevelB, {
      [EBattlePassRewardType.Free] = 1,
      [EBattlePassRewardType.Pay] = 1,
      [EBattlePassRewardType.SOL] = 1
    }, bLevel)
  end
  if ePayType == BattlePassType.BATTLE_PASS_TYPE_MP then
    tRewardSummary = Server.BattlePassServer:GetRewardSummary(iLevelA, iLevelB, {
      [EBattlePassRewardType.Free] = 1,
      [EBattlePassRewardType.Pay] = 1,
      [EBattlePassRewardType.MP] = 1
    }, bLevel)
  end
  if ePayType == BattlePassType.BATTLE_PASS_TYPE_UNIVERSAL then
    tRewardSummary = Server.BattlePassServer:GetRewardSummary(iLevelA, iLevelB, nil, bLevel)
  end
  return tRewardSummary
end

-- Original source @BattlePassLogic.lua, lines 1753-1766.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:GetMainShowRewardByLevel]
BattlePassLogic.GetMainShowRewardByLevel = function(iLevel)
  local tResult = {}
  local tReward = Server.BattlePassServer:GetRewardByLevel(iLevel)
  local iIndex = 1
  for key, tRewardItem in pairs(tReward) do
    if Server.BattlePassServer:IsRewardMainShow(tRewardItem) then
      tResult[iIndex] = tRewardItem
      iIndex = iIndex + 1
    end
  end
  return tResult
end

-- Original source @BattlePassLogic.lua, lines 1769-1782.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:GetMainShowRewardCircle]
BattlePassLogic.GetMainShowRewardCircle = function()
  local tResult = {}
  local tReward = Server.BattlePassServer:GetCircleReward()
  local iIndex = 1
  for key, tRewardItem in pairs(tReward) do
    if Server.BattlePassServer:IsRewardMainShow(tRewardItem) then
      tResult[iIndex] = tRewardItem
      iIndex = iIndex + 1
    end
  end
  return tResult
end

-- Original source @BattlePassLogic.lua, lines 1784-1809.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:GetMainRewardItemByPositionIndex]
BattlePassLogic.GetMainRewardItemByPositionIndex = function(iPosition, iIndex)
  local tReward = {}
  local iMaxLevel = Server.BattlePassServer:GetCurrMaxRewardLevel()
  local iMaxPosition = Server.BattlePassServer:GetPositionByRewardLevel(iMaxLevel)
  if iPosition <= iMaxPosition then
    local iLevel = Server.BattlePassServer:GetRewardLevelByPosition(iPosition)
    tReward = BattlePassLogic.GetMainShowRewardByLevel(iLevel)
  end
  if not tReward then
    logerror("tReward nil")
    return nil
  end
  for i, tRewardSingle in ipairs(tReward) do
    if i == iIndex + 1 then
      return tRewardSingle
    end
  end
  return nil
end

-- Original source @BattlePassLogic.lua, lines 1811-1829.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:GetMainRewardListByPosition]
BattlePassLogic.GetMainRewardListByPosition = function(iPosition)
  local tReward = {}
  local iMaxLevel = Server.BattlePassServer:GetCurrMaxRewardLevel()
  local iMaxPosition = Server.BattlePassServer:GetPositionByRewardLevel(iMaxLevel)
  if iPosition <= iMaxPosition then
    local iLevel = Server.BattlePassServer:GetRewardLevelByPosition(iPosition)
    tReward = BattlePassLogic.GetMainShowRewardByLevel(iLevel)
  end
  if not tReward then
    logerror("tReward nil, position=", iPosition)
    return nil
  end
  return tReward
end

-- Original source @BattlePassLogic.lua, lines 1831-1918.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:GetMainFirstShowRewardPosByParam]
BattlePassLogic.GetMainFirstShowRewardPosByParam = function(iArgLevel, iArgIndex)
  local iPosRet = 1
  local iIndexRet = 0
  local iJumpPosRet = 1
  local iCurrLevel = Server.BattlePassServer:GetLevel()
  local bSkipLevel = false
  local bNextSkipLevel = false
  local pos = Server.BattlePassServer:GetPositionByRewardLevel(iCurrLevel)
  if pos == nil then
    bSkipLevel = true
  end
  local posNext = Server.BattlePassServer:GetPositionByRewardLevel(iCurrLevel + 1)
  if posNext == nil then
    bNextSkipLevel = true
  end
  if iArgLevel == nil or iArgIndex == nil or iArgLevel <= 0 or iArgIndex < 0 then
    local iMaxLevel = Server.BattlePassServer:GetCurrMaxRewardLevel()
    local iJumpLevel = 0
    if iCurrLevel >= iMaxLevel then
      iJumpLevel = iMaxLevel
    else
      iJumpLevel = iCurrLevel
    end
    if not bSkipLevel then
      iJumpPosRet = Server.BattlePassServer:GetMainNearPosByLevel(iJumpLevel)
    else
      iJumpPosRet = Server.BattlePassServer:GetMainNearPosByLevel(iJumpLevel + 1)
    end
    if 0 < iJumpPosRet then
      if bSkipLevel then
        iPosRet = iJumpPosRet
        iIndexRet = 0
      else
        iPosRet = Server.BattlePassServer:GetMainNearPosByLevel(iJumpLevel + 1)
        iIndexRet = 0
      end
    else
      iPosRet = 1
      iIndexRet = 0
      iJumpPosRet = 1
    end
  else
    local iMaxLevel = Server.BattlePassServer:GetCurrMaxRewardLevel()
    if iArgLevel > iMaxLevel then
      local iMaxPosition = Server.BattlePassServer:GetPositionByRewardLevel(iMaxLevel)
      if iMaxPosition == nil or iMaxPosition <= 0 then
        iJumpPosRet = 1
        iPosRet = 1
        iIndexRet = 0
      else
        iJumpPosRet = iMaxPosition
        iPosRet = iJumpPosRet
        iIndexRet = iArgIndex - 1
        iIndexRet = BattlePassLogic.GetMainCurrIndexByAllIndex(iJumpPosRet, iIndexRet)
      end
    else
      iJumpPosRet = Server.BattlePassServer:GetMainNearPosByLevel(iArgLevel)
      if 0 < iJumpPosRet then
        iPosRet = iJumpPosRet
        iIndexRet = iArgIndex - 1
        iIndexRet = BattlePassLogic.GetMainCurrIndexByAllIndex(iJumpPosRet, iIndexRet)
      else
        iJumpPosRet = 1
        iPosRet = 1
        iIndexRet = 0
      end
    end
  end
  return iPosRet, iIndexRet, iJumpPosRet
end

-- Original source @BattlePassLogic.lua, lines 1920-1931.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:GetMainFirstShowRewardIDByParam]
BattlePassLogic.GetMainFirstShowRewardIDByParam = function(iArgLevel, iArgIndex)
  local iSelectedPosition, iSelectedIndex, iJumpPosition = BattlePassLogic.GetMainFirstShowRewardPosByParam(iArgLevel, iArgIndex)
  local wtItemClick = BattlePassLogic.GetMainRewardItemByPositionIndex(iSelectedPosition, iSelectedIndex)
  if not wtItemClick then
    logerror("_OnEventBattlePassRewardItemClick position", iSelectedPosition, "nil, no reward")
    return -1
  end
  return wtItemClick.iID
end

-- Original source @BattlePassLogic.lua, lines 1933-1974.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:GetMainCurrIndexByAllIndex]
BattlePassLogic.GetMainCurrIndexByAllIndex = function(pos, index)
  index = index + 1
  local level = Server.BattlePassServer:GetRewardLevelByPosition(pos)
  if not level or level < 1 then
    logerror("GetMainCurrIndexByAllIndex level nil, pos=", pos, "level=", level)
    return 0
  end
  local rewardList = Server.BattlePassServer:GetRewardByLevel(level)
  if not rewardList then
    logerror("GetMainCurrIndexByAllIndex reward nil, pos=", pos, "level=", level)
    return 0
  end
  local reward = rewardList[index]
  if not reward then
    logerror("GetMainCurrIndexByAllIndex reward nil, pos=", pos, "index=", index)
    return 0
  end
  local rewardID = reward.iID
  local rewardListCurr = BattlePassLogic.GetMainRewardListByPosition(pos)
  if not rewardListCurr then
    logerror("GetMainCurrIndexByAllIndex rewardListCurr nil, pos=", pos)
    return 0
  end
  local iIndexCurr = 0
  for i, rewardCurr in ipairs(rewardListCurr) do
    if rewardCurr.iID == rewardID then
      iIndexCurr = i
      break
    end
  end
  logerror("GetMainCurrIndexByAllIndex pos=", pos, "index=", index, "rewardID=", rewardID, "iIndexCurr=", iIndexCurr)
  return iIndexCurr - 1
end

-- Original source @BattlePassLogic.lua, lines 1983-1985.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:OnLoadingGame2FrontendProcess]
BattlePassLogic.OnLoadingGame2FrontendProcess = function()
  BattlePassLogic.PreLoad()
end

-- Original source @BattlePassLogic.lua, lines 1987-1988.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:OnLoadingFrontend2GameProcess]
BattlePassLogic.OnLoadingFrontend2GameProcess = function()
end

-- Original source @BattlePassLogic.lua, lines 1990-2001.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:PreLoad]
BattlePassLogic.PreLoad = function()
  local loadingUIIdList = {
    UIName2ID.BattlePassStack,
    UIName2ID.BattlePassMain,
    UIName2ID.BattlePassBranch,
    UIName2ID.BattlePassReward,
    UIName2ID.BattlePassMainItem,
    UIName2ID.BattlePassRewardItem
  }
  Facade.UIManager:PreloadLoadingUIAssetListObsolete(loadingUIIdList)
end

-- Original source @BattlePassLogic.lua, lines 2004-2006.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:PlayVideo]
BattlePassLogic.PlayVideo = function(wtUI, fEndProcess)
  Module.CommonWidget:ShowFullScreenVideoView(Server.BattlePassServer:GetVideoRowName(), false, true, fEndProcess, wtUI, 3, 5)
end

-- Original source @BattlePassLogic.lua, lines 2009-2026.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:HidePlatReward]
BattlePassLogic.HidePlatReward = function()
  Module.BattlePass.Field:SetSprayDissolve(0)
  Module.BattlePass.Field:StopSprayTick()
  BattlePassLogic.SetBGActorShow("BPSpray01", false)
  BattlePassLogic.SetBGActorShow("BPSpray02", false)
  BattlePassLogic.SetBGActorShow("BPSpray02", false)
  BattlePassLogic.SetBGActorShow("BPSpray03", false)
  BattlePassLogic.SetBGActorShow("BPSpray03", false)
  BattlePassLogic.SetBGActorShow("BPSpray04", false)
  BattlePassLogic.SetBGActorShow("BPSpray05", false)
end

-- Original source @BattlePassLogic.lua, lines 2029-2031.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:ChangeLightGroup]
BattlePassLogic.ChangeLightGroup = function(lightGroupName)
  LightUtil.ActiveLightGroupOnly(lightGroupName)
end

-- Original source @BattlePassLogic.lua, lines 2034-2063.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:GetOpenStackUIShowItemID]
BattlePassLogic.GetOpenStackUIShowItemID = function(UINameID, param1, param2)
  if UINameID == UIName2ID.BattlePassMain then
    if Module.BattlePass.Field:GetMainLastItemID() > 0 then
      return Module.BattlePass.Field:GetMainLastItemID()
    else
      local iMainItemID = Module.BattlePass.Field:GetMainPreCalcFirstInItemID()
      if 0 < iMainItemID then
        return iMainItemID
      else
        return BattlePassLogic.GetMainFirstShowRewardIDByParam(param1, param2)
      end
    end
  elseif UINameID == UIName2ID.BattlePassReward then
    if 0 < Module.BattlePass.Field:GetRewardLastItemID() then
      return Module.BattlePass.Field:GetRewardLastItemID()
    else
      local iMainItemID = Module.BattlePass.Field:GetRewardPreCalcFirstInItemID()
      if 0 < iMainItemID then
        return iMainItemID
      else
        local _, tRewardIDSort = Server.BattlePassServer:GetRewardSortedTable(EBattlePassRewardType.Pay)
        for _, tRewardIDSortSingle in pairs(tRewardIDSort) do
          return tRewardIDSortSingle.id
        end
      end
    end
  else
    return -1
  end
end

-- Original source @BattlePassLogic.lua, lines 2066-2084.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:MobileLightChange]
BattlePassLogic.MobileLightChange = function(iItemID)
  local tItem = ItemBase:NewIns(iItemID)
  if not IsHD() then
    if tItem.itemMainType == EItemType.Equipment and tItem.itemSubType == EEquipmentType.Helmet or tItem.itemMainType == EItemType.Medicine or iItemID == 17888808889 or StoreLogic.IsActivityMandelBrick(iItemID) or iItemID == 35010000001 or tItem.itemMainType == EItemType.WeaponSkin and tItem.itemSubType == ItemConfig.EWeaponItemType.HeroProp then
      BattlePassLogic.ChangeLightGroup("BattlePassDisplay_Equipment")
    elseif tItem.itemMainType ~= EItemType.Hero and tItem.itemMainType ~= EItemType.VehicleSkin and tItem.itemMainType ~= EItemType.Fashion and (tItem.itemMainType ~= EItemType.HeroAccessory or tItem.itemSubType ~= EHeroAccessroy.AnimShow) then
      BattlePassLogic.ChangeLightGroup("BattlePassDisplay_Main")
    end
  end
end

-- Original source @BattlePassLogic.lua, lines 2087-2117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:BattlePassOpenReward]
BattlePassLogic.BattlePassOpenReward = function(tItemIDList, bOpenReward, sOpenRewardTitle, bSpecialReward)
  local tItemList = {}
  for index, reward in pairs(tItemIDList) do
    if reward.iID and reward.iCount then
      local item = ItemBase:New(reward.iID, reward.iCount)
      if item.itemMainType == EItemType.WeaponSkin then
        local itemWeapon
        itemWeapon = Server.CollectionServer:GetWeaponSkinIfExists(reward.iID)
        if itemWeapon == nil then
          local propInfo = {
            id = reward.iID,
            gid = 0,
            num = reward.iCount
          }
          itemWeapon = ItemHelperTool.CreateItemByPropInfo(propInfo)
        end
        table.insert(tItemList, itemWeapon)
      else
        table.insert(tItemList, item)
      end
    end
  end
  if bSpecialReward then
    Module.Reward:OpenSpecialRewardPanel(tItemList)
  end
  if bOpenReward then
    Module.Reward:OpenRewardPanel(sOpenRewardTitle, nil, tItemList)
  end
end

-- Original source @BattlePassLogic.lua, lines 2120-2129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:SetBGActorShow]
BattlePassLogic.SetBGActorShow = function(sKey, bShow)
  local HallSceneBGManager = UHallSceneBGManager.Get(GetWorld())
  if not HallSceneBGManager then
    return
  end
  local bgActor = HallSceneBGManager:GetRegisteredSceneBGActor(sKey)
  if bgActor then
    bgActor:SetActorHiddenInGame(not bShow)
  end
end

-- Original source @BattlePassLogic.lua, lines 2131-2135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:ExitShowReward]
BattlePassLogic.ExitShowReward = function()
  Module.BattlePass.Field:SetLastSelectRewardDisplayType(nil)
  Module.BattlePass.Field:SetLastClickItemTime(0)
end

-- Original source @BattlePassLogic.lua, lines 2137-2141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:HideShowReward]
BattlePassLogic.HideShowReward = function()
  Module.BattlePass.Field:SetWillShowRewardID(nil)
  Module.BattlePass.Field:SetWillShowRewardUINameID(nil)
  Module.BattlePass.Field:SetWillShowRewardUI(nil)
end

-- Original source @BattlePassLogic.lua, lines 2143-2168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:RefreshDownload]
BattlePassLogic.RefreshDownload = function(iItemID, iUINameID, wtUI)
  local sCategary = BattlePassLogic.GetDownloadCategary(iItemID, iUINameID, wtUI)
  if sCategary == nil then
    return
  end
  if wtUI.TrySetDownloadWidgetVisible == nil then
    return
  end
  if sCategary == "None" then
    wtUI:TrySetDownloadWidgetVisible(false)
    return
  end
  local bDownloaded = wtUI.TryInitModuleKey and wtUI:TryInitModuleKey(sCategary)
  if bDownloaded == nil then
    bDownloaded = true
  end
  if bDownloaded then
    wtUI:TrySetDownloadWidgetVisible(false)
  else
    wtUI:TrySetDownloadWidgetVisible(true)
  end
end

-- Original source @BattlePassLogic.lua, lines 2171-2173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.Logic.BattlePassLogic][string:GetDownloadCategary]
BattlePassLogic.GetDownloadCategary = function(iItemID, iUINameID, wtUI)
  return Module.ExpansionPackCoordinator:GetDownloadCategary(iItemID)
end

return BattlePassLogic
