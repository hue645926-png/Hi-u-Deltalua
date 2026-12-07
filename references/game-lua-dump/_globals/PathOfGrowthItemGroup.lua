-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @PathOfGrowthItemGroup.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PathOfGrowthItemGroup = {}

-- Original source @PathOfGrowthItemGroup.lua, lines 94-101.
-- First live path: PRIMARY._G[string:Facade][string:LuaFramingManager][string:taskPool][number:39][number:1]
PathOfGrowthItemGroup.Facade_LuaFramingManager_taskPool = function(self)
  local weakItemUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.PathOfGrowthItem, self._wtItemsBox, nil, item, bIsUnlocked)
  local itemWidget = getfromweak(weakItemUIIns)
  if itemWidget then
    table.insert(self._instanceIds, instanceId)
    itemWidget:IsVis(index < #self._items)
  end
end

return PathOfGrowthItemGroup
