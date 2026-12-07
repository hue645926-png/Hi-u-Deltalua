-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ActivityQuestionStruct.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ActivityQuestionStruct = {}

-- Original source @ActivityQuestionStruct.lua, lines 6-8.
-- First live path: PRIMARY._G[string:ActivityQuestionStruct][string:Ctor]
ActivityQuestionStruct.ActivityQuestionStruct_Ctor = function(self, ActivityQuestion)
  self:InitActivityStruct(ActivityQuestion)
end

-- Original source @ActivityQuestionStruct.lua, lines 11-19.
-- First live path: PRIMARY._G[string:ActivityQuestionStruct][string:InitActivityStruct]
ActivityQuestionStruct.ActivityQuestionStruct_InitActivityStruct = function(self, ActivityQuestion)
  self.GoalID = ActivityQuestion.GoalID or 0
  self.Question = ActivityQuestion.Question or ""
  self.Answer = ActivityQuestion.Answer or 0
  self.Choice1 = ActivityQuestion.Choice1 or ""
  self.Choice2 = ActivityQuestion.Choice2 or ""
  self.Choice3 = ActivityQuestion.Choice3 or ""
  self.Choice4 = ActivityQuestion.Choice4 or ""
end

return ActivityQuestionStruct
