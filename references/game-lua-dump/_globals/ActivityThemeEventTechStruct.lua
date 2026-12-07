-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ActivityThemeEventTechStruct.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ActivityThemeEventTechStruct = {}

-- Original source @ActivityThemeEventTechStruct.lua, lines 6-8.
-- First live path: PRIMARY._G[string:ActivityThemeEventTechStruct][string:Ctor]
ActivityThemeEventTechStruct.ActivityThemeEventTechStruct_Ctor = function(self, ActivityThemeEventTech)
  self:InitActivityStruct(ActivityThemeEventTech)
end

-- Original source @ActivityThemeEventTechStruct.lua, lines 11-15.
-- First live path: PRIMARY._G[string:ActivityThemeEventTechStruct][string:InitActivityStruct]
ActivityThemeEventTechStruct.ActivityThemeEventTechStruct_InitActivityStruct = function(self, ActivityThemeEventTech)
  self.ID = ActivityThemeEventTech.ID or 0
  self.Name = ActivityThemeEventTech.Name or 0
  self.IsCoreTech = ActivityThemeEventTech.IsCoreTech or 0
end

return ActivityThemeEventTechStruct
