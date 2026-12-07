-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @LootingAutoLootLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LootingAutoLootLogic = {}

-- Original source @LootingAutoLootLogic.lua, lines 48-50.
-- First live path: PRIMARY._G[string:EnableShowAutoLootTips]
LootingAutoLootLogic.EnableShowAutoLootTips = function(bEnable)
  bShowAutoLootTips = bEnable
end

return LootingAutoLootLogic
