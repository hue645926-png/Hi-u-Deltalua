-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.ActivityStruct.ActivityTeachingManualStruct
-- Debug source: @ActivityTeachingManualStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/ActivityStruct/ActivityTeachingManualStruct.lua
-- Native chunk: module_bytecode/000007_ActivityTeachingManualStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

ActivityTeachingManualStruct = class("ActivityTeachingManualStruct", LuaObject)

function ActivityTeachingManualStruct:Ctor(ActivityTeachingManual)
  self:InitActivityStruct(ActivityTeachingManual)
end

function ActivityTeachingManualStruct:InitActivityStruct(ActivityTeachingManual)
  self.ID = ActivityTeachingManual.ID or 0
  self.Text = ActivityTeachingManual.Text or ""
  self.Picture = ActivityTeachingManual.Picture or ""
end

return ActivityTeachingManualStruct
