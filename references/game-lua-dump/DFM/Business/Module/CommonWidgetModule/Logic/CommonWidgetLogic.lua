-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.Logic.CommonWidgetLogic
-- Debug sources: @CommonWidgetLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonWidgetLogic = {}

-- Original source @CommonWidgetLogic.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonWidgetLogic][string:GetItemScrollCmd].<upvalue:getField>
CommonWidgetLogic.GetItemScrollCmd = function()
  return Module.CommonWidget.Field
end

-- Original source @CommonWidgetLogic.lua, lines 29-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonWidgetLogic][string:BindCppEvents]
CommonWidgetLogic.BindCppEvents = function()
  UGPUserInterfaceGlobalDelegates.Get(GetWorld()).OnDFButtonClickedWithID:Add(CommonWidgetLogic._OnDFButtonClickedWithID)
end

-- Original source @CommonWidgetLogic.lua, lines 33-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonWidgetLogic][string:UnBindCppEvents]
CommonWidgetLogic.UnBindCppEvents = function()
  UGPUserInterfaceGlobalDelegates.Get(GetWorld()).OnDFButtonClickedWithID:Remove(CommonWidgetLogic._OnDFButtonClickedWithID)
end

-- Original source @CommonWidgetLogic.lua, lines 37-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonWidgetLogic][string:BindModuleEvents]
CommonWidgetLogic.BindModuleEvents = function()
  if rawget(Server, "InventoryServer") then
    Server.InventoryServer.Events.evtItemMove:AddListener(CommonWidgetLogic._OnItemMoved)
    Server.InventoryServer.Events.evtItemMoveFail:AddListener(CommonWidgetLogic._OnItemMoveFail)
  end
  if rawget(Server, "LootingServer") then
    Server.LootingServer.Events.evtLootingItemMove:AddListener(CommonWidgetLogic._OnItemMoved)
    Server.LootingServer.Events.evtItemMoveFail:AddListener(CommonWidgetLogic._OnItemMoveFail)
  end
  if rawget(Server, "ShopServer") then
    Server.ShopServer.Events.evtSellRes:AddListener(CommonWidgetLogic._OnSellRes)
  end
end

-- Original source @CommonWidgetLogic.lua, lines 52-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonWidgetLogic][string:UnBindModuleEvents]
CommonWidgetLogic.UnBindModuleEvents = function()
  if rawget(Server, "InventoryServer") then
    Server.InventoryServer.Events.evtItemMove:RemoveListener(CommonWidgetLogic._OnItemMoved)
    Server.InventoryServer.Events.evtItemMoveFail:RemoveListener(CommonWidgetLogic._OnItemMoveFail)
  end
  if rawget(Server, "LootingServer") then
    Server.LootingServer.Events.evtLootingItemMove:RemoveListener(CommonWidgetLogic._OnItemMoved)
    Server.LootingServer.Events.evtItemMoveFail:RemoveListener(CommonWidgetLogic._OnItemMoveFail)
  end
  if rawget(Server, "ShopServer") then
    Server.ShopServer.Events.evtSellRes:RemoveListener(CommonWidgetLogic._OnSellRes)
  end
end

-- Original source @CommonWidgetLogic.lua, lines 70-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonWidgetLogic][string:_OnItemClicked]
CommonWidgetLogic.OnItemClicked = function(itemView)
end

-- Original source @CommonWidgetLogic.lua, lines 74-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonWidgetLogic][string:_OnItemMoved]
CommonWidgetLogic.OnItemMoved = function(itemMoveCmd)
  local item = itemMoveCmd.item
  local reason = itemMoveCmd.Reason
  if item and reason == PropChangeType.Del and ItemViewLogic.CheckItemMultiSelected(item) then
    ItemViewLogic.SetItemMultiSelected(item, false)
  end
end

-- Original source @CommonWidgetLogic.lua, lines 86-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonWidgetLogic][string:_OnSellRes]
CommonWidgetLogic.OnSellRes = function(res)
  if res.result == 0 then
    Module.CommonWidget:ResetItemMultiSelection()
  end
end

-- Original source @CommonWidgetLogic.lua, lines 92-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonWidgetLogic][string:_OnItemMoveFail]
CommonWidgetLogic.OnItemMoveFail = function(item)
  Module.CommonWidget:NotifyItemMoveFail(item)
end

-- Original source @CommonWidgetLogic.lua, lines 105-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonWidgetLogic][string:GetRemainTime]
CommonWidgetLogic.GetRemainTime = function(endTimestamp)
  local remainTime = endTimestamp - Facade.ClockManager:GetServerTimestamp()
  if remainTime <= 0 then
    remainTime = 0
  end
  local hour, min, second = TimeUtil.GetSecondsFormatHHMMSS(remainTime)
  local timeStr, day
  day = math.floor(hour / 24)
  if 0 < day then
    timeStr = StringUtil.Key2StrFormat(CommonWidgetConfig.Loc.DayText, {day = day})
  elseif 0 < hour then
    timeStr = StringUtil.Key2StrFormat(CommonWidgetConfig.Loc.HourText, {hour = hour})
  elseif 0 < min then
    timeStr = StringUtil.Key2StrFormat(CommonWidgetConfig.Loc.MinText, {min = min})
  else
    timeStr = StringUtil.Key2StrFormat(CommonWidgetConfig.Loc.SecondText, {sec = second})
  end
  return timeStr
end

-- Original source @CommonWidgetLogic.lua, lines 128-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonWidgetLogic][string:GetAssignedItemView]
CommonWidgetLogic.GetAssignedItemView = function(Item)
  for ItemView, _ in pairs(getField().allRegisteredIVs) do
    if ItemView and ItemView.__cppinst and ItemView.item == Item then
      return ItemView
    end
  end
end

-- Original source @CommonWidgetLogic.lua, lines 137-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonWidgetLogic][string:IsInMp]
CommonWidgetLogic.IsInMp = function()
  return Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Lobby
end

-- Original source @CommonWidgetLogic.lua, lines 141-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonWidgetLogic][string:SetScrollEndHandle]
CommonWidgetLogic.SetScrollEndHandle = function(inOnScrollEndHandle)
  local scrollBox = getField().itemScrollCmd.scrollBox
  local onScrollEndHandle = getField().itemScrollCmd.onScrollEndHandle
  if scrollBox and onScrollEndHandle then
    scrollBox.OnScrollEnd:Remove(onScrollEndHandle)
  end
  getField().itemScrollCmd.onScrollEndHandle = inOnScrollEndHandle
end

-- Original source @CommonWidgetLogic.lua, lines 150-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonWidgetLogic][string:RemoveItemScrollCmd]
CommonWidgetLogic.RemoveItemScrollCmd = function()
  CommonWidgetLogic.SetScrollEndHandle(nil)
  getField().itemScrollCmd.itemToScroll = nil
  getField().itemScrollCmd.scrollBox = nil
end

-- Original source @CommonWidgetLogic.lua, lines 157-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonWidgetLogic][string:SetItemScrollCmd]
CommonWidgetLogic.SetItemScrollCmd = function(itemMoveInfo, scrollBox)
  if itemMoveInfo.bNeedScrollTo then
    CommonWidgetLogic.RemoveItemScrollCmd()
    local item = itemMoveInfo.item
    if item and item.InSlot and item.InSlot:IsEquipableSlot() then
      CommonWidgetLogic.SetItemScrollCmd_Internal(item, scrollBox)
    end
  end
end

-- Original source @CommonWidgetLogic.lua, lines 168-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonWidgetLogic][string:SetItemScrollCmd_Internal]
CommonWidgetLogic.SetItemScrollCmd_Internal = function(item, scrollBox)
  getField().itemScrollCmd.itemToScroll = item
  getField().itemScrollCmd.scrollBox = scrollBox
end

-- Original source @CommonWidgetLogic.lua, lines 173-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonWidgetLogic][string:GetItemScrollCmd]
CommonWidgetLogic.GetItemScrollCmd__L173_175 = function()
  return getField().itemScrollCmd.itemToScroll, getField().itemScrollCmd.scrollBox
end

-- Original source @CommonWidgetLogic.lua, lines 179-242.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonWidgetLogic][string:ShouldShowDragDescTipItem]
CommonWidgetLogic.ShouldShowDragDescTipItem = function(item, tipType)
  if tipType == CommonWidgetConfig.DragDescTipType.TaskItem then
    if Server.QuestServer:IsSOLQuestItemButNotDSPickUpProp(item.id, item.bindType) and not item:IsCollectionCabinetItem() then
      return true
    end
  elseif tipType == CommonWidgetConfig.DragDescTipType.NotAllowedToCarryIn then
    if ItemOperaTool.CheckRunWarehouseLogic() and not ItemOperaTool.bInSettlement then
      local idstr = string.sub(item.id, 1, 4)
      if idstr ~= "1505" then
        local bCantTaken, cantTakenType = Module.IrisSafeHouse:CheckItemCantTaken(item)
        if bCantTaken and cantTakenType == 1 then
          return true
        end
      end
    end
  elseif tipType == CommonWidgetConfig.DragDescTipType.PokerBoxNotAllowedToCarryIn then
    if ItemOperaTool.CheckRunWarehouseLogic() and not ItemOperaTool.bInSettlement and item:IsPokerBox() and not item:IsPokerBoxStrictlyFull() then
      local matchModeID = Server.GameModeServer:GetMatchModeID()
      if matchModeID ~= 0 and not Server.GameModeServer:IsPeakRanks() and not Server.GameModeServer:IsSOLChallenge() and not Server.GameModeServer:IsArena() then
        return true
      end
    end
  elseif tipType == CommonWidgetConfig.DragDescTipType.NotAllowedToCarryInSoMany then
    if ItemOperaTool.CheckRunWarehouseLogic() and not ItemOperaTool.bInSettlement then
      local idstr = string.sub(item.id, 1, 4)
      if idstr ~= "1505" then
        local bCantTaken, cantTakenType = Module.IrisSafeHouse:CheckItemCantTaken(item)
        if bCantTaken and cantTakenType == 2 then
          return true
        end
      end
    end
  elseif tipType == CommonWidgetConfig.DragDescTipType.NotAllowedToCarryOut then
    if not ItemOperaTool.CheckRunWarehouseLogic() and not ItemOperaTool.bIsInCollectionRoom then
      if ItemOperaTool.IsItemIDForbiddenToCarryOut(item.id) then
        return true
      end
      local playerState = Facade.GameFlowManager:GetOBOrLocalPlayerState()
      local ownerPlayerId = item:GetOwnerPlayerId()
      if isvalid(playerState) and playerState:IsItemForbiddenToCarryOut(item.id, ownerPlayerId) then
        return true
      end
    end
  elseif tipType == CommonWidgetConfig.DragDescTipType.ContractItem then
    if not ItemOperaTool.CheckRunWarehouseLogic() and ItemBaseTool.IsContractItem(item) then
      return true
    end
  elseif tipType == CommonWidgetConfig.DragDescTipType.ExposurePos then
    if not ItemOperaTool.CheckRunWarehouseLogic() and not ItemOperaTool.bIsInCollectionRoom and item:IsExposureItem() then
      return true
    end
  elseif tipType == CommonWidgetConfig.DragDescTipType.CollectItem and Server.InventoryServer:CheckItemMarked(item.id) then
    return true
  end
  return false
end

-- Original source @CommonWidgetLogic.lua, lines 245-256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonWidgetLogic][string:GetDragDescTipItemText]
CommonWidgetLogic.GetDragDescTipItemText = function(item, tipType)
  local text = CommonWidgetConfig.DragDescTipType2Text[tipType] or ""
  if tipType == CommonWidgetConfig.DragDescTipType.LimitTimeOutOfMatch then
    text = string.format(text, 1)
  elseif tipType == CommonWidgetConfig.DragDescTipType.ExposurePos then
    local newText = item and ItemConfigTool.GetExposureText(item.id)
    if newText then
      text = newText
    end
  end
  return text
end

return CommonWidgetLogic
