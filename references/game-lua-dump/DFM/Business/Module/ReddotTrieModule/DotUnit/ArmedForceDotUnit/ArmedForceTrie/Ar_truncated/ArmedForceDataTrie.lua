-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.ArmedForceDotUnit.ArmedForceTrie.Ar<truncated>
-- Debug sources: @ArmedForceDataTrie.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Ar_truncated = {}

-- Original source @ArmedForceDataTrie.lua, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.ArmedForceDotUnit.ArmedForceTrie.Ar<truncated>][string:InitTrie]
Ar_truncated.InitTrie = function(self)
  self:GenerateSubTrie(ArmedForceManifest)
end

-- Original source @ArmedForceDataTrie.lua, lines 25-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.ArmedForceDotUnit.ArmedForceTrie.Ar<truncated>][string:GetRentalConsumableNum]
Ar_truncated.GetRentalConsumableNum = function(label)
  local rentalVoucherNum = 0
  local itemMainType = EItemType.CollectionProp
  local itemSubType = ECollectableType.RentalVoucher
  local consumableItems = Server.CollectionServer:GetCollectionItemsByMainTypeOrSubType(itemMainType, itemSubType)
  local countedIds = {}
  table.walk(consumableItems, function(v, k)
    if countedIds[v.id] then
      return
    end
    countedIds[v.id] = true
    local idNum = Server.CollectionServer:GetCollectionItemsNumById(v.id)
    if label then
      if Label2RentalConsumableID[label] == v.id then
        rentalVoucherNum = rentalVoucherNum + idNum
      elseif Label2RentalConsumableID[label] == 0 and not table.contains(Label2RentalConsumableID, v.id) then
        rentalVoucherNum = rentalVoucherNum + idNum
      end
    else
      rentalVoucherNum = rentalVoucherNum + idNum
    end
  end)
  return rentalVoucherNum
end

-- Original source @ArmedForceDataTrie.lua, lines 51-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.ArmedForceDotUnit.ArmedForceTrie.Ar<truncated>][string:CheckRentalNumberFun]
Ar_truncated.CheckRentalNumberFun = function()
  local rentalConsumableNum = ArmedForceDataTrie.GetRentalConsumableNum()
  return 0 < rentalConsumableNum, rentalConsumableNum
end

-- Original source @ArmedForceDataTrie.lua, lines 56-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.ArmedForceDotUnit.ArmedForceTrie.Ar<truncated>][string:CheckRentalNumberByTab]
Ar_truncated.CheckRentalNumberByTab = function(id)
  if not id then
    return false, 0
  end
  local rentalConsumableNum = ArmedForceDataTrie.GetRentalConsumableNum(id)
  return 0 < rentalConsumableNum, rentalConsumableNum
end

return Ar_truncated
