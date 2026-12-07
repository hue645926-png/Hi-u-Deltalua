-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InsuranceModule.Logic.InsuranceLogic
-- Debug sources: @InsuranceLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InsuranceLogic = {}

-- Original source @InsuranceLogic.lua, lines 11-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InsuranceModule.Logic.InsuranceLogic][string:CalcTotalPrice]
InsuranceLogic.CalcTotalPrice = function(slotList)
  local totalPrice = 0
  for _, Slot in pairs(slotList) do
    local items = Slot:GetAllItems()
    for _, Item in pairs(items) do
      if Module.Insurance.Field:GetSingleBuyItem(Item._prop.gid) and Item._reason ~= EInsuranceAddStockReason.kInsuranceAddStockReasonTeammateRestore then
        totalPrice = totalPrice + Item:GetTotalSellPrice()
      end
    end
  end
  return totalPrice
end

-- Original source @InsuranceLogic.lua, lines 26-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InsuranceModule.Logic.InsuranceLogic][string:IsAnyItemSelected]
InsuranceLogic.IsAnyItemSelected = function()
  local bIsAnyItemSelected = false
  if next(Module.Insurance.Field:GetAllBuyList()) then
    bIsAnyItemSelected = true
  end
  return bIsAnyItemSelected
end

-- Original source @InsuranceLogic.lua, lines 34-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InsuranceModule.Logic.InsuranceLogic][string:ReleaseTimeHandle]
InsuranceLogic.ReleaseTimeHandle = function(timeHandle)
  if timeHandle then
    timeHandle:Release()
    timeHandle = nil
  end
end

-- Original source @InsuranceLogic.lua, lines 41-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InsuranceModule.Logic.InsuranceLogic][string:CalcSlotLeaveTime]
InsuranceLogic.CalcSlotLeaveTime = function(slot)
  local expires_in = 0
  if slot then
    expires_in = slot:GetLeaveTime()
    if expires_in < 0 then
      expires_in = 0
    end
  end
  return expires_in
end

-- Original source @InsuranceLogic.lua, lines 51-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InsuranceModule.Logic.InsuranceLogic][string:SetSelectedItemStatus]
InsuranceLogic.SetSelectedItemStatus = function(slot, bIsChecked, match_id)
  if slot then
    local allItems = slot:GetAllItems()
    for _, Item in pairs(allItems) do
      if Item then
        if bIsChecked then
          if not Module.Insurance.Field:GetSingleBuyItem(Item._gid) then
            Module.Insurance.Field:SetSingleBuyItem(Item._gid, match_id)
          end
        else
          Module.Insurance.Field:SetSingleBuyItem(Item._gid, nil)
        end
        Module.CommonWidget:SetItemMultiSelected(Item.item, Module.Insurance.Field:GetSingleBuyItem(Item._gid), true)
        Module.Insurance.Config.evtInsuranceItemSelected:Invoke(Item._gid, Item._matchId)
      end
    end
  end
end

-- Original source @InsuranceLogic.lua, lines 71-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InsuranceModule.Logic.InsuranceLogic][string:IsAnyCheckedItem]
InsuranceLogic.IsAnyCheckedItem = function(slot)
  local bIsChecked = true
  if slot then
    local allItems = slot:GetAllItems()
    for _, Item in pairs(allItems) do
      if not Module.Insurance.Field:GetSingleBuyItem(Item._prop.gid) then
        bIsChecked = false
        loginfo("InsuranceLogic.IsAnyCheckedItem")
        break
      end
    end
  end
  return bIsChecked
end

-- Original source @InsuranceLogic.lua, lines 86-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InsuranceModule.Logic.InsuranceLogic][string:GetSlotGameEndTime]
InsuranceLogic.GetSlotGameEndTime = function(slot)
  return TimeUtil.TransTimestamp2YYMMDDHHMMSSStr(slot._endTime)
end

-- Original source @InsuranceLogic.lua, lines 90-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InsuranceModule.Logic.InsuranceLogic][string:SetBuyItemStatus]
InsuranceLogic.SetBuyItemStatus = function(gid, match_id)
  if not Module.Insurance.Field:GetSingleBuyItem(gid) then
    Module.Insurance.Field:SetSingleBuyItem(gid, match_id)
  else
    Module.Insurance.Field:SetSingleBuyItem(gid, nil)
  end
end

-- Original source @InsuranceLogic.lua, lines 98-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InsuranceModule.Logic.InsuranceLogic][string:AdapterImgSize]
InsuranceLogic.AdapterImgSize = function(item)
  local unitLength = ItemConfig.DefaultItemViewSize
  return FVector2D(unitLength * item.length, unitLength * item.width) * 2
end

-- Original source @InsuranceLogic.lua, lines 103-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InsuranceModule.Logic.InsuranceLogic][string:GetItemPriceIconPath]
InsuranceLogic.GetItemPriceIconPath = function(itemType)
  local priceItemAsset = ItemConfigTool.GetItemAssetById(itemType)
  if priceItemAsset and priceItemAsset.ItemIcon then
    return FLuaHelper.SoftObjectPtrToString(priceItemAsset.ItemIcon)
  end
  return nil
end

return InsuranceLogic
