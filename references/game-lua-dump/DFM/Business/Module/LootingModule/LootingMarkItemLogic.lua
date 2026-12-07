-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LootingModule.LootingMarkItemLogic
-- Debug sources: @LootingMarkItemLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LootingMarkItemLogic = {}

-- Original source @LootingMarkItemLogic.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingMarkItemLogic][string:MarkItem].<upvalue:log>
LootingMarkItemLogic.MarkItem = function(...)
  loginfo("[LootingMarkItemLogic]", ...)
end

-- Original source @LootingMarkItemLogic.lua, lines 21-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingMarkItemLogic][string:GetGPMarkerController]
LootingMarkItemLogic.GetGPMarkerController = function()
  local controller = InGameController:Get():GetGPPlayerController()
  if controller then
    return controller:GetGPMarkerController()
  end
  return nil
end

-- Original source @LootingMarkItemLogic.lua, lines 31-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingMarkItemLogic][string:CheckItemMarkable]
LootingMarkItemLogic.CheckItemMarkable = function(item)
  if not item then
    return false
  end
  if item:NeedSearchByLocalPlayer() then
    return false
  end
  if not item.InSlot then
    return false
  end
  local slotGroup = item.InSlot:GetSlotGroup()
  return slotGroup == ESlotGroup.Nearby or slotGroup == ESlotGroup.DeadBody
end

-- Original source @LootingMarkItemLogic.lua, lines 40-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingMarkItemLogic][string:CheckItemMarked]
LootingMarkItemLogic.CheckItemMarked = function(itemGid)
  local markerCtrl = LootingMarkItemLogic.GetGPMarkerController()
  if markerCtrl then
    local result, markInfo = markerCtrl:GetShowMarkedItemByGID(itemGid, TEMP_MARKING_INFO)
    if result then
      return result, markInfo
    end
  end
  return false, nil
end

-- Original source @LootingMarkItemLogic.lua, lines 52-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingMarkItemLogic][string:CheckItemMarkedByPlayer]
LootingMarkItemLogic.CheckItemMarkedByPlayer = function(itemGid, character)
  character = setdefault(character, InGameController:Get():GetGPCharacter())
  local markerCtrl = LootingMarkItemLogic.GetGPMarkerController()
  if markerCtrl then
    local result, markInfos = markerCtrl:GetMarkedItemsByGID(itemGid, {})
    if not result then
      return false, nil
    end
    for _, markInfo in ipairs(markInfos) do
      if markInfo.OwnerCharacter == character then
        return true, markInfo
      end
    end
  end
  return false, nil
end

-- Original source @LootingMarkItemLogic.lua, lines 73-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingMarkItemLogic][string:MarkItem]
LootingMarkItemLogic.MarkItem__L73_114 = function(item)
  local itemGid = item.gid
  log("MarkItem", itemGid)
  local markerCtrl = LootingMarkItemLogic.GetGPMarkerController()
  if markerCtrl then
    local currentInteractor
    local currentSelectorData = Server.LootingServer:GetCurrentSelectorData()
    if currentSelectorData.type == EGamePickupType.NearbyPickups then
      currentInteractor = Server.LootingServer:GetCurrentNearbyPickupByGID(item.gid)
    else
      currentInteractor = currentSelectorData.interactors[1]
    end
    if currentInteractor then
      markerCtrl:ServerMarkContainerItem(currentInteractor, itemGid)
      local itemMainType = item.itemMainType
      if itemMainType == EItemType.Weapon or itemMainType == EItemType.Receiver then
        markerCtrl:SendChatMsg(EMarkingMarkerType.PlayerMarker_Item, EMarkingItemType.Weapon, false, 0)
      else
        markerCtrl:SendChatMsg(EMarkingMarkerType.PlayerMarker_Item, EMarkingItemType.LootingItem, false, 0)
      end
      local tip = string.format(LootingConfig.Loc.LootingMarkItem, item.name)
      Module.CommonTips:ShowSimpleTip(tip)
      return true
    else
      logerror("LootingMarkItemLogic.MarkItem no iteractor", item.name)
      return false
    end
  end
  return false
end

-- Original source @LootingMarkItemLogic.lua, lines 116-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingMarkItemLogic][string:CancelMarkItem]
LootingMarkItemLogic.CancelMarkItem = function()
  log("CancelMarkItem")
  local markerCtrl = LootingMarkItemLogic.GetGPMarkerController()
  if markerCtrl then
    local character = InGameController:Get():GetGPCharacter()
    local bFound, markInfo = markerCtrl:GetPlayerMarkItem(character, TEMP_MARKING_INFO)
    if bFound then
      local currentMarkItem = Server.LootingServer:GetItemDataByGid(markInfo.ItemGid)
      if currentMarkItem then
        local tip = string.format(LootingConfig.Loc.LootingCancelMarkItem, currentMarkItem.name)
        Module.CommonTips:ShowSimpleTip(tip)
      end
      for _, markItem in ipairs(markerCtrl.ItemMarkingInfoArray) do
        if markItem.ItemGid == markInfo.ItemGid then
          markerCtrl:ServerCancelItemMarker(markItem.MarkingItemType, markItem.ItemId, false, character)
          break
        end
      end
      return true
    end
  end
  return false
end

-- Original source @LootingMarkItemLogic.lua, lines 143-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingMarkItemLogic][string:BroadcastPlayerItemMarkingInfoArrayChange]
LootingMarkItemLogic.BroadcastPlayerItemMarkingInfoArrayChange = function()
  local markerCtrl = LootingMarkItemLogic.GetGPMarkerController()
  if markerCtrl then
    local markItemSet = {}
    for _, markItem in ipairs(markerCtrl.ItemMarkingInfoArray) do
      markItemSet[markItem.ItemGid] = true
    end
    LootingConfig.Events.evtPlayerItemMarkingInfoArrayChange:Invoke(markItemSet)
  end
end

-- Original source @LootingMarkItemLogic.lua, lines 160-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingMarkItemLogic][string:EnterMarkSelectionMode]
LootingMarkItemLogic.EnterMarkSelectionMode = function()
  if bInMarkSelectionMode then
    return
  end
  log("EnterMarkSelectionMode")
  bInMarkSelectionMode = true
  Module.CommonTips:ShowSimpleTip(LootingConfig.Loc.LootingMarkItemStartSelection)
  LootingConfig.Events.evtMarkSelectionModeChange:Invoke(true)
end

-- Original source @LootingMarkItemLogic.lua, lines 174-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingMarkItemLogic][string:LeaveMarkSelectionMode]
LootingMarkItemLogic.LeaveMarkSelectionMode = function()
  if not bInMarkSelectionMode then
    return
  end
  log("LeaveMarkSelectionMode")
  bInMarkSelectionMode = false
  LootingConfig.Events.evtMarkSelectionModeChange:Invoke(false)
end

-- Original source @LootingMarkItemLogic.lua, lines 186-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingMarkItemLogic][string:IsInMarkSelectionMode]
LootingMarkItemLogic.IsInMarkSelectionMode = function()
  return bInMarkSelectionMode
end

-- Original source @LootingMarkItemLogic.lua, lines 190-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingMarkItemLogic][string:PlayerSelectMarkItem]
LootingMarkItemLogic.PlayerSelectMarkItem = function(item)
  log("PlayerSelectMarkItem", item.name)
  LootingMarkItemLogic.MarkItem(item)
  LootingMarkItemLogic.LeaveMarkSelectionMode()
end

-- Original source @LootingMarkItemLogic.lua, lines 198-202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingMarkItemLogic][string:PlayerDontSelectMarkItem]
LootingMarkItemLogic.PlayerDontSelectMarkItem = function()
  log("PlayerDontSelectMarkItem")
  LootingMarkItemLogic.LeaveMarkSelectionMode()
end

-- Original source @LootingMarkItemLogic.lua, lines 205-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingMarkItemLogic][string:UpdateItemViewInteractive]
LootingMarkItemLogic.UpdateItemViewInteractive = function(itemView)
  if LootingMarkItemLogic.IsInMarkSelectionMode() then
    itemView:SetCppValue("bHandleDrag", false)
    itemView:SetCppValue("bHandleDoubleClick", false)
    itemView:SetCppValue("bHandleLongPress", false)
  else
    itemView:RestoreInteractive()
  end
end

return LootingMarkItemLogic
