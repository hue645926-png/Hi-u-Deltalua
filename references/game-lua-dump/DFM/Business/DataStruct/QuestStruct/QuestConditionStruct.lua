-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.QuestStruct.QuestConditionStruct
-- Debug source: @QuestConditionStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/QuestStruct/QuestConditionStruct.lua
-- Native chunk: module_bytecode/000094_QuestConditionStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local QuestConditionStruct = class("QuestConditionStruct", LuaObject)
local UGPBlueprintUtils = import("GPBlueprintUtils")

function QuestConditionStruct:Ctor(conditionCfg, ownerQuestInfo)
  self.id = conditionCfg.QuestConditionID
  self.type = conditionCfg.GoalType
  self.bIsComplexProp = conditionCfg.IsComplexProp
  self.param1 = conditionCfg.Param1 ~= "" and conditionCfg.Param1 or nil
  self.param2 = conditionCfg.Param2
  self.param3 = conditionCfg.Param3
  self.param4 = conditionCfg.Param4
  self.listParam = conditionCfg.ListParam and table.tolist(conditionCfg.ListParam) or nil
  self.numNeeded = conditionCfg.RequiredCount
  self.desc = conditionCfg.Desc
end

function QuestConditionStruct:HotFixCondition(conditionCfg, ownerQuestInfo)
  self.type = conditionCfg.Type
  self.param1 = conditionCfg.Param1 ~= "" and conditionCfg.Param1 or nil
  self.param2 = conditionCfg.Param2
  self.param3 = conditionCfg.Param3
  self.param4 = conditionCfg.Param4
  self.listParam = conditionCfg.ListParam and table.tolist(conditionCfg.ListParam) or nil
  self.numNeeded = conditionCfg.RequiredCount or 0
end

function QuestConditionStruct:GetQuestConditionDesc()
  local _, objDesc = UGPBlueprintUtils.CovertSpecialString(tostring(self.desc))
  return objDesc
end

return QuestConditionStruct
