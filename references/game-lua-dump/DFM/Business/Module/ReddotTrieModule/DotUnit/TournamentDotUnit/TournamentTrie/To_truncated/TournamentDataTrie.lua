-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.TournamentDotUnit.TournamentTrie.To<truncated>
-- Debug sources: @TournamentDataTrie.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local To_truncated = {}

-- Original source @TournamentDataTrie.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.TournamentDotUnit.TournamentTrie.To<truncated>][string:InitTrie]
To_truncated.InitTrie = function(self)
  self:GenerateSubTrie(TournamentManifest)
end

-- Original source @TournamentDataTrie.lua, lines 17-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.TournamentDotUnit.TournamentTrie.To<truncated>][string:CheckNewRewardNo]
To_truncated.CheckNewRewardNo = function(id)
  if rawget(Server, "ModuleUnlockServer") then
    if Server.ModuleUnlockServer:IsModuleUnlock(SwitchModuleID.ModuleScoreMP) then
      local rewardLevels = Server.TournamentServer:GetNotReceivedLevels()
      return rewardLevels and 0 < #rewardLevels
    else
      return false
    end
  else
    logerror("TournamentDataTrie.CheckNewRewardNo, ModuleUnlockServer not init!!!")
    return false
  end
end

-- Original source @TournamentDataTrie.lua, lines 33-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.TournamentDotUnit.TournamentTrie.To<truncated>][string:CheckNewUnlockNo]
To_truncated.CheckNewUnlockNo = function(id)
  if rawget(Server, "TipsRecordServer") and rawget(Server, "ModuleUnlockServer") then
    local isUnlock = Server.ModuleUnlockServer:IsModuleUnlock(SwitchModuleID.ModuleScoreMP)
    local isOpenedOnce = Server.TipsRecordServer:GetBoolean(Server.TipsRecordServer.keys.isTournamentPanelOpenedOnce)
    return isUnlock and not isOpenedOnce
  else
    logerror("TournamentDataTrie.CheckNewUnlockNo, depend server not init!!!")
    return false
  end
end

-- Original source @TournamentDataTrie.lua, lines 45-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.TournamentDotUnit.TournamentTrie.To<truncated>][string:CheckNewRewardCommanderNo]
To_truncated.CheckNewRewardCommanderNo = function(id)
  if Facade.ModuleManager:IsModuleValid("BattlefieldEntry") and rawget(Server, "TipsRecordServer") and rawget(Server, "ModuleUnlockServer") then
    local isMPUnlock = Server.ModuleUnlockServer:IsModuleUnlock(SwitchModuleID.ModuleScoreMP)
    local isUnlockedOnce = Server.TipsRecordServer:GetBoolean(Server.TipsRecordServer.keys.isCommanderUnlockedOnce)
    if isMPUnlock and isUnlockedOnce then
      local rewardLevels = Server.TournamentServer:GetCommanderNotReceivedLevels()
      return rewardLevels and 0 < #rewardLevels
    else
      return false
    end
  else
    logerror("TournamentDataTrie.CheckNewRewardCommanderNo, module or server not init!!!")
    return false
  end
end

-- Original source @TournamentDataTrie.lua, lines 61-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.TournamentDotUnit.TournamentTrie.To<truncated>][string:CheckNewUnlockCommanderNo]
To_truncated.CheckNewUnlockCommanderNo = function(id)
  if rawget(Server, "TipsRecordServer") and Facade.ModuleManager:IsModuleValid("BattlefieldEntry") and rawget(Server, "ModuleUnlockServer") then
    local isMPUnlock = Server.ModuleUnlockServer:IsModuleUnlock(SwitchModuleID.ModuleScoreMP)
    local isUnlock = Module.BattlefieldEntry:CheckIsCommanderUnlock()
    local isUnlockedOnce = Server.TipsRecordServer:GetBoolean(Server.TipsRecordServer.keys.isCommanderUnlockedOnce)
    return isMPUnlock and isUnlock and not isUnlockedOnce
  else
    logerror("TournamentDataTrie.CheckNewUnlockCommanderNo, depend server or module not init!!!")
    return false
  end
end

return To_truncated
