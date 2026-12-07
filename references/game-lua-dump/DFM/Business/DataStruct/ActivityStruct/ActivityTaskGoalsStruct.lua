-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.ActivityStruct.ActivityTaskGoalsStruct
-- Debug source: @ActivityTaskGoalsStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/ActivityStruct/ActivityTaskGoalsStruct.lua
-- Native chunk: module_bytecode/000006_ActivityTaskGoalsStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

ActivityTaskGoalsStruct = class("ActivityTaskGoalsStruct", LuaObject)
OverrideClassByDynamicUD(ActivityTaskGoalsStruct, {
  "GoalID",
  FieldType.Integer
}, {
  "GoalType",
  FieldType.Integer
})

function ActivityTaskGoalsStruct:Ctor(ActivityConfig)
  self:InitActivityStruct(ActivityConfig)
end

function ActivityTaskGoalsStruct:InitActivityStruct(ActivityConfig)
  self.GoalID = ActivityConfig.GoalID or 0
  self.GoalType = ActivityConfig.GoalType or 0
end

return ActivityTaskGoalsStruct
