-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.ArmoryDotUnit.ArmoryDataTree
-- Debug sources: @ArmoryDataTree.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ArmoryDataTree = {}

-- Original source @ArmoryDataTree.lua, lines 11-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.ArmoryDotUnit.ArmoryDataTree][string:InitTrie]
ArmoryDataTree.InitTrie = function(self)
  self:GenerateSubTrie(ArmoryManifest)
end

-- Original source @ArmoryDataTree.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.ArmoryDotUnit.ArmoryDataTree][string:CheckArmoryLobbyTabReddot]
ArmoryDataTree.CheckArmoryLobbyTabReddot = function(id)
  return Server.ArmoryServer:CheckRedDotState()
end

return ArmoryDataTree
