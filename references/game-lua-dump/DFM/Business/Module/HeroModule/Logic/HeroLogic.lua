-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HeroModule.Logic.HeroLogic
-- Debug sources: @HeroLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HeroLogic = {}

-- Original source @HeroLogic.lua, lines 16-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:SortHeroId]
HeroLogic.SortHeroId = function(aHeroId, bHeroId)
  local HeroSvr = Server.HeroServer
  local bIsOwningaHeroId, bIsOwningbHeroId = HeroSvr:IsCanUseHero(aHeroId), HeroSvr:IsCanUseHero(bHeroId)
  if bIsOwningaHeroId ~= bIsOwningbHeroId then
    return bIsOwningaHeroId
  end
  local profaHeroId, profbHeroId = HeroHelperTool.GetHeroProf(aHeroId), HeroHelperTool.GetHeroProf(bHeroId)
  if profaHeroId ~= profbHeroId then
    return tonumber(profaHeroId) < tonumber(profbHeroId)
  end
  return tonumber(aHeroId) > tonumber(bHeroId)
end

-- Original source @HeroLogic.lua, lines 30-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:IsValidHeroId]
HeroLogic.IsValidHeroId = function(heroId)
  return HeroHelperTool.IsHeroId(heroId)
end

-- Original source @HeroLogic.lua, lines 34-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:AddListeners]
HeroLogic.AddListeners = function()
  Server.ArmedForceServer.Events.evtCurSlotGroupIdChanged:AddListener(HeroLogic._OnCurSlotGroupIdChanged)
  Server.HeroServer.Events.evtUsedHeroIdChanged:AddListener(HeroLogic._OnUsedHeroIdChanged)
  Server.HeroServer.Events.evtAccessoryUnlockNtf:AddListener(HeroLogic._OnAccessoryUnlockNtf)
  Server.HeroServer.Events.evtHeroServerDataFetchFailed:AddListener(HeroLogic._OnHeroServerDataFetchFailed)
  Server.MatchServer.Events.evtStartMatching:AddListener(HeroLogic._OnStartMatching)
end

-- Original source @HeroLogic.lua, lines 45-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:RemoveListeners]
HeroLogic.RemoveListeners = function()
  Server.ArmedForceServer.Events.evtCurSlotGroupIdChanged:RemoveListener(HeroLogic._OnCurSlotGroupIdChanged)
  Server.HeroServer.Events.evtUsedHeroIdChanged:RemoveListener(HeroLogic._OnUsedHeroIdChanged)
  Server.HeroServer.Events.evtAccessoryUnlockNtf:RemoveListener(HeroLogic._OnAccessoryUnlockNtf)
  Server.HeroServer.Events.evtHeroServerDataFetchFailed:RemoveListener(HeroLogic._OnHeroServerDataFetchFailed)
  Server.MatchServer.Events.evtStartMatching:RemoveListener(HeroLogic._OnStartMatching)
end

-- Original source @HeroLogic.lua, lines 56-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:_OnHeroServerDataFetchFailed]
HeroLogic.OnHeroServerDataFetchFailed = function()
  if IsStandalone() then
    logwarning("HeroServerDataFetchFailed is stand alone")
    return
  end
  Server.HeroServer:FetchServerData()
  loginfo("[echewzhu]HeroServerDataFetchFailed, fetch server data again!!")
end

-- Original source @HeroLogic.lua, lines 67-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:ShowHeroByIdProcess]
HeroLogic.ShowHeroByIdProcess = function(heroItemId)
  Module.Hero.Field:SetCurSelectHeroId(heroItemId)
end

-- Original source @HeroLogic.lua, lines 71-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:UseHeroByIdProcess]
HeroLogic.UseHeroByIdProcess = function(heroItemId, bossType)
  Server.HeroServer:DoUseHeroReq(heroItemId, bossType)
  if IsHD() then
    local UDFHDKeySettingManager = import("DFHDKeySettingManager")
    local DFHDKeySettingMgr = UDFHDKeySettingManager.Get(GetGameInstance())
    if isvalid(DFHDKeySettingMgr) then
      DFHDKeySettingMgr:OnCurUsingHeroChanged(heroItemId)
    end
  else
    Module.SystemSetting.Field:SetCurrentHero(tostring(heroItemId))
  end
end

-- Original source @HeroLogic.lua, lines 86-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:UseHeroByBossType]
HeroLogic.UseHeroByBossType = function(bossType, bIsBoss)
  if bossType == MatchRebornBossType.RebornBossTypeNone then
    logerror("UseHeroByBossType fail!! bossType is invalid")
    return
  end
  local curSelectHeroIdStr
  if bossType == MatchRebornBossType.RebornBossTypeSaeed then
    curSelectHeroIdStr = tostring(Server.HeroServer:GetSaeedUsedHeroId())
  else
    logerror("UseHeroByBossType fail!! bossType is invalid", bossType, bIsBoss)
    return
  end
  local heroDatas = Server.HeroServer:GetHeroData(bossType, bIsBoss and 1 or 2)
  local curSelectBossData = heroDatas[curSelectHeroIdStr]
  if curSelectBossData and curSelectBossData.IsBoss == bIsBoss then
    loginfo("UseHeroByBossType cur used hero do not changed", bossType, bIsBoss, curSelectHeroIdStr)
    Server.HeroServer:DoUseHeroReq(curSelectBossData.hero_id, bossType)
    return
  end
  local targetHero
  local HeroDataTable = Facade.TableManager:GetTable("Hero/HeroData")
  for _, heroData in pairs(heroDatas) do
    local heroConfig = HeroDataTable[tostring(heroId)]
    if targetHero == nil or heroConfig and heroData.IsBossModeTypeDef then
      targetHero = heroData
    end
  end
  if targetHero then
    Server.HeroServer:DoUseHeroReq(targetHero.hero_id, bossType)
  else
    logerror("UseHeroByBossType fail!!", bossType, bIsBoss)
  end
end

-- Original source @HeroLogic.lua, lines 140-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:_OnUsedHeroIdChanged]
HeroLogic.OnUsedHeroIdChanged = function(heroItemId, armedForceMode)
  if Server.ArmedForceServer:GetCurArmedForceMode() == armedForceMode then
    Module.Hero.Field:SetCurSelectHeroId(heroItemId)
  end
end

-- Original source @HeroLogic.lua, lines 147-191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:_OnAccessoryUnlockNtf]
HeroLogic.OnAccessoryUnlockNtf = function(unlockedHeroIds, unlockedFashionIds, unlockedAccessoryIds)
  if Module.Reward:IsNTFCallEnabled("Hero") == true then
    for _, HeroId in pairs(unlockedHeroIds) do
      Module.Reward:OpenHeroStuffUnlockPanel(HeroId)
      loginfo("[echewzhu]HeroLogic._OnAccessoryUnlockNtf, unlock HeroId id: " .. HeroId)
    end
    for _, HeroId in pairs(unlockedFashionIds) do
      Module.Reward:OpenHeroStuffUnlockPanel(HeroId)
      loginfo("[echewzhu]HeroLogic._OnAccessoryUnlockNtf, unlock fashion id: " .. HeroId)
    end
    for _, AccessoryId in pairs(unlockedAccessoryIds) do
      local type = ItemHelperTool.GetSubTypeById(AccessoryId)
      if type == HeroConfig.CommercialType.Card then
        Module.Reward:OpenHeroCardUnlockPanel(AccessoryId)
      end
      if type == HeroConfig.CommercialType.Watch then
        Module.Reward:OpenWatchUnlockPanel(AccessoryId)
      end
      if type == HeroConfig.CommercialType.SprayPaint then
        Module.Reward:OpenSprayPaintUnlockPanel(AccessoryId)
      end
      if type == HeroConfig.CommercialType.Gesture then
        Module.Reward:OpenGestureUnlockPanel(AccessoryId)
      end
      if type == HeroConfig.CommercialType.Lines or type == HeroConfig.CommercialType.KillaLines then
        Module.Reward:EnableNTFCall("HeroLine", false)
        Module.Reward:OpenKillLineUnlockPanel(AccessoryId)
      end
      if type == HeroConfig.CommercialType.AnimShow then
        Module.Reward:OpenHeroStuffUnlockPanel(AccessoryId)
      end
      if type == HeroConfig.CommercialType.Execution then
        Module.Reward:OpenExecutionUnlockPanel(AccessoryId)
      end
      loginfo("[echewzhu]HeroLogic._OnAccessoryUnlockNtf, unlock accessory id: " .. AccessoryId)
    end
  else
    Module.Reward:EnableNTFCall("Hero", true)
  end
  Server.HeroServer:_RemoveValueInUnlockedFashionIds()
  Server.HeroServer:_RemoveValueInUnlockedHeroIds()
  Server.HeroServer:_RemoveValueInUnlockedAccessoryIds()
end

-- Original source @HeroLogic.lua, lines 193-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:UseAccessoryByIdProcess]
HeroLogic.UseAccessoryByIdProcess = function(heroId, accessoryId, slotId, isUnequipped)
  Server.HeroServer:DoUseAccessory(heroId, accessoryId, slotId, isUnequipped)
end

-- Original source @HeroLogic.lua, lines 197-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:_OnCurSlotGroupIdChanged]
HeroLogic.OnCurSlotGroupIdChanged = function(newSlotGroupId)
end

-- Original source @HeroLogic.lua, lines 202-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:DoConfirmToUnlockByHeroId]
HeroLogic.DoConfirmToUnlockByHeroId = function(heroItemId)
  local content = string.format(HeroConfig.Loc.HeroUnlockConfirmContentText, "<dfmrichtext type=\"img\" id=\"allBankNote\"/> " .. "<BuyItem>" .. tostring(HeroHelperTool.GetHeroPrice1(self._heroId) or 0) .. "</>", "<BuyItem>" .. tostring(HeroHelperTool.GetHeroName(self._heroId) .. "</>"))
  local fOnConfirmUnlockHero = CreateCallBack(function()
    Server.HeroServer:DoUnlockSOLHeroReq(heroItemId)
  end, self)
  Module.CommonTips:ShowConfirmWindow(content, fOnConfirmUnlockHero)
end

-- Original source @HeroLogic.lua, lines 216-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:GetHeroPriceStrByItemId]
HeroLogic.GetHeroPriceStrByItemId = function(itemId)
  local heroStoreItem = Server.StoreServer:GetStoreItemByItemId(itemId)
  if heroStoreItem then
    local payment = heroStoreItem:GetDefaultPayment()
    local time = TimeUtil.GetCurrentTime()
    local enable_discount = payment.enable_discount and time >= payment.discount_begin_time and time < payment.discount_end_time
    local price = 0
    if enable_discount then
      price = payment.discount_price
    else
      price = payment.price
    end
    local bEnoughMoney = Module.Currency:HasEnoughMoneyByItemId(payment.item, price)
    local priceStr = ""
    if bEnoughMoney then
      priceStr = string.format(Module.Store.Config.Loc.ItemPriceNormal, Module.Currency:GetRichTxtImgByItemId(payment.item), MathUtil.GetNumberFormatStr(price))
    else
      priceStr = string.format(Module.Store.Config.Loc.ItemPriceNotEnough, Module.Currency:GetRichTxtImgByItemId(payment.item), MathUtil.GetNumberFormatStr(price))
    end
    return priceStr, price
  end
  return "", 0
end

-- Original source @HeroLogic.lua, lines 240-250.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:IsFashionItemIdSelectedWithHeroId]
HeroLogic.IsFashionItemIdSelectedWithHeroId = function(heorId, fashionItemId)
  local curHeroFashionData = Server.HeroServer:GetHeroFashionDataByHeroId(heorId)
  local bSelected = false
  for _, curFashionData in ipairs(curHeroFashionData) do
    if curFashionData.id == fashionItemId then
      bSelected = true
      break
    end
  end
  return bSelected
end

-- Original source @HeroLogic.lua, lines 255-315.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:SetBtnTxtTips]
HeroLogic.SetBtnTxtTips = function(btn, tip, isBtn, isEnabled, desc, btnDesc)
  if isBtn == nil or isEnabled == nil then
    return
  end
  local enabled, desc1, desc2
  local descList = {
    [0] = Module.Hero.Config.Loc.HeroIsLock,
    [1] = Module.Hero.Config.Loc.HeroUse,
    [2] = Module.Hero.Config.Loc.HeroNotObtained,
    [3] = Module.Hero.Config.Loc.HeroGoToObtain
  }
  local heroId = Module.Hero.Field:GetCurSelectHeroId()
  local isUnlock = Server.HeroServer:IsCanUseHero(heroId or 0)
  if isBtn then
    if isUnlock then
      desc1 = desc
      enabled = isEnabled
    else
      desc1 = descList[1]
      desc2 = descList[2]
      enabled = false
    end
  elseif isEnabled then
    desc1 = descList[3]
    desc2 = desc
    enabled = isEnabled
  else
    desc1 = descList[0]
    desc2 = desc
    enabled = isEnabled
  end
  if btnDesc then
    desc1 = btnDesc
  end
  if btn then
    if btn.BP_SetMainTitle and desc1 then
      btn:BP_SetMainTitle(desc1)
    end
    if btn.SetIsEnabled and enabled ~= nil then
      btn:SetIsEnabled(enabled)
    end
    if btn.SetIsEnabledStyle and enabled ~= nil then
      btn:SetIsEnabledStyle(enabled)
    end
    btn:SelfHitTestInvisible()
  end
  if tip then
    if tip.SetMainTitle and desc2 then
      tip:SetMainTitle(desc2)
      tip:SelfHitTestInvisible()
      return
    end
    tip:Collapsed()
  end
end

-- Original source @HeroLogic.lua, lines 318-331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:IsCanJumpHeroLine]
HeroLogic.IsCanJumpHeroLine = function(jumpID, heroId)
  local cfg = Module.Jump.Config.jumpTable[jumpID]
  if cfg == nil then
    return false
  end
  if cfg.JumpSecendEnum == 4 and cfg.JumpFourthEnum == 1 then
    if Server.HeroServer:IsOwningHero(heroId) then
      return false
    else
      return true
    end
  end
  return false
end

-- Original source @HeroLogic.lua, lines 335-338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:GetSelectedAccessory]
HeroLogic.GetSelectedAccessory = function(heroId, accessoryId)
  local curAccessoryData = Server.HeroServer:GetSelectedAccessory(heroId, accessoryId)
  return curAccessoryData or nil
end

-- Original source @HeroLogic.lua, lines 341-343.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:GetUsedAccessory]
HeroLogic.GetUsedAccessory = function(heroIdStr, type)
  return Server.HeroServer:GetUsedAccessory(heroIdStr, type) or nil
end

-- Original source @HeroLogic.lua, lines 346-376.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:GetAllAccessoryByType]
HeroLogic.GetAllAccessoryByType = function(heroIdStr, type)
  local AccessoryData = Server.HeroServer:GetAllAccessoryByType(heroIdStr, type)
  local sortTable = {}
  for key, value in pairs(AccessoryData) do
    table.insert(sortTable, value)
  end
  table.sort(sortTable, function(previous, next)
    if previous.is_unlock ~= next.is_unlock then
      if previous.is_unlock then
        return true
      else
        return false
      end
    end
    local prevLevel = ItemHelperTool.GetQualityTypeById(previous.item.prop_id)
    local nextLevel = ItemHelperTool.GetQualityTypeById(next.item.prop_id)
    if prevLevel > nextLevel then
      return true
    else
      return false
    end
  end)
  return sortTable or {}
end

-- Original source @HeroLogic.lua, lines 380-395.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:IsAccessroyIdSelectedWithHeroId]
HeroLogic.IsAccessroyIdSelectedWithHeroId = function(heroId, accessoryId)
  local type = ItemHelperTool.GetSubTypeById(accessoryId)
  local curAccessoryDatas = Server.HeroServer:GetUsedAccessory(heroId, type)
  local bSelected = false
  local slotId = 0
  for key, accessory in pairs(curAccessoryDatas) do
    if accessory and accessory.item.prop_id == accessoryId then
      bSelected = true
      slotId = accessory.item.slot
      break
    end
  end
  return bSelected, slotId
end

-- Original source @HeroLogic.lua, lines 398-405.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:IsAccessoryUnlocked]
HeroLogic.IsAccessoryUnlocked = function(heroId, accessoryId)
  local curAccessoryData = Server.HeroServer:GetSelectedAccessory(heroId, accessoryId)
  local unlocked = false
  if curAccessoryData then
    unlocked = curAccessoryData.is_unlock
  end
  return unlocked
end

-- Original source @HeroLogic.lua, lines 408-410.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:GetAccessoriesInRoulette]
HeroLogic.GetAccessoriesInRoulette = function(heroId)
  return Server.HeroServer:GetAccessoriesInRoulette(heroId)
end

-- Original source @HeroLogic.lua, lines 413-415.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:GetImagesAndTextsInRoulette]
HeroLogic.GetImagesAndTextsInRoulette = function(heroId)
  return Server.HeroServer:GetImagesAndTextsInRoulette(heroId)
end

-- Original source @HeroLogic.lua, lines 418-426.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:CalculateString]
HeroLogic.CalculateString = function(str)
  local maxStrLength = 12
  local width, newStr = StringUtil.GetRealWidth(str, maxStrLength)
  if maxStrLength < width then
    return StringUtil.SequentialFormat("{0}{1}", newStr, "...")
  else
    return str
  end
end

-- Original source @HeroLogic.lua, lines 429-440.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:GenFashionDataWithHeroId]
HeroLogic.GenFashionDataWithHeroId = function(heroId, fashionItemData)
  local curHeroFashionData = Server.HeroServer:GetHeroFashionDataByHeroId(heroId)
  local newFashionData = {}
  for _, curFashionData in ipairs(curHeroFashionData) do
    local fd = curFashionData
    if curFashionData.slot == fashionItemData.slot then
      fd = fashionItemData
    end
    table.insert(newFashionData, fd)
  end
  return newFashionData
end

-- Original source @HeroLogic.lua, lines 442-491.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:GetSortedFashionDataByHeroId]
HeroLogic.GetSortedFashionDataByHeroId = function(heroId, curfashionId)
  local sortedFashionData = {}
  local _allFashionData = Server.HeroServer:GetHeroFashionAllDataByHeroId(heroId) or {}
  table.sort(_allFashionData, function(_previous, _next)
    if _previous.is_netbar_unlock ~= _next.is_netbar_unlock then
      if _previous.is_netbar_unlock then
        return true
      else
        return false
      end
    end
    if _previous.is_unlock ~= _next.is_unlock then
      if _previous.is_unlock then
        return true
      else
        return false
      end
    end
    local prevLevel = ItemHelperTool.GetQualityTypeById(_previous.fashion.id)
    local nextLevel = ItemHelperTool.GetQualityTypeById(_next.fashion.id)
    if prevLevel > nextLevel then
      return true
    elseif tonumber(_previous.fashion.id) > tonumber(_next.fashion.id) then
      return true
    else
      return false
    end
  end)
  _allFashionData = Module.JumpRoute.FiltterDataByDisplayType("Hero", function(v)
    return v.fashion.id
  end, _allFashionData)
  for _, v in ipairs(_allFashionData) do
    if not sortedFashionData[v.fashion.slot] then
      sortedFashionData[v.fashion.slot] = {}
    end
    if tonumber(curfashionId) == v.fashion.id then
      table.insert(sortedFashionData[v.fashion.slot], 1, v)
    else
      table.insert(sortedFashionData[v.fashion.slot], v)
    end
  end
  return sortedFashionData
end

-- Original source @HeroLogic.lua, lines 493-509.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:GetSortedHeroListByMode]
HeroLogic.GetSortedHeroListByMode = function(eArmedForceMode)
  local HeroDataTable = Facade.TableManager:GetTable("Hero/HeroData")
  local heroIdList = {}
  for _, v in pairs(Server.HeroServer:GetHeroData()) do
    table.insert(heroIdList, v.hero_id)
  end
  table.sort(heroIdList, function(a, b)
    local heroInfoA = HeroDataTable[tostring(a)]
    local heroInfoB = HeroDataTable[tostring(b)]
    if heroInfoA.ArmedForceID == heroInfoB.ArmedForceID then
      return heroInfoA.HeroId < heroInfoB.HeroId
    else
      return heroInfoA.ArmedForceID < heroInfoB.ArmedForceID
    end
  end)
  return heroIdList
end

-- Original source @HeroLogic.lua, lines 511-513.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:ShowHeroSkillPanel]
HeroLogic.ShowHeroSkillPanel = function(fOnSkillPanelCreateCallback, heroId, fOnSkillPanelHideBegin, bHideTopBar)
  return Facade.UIManager:AsyncShowUI(UIName2ID.HeroSkillVideoPanel, fOnSkillPanelCreateCallback, nil, heroId, fOnSkillPanelHideBegin, bHideTopBar)
end

-- Original source @HeroLogic.lua, lines 515-517.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:ShowHeroListPanel]
HeroLogic.ShowHeroListPanel = function(fOnHeroPanelCreateCallback, ...)
  return Facade.UIManager:AsyncShowUI(UIName2ID.HeroListTopPanel, fOnHeroPanelCreateCallback, nil, ...)
end

-- Original source @HeroLogic.lua, lines 519-527.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:ShowHeroCommercialPanel]
HeroLogic.ShowHeroCommercialPanel = function(subViewType, ...)
  local handle = Module.Hero.Field:GetHeroCommercialPanelHandle()
  if handle then
    Facade.UIManager:CloseUIByHandle(handle)
  end
  local handle = Facade.UIManager:AsyncShowUI(UIName2ID.HeroCommercialMainPanel, nil, nil, subViewType, ...)
  Module.Hero.Field:SetHeroCommercialPanelHandle(handle)
  return handle
end

-- Original source @HeroLogic.lua, lines 529-536.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:CloseHeroCommercialPanel]
HeroLogic.CloseHeroCommercialPanel = function()
  local handle = Module.Hero.Field:GetHeroCommercialPanelHandle()
  if not handle then
    return
  end
  Facade.UIManager:CloseUIByHandle(handle)
  Module.Hero.Field:SetHeroCommercialPanelHandle(nil)
end

-- Original source @HeroLogic.lua, lines 538-540.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:ShowHeroEmotionRoulette]
HeroLogic.ShowHeroEmotionRoulette = function(itemId, icon, level)
  return Facade.UIManager:AsyncShowUI(UIName2ID.HeroEmotionRoulette, nil, nil, itemId, icon, level)
end

-- Original source @HeroLogic.lua, lines 543-545.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:CanJumpTo]
HeroLogic.CanJumpTo = function(jumpID, needTip, checkJumpArgs)
  return Module.Jump:CheckCanJumpByID(jumpID, checkJumpArgs)
end

-- Original source @HeroLogic.lua, lines 548-558.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:GetHeroCardIDByHeroIdStr]
HeroLogic.GetHeroCardIDByHeroIdStr = function(heroIdStr)
  local CardData = HeroHelperTool.GetHeroCardData()
  if CardData then
    for k, v in pairs(CardData) do
      if v.BelongedHeroIDs[1] == heroIdStr and v.IsDefEquip then
        return v.CardPath
      end
    end
  end
  return nil
end

-- Original source @HeroLogic.lua, lines 563-573.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:GetDefaultHeroCardIdByHeroId]
HeroLogic.GetDefaultHeroCardIdByHeroId = function(heroId)
  local cardData = HeroHelperTool.GetHeroCardData()
  if cardData then
    for k, v in pairs(cardData) do
      if v.BelongedHeroIDs[1] == heroId and v.IsDefEquip then
        return v.HeroCardId
      end
    end
  end
  return nil
end

-- Original source @HeroLogic.lua, lines 576-583.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:GetMusicName]
HeroLogic.GetMusicName = function(inFashionId)
  local HeroFashionDataTable = Facade.TableManager:GetTable("Hero/HeroFashionData")
  local MusicName = ""
  if HeroFashionDataTable then
    MusicName = HeroFashionDataTable[inFashionId].FashionMusicName
  end
  return MusicName
end

-- Original source @HeroLogic.lua, lines 588-604.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:IsJumpToHeroProfile]
HeroLogic.IsJumpToHeroProfile = function(jumpID, heroId)
  local cfg = Server.JumpServer:GetJumpConfigById(jumpID)
  if cfg == nil then
    Module.CommonTips:ShowSimpleTip(Module.Jump.Config.Loc.CantFindJumpCfg)
    return false
  end
  if cfg.JumpSecendEnum == 4 and cfg.JumpFourthEnum == 1 then
    if Server.HeroServer:IsOwningHero(heroId) then
      Module.Jump:JumpByID(jumpID)
      return false
    else
      Module.CommonTips:ShowSimpleTip(Module.Hero.Config.Loc.TipHeroLock)
      return true
    end
  end
  return false
end

-- Original source @HeroLogic.lua, lines 606-611.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:ShowHeroProfile]
HeroLogic.ShowHeroProfile = function(heroId, fOnCreateCallback)
  local targetUIInst = Facade.UIManager:GetStackUIByUINavId(UIName2ID.HeroFile)
  if not targetUIInst then
    return Facade.UIManager:AsyncShowUI(UIName2ID.HeroFile, fOnCreateCallback, nil, heroId)
  end
end

-- Original source @HeroLogic.lua, lines 613-618.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:ShowHeroTacticalEquipmentPanel]
HeroLogic.ShowHeroTacticalEquipmentPanel = function(heroId, fOnCreateCallback)
  local targetUIInst = Facade.UIManager:GetStackUIByUINavId(UIName2ID.HeroTacticalEquipment)
  if not targetUIInst then
    return Facade.UIManager:AsyncShowUI(UIName2ID.HeroTacticalEquipment, fOnCreateCallback, nil, heroId)
  end
end

-- Original source @HeroLogic.lua, lines 621-627.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:RecieveHeroLevelUpRewards]
HeroLogic.RecieveHeroLevelUpRewards = function(heroId, levelUpInfo, fCallback)
  local function newCallback(heroInfo)
    if fCallback then
      fCallback(heroInfo)
    end
    Module.Reward:OpenRewardPanel(levelUpInfo.title, nil, levelUpInfo.rewardsList)
  end

  Server.HeroServer:RecieveoLevelUpRewards(heroId, newCallback)
end

-- Original source @HeroLogic.lua, lines 629-639.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:GetHeroProfileByID]
HeroLogic.GetHeroProfileByID = function(heroId)
  local profileTable = Facade.TableManager:GetTable("HeroProfile")
  if profileTable then
    for _, profile in pairs(profileTable) do
      if profile.ID == heroId then
        return profile
      end
    end
  end
  return nil
end

-- Original source @HeroLogic.lua, lines 641-651.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:GetArchiveInfoByID]
HeroLogic.GetArchiveInfoByID = function(archiveId)
  local archiveTable = Facade.TableManager:GetTable("HeroArchive")
  if archiveTable then
    for _, archive in pairs(archiveTable) do
      if archive.ArchiveID == archiveId then
        return archive
      end
    end
  end
  return nil
end

-- Original source @HeroLogic.lua, lines 653-665.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:GetArchiveInfoListByHeroId]
HeroLogic.GetArchiveInfoListByHeroId = function(heroId)
  heroId = tonumber(heroId)
  local archiveInfoList = {}
  local archiveTable = Facade.TableManager:GetTable("HeroArchive")
  if archiveTable then
    for _, archive in pairs(archiveTable) do
      if archive.ID == heroId then
        table.insert(archiveInfoList, archive)
      end
    end
  end
  return archiveInfoList
end

-- Original source @HeroLogic.lua, lines 680-690.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:GetHeroRankByLevel]
HeroLogic.GetHeroRankByLevel = function(level)
  local hero2RankTable = Facade.TableManager:GetTable("HeroLevel2Rank")
  if hero2RankTable then
    for _, rankData in pairs(hero2RankTable) do
      if rankData.Level == level then
        return rankData.Rank
      end
    end
  end
  return ""
end

-- Original source @HeroLogic.lua, lines 692-701.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:GetHeroMaxLevel]
HeroLogic.GetHeroMaxLevel = function()
  local hero2RankTable = Facade.TableManager:GetTable("HeroLevel2Rank")
  local maxLev = 0
  for _, rankData in pairs(hero2RankTable) do
    if maxLev < tonumber(rankData.Level) then
      maxLev = tonumber(rankData.Level)
    end
  end
  return maxLev
end

-- Original source @HeroLogic.lua, lines 717-739.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:GetHeroCurLevelGoalsInfoList]
HeroLogic.GetHeroCurLevelGoalsInfoList = function(heroId, level)
  local goalsInfoList = {}
  local heroLevelTable = Facade.TableManager:GetTable("HeroLevel")
  for _, heroLevelInfo in pairs(heroLevelTable) do
    if heroLevelInfo and heroLevelInfo.HeroID == heroId and heroLevelInfo.OpMetaLevel == level then
      if heroLevelInfo.OpMetaGoals then
        local goals = heroLevelInfo.OpMetaGoals
        for _, goalId in pairs(goals) do
          local goalInfo = {
            goalId = goalId,
            curNum = 0,
            maxNum = HeroLogic._GetGoalMaxNum(goalId),
            desc = HeroLogic._GetGoalDesc(goalId)
          }
          table.insert(goalsInfoList, goalInfo)
        end
      else
        logerror("HeroLogic.GetHeroCurLevelGoalsInfoList(heroId, level) 不存在OpMetaGoals ", heroId, " ", level)
      end
    end
  end
  return goalsInfoList
end

-- Original source @HeroLogic.lua, lines 741-749.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:_GetGoalMaxNum]
HeroLogic.GetGoalMaxNum = function(goalId)
  local activityGoalsTable = Facade.TableManager:GetTable("ActivityTaskGoals")
  for _, goalInfo in pairs(activityGoalsTable) do
    if goalInfo and goalInfo.GoalID == goalId then
      return goalInfo.Param1 and goalInfo.Param1 or -1
    end
  end
  return -1
end

-- Original source @HeroLogic.lua, lines 751-759.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:GetGoalRemark]
HeroLogic.GetGoalRemark = function(goalId)
  local activityGoalsTable = Facade.TableManager:GetTable("ActivityTaskGoals")
  for _, goalInfo in pairs(activityGoalsTable) do
    if goalInfo and goalInfo.GoalID == goalId then
      return goalInfo.Remark and goalInfo.Remark or ""
    end
  end
  return ""
end

-- Original source @HeroLogic.lua, lines 761-769.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:_GetGoalDesc]
HeroLogic.GetGoalDesc = function(goalId)
  local goalDescTable = Facade.TableManager:GetTable("HeroGoalDesc")
  for _, goalDesc in pairs(goalDescTable) do
    if goalDesc and goalDesc.GoalID == goalId then
      return goalDesc.Desc and goalDesc.Desc or ""
    end
  end
  return nil
end

-- Original source @HeroLogic.lua, lines 771-779.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:GetHeroLevelInfo]
HeroLogic.GetHeroLevelInfo = function(heroId, level)
  local heroLevelTable = Facade.TableManager:GetTable("HeroLevel")
  for _, heroLevelInfo in pairs(heroLevelTable) do
    if heroLevelInfo and heroLevelInfo.HeroID == heroId and heroLevelInfo.OpMetaLevel == level then
      return heroLevelInfo
    end
  end
  return nil
end

-- Original source @HeroLogic.lua, lines 784-787.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:IsHighLevel]
HeroLogic.IsHighLevel = function(inFashionId)
  local fashionQuality = ItemHelperTool.GetQualityTypeById(tonumber(inFashionId))
  return fashionQuality and fashionQuality == 6
end

-- Original source @HeroLogic.lua, lines 790-795.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:PlayVideo]
HeroLogic.PlayVideo = function(inHeroId, inAvatarId, useAvatarId)
  loginfo(string.format("[jobsjunlin][HeroLogic.PlayVideo] inHeroId: %s, inAvatarId: %s, useAvatarId: %s", tostring(inHeroId), tostring(inAvatarId), tostring(useAvatarId)))
  local heroId = useAvatarId and inAvatarId or inHeroId
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallHero, "StopSceneVideo")
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallHero, "PlaySceneVideo", heroId)
end

-- Original source @HeroLogic.lua, lines 798-801.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:PlayVideoByLevel]
HeroLogic.PlayVideoByLevel = function(inHeroId, inAvatarId)
  local isHighLevel = HeroLogic.IsHighLevel(inAvatarId)
  HeroLogic.PlayVideo(inHeroId, inAvatarId, isHighLevel)
end

-- Original source @HeroLogic.lua, lines 806-808.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:SetSceneSubStageLoad]
HeroLogic.SetSceneSubStageLoad = function(inFashionId, isOperator)
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallHero, "SetBPLevelDisplay", inFashionId, isOperator)
end

-- Original source @HeroLogic.lua, lines 811-813.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:OnSceneSubLevelUnload]
HeroLogic.OnSceneSubLevelUnload = function(inFashionId)
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallHero, "UnloadBPLevel", inFashionId)
end

-- Original source @HeroLogic.lua, lines 815-829.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:SwitchLight]
HeroLogic.SwitchLight = function(inFashionId)
  local isHighLevel = HeroLogic.IsHighLevel(inFashionId)
  local InRowName = isHighLevel and inFashionId or "Default"
  if HeroHighLevelSceneConfigData then
    local lightName = HeroHighLevelSceneConfigData[isHighLevel].LightGroupName
    if lightName then
      LightUtil.SetMiniWorld(true, lightName)
      loginfo(string.format("[echewzhu][HeroLogic.SwitchLight] lightName: %s", lightName))
    end
  else
    logerror("HeroHighLevelSceneConfigData is nil")
  end
end

-- Original source @HeroLogic.lua, lines 832-843.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:ShowOperatorWatch]
HeroLogic.ShowOperatorWatch = function(inAvatarId, checkSubLevel)
  if checkSubLevel == nil then
    checkSubLevel = false
  end
  if inAvatarId == "None" then
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.OperatorWatch, "SetDisplayWatchItem", inAvatarId, checkSubLevel)
    return
  end
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.OperatorWatch, "SetDisplayWatchItem", inAvatarId, checkSubLevel)
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.OperatorWatch, "PlayWatchVO", inAvatarId)
end

-- Original source @HeroLogic.lua, lines 847-849.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:SwitchWatchVoice]
HeroLogic.SwitchWatchVoice = function(inAvatarId)
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.OperatorWatch, "PlayWatchVO", inAvatarId)
end

-- Original source @HeroLogic.lua, lines 852-860.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:_OnStartMatching]
HeroLogic.OnStartMatching = function()
  loginfo("HeroLogic:_OnStartMatching")
  for k, v in pairs(Server.HeroServer:GetHeroData() or {}) do
    local imagePath = HeroHelperTool.GetHeroIcon(v.hero_id)
    if Facade.UIManager.stubUIImageRes and not Facade.UIManager.stubUIImageRes:TryGetResByPath(imagePath) then
      Facade.ResourceManager:AsyncLoadResource(Facade.UIManager.stubUIImageRes, imagePath)
    end
  end
end

-- Original source @HeroLogic.lua, lines 864-866.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:ShowHeroRecruitmentPanel]
HeroLogic.ShowHeroRecruitmentPanel = function(fOnHeroPanelCreateCallback, ...)
  return Facade.UIManager:AsyncShowUI(UIName2ID.HeroRecruitmentPanel, fOnHeroPanelCreateCallback, nil, ...)
end

-- Original source @HeroLogic.lua, lines 869-871.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:ShowHeroItemVideoPanel]
HeroLogic.ShowHeroItemVideoPanel = function(fOnHeroItemVideoPanelCreateCallback, itemId, ItemList, isMystical)
  return Facade.UIManager:AsyncShowUI(UIName2ID.HeroItemVideoPanel, fOnHeroItemVideoPanelCreateCallback, nil, itemId, ItemList, isMystical)
end

-- Original source @HeroLogic.lua, lines 875-877.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:ShowHeroMysticalItemPanel]
HeroLogic.ShowHeroMysticalItemPanel = function(fOnHeroPanelCreateCallback, ...)
  return Facade.UIManager:AsyncShowUI(UIName2ID.HeroPropsMysticalSkinLotteryPanel, fOnHeroPanelCreateCallback, nil, ...)
end

-- Original source @HeroLogic.lua, lines 879-881.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:ShowHeroMysticalItemStorageSavePanel]
HeroLogic.ShowHeroMysticalItemStorageSavePanel = function(fOnHeroPanelCreateCallback, ...)
  return Facade.UIManager:AsyncShowUI(UIName2ID.HeroPaintSchemeSavePop, fOnHeroPanelCreateCallback, nil, ...)
end

-- Original source @HeroLogic.lua, lines 884-890.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:DoesHeroItemHasVideo]
HeroLogic.DoesHeroItemHasVideo = function(itemId)
  local itemInfo = HeroHelperTool.GetHeroItemData(itemId)
  local hasVideo = itemInfo and itemInfo.HeroItemVideoName ~= "None" and itemInfo.HeroItemVideoName ~= "" and itemInfo.HeroItemVideoName ~= nil
  return hasVideo
end

-- Original source @HeroLogic.lua, lines 893-895.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:GetHeroUnlockInfo]
HeroLogic.GetHeroUnlockInfo = function()
  return HeroHelperTool.GetHeroUnlock()
end

-- Original source @HeroLogic.lua, lines 897-904.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:PreloadCDNImg]
HeroLogic.PreloadCDNImg = function(heroId)
  heroId = setdefault(heroId, HeroField:GetCurSelectHeroId())
  local cdnUrlList = HeroLogic.GetHeroArchivePreloadCDNUrl(heroId)
  for _, cdnUrl in pairs(cdnUrlList) do
    Module.CDNIcon:ReqCdnDownload(cdnUrl)
  end
end

-- Original source @HeroLogic.lua, lines 906-917.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLogic][string:GetHeroArchivePreloadCDNUrl]
HeroLogic.GetHeroArchivePreloadCDNUrl = function(heroId)
  local heroArchiveTable = Facade.TableManager:GetTable("HeroArchive")
  local cdnUrlList = {}
  if heroArchiveTable then
    for _, archive in pairs(heroArchiveTable) do
      if archive.ID == tonumber(heroId) and archive.ArchiveBGImgUrl and archive.ArchiveBGImgUrl ~= "" then
        table.insert(cdnUrlList, string.format("Resource/Texture/Hero/%s", archive.ArchiveBGImgUrl))
      end
    end
  end
  return cdnUrlList
end

return HeroLogic
