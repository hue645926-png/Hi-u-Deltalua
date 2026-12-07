-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CollectionModule.CollectionConfig
-- Debug sources: @CollectionConfig.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CollectionConfig = {}

-- Original source @CollectionConfig.lua, lines 1325-1327.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionConfig][string:CollectionTabId2Info][number:8][string:conditionFunc]
CollectionConfig.CollectionTabId2Info_conditionFunc = function()
  return not Module.LobbySOLChallenge:CheckInSOLChallengeMode()
end

-- Original source @CollectionConfig.lua, lines 1334-1338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionConfig][string:CollectionTabId2Info][number:9][string:conditionFunc]
CollectionConfig.CollectionTabId2Info_conditionFunc__L1334_1338 = function()
  logerror("[jackalshen] Collection LuckyNestOn = " .. tostring(table.nums(Server.StoreServer:CheckIsLuckyNestOn()) > 0))
  logerror("[jackalshen] Collection owned deathbox skin = " .. tostring(Server.CollectionServer:OwnedAnyDeathBoxSkin()))
  return table.nums(Server.StoreServer:CheckIsLuckyNestOn()) > 0 or Server.CollectionServer:OwnedAnyDeathBoxSkin()
end

return CollectionConfig
