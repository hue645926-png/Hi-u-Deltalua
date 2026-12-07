-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.RewardServer
-- Debug sources: @RewardServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RewardServer = {}

-- Original source @RewardServer.lua, lines 13-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RewardServer][string:Ctor]
RewardServer.Ctor = function(self)
  self.Events = {
    evtUseGiftSuccess = LuaEvent:NewIns("RewardServer.evtUseGiftSuccess"),
    evtShowRewardMainView = LuaEvent:NewIns("RewardServer.evtShowRewardMainView"),
    evtOpenBlindBoxFinished = LuaEvent:NewIns("RewardServer.evtOpenBlindBoxFinished"),
    evtOpenRewardSceneView = LuaEvent:NewIns("RewardServer.evtOpenRewardSceneView"),
    evtCloseRewardSceneView = LuaEvent:NewIns("RewardServer.evtCloseRewardSceneView"),
    evtSetShowRewardScene = LuaEvent:NewIns("RewardServer.evtSetShowRewardScene"),
    evtOnDrawShowFinished = LuaEvent:NewIns("RewardServer.evtOnDrawShowFinished"),
    evtClearCache = LuaEvent:NewIns("RewardServer.evtClearCache"),
    evtOpenBlindBoxWithBoxItem = LuaEvent:NewIns("RewardServer.evtOpenBlindBoxWithBoxItem"),
    evtOpenAlphaCardRewardSceneView = LuaEvent:NewIns("RewardServer.evtOpenAlphaCardRewardSceneView"),
    evtCloseAlphaCardRewardSceneView = LuaEvent:NewIns("RewardServer.evtCloseAlphaCardRewardSceneView")
  }
  self.blindboxInfo = {}
  self.itemConditionInfo = {}
  self.mandelBrickDataId = nil
  self:_FreshBlindBoxInfoTable()
end

-- Original source @RewardServer.lua, lines 34-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RewardServer][string:OnInitServer]
RewardServer.OnInitServer = function(self)
  Facade.ProtoManager:AddNtfListener("CSGatewayKickPlayerNtf", self.OnGatewayKickPlayer, self)
end

-- Original source @RewardServer.lua, lines 41-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RewardServer][string:GetGiftInfoByItemId]
RewardServer.GetGiftInfoByItemId = function(self, id)
  return self._mapItemId2GiftInfo[id]
end

-- Original source @RewardServer.lua, lines 45-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RewardServer][string:_FreshGiftInfoTable]
RewardServer.FreshGiftInfoTable = function(self)
  self._mapItemId2GiftInfo = {}
  self._giftInfoList = {}
  local lotteryTable = Facade.TableManager:GetTable("LotteryProp")
  if lotteryTable then
    for _, v in pairs(lotteryTable) do
      self._mapItemId2GiftInfo[v.ItemId] = {
        itemId = v.ItemId,
        action = v.Action,
        lotteryPoolId = v.LotteryPoolId
      }
    end
  end
  local poolTable = Facade.TableManager:GetTable("LotteryPoolClient")
  if poolTable then
    for _, v in pairs(poolTable) do
      if not self._giftInfoList[v.PoolId] then
        self._giftInfoList[v.PoolId] = {}
      end
      table.insert(self._giftInfoList[v.PoolId], {
        itemId = v.ItemId,
        num = v.Num,
        isDropDirectly = v.IsDropDirectly
      })
    end
  end
end

-- Original source @RewardServer.lua, lines 65-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RewardServer][string:GetGiftInfoListByLotteryId]
RewardServer.GetGiftInfoListByLotteryId = function(self, lotteryPoolId)
  return self._giftInfoList[tonumber(lotteryPoolId)]
end

-- Original source @RewardServer.lua, lines 69-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RewardServer][string:GetGiftInfoByLotteryIdAndItemId]
RewardServer.GetGiftInfoByLotteryIdAndItemId = function(self, lotteryPoolId, itemId)
  for _, itemInfo in pairs(self._giftInfoList[lotteryPoolId]) do
    if itemInfo.itemId == itemId then
      return itemInfo
    end
  end
end

-- Original source @RewardServer.lua, lines 77-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RewardServer][string:GetIsGiftAutoUse]
RewardServer.GetIsGiftAutoUse = function(self, id)
  if not self._mapItemId2GiftInfo[id] then
    return
  end
  return self._mapItemId2GiftInfo[id].action == "1"
end

-- Original source @RewardServer.lua, lines 85-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RewardServer][string:FetchMandelBrickLimitData]
RewardServer.FetchMandelBrickLimitData = function(self, typeId, fCustomCallback)
  local req = pb.CSPlayerGetMPDropLimitDataReq:New()
  req.type_id = setdefault(typeId, 161100)

  local function OnCSPlayerGetMPDropLimitDataRes(res)
    if res.result == 0 then
      self._mandelBrickLimitData = {
        dayTakeTimes = res.day_take_times,
        weekTakeTimes = res.week_take_times,
        monthTakeTimes = res.month_take_times
      }
    else
      logerror("[RewardServer] FetchMandelBrickLimitData failed", res.result)
    end
    if fCustomCallback then
      fCustomCallback(self._mandelBrickLimitData)
    end
  end

  req:Request(OnCSPlayerGetMPDropLimitDataRes)
end

-- Original source @RewardServer.lua, lines 110-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RewardServer][string:GetMandelBrickLimitData]
RewardServer.GetMandelBrickLimitData = function(self)
  return self._mandelBrickLimitData
end

-- Original source @RewardServer.lua, lines 114-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RewardServer][string:UseGift]
RewardServer.UseGift = function(self, item)
  local req = pb.CSLotteryPropDrawReq:New()
  self._lastUseItemId = clone(item.id)
  req.prop_id = item.id
  req.prop_gid = item.instanceId
  req.num = 1

  local function OnCSLotteryPropDrawRes(res)
    if res.result == 0 then
      local itemList = {}
      for _, change in pairs(res.data_change.prop_changes) do
        if change.change_type == PropChangeType.SendBuyMail then
          return LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.RewardInventoryIsFull)
        end
        if (change.change_type == PropChangeType.Add or change.change_type == PropChangeType.Modify) and 0 <= change.prop.num and change.prop.id ~= 28100000002 then
          table.insert(itemList, ItemBase:NewIns(change.prop.id, change.prop.num))
          itemList[#itemList]:SetRawPropInfo(change.prop)
          itemList[#itemList].bindType = PropBindingType.BindingNotBind
        end
      end
      for _, change in pairs(res.data_change.currency_changes) do
        if (change.change_type == PropChangeType.Add or change.change_type == PropChangeType.Modify) and change.delta and change.currency_id then
          table.insert(itemList, ItemBase:NewIns(change.currency_id, change.delta))
          itemList[#itemList].src_id = change.src_id
        end
      end
      local rewardData = {
        itemList = itemList,
        itemId = self._lastUseItemId
      }
      self.Events.evtUseGiftSuccess:Invoke(rewardData)
    end
    self._lastUseItemId = nil
  end

  req:Request(OnCSLotteryPropDrawRes)
end

-- Original source @RewardServer.lua, lines 158-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RewardServer][string:GetBlindBoxInfoByItemId]
RewardServer.GetBlindBoxInfoByItemId = function(self, id)
  return self.blindboxInfo[id]
end

-- Original source @RewardServer.lua, lines 162-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RewardServer][string:_FreshBlindBoxInfoTable]
RewardServer.FreshBlindBoxInfoTable = function(self)
  local lotteryTable = Facade.TableManager:GetTable("BlindBox")
  for k, v in pairs(lotteryTable) do
    self.itemConditionInfo[v.ItemId] = self.itemConditionInfo[v.ItemId] or {}
    table.insert(self.itemConditionInfo[v.ItemId], k)
    self.blindboxInfo[k] = {
      itemId = v.ItemId,
      conditionId = k,
      itemName = v.ItemName,
      lotteryPoolId = v.LotteryPoolId,
      conditionType = v.ConditionType,
      conditionArg = v.ConditionArg,
      conditionArg2 = v.ConditionArg2,
      conditionArg3 = v.ConditionArg3,
      conditionArg4 = v.ConditionArg4,
      conditionArg5 = v.ConditionArg5,
      condition2Type = v.Condition2Type,
      condition2Arg = v.Condition2Arg,
      condition2Arg2 = v.Condition2Arg2,
      condition2Arg3 = v.Condition2Arg3,
      condition2Arg4 = v.Condition2Arg4,
      condition2Arg5 = v.Condition2Arg5
    }
  end
end

-- Original source @RewardServer.lua, lines 178-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RewardServer][string:_GetOpenConditionOne]
RewardServer.GetOpenConditionOne = function(self, conditionId, text)
  local result = true
  local conditionCostType = "condition" .. text .. "Arg"
  local conditionCost = "condition" .. text .. "Arg2"
  local itemCost = self.blindboxInfo[conditionId][conditionCost]
  local currencyClientType = MapCurrencyId2ClientType[tonumber(self.blindboxInfo[conditionId][conditionCostType])]
  if itemCost <= Server.InventoryServer:GetPlayerCurrencyNum(currencyClientType) then
  else
    result = false
  end
  return result
end

-- Original source @RewardServer.lua, lines 193-211.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RewardServer][string:_GetOpenConditionTwo]
RewardServer.GetOpenConditionTwo = function(self, conditionId)
  local result = true
  local conditionItem = "conditionArg"
  local conditionCost = "conditionArg2"
  local deviceId = self.blindboxInfo[conditionId][conditionItem]
  local deviceLevel = self.blindboxInfo[conditionId][conditionCost]
  local deviceInfo = Server.BlackSiteServer:GetDeviceData(tonumber(deviceId))
  if deviceInfo and deviceLevel > deviceInfo:GetLevel() then
    return false
  end
  local conditionCostType = "conditionArg3"
  conditionCost = "conditionArg4"
  local itemCost = self.blindboxInfo[conditionId][conditionCost]
  local currencyClientType = MapCurrencyId2ClientType[tonumber(self.blindboxInfo[conditionId][conditionCostType])]
  if itemCost > Server.InventoryServer:GetPlayerCurrencyNum(currencyClientType) then
    result = false
  end
  return result
end

-- Original source @RewardServer.lua, lines 214-237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RewardServer][string:_GetOpenConditionThree]
RewardServer.GetOpenConditionThree = function(self, conditionId, text)
  local result = true
  local conditionItem, conditionCost
  for i = 1, 4, 2 do
    if i == 1 then
      conditionItem = "condition" .. text .. "Arg"
      conditionCost = "condition" .. text .. "Arg2"
    else
      conditionItem = "condition" .. text .. "Arg" .. tostring(i)
      conditionCost = "condition" .. text .. "Arg" .. tostring(i + 1)
    end
    local itemId = self.blindboxInfo[conditionId][conditionItem]
    if itemId == "" then
      break
    end
    local itemCost = self.blindboxInfo[conditionId][conditionCost]
    local itemList = Server.InventoryServer:GetItemsById(tonumber(itemId))
    if itemCost > #itemList then
      result = false
    end
  end
  return result
end

-- Original source @RewardServer.lua, lines 239-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RewardServer][string:GetBlindBoxCanBeOpen]
RewardServer.GetBlindBoxCanBeOpen = function(self, item)
  local itemId = tostring(item.id)
  if not self.itemConditionInfo[itemId] then
    return false
  end
  local condionId = self.itemConditionInfo[itemId][1]
  local ret = false
  local result = true
  for _, conditionId in pairs(self.itemConditionInfo[itemId]) do
    local conditionType = self.blindboxInfo[conditionId].conditionType
    local condition2Type = self.blindboxInfo[conditionId].condition2Type
    if conditionType == 1 then
      result = self:_GetOpenConditionOne(conditionId, "")
    elseif conditionType == 2 then
      result = self:_GetOpenConditionTwo(conditionId)
    elseif conditionType == 3 then
      result = self:_GetOpenConditionThree(conditionId, "")
    end
    if condition2Type == 1 then
      result = self:_GetOpenConditionOne(conditionId, "2")
    elseif condition2Type == 2 then
      result = self:_GetOpenConditionTwo(conditionId)
    elseif condition2Type == 3 then
      result = self:_GetOpenConditionThree(conditionId, "2")
    end
    if result == true then
      ret = true
    end
  end
  if ret == true then
    self.mCondionId = condionId
    return true
  else
    return false
  end
end

-- Original source @RewardServer.lua, lines 276-282.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RewardServer][string:IsActivityMandelBrick]
RewardServer.IsActivityMandelBrick = function(self, id)
  local numStr = tostring(id)
  if numStr:sub(1, 8) == "16110001" then
    return true
  end
  return false
end

-- Original source @RewardServer.lua, lines 286-396.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RewardServer][string:OpenBlindBox]
RewardServer.OpenBlindBox = function(self, item, num, fOnResCallback)
  if item == nil or num > item.num then
    return
  end
  local req = pb.CSLotteryBlindBoxDrawReq:New()
  local boxId = 0
  local itemInfo = ItemConfigTool.GetItemConfigById(item.id)
  if itemInfo then
    boxId = itemInfo.ConnectedPool or 0
  end
  req.box_list = {}
  local lotteryBoxData = pb.LotteryBoxData:New()
  lotteryBoxData.box_id = boxId
  lotteryBoxData.num = num or 1
  lotteryBoxData.opened_prop_id = item.id
  lotteryBoxData.opened_prop_gid = item.gid
  lotteryBoxData.opened_prop_num = num
  table.insert(req.box_list, lotteryBoxData)
  local bOpenRewardScene = ItemHelperTool.IsDecipheredBrickTypeById(item.id)

  local function OnBlindBoxOpenRes(res)
    loginfo("[RewardServer][OpenBlindBox]OnBlindBoxOpenRes： res.result = ," .. tostring(res.result) .. "boxid = " .. tostring(boxId) .. " num = " .. tostring(num) .. " itemId = " .. tostring(item.id))
    if fOnResCallback then
      fOnResCallback(res)
    end
    if boxId ~= 0 then
      Server.StoreServer:ClearBoxInfoCache(boxId)
    end
    self.Events.evtOpenBlindBoxWithBoxItem:Invoke(item)
    local bIsMandel = false
    local bIsActivityMandel = false
    local numStr = tostring(item.id)
    if numStr:sub(1, 5) == "16110" and numStr:sub(1, 6) ~= "161109" then
      bIsMandel = true
      self.mandelBrickDataId = item.id
      if self:IsActivityMandelBrick(item.id) then
        bIsActivityMandel = true
      end
    end
    if not res.result or res.result ~= 0 then
      if res.result and res.result == Err.DepositSendMailFailed then
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.RewardInventoryAndEmailIsFull)
      elseif res.result and res.result == -1 then
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.RewardOpenBlindBoxTimeout)
      elseif res.result and res.result == Err.PlayerInfoSecondPwdRequired then
      else
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.RewardOpenBlindBoxFail)
      end
      self.Events.evtOpenBlindBoxFinished:Invoke()
      self.Events.evtOnDrawShowFinished:Invoke()
    elseif not res.data_change or not res.data_change.prop_changes then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.RewardOpenBlindBoxNone)
      self.Events.evtOpenBlindBoxFinished:Invoke()
      self.Events.evtOnDrawShowFinished:Invoke()
    else
      local itemList = {}
      for _, change in pairs(res.data_change.prop_changes) do
        if change.change_type == PropChangeType.SendBuyMail then
          return LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.RewardInventoryIsFull)
        end
        if (change.change_type == PropChangeType.Add or change.change_type == PropChangeType.Modify) and 0 <= change.prop.num and change.prop.id ~= 28100000002 then
          local item = ItemHelperTool.CreateItemByPropInfo(change.prop, change)
          if item then
            table.insert(itemList, item)
          end
        end
      end
      for _, change in pairs(res.data_change.currency_changes) do
        if change.delta and change.currency_id then
          table.insert(itemList, ItemBase:NewIns(change.currency_id, change.delta))
          itemList[#itemList].src_id = change.src_id
        end
      end
      if #itemList == 0 then
        logwarning("[RewardServer][OpenBlindBox]OnBlindBoxOpenRes： itemlist is empty")
      end
      local rewardData = {
        itemList = itemList,
        itemId = item.id
      }
      num = setdefault(num, 1)
      local bTenDraws = num == 10
      if bIsMandel then
        local iType = 0
        if bIsActivityMandel then
          iType = 1
        end
        self:ProcessRewardItems(rewardData, bOpenRewardScene, bTenDraws, iType)
      end
    end
  end

  self:SendLotteryBlindBoxDraw(req, OnBlindBoxOpenRes, {bEnableHighFrequency = true}, bOpenRewardScene)
end

-- Original source @RewardServer.lua, lines 399-410.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RewardServer][string:SendLotteryBlindBoxDraw]
RewardServer.SendLotteryBlindBoxDraw = function(self, req, resCallback, reqTable, bOpenRewardScene)
  bOpenRewardScene = setdefault(bOpenRewardScene, true)
  if bOpenRewardScene then
    self.Events.evtSetShowRewardScene:Invoke(true)
  end
  if reqTable then
    req:Request(resCallback, reqTable)
  else
    req:Request(resCallback)
  end
end

-- Original source @RewardServer.lua, lines 415-513.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RewardServer][string:ProcessRewardItems]
RewardServer.ProcessRewardItems = function(self, rewardData, bOpenRewardScene, bTenDraws, iType)
  if rewardData.itemList ~= nil and #rewardData.itemList > 0 then
    bOpenRewardScene = setdefault(bOpenRewardScene, true)
    local rewardTable = {}
    for _, rewardItem in ipairs(rewardData.itemList) do
      if 0 < rewardItem.num then
        if ItemHelperTool.IsMysticalSkin(rewardItem.id) and rewardItem.quality == ItemConfig.EWeaponSkinQualityType.Orange then
          rewardItem.itemList = rewardData.itemList
        end
        table.insert(rewardTable, rewardItem)
      end
    end
    local maxQuality = 0
    local itemTable = {}
    local bSceneShow = true
    self._bShowTenSceneInMobile = false
    if IsHD() or self._bShowTenSceneInMobile then
      if bTenDraws then
        for _, rewardItem in ipairs(rewardTable) do
          if ItemHelperTool.IsMysticalSkin(rewardItem.id) and rewardItem.quality == ItemConfig.EWeaponSkinQualityType.Orange and bSceneShow then
            rewardItem.bSceneShow = true
            bSceneShow = false
          end
          if 0 < rewardItem.num then
            table.insert(itemTable, rewardItem)
          end
        end
      else
        local reward
        for _, rewardItem in ipairs(rewardTable) do
          if ItemHelperTool.IsMysticalSkin(rewardItem.id) and rewardItem.quality == ItemConfig.EWeaponSkinQualityType.Orange and bSceneShow then
            rewardItem.bSceneShow = true
            bSceneShow = false
          end
          local quality = ItemConfigTool.GetItemQuality(rewardItem.id)
          if maxQuality < quality and 0 < rewardItem.num then
            maxQuality = quality
            reward = rewardItem
          end
        end
        if reward then
          table.insert(itemTable, reward)
        end
      end
    else
      local reward
      for _, rewardItem in ipairs(rewardTable) do
        if ItemHelperTool.IsMysticalSkin(rewardItem.id) and rewardItem.quality == ItemConfig.EWeaponSkinQualityType.Orange and bSceneShow then
          rewardItem.bSceneShow = true
          bSceneShow = false
        end
        local quality = ItemConfigTool.GetItemQuality(rewardItem.id)
        if maxQuality < quality and 0 < rewardItem.num then
          maxQuality = quality
          reward = rewardItem
        end
      end
      if reward then
        table.insert(itemTable, reward)
      end
    end
    
    local function fCallback()
      Facade.UIManager:CommitTransition(true)
      self.Events.evtCloseRewardSceneView:Invoke()
      local title = ServerTipCode.GetItemTitle
      self.Events.evtShowRewardMainView:Invoke(title, rewardTable)
      self.Events.evtOpenBlindBoxFinished:Invoke()
      self.Events.evtOnDrawShowFinished:Invoke()
    end
    
    if #itemTable == 0 then
      fCallback()
      return
    end
    self.Events.evtOpenRewardSceneView:Invoke(fCallback, itemTable, bTenDraws, iType)
  end
end

-- Original source @RewardServer.lua, lines 515-522.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RewardServer][string:ProcessAlphaCardRewardItems]
RewardServer.ProcessAlphaCardRewardItems = function(self, rewardData)
  local function fCallback()
    Facade.UIManager:CommitTransition(true)
    
    self.Events.evtCloseAlphaCardRewardSceneView:Invoke()
  end

  self.Events.evtOpenAlphaCardRewardSceneView:Invoke(fCallback)
end

-- Original source @RewardServer.lua, lines 524-526.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RewardServer][string:GetMandelBrickDataID]
RewardServer.GetMandelBrickDataID = function(self)
  return self.mandelBrickDataId
end

-- Original source @RewardServer.lua, lines 529-535.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RewardServer][string:IsBlindBoxStatus]
RewardServer.IsBlindBoxStatus = function(self, item)
  local rewardFeature = item:GetFeature(EFeatureType.Reward)
  if rewardFeature and rewardFeature:IsBlindBox() and Server.RewardServer:GetBlindBoxCanBeOpen(item) then
    return true
  end
  return false
end

-- Original source @RewardServer.lua, lines 539-543.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RewardServer][string:OnGatewayKickPlayer]
RewardServer.OnGatewayKickPlayer = function(self, ntf)
  if ntf.reason == 1 then
    self.Events.evtClearCache:Invoke(ntf)
  end
end

return RewardServer
