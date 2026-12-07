-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.H5LiveRadioDotUnit.H5LiveRadioTrie.<truncated>
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local truncated = {}

-- Original source =?, lines 9-11.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.H5LiveRadioDotUnit.H5LiveRadioTrie.<truncated>][string:InitTrie]
truncated.InitTrie = function(A0_1)
  local L1_1, L2_1, L3_1
  L2_1 = A0_1
  L1_1 = A0_1.GenerateSubTrie
  L3_1 = _ENV
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 13-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.H5LiveRadioDotUnit.H5LiveRadioTrie.<truncated>][string:CheckH5LiveRadioMsgFun]
truncated.CheckH5LiveRadioMsgFun = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = rawget
  L2_1 = Module
  L3_1 = "LiveRadio"
  L1_1 = L1_1(L2_1, L3_1)
  if L1_1 then
    L1_1 = loginfo
    L2_1 = "H5LiveRadioDataTrie_OS.CheckH5LiveRadioMsgFun"
    L3_1 = Module
    L3_1 = L3_1.LiveRadio
    L3_1 = L3_1.Field
    L3_1 = L3_1.bH5LiveRadioShowRedDot
    L1_1(L2_1, L3_1)
    L1_1 = Module
    L1_1 = L1_1.LiveRadio
    L1_1 = L1_1.Field
    L1_1 = L1_1.bH5LiveRadioShowRedDot
    return L1_1
  end
  L1_1 = false
  return L1_1
end

return truncated
