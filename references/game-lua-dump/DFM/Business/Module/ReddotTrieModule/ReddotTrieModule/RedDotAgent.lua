-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.ReddotTrieModule
-- Debug sources: @RedDotAgent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ReddotTrieModule = {}

-- Original source @RedDotAgent.lua, lines 262-262.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotTrieModule][string:_ins][string:Field][string:_observersMap][number:23][string:_reddotDataTrie][string:reddotDataNodeMap][string:Mode2][string:fCheckFunc]
ReddotTrieModule.reddotDataNodeMap_Mode2_fCheckFunc = function()
  return self.data > 0, self.data
end

-- Original source @RedDotAgent.lua, lines 275-281.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotTrieModule][string:_ins][string:Field][string:_observersMap][number:23][string:manager][string:allDataNodes][string:Mode2/SubActivity4][string:getter]
ReddotTrieModule.allDataNodes_Mode2_SubActivity4_getter = function()
  local newData = 0
  for member in pairs(obj.setMembers) do
    newData = newData + (0 < member.data and 1 or 0)
  end
  return newData
end

return ReddotTrieModule
