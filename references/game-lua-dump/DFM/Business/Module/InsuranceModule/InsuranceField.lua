-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InsuranceModule.InsuranceField
-- Debug sources: @InsuranceField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InsuranceField = {}

-- Original source @InsuranceField.lua, lines 12-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InsuranceModule.InsuranceField][string:GetSingleBuyItem].<upvalue:xxww_>
InsuranceField.GetSingleBuyItem = function(...)
  loginfo("[xxww] ", ...)
end

-- Original source @InsuranceField.lua, lines 21-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InsuranceModule.InsuranceField][string:SortAllSlotByTime]
InsuranceField.SortAllSlotByTime = function(self, slotTable)
  xxww_("InsuranceField:SortAllSlotByTime")
  local insutanceSlotArray = {}
  for _, Slot in pairs(slotTable) do
    table.insert(insutanceSlotArray, Slot)
  end
  table.sort(insutanceSlotArray, function(a, b)
    if a._reason == b._reason then
      return a._endTime > b._endTime
    elseif a._reason == EInsuranceAddStockReason.kInsuranceAddStockReasonTeammateRestore then
      return true
    elseif b._reason == EInsuranceAddStockReason.kInsuranceAddStockReasonTeammateRestore then
      return false
    else
      return a._endTime > b._endTime
    end
  end)
  return insutanceSlotArray
end

-- Original source @InsuranceField.lua, lines 47-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InsuranceModule.InsuranceField][string:GetSingleBuyItem]
InsuranceField.GetSingleBuyItem__L47_56 = function(self, gid)
  local index = 0
  for k, v in pairs(self._buyList) do
    if v then
      index = index + 1
    end
  end
  xxww_("InsuranceField:GetSingleBuyItem ", index)
  return self._buyList[gid]
end

-- Original source @InsuranceField.lua, lines 58-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InsuranceModule.InsuranceField][string:SetSingleBuyItem]
InsuranceField.SetSingleBuyItem = function(self, gid, match_id)
  self._buyList[gid] = match_id
  Module.Insurance.Config.evtInsuranceItemSelected:Invoke(gid, match_id)
end

-- Original source @InsuranceField.lua, lines 63-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InsuranceModule.InsuranceField][string:ClearAllBuyList]
InsuranceField.ClearAllBuyList = function(self)
  self._buyList = {}
end

-- Original source @InsuranceField.lua, lines 67-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InsuranceModule.InsuranceField][string:GetAllBuyList]
InsuranceField.GetAllBuyList = function(self)
  return self._buyList
end

-- Original source @InsuranceField.lua, lines 72-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InsuranceModule.InsuranceField][string:SortAllItemById]
InsuranceField.SortAllItemById = function(self, allItems)
  local itemArray = {}
  for _, Item in pairs(allItems) do
    if Item then
      table.insert(itemArray, Item)
    end
  end
  table.sort(itemArray, function(AItem, BItem)
    if AItem._prop.id == BItem._prop.id then
      return AItem._prop.gid < BItem._prop.gid
    end
    return AItem._prop.id < BItem._prop.id
  end)
  return itemArray
end

return InsuranceField
