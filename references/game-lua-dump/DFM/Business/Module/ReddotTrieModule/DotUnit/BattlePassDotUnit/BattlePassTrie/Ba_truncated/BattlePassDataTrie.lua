-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.BattlePassDotUnit.BattlePassTrie.Ba<truncated>
-- Debug sources: @BattlePassDataTrie.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Ba_truncated = {}

-- Original source @BattlePassDataTrie.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.BattlePassDotUnit.BattlePassTrie.Ba<truncated>][string:InitTrie]
Ba_truncated.InitTrie = function(self)
  self:GenerateSubTrie(BattlePassManifest)
end

-- Original source @BattlePassDataTrie.lua, lines 17-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.BattlePassDotUnit.BattlePassTrie.Ba<truncated>][string:CheckBattlePassTab]
Ba_truncated.CheckBattlePassTab = function(id)
  if id == nil then
    return false
  end
  if not Server.ModuleUnlockServer:IsModuleUnlock(SwitchModuleID.ModuleBattlePass) then
    return false
  end
  if not Facade.ConfigManager:GetBoolean("BattlePassPlayedVideo", false) then
    return true
  end
  if id == 1 or id == 2 then
    loginfo("[BattlePassDataTrie] CheckBattlePassTab id", id, "false")
    return false
  end
  loginfo("[BattlePassDataTrie] CheckBattlePassTab id", id, "false")
  return false
end

return Ba_truncated
