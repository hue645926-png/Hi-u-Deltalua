-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.ActivityStruct.ActivityChallengeStruct
-- Debug source: @ActivityChallengeStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/ActivityStruct/ActivityChallengeStruct.lua
-- Native chunk: module_bytecode/000001_ActivityChallengeStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

ActivityChallengeStruct = class("ActivityChallengeStruct", LuaObject)

function ActivityChallengeStruct:Ctor(ActivityConfig)
  self:InitActivityStruct(ActivityConfig)
end

function ActivityChallengeStruct:InitActivityStruct(ActivityConfig)
  self.Type = ActivityConfig.Type or 0
  self.Name = ActivityConfig.Name or ""
  self.IncludeGoal = ActivityConfig.IncludeGoal or {}
end

return ActivityChallengeStruct
