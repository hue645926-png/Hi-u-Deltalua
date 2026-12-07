-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @StoreLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local StoreLogic = {}

-- Original source @StoreLogic.lua, lines 1005-1040.
-- First live path: PRIMARY._G[string:_getItemSortInfo]
StoreLogic.getItemSortInfo = function(goodsStr)
  local items = {}
  if goodsStr == nil then
    return items
  end
  local bGoodsFormat = false
  if string.sub(goodsStr, 1, 2) == "{{" and string.sub(goodsStr, -2) == "}}" then
    bGoodsFormat = true
  end
  if bGoodsFormat == false then
    return items
  end
  goodsStr = goodsStr:sub(2, -2)
  local items = {}
  for item_str in string.gmatch(goodsStr, "{[^}]+}") do
    item_str = item_str:sub(2, -2)
    local item = {}
    local data = {}
    for value in string.gmatch(item_str, "[^,]+") do
      value = tonumber(value)
      table.insert(data, value)
    end
    item.id = data[1]
    item.sort = data[2]
    table.insert(items, item)
  end
  return items
end

return StoreLogic
