-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ActivityTaskGoalsStruct.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ActivityTaskGoalsStruct = {}

-- Original source @ActivityTaskGoalsStruct.lua, lines 11-13.
-- First live path: PRIMARY._G[string:ActivityTaskGoalsStruct][string:Ctor]
ActivityTaskGoalsStruct.ActivityTaskGoalsStruct_Ctor = function(self, ActivityConfig)
  self:InitActivityStruct(ActivityConfig)
end

-- Original source @ActivityTaskGoalsStruct.lua, lines 16-19.
-- First live path: PRIMARY._G[string:ActivityTaskGoalsStruct][string:InitActivityStruct]
ActivityTaskGoalsStruct.ActivityTaskGoalsStruct_InitActivityStruct = function(self, ActivityConfig)
  self.GoalID = ActivityConfig.GoalID or 0
  self.GoalType = ActivityConfig.GoalType or 0
end

return ActivityTaskGoalsStruct
