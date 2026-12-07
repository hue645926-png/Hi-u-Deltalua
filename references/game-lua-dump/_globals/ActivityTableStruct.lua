-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ActivityTableStruct.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ActivityTableStruct = {}

-- Original source @ActivityTableStruct.lua, lines 6-8.
-- First live path: PRIMARY._G[string:ActivityTableStruct][string:Ctor]
ActivityTableStruct.ActivityTableStruct_Ctor = function(self, ActivityConfig)
  self:InitActivityStruct(ActivityConfig)
end

-- Original source @ActivityTableStruct.lua, lines 11-25.
-- First live path: PRIMARY._G[string:ActivityTableStruct][string:InitActivityStruct]
ActivityTableStruct.ActivityTableStruct_InitActivityStruct = function(self, ActivityConfig)
  self.ActivityID = ActivityConfig.ActivityID or 0
  self.Name = ActivityConfig.Name or ""
  self.Desc = ActivityConfig.Desc or ""
  self.Info1 = ActivityConfig.Info1 or ""
  self.ModeLeaning = ActivityConfig.ModeLeaning or 0
  self.RewardShowed1 = ActivityConfig.RewardShowed1 or 0
  self.RewardShowed2 = ActivityConfig.RewardShowed2 or 0
  self.RewardShowed3 = ActivityConfig.RewardShowed3 or 0
  self.RewardShowed4 = ActivityConfig.RewardShowed4 or 0
  self.subtitle = ActivityConfig.subtitle or ""
end

return ActivityTableStruct
