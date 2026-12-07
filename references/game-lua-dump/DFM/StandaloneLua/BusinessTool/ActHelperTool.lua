-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.StandaloneLua.BusinessTool.ActHelperTool
-- Debug sources: @ActHelperTool.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ActHelperTool = {}

-- Original source @ActHelperTool.lua, lines 9-19.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ActHelperTool][string:RemoveFromHashList]
ActHelperTool.RemoveFromHashList = function(hashMap, key, value)
  if not hashMap[key] then
    return
  end
  for i = #hashMap[key], 1, -1 do
    if hashMap[key][i] == value then
      table.remove(hashMap[key], i)
    end
  end
  if #hashMap[key] == 0 then
    hashMap[key] = nil
  end
end

-- Original source @ActHelperTool.lua, lines 22-28.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ActHelperTool][string:AddToHashList]
ActHelperTool.AddToHashList = function(hashMap, key, value)
  if not hashMap[key] then
    hashMap[key] = {value}
  else
    table.insert(hashMap[key], value)
  end
end

-- Original source @ActHelperTool.lua, lines 31-38.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ActHelperTool][string:ArrayRemoveFirstMatch]
ActHelperTool.ArrayRemoveFirstMatch = function(arr, predicate)
  for i = 1, #arr do
    if predicate(arr[i]) then
      table.remove(arr, i)
      break
    end
  end
end

return ActHelperTool
