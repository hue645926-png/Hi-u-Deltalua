-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.ActivityDotUnit.ActivityTrie.Activi<truncated>
-- Debug sources: @RedDotAgent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Activi_truncated = {}

-- Original source @RedDotAgent.lua, lines 262-262.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.ActivityDotUnit.ActivityTrie.Activi<truncated>][string:reddotDataNodeMap][string:Mode3][string:fCheckFunc]
Activi_truncated.reddotDataNodeMap_Mode3_fCheckFunc = function()
  return self.data > 0, self.data
end

-- Original source @RedDotAgent.lua, lines 275-281.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.ActivityDotUnit.ActivityTrie.Activi<truncated>][string:reddotDataNodeMap][string:Mode3][string:__RedDotAgentNode][string:getter]
Activi_truncated.Mode3_RedDotAgentNode_getter = function()
  local newData = 0
  for member in pairs(obj.setMembers) do
    newData = newData + (0 < member.data and 1 or 0)
  end
  return newData
end

return Activi_truncated
