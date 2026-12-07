-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.ActivityStruct.ActivityQuestionStruct
-- Debug source: @ActivityQuestionStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/ActivityStruct/ActivityQuestionStruct.lua
-- Native chunk: module_bytecode/000003_ActivityQuestionStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

ActivityQuestionStruct = class("ActivityQuestionStruct", LuaObject)

function ActivityQuestionStruct:Ctor(ActivityQuestion)
  self:InitActivityStruct(ActivityQuestion)
end

function ActivityQuestionStruct:InitActivityStruct(ActivityQuestion)
  self.GoalID = ActivityQuestion.GoalID or 0
  self.Question = ActivityQuestion.Question or ""
  self.Answer = ActivityQuestion.Answer or 0
  self.Choice1 = ActivityQuestion.Choice1 or ""
  self.Choice2 = ActivityQuestion.Choice2 or ""
  self.Choice3 = ActivityQuestion.Choice3 or ""
  self.Choice4 = ActivityQuestion.Choice4 or ""
end

return ActivityQuestionStruct
