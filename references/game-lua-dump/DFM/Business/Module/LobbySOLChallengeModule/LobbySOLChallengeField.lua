-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeField
-- Debug sources: @LobbySOLChallengeField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LobbySOLChallengeField = {}

-- Original source @LobbySOLChallengeField.lua, lines 9-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeField][string:Ctor]
LobbySOLChallengeField.Ctor = function(self)
  self._cachedSalaryDataList = {}
end

-- Original source @LobbySOLChallengeField.lua, lines 27-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeField][string:OnClearField]
LobbySOLChallengeField.OnClearField = function(self)
  self._cachedSeasonRewards = nil
  self._cachedDisplayRewardItems = nil
end

-- Original source @LobbySOLChallengeField.lua, lines 34-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeField][string:OnDestroyField]
LobbySOLChallengeField.OnDestroyField = function(self)
end

-- Original source @LobbySOLChallengeField.lua, lines 39-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeField][string:UpdateTeamSalaryDataList]
LobbySOLChallengeField.UpdateTeamSalaryDataList = function(self, salaryDataList)
  self._cachedSalaryDataList = salaryDataList or {}
  loginfo("LobbySOLChallengeField:UpdateTeamSalaryDataList updated with", #self._cachedSalaryDataList, "entries")
end

-- Original source @LobbySOLChallengeField.lua, lines 46-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeField][string:GetTeamSalaryDataList]
LobbySOLChallengeField.GetTeamSalaryDataList = function(self)
  return self._cachedSalaryDataList
end

-- Original source @LobbySOLChallengeField.lua, lines 52-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeField][string:GetCachedSeasonRewards]
LobbySOLChallengeField.GetCachedSeasonRewards = function(self)
  return self._cachedSeasonRewards
end

-- Original source @LobbySOLChallengeField.lua, lines 58-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeField][string:SetCachedSeasonRewards]
LobbySOLChallengeField.SetCachedSeasonRewards = function(self, rewards)
  self._cachedSeasonRewards = rewards
end

-- Original source @LobbySOLChallengeField.lua, lines 64-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeField][string:GetCachedDisplayRewardItems]
LobbySOLChallengeField.GetCachedDisplayRewardItems = function(self)
  return self._cachedDisplayRewardItems
end

-- Original source @LobbySOLChallengeField.lua, lines 70-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeField][string:SetCachedDisplayRewardItems]
LobbySOLChallengeField.SetCachedDisplayRewardItems = function(self, items)
  self._cachedDisplayRewardItems = items
end

return LobbySOLChallengeField
