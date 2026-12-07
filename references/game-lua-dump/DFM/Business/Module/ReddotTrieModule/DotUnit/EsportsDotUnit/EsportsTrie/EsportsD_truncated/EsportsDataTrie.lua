-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.EsportsDotUnit.EsportsTrie.EsportsD<truncated>
-- Debug sources: @EsportsDataTrie.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local EsportsD_truncated = {}

-- Original source @EsportsDataTrie.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.EsportsDotUnit.EsportsTrie.EsportsD<truncated>][string:InitTrie]
EsportsD_truncated.InitTrie = function(self)
  self:GenerateSubTrie(EsportsManifest)
end

-- Original source @EsportsDataTrie.lua, lines 27-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.EsportsDotUnit.EsportsTrie.EsportsD<truncated>][string:CheckWatchingReward]
EsportsD_truncated.CheckWatchingReward = function(id)
  if id == nil then
    return false
  end
  if not rawget(Server, "EsportsServer") then
    return false
  end
  if Server.EsportsServer.IsActiveTaskClaimable then
    return Server.EsportsServer:IsActiveTaskClaimable(id)
  end
  return false
end

-- Original source @EsportsDataTrie.lua, lines 40-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.EsportsDotUnit.EsportsTrie.EsportsD<truncated>][string:CheckTeamSupportReward]
EsportsD_truncated.CheckTeamSupportReward = function(id)
  if id == nil then
    return false
  end
  if not rawget(Server, "EsportsServer") then
    return false
  end
  return false
end

-- Original source @EsportsDataTrie.lua, lines 63-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.EsportsDotUnit.EsportsTrie.EsportsD<truncated>][string:CheckExchangeMarkedAvailable]
EsportsD_truncated.CheckExchangeMarkedAvailable = function(id)
  if id == nil then
    return false
  end
  if not rawget(Server, "EsportsServer") then
    return false
  end
  if Server.EsportsServer.IsExchangeMarkedAvailable then
    return Server.EsportsServer:IsExchangeMarkedAvailable(id)
  end
  return false
end

-- Original source @EsportsDataTrie.lua, lines 76-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.EsportsDotUnit.EsportsTrie.EsportsD<truncated>][string:CheckTournamentBaseReward]
EsportsD_truncated.CheckTournamentBaseReward = function(id)
  if id == nil then
    return false
  end
  if not rawget(Server, "EsportsServer") then
    return false
  end
  if Server.EsportsServer:IsBaseRewardClaimed(id) then
    return false
  end
  local tournamentList = Server.EsportsServer.tournamentList or {}
  local tournamentStruct = tournamentList[tostring(id)] or tournamentList[tonumber(id)]
  if tournamentStruct and tournamentStruct.status then
    return tournamentStruct.status == 1 or tournamentStruct.status == 2
  end
  return false
end

-- Original source @EsportsDataTrie.lua, lines 94-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.EsportsDotUnit.EsportsTrie.EsportsD<truncated>][string:CheckTournamentGuessReward]
EsportsD_truncated.CheckTournamentGuessReward = function(id)
  if id == nil then
    return false
  end
  if not rawget(Server, "EsportsServer") then
    return false
  end
  local optionMap = Server.EsportsServer.GetAllGuessOptionInfo and Server.EsportsServer:GetAllGuessOptionInfo() or {}
  if next(optionMap) == nil then
    return false
  end
  local targetTournament = tostring(id)
  for optionID, optionInfo in pairs(optionMap) do
    if optionInfo and tostring(optionInfo.tournament_id or "") == targetTournament and Server.EsportsServer:IsGuessRewardClaimable(optionID) then
      return true
    end
  end
  return false
end

-- Original source @EsportsDataTrie.lua, lines 121-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.EsportsDotUnit.EsportsTrie.EsportsD<truncated>][string:CheckGuessOtherTopicClaimable]
EsportsD_truncated.CheckGuessOtherTopicClaimable = function(id)
  if id == nil then
    return false
  end
  if not rawget(Server, "EsportsServer") then
    return false
  end
  local optionMap = Server.EsportsServer.GetAllGuessOptionInfo and Server.EsportsServer:GetAllGuessOptionInfo() or {}
  if next(optionMap) == nil then
    loginfo("[GuessTopicSeen] CheckGuessOtherTopicClaimable tournamentID=", id, " -> false (no option data)")
    return false
  end
  local targetTournament = tostring(id)
  local currentTopicID = Server.EsportsServer.GetCurrentGuessTopicID and Server.EsportsServer:GetCurrentGuessTopicID() or nil
  local currentTopicKey = currentTopicID and tostring(currentTopicID) or nil
  for optionID, optionInfo in pairs(optionMap) do
    if optionInfo and tostring(optionInfo.tournament_id or "") == targetTournament and (currentTopicKey == nil or tostring(optionID) ~= currentTopicKey) and Server.EsportsServer:IsGuessRewardClaimable(optionID) then
      loginfo("[GuessTopicSeen] CheckGuessOtherTopicClaimable tournamentID=", id, " -> true (claimable) hitOptionID=", optionID)
      return true
    end
  end
  if Server.EsportsServer.HasUnseenOtherGuessTopic and Server.EsportsServer:HasUnseenOtherGuessTopic(id) then
    loginfo("[GuessTopicSeen] CheckGuessOtherTopicClaimable tournamentID=", id, " -> true (cond1 unseen)")
    return true
  end
  if Server.EsportsServer.HasUnseenSettledOtherGuessTopic and Server.EsportsServer:HasUnseenSettledOtherGuessTopic(id) then
    loginfo("[GuessTopicSeen] CheckGuessOtherTopicClaimable tournamentID=", id, " -> true (cond2 settled-unseen)")
    return true
  end
  loginfo("[GuessTopicSeen] CheckGuessOtherTopicClaimable tournamentID=", id, " -> false (currentTopic=", currentTopicKey, ")")
  return false
end

-- Original source @EsportsDataTrie.lua, lines 179-247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.EsportsDotUnit.EsportsTrie.EsportsD<truncated>][string:CheckGuessStageEntry]
EsportsD_truncated.CheckGuessStageEntry = function(id)
  if id == nil then
    loginfo("[GuessStageReddot] CheckGuessStageEntry id=nil -> false")
    return false
  end
  if not rawget(Server, "EsportsServer") then
    loginfo("[GuessStageReddot] CheckGuessStageEntry no EsportsServer -> false")
    return false
  end
  local s = tostring(id)
  local sep = string.find(s, "_", 1, true)
  if not sep then
    loginfo("[GuessStageReddot] CheckGuessStageEntry bad combinedID=", s, " -> false")
    return false
  end
  local tournamentID = string.sub(s, 1, sep - 1)
  local stageType = tonumber(string.sub(s, sep + 1))
  if not tournamentID or tournamentID == "" or stageType == nil then
    loginfo("[GuessStageReddot] CheckGuessStageEntry parse fail combinedID=", s, " tournamentID=", tournamentID, " stageType=", stageType, " -> false")
    return false
  end
  loginfo("[GuessStageReddot] CheckGuessStageEntry begin combinedID=", s, " tournamentID=", tournamentID, " stageType=", stageType)
  local cond1 = false
  if Server.EsportsServer.HasGuessRewardClaimableInStage then
    cond1 = Server.EsportsServer:HasGuessRewardClaimableInStage(tournamentID, stageType) and true or false
  end
  loginfo("[GuessStageReddot] CheckGuessStageEntry cond1(HasClaimable)=", cond1)
  if cond1 then
    loginfo("[GuessStageReddot] CheckGuessStageEntry combinedID=", s, " -> true (cond1)")
    return true
  end
  local inWindow = false
  if Server.EsportsServer.IsGuessStageInWindow then
    inWindow = Server.EsportsServer:IsGuessStageInWindow(tournamentID, stageType) and true or false
  end
  local entered = false
  if Server.EsportsServer.IsGuessStageEntered then
    entered = Server.EsportsServer:IsGuessStageEntered(tournamentID, stageType) and true or false
  end
  loginfo("[GuessStageReddot] CheckGuessStageEntry cond2 inWindow=", inWindow, " entered=", entered)
  if inWindow and not entered then
    loginfo("[GuessStageReddot] CheckGuessStageEntry combinedID=", s, " -> true (cond2)")
    return true
  end
  local cond3 = false
  if Server.EsportsServer.HasUnseenOtherGuessTopicInStage then
    cond3 = Server.EsportsServer:HasUnseenOtherGuessTopicInStage(tournamentID, stageType) and true or false
  end
  loginfo("[GuessStageReddot] CheckGuessStageEntry cond3(UnseenInStage)=", cond3)
  if cond3 then
    loginfo("[GuessStageReddot] CheckGuessStageEntry combinedID=", s, " -> true (cond3)")
    return true
  end
  loginfo("[GuessStageReddot] CheckGuessStageEntry combinedID=", s, " -> false")
  return false
end

-- Original source @EsportsDataTrie.lua, lines 256-275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.EsportsDotUnit.EsportsTrie.EsportsD<truncated>][string:CheckGuessMainEntry]
EsportsD_truncated.CheckGuessMainEntry = function(id)
  if id == nil then
    return false
  end
  if not rawget(Server, "EsportsServer") then
    return false
  end
  for stageType = 0, 2 do
    local combinedID = tostring(id) .. "_" .. tostring(stageType)
    if EsportsDataTrie.CheckGuessStageEntry(combinedID) then
      return true
    end
  end
  if Server.EsportsServer.HasGoalActiveTaskClaimableInTournament and Server.EsportsServer:HasGoalActiveTaskClaimableInTournament(id) then
    return true
  end
  return false
end

-- Original source @EsportsDataTrie.lua, lines 282-292.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.EsportsDotUnit.EsportsTrie.EsportsD<truncated>][string:CheckWatchingMainEntry]
EsportsD_truncated.CheckWatchingMainEntry = function(id)
  if id == nil then
    return false
  end
  if not rawget(Server, "EsportsServer") then
    return false
  end
  if Server.EsportsServer.HasWatchingActiveTaskClaimableInTournament and Server.EsportsServer:HasWatchingActiveTaskClaimableInTournament(id) then
    return true
  end
  return false
end

-- Original source @EsportsDataTrie.lua, lines 300-306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.EsportsDotUnit.EsportsTrie.EsportsD<truncated>][string:CheckLobbyEntryEntered]
EsportsD_truncated.CheckLobbyEntryEntered = function(id)
  if id == nil then
    return false
  end
  if not rawget(Server, "EsportsServer") then
    return false
  end
  if not Server.EsportsServer.IsLobbyEntryEntered then
    return false
  end
  return not Server.EsportsServer:IsLobbyEntryEntered(id)
end

return EsportsD_truncated
