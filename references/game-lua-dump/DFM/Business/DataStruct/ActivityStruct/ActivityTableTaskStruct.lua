-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.ActivityStruct.ActivityTableTaskStruct
-- Debug source: @ActivityTableTaskStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/ActivityStruct/ActivityTableTaskStruct.lua
-- Native chunk: module_bytecode/000005_ActivityTableTaskStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

ActivityTableTaskStruct = class("ActivityTableTaskStruct", LuaObject)
OverrideClassByDynamicUD(ActivityTableTaskStruct, {
  "Desc",
  FieldType.Userdata
}, {
  "ManualRedirectPara1",
  FieldType.Integer
}, {
  "ManualRedirectPara2",
  FieldType.Integer
}, {
  "ManualRedirectPara3",
  FieldType.Integer
}, {
  "Name",
  FieldType.String
}, {
  "ObjectiveList",
  FieldType.Userdata
}, {
  "RedirectWay",
  FieldType.Integer
}, {
  "Reward1ID",
  FieldType.Integer
}, {
  "Reward1Num",
  FieldType.Integer
}, {
  "Reward2ID",
  FieldType.Integer
}, {
  "Reward2Num",
  FieldType.Integer
}, {
  "Reward3ID",
  FieldType.Integer
}, {
  "Reward3Num",
  FieldType.Integer
}, {
  "TaskID",
  FieldType.Integer
}, {
  "game_mode",
  FieldType.Integer
}, {
  "game_rule",
  FieldType.Integer
}, {
  "map_id",
  FieldType.Integer
}, {
  "raid_id",
  FieldType.Integer
}, {
  "sub_mode",
  FieldType.Integer
}, {
  "team_mode",
  FieldType.Integer
})

function ActivityTableTaskStruct:Ctor(ActivityConfig)
  self:InitActivityStruct(ActivityConfig)
end

function ActivityTableTaskStruct:InitActivityStruct(ActivityConfig)
  self.TaskID = ActivityConfig.TaskID or 0
  self.Name = ActivityConfig.Name or ""
  self.Desc = ActivityConfig.Desc or ""
  self.ObjectiveList = ActivityConfig.ObjectiveList or 0
  self.Reward1ID = ActivityConfig.Reward1ID or 0
  self.Reward1Num = ActivityConfig.Reward1Num or 0
  self.Reward2ID = ActivityConfig.Reward2ID or 0
  self.Reward2Num = ActivityConfig.Reward2Num or 0
  self.Reward3ID = ActivityConfig.Reward3ID or 0
  self.Reward3Num = ActivityConfig.Reward3Num or 0
  self.RedirectWay = ActivityConfig.RedirectWay or 0
  self.ManualRedirectPara1 = ActivityConfig.ManualRedirectPara1 or 0
  self.ManualRedirectPara2 = ActivityConfig.ManualRedirectPara2 or 0
  self.ManualRedirectPara3 = ActivityConfig.ManualRedirectPara3 or 0
  self.game_mode = ActivityConfig.game_mode or 0
  self.game_rule = ActivityConfig.game_rule or 0
  self.sub_mode = ActivityConfig.sub_mode or 0
  self.team_mode = ActivityConfig.team_mode or 0
  self.raid_id = ActivityConfig.raid_id or 0
  self.map_id = ActivityConfig.map_id or 0
end

return ActivityTableTaskStruct
