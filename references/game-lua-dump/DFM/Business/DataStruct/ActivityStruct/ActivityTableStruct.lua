-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.ActivityStruct.ActivityTableStruct
-- Debug source: @ActivityTableStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/ActivityStruct/ActivityTableStruct.lua
-- Native chunk: module_bytecode/000004_ActivityTableStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

ActivityTableStruct = class("ActivityTableStruct", LuaObject)

function ActivityTableStruct:Ctor(ActivityConfig)
  self:InitActivityStruct(ActivityConfig)
end

function ActivityTableStruct:InitActivityStruct(ActivityConfig)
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
