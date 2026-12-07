-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.ActivityStruct.ActivityConstStruct
-- Debug source: @ActivityConstStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/ActivityStruct/ActivityConstStruct.lua
-- Native chunk: module_bytecode/000002_ActivityConstStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

ActivityConstStruct = class("ActivityConstStruct", LuaObject)

function ActivityConstStruct:Ctor(ActivityConfig)
  self:InitActivityStruct(ActivityConfig)
end

function ActivityConstStruct:InitActivityStruct(ActivityConfig)
  self.ConstID = ActivityConfig.ConstID or 0
  self.Value = ActivityConfig.Value or 0
  self.Desc = ActivityConfig.Desc or ""
end

return ActivityConstStruct
