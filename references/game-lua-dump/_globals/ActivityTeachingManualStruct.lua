-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ActivityTeachingManualStruct.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ActivityTeachingManualStruct = {}

-- Original source @ActivityTeachingManualStruct.lua, lines 6-8.
-- First live path: PRIMARY._G[string:ActivityTeachingManualStruct][string:Ctor]
ActivityTeachingManualStruct.ActivityTeachingManualStruct_Ctor = function(self, ActivityTeachingManual)
  self:InitActivityStruct(ActivityTeachingManual)
end

-- Original source @ActivityTeachingManualStruct.lua, lines 11-15.
-- First live path: PRIMARY._G[string:ActivityTeachingManualStruct][string:InitActivityStruct]
ActivityTeachingManualStruct.ActivityTeachingManualStruct_InitActivityStruct = function(self, ActivityTeachingManual)
  self.ID = ActivityTeachingManual.ID or 0
  self.Text = ActivityTeachingManual.Text or ""
  self.Picture = ActivityTeachingManual.Picture or ""
end

return ActivityTeachingManualStruct
