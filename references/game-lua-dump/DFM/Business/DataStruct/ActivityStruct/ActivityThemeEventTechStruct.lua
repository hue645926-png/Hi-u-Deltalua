-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.ActivityStruct.ActivityThemeEventTechStruct
-- Debug source: @ActivityThemeEventTechStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/ActivityStruct/ActivityThemeEventTechStruct.lua
-- Native chunk: module_bytecode/000008_ActivityThemeEventTechStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

ActivityThemeEventTechStruct = class("ActivityThemeEventTechStruct", LuaObject)

function ActivityThemeEventTechStruct:Ctor(ActivityThemeEventTech)
  self:InitActivityStruct(ActivityThemeEventTech)
end

function ActivityThemeEventTechStruct:InitActivityStruct(ActivityThemeEventTech)
  self.ID = ActivityThemeEventTech.ID or 0
  self.Name = ActivityThemeEventTech.Name or 0
  self.IsCoreTech = ActivityThemeEventTech.IsCoreTech or 0
end

return ActivityThemeEventTechStruct
