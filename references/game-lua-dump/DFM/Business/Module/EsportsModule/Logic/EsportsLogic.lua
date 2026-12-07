-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.EsportsModule.Logic.EsportsLogic
-- Debug sources: @EsportsLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local EsportsLogic = {}

-- Original source @EsportsLogic.lua, lines 19-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.Logic.EsportsLogic][string:ShowMainPanelProcess]
EsportsLogic.ShowMainPanelProcess = function(...)
end

-- Original source @EsportsLogic.lua, lines 30-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.Logic.EsportsLogic][string:OnMainPanelCreateFinished]
EsportsLogic.OnMainPanelCreateFinished = function(uiIns)
  Module.Esports.Field:SetMainPanel(uiIns)
end

-- Original source @EsportsLogic.lua, lines 34-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.Logic.EsportsLogic][string:CloseMainPanelProcess]
EsportsLogic.CloseMainPanelProcess = function()
end

-- Original source @EsportsLogic.lua, lines 45-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.Logic.EsportsLogic][string:DoBuyMallGifts]
EsportsLogic.DoBuyMallGifts = function(shopData, finishCallback)
  if not shopData then
    logerror("[EsportsLogic] DoBuyMallGifts shopData is nil")
    return
  end
  if IsMobile() and IsBuildRegionGA() and Module.Pay:IsGetProductInfoLoading() then
    logerror("[EsportsLogic] DoBuyMallGifts IsGetProductInfoLoading")
    return
  end

  local function _doFinishCallback()
    if finishCallback then
      finishCallback()
    end
  end

  if shopData.IsCash > 0 then
    local bLimited = StoreLogic.GetMallGiftIsBuyLimitedByShopData(shopData)
    if bLimited == false then
      local function payCallBack()
        if shopData.ProductID ~= nil then
          local bGoStoreServer = true
          
          if Server.PayServer:IsGarenaEnable() then
            Module.Pay:PayGoods(shopData.ProductID)
            bGoStoreServer = false
          end
          if Server.PayServer:IsCentauriEnable() and Server.SDKInfoServer:IsAndroidSelfPublishChannel() then
            Module.Pay:Pay(shopData.ProductID)
            bGoStoreServer = false
          end
          if bGoStoreServer then
            local goods_id = shopData.GoodsId
            local product_id = shopData.ProductID
            local businessID = Module.Pay:GetBusinessId()
            local payChannel = Server.PayServer:GetPayChannel()
            Module.Reward:EnableNTFCall("Hero", false)
            Server.StoreServer:SendShopBuyBuyMallGiftUseCashReq(goods_id, product_id, businessID, payChannel)
          end
        end
      end
      
      local function payCallBackLimit()
        _doFinishCallback()
      end
      
      Server.PayServer:ReqPayQueryMidasRiskInfo(EFlexiblePaymentLimitType.Store, payCallBack, payCallBackLimit)
    else
      Module.CommonTips:ShowSimpleTip(Module.Store.Config.Loc.BuyLimit)
    end
  else
    local goods_id = shopData.GoodsId
    local price = shopData.Price
    local currency_type = shopData.CurrencyType
    local currecny = Module.Currency:GetNumByItemId(currency_type)
    local consumerCouponNum = 0
    if currency_type == ECurrencyItemId.BindDiamond then
      consumerCouponNum = StoreLogic.GetConsumerCouponNum()
    end
    local currency_type_sub = StoreLogic.GetSubstituteCurrencyItemID()
    local currecny_sub = Module.Currency:GetNumByItemId(currency_type_sub)
    local fee = 0
    local fee_sub = 0
    local bMoneyEnough = false
    if price <= currecny + consumerCouponNum then
      bMoneyEnough = true
      if price <= currecny then
        fee = price
      else
        fee = currecny
        fee_sub = price - currecny
      end
    elseif currency_type ~= currency_type_sub and price <= currecny + currecny_sub + consumerCouponNum then
      bMoneyEnough = true
      fee = currecny
      fee_sub = price - currecny
    end
    if bMoneyEnough then
      local function payCallBack()
        Module.Reward:EnableNTFCall("Hero", false)
        
        Server.StoreServer:SendShopBuyBuyMallGiftReq(goods_id, currency_type, fee, currency_type_sub, fee_sub, 1)
        _doFinishCallback()
      end
      
      local function payCallBackLimit()
        _doFinishCallback()
      end
      
      if currency_type == ECurrencyItemId.Diamond and 0 < fee or currency_type_sub == ECurrencyItemId.Diamond and 0 < fee_sub then
        Server.PayServer:ReqPayQueryMidasRiskInfo(EFlexiblePaymentLimitType.Store, payCallBack, payCallBackLimit)
      else
        payCallBack()
      end
    else
      loginfo("[EsportsLogic] DoBuyMallGifts NotEnoughMoney currecny:" .. currecny)
      do
        local showStr = StoreConfig.Loc.RechargeTipsWindowGoToChargeView
        local confirmStr = StoreConfig.Loc.StoreMainTabRecharge
        
        local function _rechargeCancelHandle()
          _doFinishCallback()
        end
        
        local function _rechargeConfirmHandle()
          Module.Store:ShowStoreRechargeMainPanle()
          _doFinishCallback()
        end
        
        Module.CommonTips:ShowConfirmWindow(showStr, _rechargeConfirmHandle, _rechargeCancelHandle, nil, confirmStr)
        return
      end
    end
  end
end

-- Original source @EsportsLogic.lua, lines 184-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.Logic.EsportsLogic][string:ShowCardDetailPop]
EsportsLogic.ShowCardDetailPop = function(itemBase)
  Facade.UIManager:AsyncShowUI(UIName2ID.EsportsReelBettingCardDetail, nil, nil, {itemBase = itemBase})
end

-- Original source @EsportsLogic.lua, lines 190-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.Logic.EsportsLogic][string:ShowSupportPopProcess]
EsportsLogic.ShowSupportPopProcess = function(teamId)
  Facade.UIManager:AsyncShowUI(UIName2ID.EsportsSupportPop, nil, nil, teamId)
end

-- Original source @EsportsLogic.lua, lines 198-268.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.Logic.EsportsLogic][string:BuildSupportTipContents]
EsportsLogic.BuildSupportTipContents = function(teamId, type)
  local tipIndex = 53
  if type == 2 then
    tipIndex = 54
  end
  local teamStuct = TournamentTeamInfoStruct.MakeByTeamID(teamId)
  if not teamStuct then
    logerror("EsportsLogic._BuildAllSupportTipContents teamStuct is nil  teamId = " .. tostring(teamId))
    return
  end
  local TipsConfigDataTable = Facade.TableManager:GetTable("TipsConfig")
  if not TipsConfigDataTable or not TipsConfigDataTable[tipIndex] then
    logerror("EsportsLogic._BuildAllSupportTipContents TipsConfigDataTable is nil")
    return
  end
  local tipsConfigDataRow = TipsConfigDataTable[tipIndex]
  local EsportsConfig = Module.Esports.Config
  local cardNameText = StringUtil.Key2StrFormat(EsportsConfig.Loc.TeamInfoCardName, {
    teamName = teamStuct:GetTeamName()
  })
  local supportNum = teamStuct:GetTeamSupportNum()
  local supportVal = teamStuct:GetGlobalTeamSupportVal()
  local bottomContent = {}
  if supportNum <= 0 then
    bottomContent = {
      id = UIName2ID.Assembled_CommonMessageTips_V13,
      data = {
        textContent = cardNameText,
        textStatus = EsportsConfig.Loc.TeamInfoCardStateLocked
      }
    }
  else
    local cardInfo = teamStuct:GetTeamCardInfo()
    if cardInfo then
      if cardInfo.isMax then
        bottomContent = {
          id = UIName2ID.Assembled_CommonMessageTips_V13,
          data = {
            textContent = cardNameText,
            textStatus = EsportsConfig.Loc.TeamInfoCardStateMaxed
          }
        }
      else
        local nextThreshold = tonumber(cardInfo.nextLevelThreshold) or 0
        bottomContent = {
          id = UIName2ID.Assembled_CommonMessageTips_V13,
          data = {
            textContent = StringUtil.Key2StrFormat(Module.Esports.Config.Loc.TeamCardLevelFormat, {
              cardName = cardNameText,
              level = cardInfo.level
            }),
            textStatus = string.format("%d/%d", supportVal, nextThreshold),
            percent = supportVal / nextThreshold
          }
        }
      end
    else
      logerror("EsportsLogic._BuildAllSupportTipContents cardInfo is nil  teamId = " .. tostring(teamId))
    end
  end
  return {
    {
      id = UIName2ID.Assembled_CommonMessageTips_V6,
      data = {
        name = tipsConfigDataRow.Title,
        desc = tipsConfigDataRow.Texts[1] or "None"
      }
    },
    bottomContent
  }
end

-- Original source @EsportsLogic.lua, lines 276-294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.Logic.EsportsLogic][string:GetScheduleDisplayName]
EsportsLogic.GetScheduleDisplayName = function(scheduleInfo)
  if not scheduleInfo then
    return ""
  end
  local stageID = Server.EsportsServer:GetScheduleStageID(scheduleInfo.schedule_id) or ""
  local nameTxt = Server.EsportsServer:GetScheduleNameLocText(scheduleInfo.schedule_id) or ""
  if not VersionUtil.IsShipping() then
    nameTxt = Server.EsportsServer:GetScheduleNameLocText(scheduleInfo.schedule_id) or ""
    nameTxt = nameTxt .. "(ScheduleID: " .. tostring(scheduleInfo.schedule_id) .. ")"
  end
  if stageID ~= "" and nameTxt ~= "" then
    return string.format("%s %s", stageID, nameTxt)
  elseif nameTxt ~= "" then
    return nameTxt
  elseif stageID ~= "" then
    return stageID
  end
  return scheduleInfo.schedule_id or ""
end

-- Original source @EsportsLogic.lua, lines 296-317.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.Logic.EsportsLogic][string:GetQualityIconColorByNum]
EsportsLogic.GetQualityIconColorByNum = function(iQuality)
  if iQuality == nil then
    logerror("[EsportsExchange] iQuality nil")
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

-- Original source @EsportsLogic.lua, lines 319-342.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.Logic.EsportsLogic][string:HandleDataChange].<upvalue:_GetPropChangeTypeName>
EsportsLogic.HandleDataChange = function(changeType)
  if changeType == PropChangeType.Add then
    return "Add"
  elseif changeType == PropChangeType.Del then
    return "Del"
  elseif changeType == PropChangeType.Modify then
    return "Modify"
  elseif changeType == PropChangeType.Move then
    return "Move"
  elseif changeType == PropChangeType.ModifyWithMove then
    return "ModifyWithMove"
  elseif changeType == PropChangeType.PropChangeNone then
    return "PropChangeNone"
  elseif changeType == PropChangeType.AddWithInstall then
    return "AddWithInstall"
  elseif changeType == PropChangeType.SendBuyMail then
    return "SendBuyMail"
  elseif changeType == PropChangeType.ReissueToMail then
    return "ReissueToMail"
  elseif changeType == PropChangeType.ConflictToMail then
    return "ConflictToMail"
  end
  return "Unknown"
end

-- Original source @EsportsLogic.lua, lines 345-502.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.Logic.EsportsLogic][string:HandleDataChange]
EsportsLogic.HandleDataChange__L345_502 = function(data_change, useVideo)
  if not data_change then
    logerror("[EsportsLogic.HandleDataChange] data_change is nil, skip")
    return
  end
  Module.Reward:EnableNTFCall("Hero", false)
  local itemList = {}
  local propChanges = data_change.prop_changes or {}
  local currencyChanges = data_change.currency_changes or {}
  loginfo("[EsportsLogic.HandleDataChange] begin - propChangeCount: ", #propChanges, " currencyChangeCount: ", #currencyChanges, " useVideo: ", useVideo == true)
  local hasSendBuyMailReward = false
  for index, propChange in ipairs(propChanges) do
    local changeType = propChange.change_type
    local changeTypeName = _GetPropChangeTypeName(changeType)
    local prop = propChange.prop
    if prop then
      local item = ItemHelperTool.CreateItemByPropInfo(prop, propChange)
      local itemID = item and item.id or prop.id
      local protocolNum = prop.num or 0
      local isDirectGainChange = changeType == PropChangeType.Add or changeType == PropChangeType.AddWithInstall or changeType == PropChangeType.PropChangeNone
      local isModifyChange = changeType == PropChangeType.Modify or changeType == PropChangeType.ModifyWithMove
      local isAddChange = isDirectGainChange
      local isEsportsCurrency = itemID ~= nil and Server.EsportsServer:IsEsportsCurrency(itemID)
      local processResult = isAddChange and "add to reward list" or "skip non-gain change"
      if isEsportsCurrency and isModifyChange then
        local delta = propChange.esports_currency_delta_client
        local ownedBefore
        if delta == nil then
          ownedBefore = Server.EsportsServer:GetCurrencyNumByItemId(itemID)
          delta = protocolNum - ownedBefore
        else
          ownedBefore = protocolNum - delta
        end
        if 0 < delta then
          item.num = delta
          isAddChange = true
          processResult = "convert Modify total to positive delta"
        else
          isAddChange = false
          processResult = "skip non-positive esports currency delta"
        end
        loginfo("[EsportsLogic.HandleDataChange] prop[", index, "] esports currency - itemID: ", itemID, " changeType: ", changeTypeName, "(", changeType, ") protocolTotal: ", protocolNum, " ownedBefore: ", ownedBefore, " delta: ", delta, " result: ", processResult)
      elseif isModifyChange then
        if 0 < protocolNum then
          item.num = protocolNum
          isAddChange = true
          processResult = "show Modify protocol num"
        else
          isAddChange = false
          processResult = "skip non-positive Modify protocol num"
        end
        loginfo("[EsportsLogic.HandleDataChange] prop[", index, "] Modify - itemID: ", itemID, " itemName: ", item and item.name, " protocolNum: ", protocolNum, " changeType: ", changeTypeName, "(", changeType, ") result: ", processResult)
      else
        if changeType == PropChangeType.SendBuyMail then
          hasSendBuyMailReward = true
          processResult = "show send mail tip"
        end
        loginfo("[EsportsLogic.HandleDataChange] prop[", index, "] - itemID: ", itemID, " itemName: ", item and item.name, " protocolNum: ", protocolNum, " changeType: ", changeTypeName, "(", changeType, ") isEsportsCurrency: ", isEsportsCurrency, " result: ", processResult)
      end
      if isAddChange and item then
        table.insert(itemList, item)
        loginfo("[EsportsLogic.HandleDataChange] prop[", index, "] added to reward list - itemID: ", item.id, " displayNum: ", item.num)
      end
    else
      logerror("[EsportsLogic.HandleDataChange] prop[", index, "] missing prop - changeType: ", changeTypeName, "(", changeType, ")")
    end
  end
  for index, currencyChange in ipairs(currencyChanges) do
    local currencyID = currencyChange.currency_id
    local delta = currencyChange.delta or 0
    if 0 < delta then
      local giftItem = ItemBase:New(currencyChange.currency_id, currencyChange.delta)
      table.insert(itemList, giftItem)
      loginfo("[EsportsLogic.HandleDataChange] currency[", index, "] added to reward list - currencyID: ", currencyID, " delta: ", delta, " srcID: ", currencyChange.src_id)
    else
      loginfo("[EsportsLogic.HandleDataChange] currency[", index, "] skipped non-positive delta - currencyID: ", currencyID, " delta: ", delta, " srcID: ", currencyChange.src_id)
    end
  end
  Server.EsportsServer:_ApplyDataChangeToCurrency(data_change)
  if hasSendBuyMailReward then
    LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.RewardInventoryIsFull)
  end
  loginfo("[EsportsLogic.HandleDataChange] reward list ready - itemCount: ", #itemList)
  for index, item in ipairs(itemList) do
    loginfo("[EsportsLogic.HandleDataChange] rewardItem[", index, "] - itemID: ", item.id, " itemName: ", item.name, " displayNum: ", item.num)
  end
  local bIsBorwerOpen = Module.GCloudSDK:IsWebBrowserOpen()
  if bIsBorwerOpen and IsHD() then
    loginfo("[EsportsLogic.HandleDataChange] display route: defer reward panel until browser closes", " - itemCount: ", #itemList)
    Module.Esports.Field:SetNeedRewardPanelItemList(itemList)
  else
    local getAniDelayTime = 2
    local getAniLastTime = 1
    local GainBundleDelayTime = 0.5
    if 1 < #itemList then
      local enablePlayFullScreenCG = UDFCommonMediaView.EnableCGMediaPlay()
      if useVideo then
        loginfo("[EsportsLogic.HandleDataChange] display route: video then delayed reward panel", " - itemCount: ", #itemList, " enableFullScreenCG: ", enablePlayFullScreenCG, " delaySeconds: 1.8")
        if enablePlayFullScreenCG then
          Facade.UIManager:AsyncShowUI(UIName2ID.CommonVideoChangeView, nil, nil, "MallGainBundle", getAniDelayTime, getAniLastTime)
        end
        Timer.DelayCall(1.8, function()
          loginfo("[EsportsLogic.HandleDataChange] open delayed reward panel - itemCount: ", #itemList)
          Module.Reward:OpenRewardPanel(Module.Store.Config.Loc.GetItemWindow, nil, itemList, nil, false, false, true)
        end)
      else
        loginfo("[EsportsLogic.HandleDataChange] display route: direct reward panel", " - itemCount: ", #itemList, " reason: multiple items without video")
        Module.Reward:OpenRewardPanel(Module.Store.Config.Loc.GetItemWindow, nil, itemList, nil, false, false, true)
      end
    else
      loginfo("[EsportsLogic.HandleDataChange] display route: direct reward panel", " - itemCount: ", #itemList, " reason: zero or one item")
      Module.Reward:OpenRewardPanel(Module.Store.Config.Loc.GetItemWindow, nil, itemList, nil, false, false, true)
    end
  end
end

return EsportsLogic
