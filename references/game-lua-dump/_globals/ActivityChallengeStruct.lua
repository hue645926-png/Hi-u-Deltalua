-- Tool By : t.me/xvaluex 
-- Official channel: t.me/UltimateEngine
-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ActivityChallengeStruct.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ActivityChallengeStruct = {}

-- Original source @ActivityChallengeStruct.lua, lines 6-8.
-- First live path: PRIMARY._G[string:ActivityChallengeStruct][string:Ctor]
ActivityChallengeStruct.ActivityChallengeStruct_Ctor = function(self, ActivityConfig)
  self:InitActivityStruct(ActivityConfig)
end

-- Original source @ActivityChallengeStruct.lua, lines 10-14.
-- First live path: PRIMARY._G[string:ActivityChallengeStruct][string:InitActivityStruct]
ActivityChallengeStruct.ActivityChallengeStruct_InitActivityStruct = function(self, ActivityConfig)
  self.Type = ActivityConfig.Type or 0
  self.Name = ActivityConfig.Name or ""
  self.IncludeGoal = ActivityConfig.IncludeGoal or {}
end

return ActivityChallengeStruct
