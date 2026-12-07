-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.StoreDotUnit.StoreTrie.StoreDataTri<truncated>
-- Debug sources: @StoreDataTrie.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local StoreDataTri_truncated = {}

-- Original source @StoreDataTrie.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.StoreDotUnit.StoreTrie.StoreDataTri<truncated>][string:InitTrie]
StoreDataTri_truncated.InitTrie = function(self)
  self:GenerateSubTrie(StoreManifest)
end

-- Original source @StoreDataTrie.lua, lines 18-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.StoreDotUnit.StoreTrie.StoreDataTri<truncated>][string:CheckStoreTab]
StoreDataTri_truncated.CheckStoreTab = function(id)
  if id == nil then
    return false
  end
  local info = Server.ModuleUnlockServer:GetModuleUnlockInfoById(SwitchModuleID.ModuleShop)
  if info and info.bIsUnlocked == false then
    return false
  end
  local bShowreddot = Server.StoreServer:GetStoreTabNeedShowRedDotByGroupID(id)
  return bShowreddot
end

-- Original source @StoreDataTrie.lua, lines 35-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.StoreDotUnit.StoreTrie.StoreDataTri<truncated>][string:CheckStoreMidTab]
StoreDataTri_truncated.CheckStoreMidTab = function(id)
  if id == nil then
    return false
  end
  local info = Server.ModuleUnlockServer:GetModuleUnlockInfoById(SwitchModuleID.ModuleShop)
  if info and info.bIsUnlocked == false then
    return false
  end
  local bShowreddot = Server.StoreServer:GetStoreThirdTabNeedShowRedDotByGroupID(id)
  loginfo("[StoreDataTrie.CheckStoreMidTab] id:" .. id .. "show red dot:" .. tostring(bShowreddot))
  return bShowreddot
end

-- Original source @StoreDataTrie.lua, lines 53-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.StoreDotUnit.StoreTrie.StoreDataTri<truncated>][string:CheckMandelContinuousReward]
StoreDataTri_truncated.CheckMandelContinuousReward = function(id)
  if id == nil then
    return false
  end
  return Server.StoreServer:IsMandelContinuousRewardBtnRedDot(id)
end

return StoreDataTri_truncated
