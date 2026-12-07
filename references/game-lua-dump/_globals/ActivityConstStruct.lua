-- Tool By : t.me/xvaluex 
-- Official channel: t.me/UltimateEngine
-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ActivityConstStruct.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ActivityConstStruct = {}

-- Original source @ActivityConstStruct.lua, lines 6-8.
-- First live path: PRIMARY._G[string:ActivityConstStruct][string:Ctor]
ActivityConstStruct.ActivityConstStruct_Ctor = function(self, ActivityConfig)
  self:InitActivityStruct(ActivityConfig)
end

-- Original source @ActivityConstStruct.lua, lines 11-16.
-- First live path: PRIMARY._G[string:ActivityConstStruct][string:InitActivityStruct]
ActivityConstStruct.ActivityConstStruct_InitActivityStruct = function(self, ActivityConfig)
  self.ConstID = ActivityConfig.ConstID or 0
  self.Value = ActivityConfig.Value or 0
  self.Desc = ActivityConfig.Desc or ""
end

return ActivityConstStruct
