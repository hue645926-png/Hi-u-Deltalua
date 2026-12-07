-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.RankingListDotUnit.RankingListTrie.<truncated>
-- Debug sources: @RankingListDataTrie.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local truncated = {}

-- Original source @RankingListDataTrie.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.RankingListDotUnit.RankingListTrie.<truncated>][string:InitTrie]
truncated.InitTrie = function(self)
  self:GenerateSubTrie(RankingListManifest)
end

-- Original source @RankingListDataTrie.lua, lines 17-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.RankingListDotUnit.RankingListTrie.<truncated>][string:CheckRankingListNumByType]
truncated.CheckRankingListNumByType = function(id)
  local RankingListSetting = URankingListSetting:Get(GetWorld())
  if not RankingListSetting.bIsShowRedPoint then
    return true
  end
  return false
end

-- Original source @RankingListDataTrie.lua, lines 28-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.RankingListDotUnit.RankingListTrie.<truncated>][string:CheckRankingAreaListNumByType]
truncated.CheckRankingAreaListNumByType = function(id)
  if id ~= 2 then
    return false
  end
  local RankingListSetting = URankingListSetting:Get(GetWorld())
  if not RankingListSetting.bIsShowRedPoint then
    return true
  end
  return false
end

return truncated
