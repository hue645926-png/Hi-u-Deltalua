-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.LiveRadioDotUnit.LiveRadioTrie.Live<truncated>
-- Debug sources: @LiveRadioDataTrie.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Live_truncated = {}

-- Original source @LiveRadioDataTrie.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.LiveRadioDotUnit.LiveRadioTrie.Live<truncated>][string:InitTrie]
Live_truncated.InitTrie = function(self)
  self:GenerateSubTrie(LiveRadioManifest)
end

-- Original source @LiveRadioDataTrie.lua, lines 17-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.LiveRadioDotUnit.LiveRadioTrie.Live<truncated>][string:CheckLiveRadioEntranceRadDot]
Live_truncated.CheckLiveRadioEntranceRadDot = function(id)
  if rawget(Module, "LiveRadio") then
    return Module.LiveRadio.Field.bShowEntranceRedDot
  end
  return false
end

return Live_truncated
