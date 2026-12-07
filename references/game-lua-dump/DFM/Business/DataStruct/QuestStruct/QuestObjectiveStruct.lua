-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.QuestStruct.QuestObjectiveStruct
-- Debug source: @QuestObjectiveStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/QuestStruct/QuestObjectiveStruct.lua
-- Native chunk: module_bytecode/000097_QuestObjectiveStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local QuestObjectiveStruct = class("QuestObjectiveStruct", LuaObject)
OverrideClassByDynamicUD(QuestObjectiveStruct, {
  "bAcceptedState",
  FieldType.Boolean
}, {
  "bIsComplexPropObjective",
  FieldType.Boolean
}, {
  "bIsComplexWeaponObjective",
  FieldType.Boolean
}, {
  "bIsFinsih",
  FieldType.Boolean
}, {
  "bMustComplete",
  FieldType.Boolean
}, {
  "bResetWhenQuestFailed",
  FieldType.Boolean
}, {
  "bShowTracking",
  FieldType.Boolean
}, {
  "bTracking",
  FieldType.Boolean
}, {
  "bUnLock",
  FieldType.Boolean
}, {
  "complexPropRequirment",
  FieldType.Table
}, {
  "desc",
  FieldType.Userdata
}, {
  "id",
  FieldType.Integer
}, {
  "listParam",
  FieldType.Table
}, {
  "mapId",
  FieldType.Userdata
}, {
  "num",
  FieldType.Integer
}, {
  "numNeeded",
  FieldType.Integer
}, {
  "ownerQuestInfo",
  FieldType.Userdata
}, {
  "param1",
  FieldType.String
}, {
  "param2",
  FieldType.String
}, {
  "preObjectiveID",
  FieldType.Integer
}, {
  "spendTime",
  FieldType.Integer
}, {
  "timeLimit",
  FieldType.Number
}, {
  "type",
  FieldType.Integer
}, {
  "choice",
  FieldType.Integer
})
local UGPBlueprintUtils = import("GPBlueprintUtils")
local NtShowUpdateTipObjectType = {
  QuestObjectiveType.Gather,
  QuestObjectiveType.Escaped,
  QuestObjectiveType.Kill,
  QuestObjectiveType.ExploreMapPosition,
  QuestObjectiveType.PlaceProp,
  QuestObjectiveType.DSGameInteractive,
  13,
  14,
  16,
  17,
  18,
  19,
  22,
  23,
  24,
  33,
  34,
  36
}

function QuestObjectiveStruct:Ctor(objectiveCfg, ownerQuestInfo)
  self.id = objectiveCfg.ObjectiveID
  self.type = objectiveCfg.Type
  self.param1 = objectiveCfg.Param1
  self.param2 = objectiveCfg.Param2
  self.listParam = table.tolist(objectiveCfg.ListParam)
  self.numNeeded = objectiveCfg.RequiredCount or 0
  self.desc = objectiveCfg.ObjectiveDesc
  self.bMustComplete = objectiveCfg.ShouldMustbeCompleted
  self.bShowTracking = objectiveCfg.bShowTracking
  self.preObjectiveID = objectiveCfg.PrerequestObjectiveID
  self.bIsComplexPropObjective = objectiveCfg.IsComplexPropObjective
  self.bResetWhenQuestFailed = objectiveCfg.ResetWhenQuestFailed
  self.mapId = objectiveCfg.MapID
  self.timeLimit = objectiveCfg.TimeLimit
  self.ownerQuestInfo = ownerQuestInfo
  self.bAcceptedState = false
  self.bIsFinsih = false
  self.num = 0
  self.bTracking = false
  self.spendTime = 0
  self.choice = 0
  self.bUnLock = tonumber(self.preObjectiveID) == 0
  self.complexPropRequirment = {}
  self.bIsComplexWeaponObjective = objectiveCfg.IsComplexWeaponObjective
end

function QuestObjectiveStruct:HotFixObjective(objectiveCfg, ownerQuestInfo, complexPropObjTable)
  self.type = objectiveCfg.Type
  self.param1 = objectiveCfg.Param1 ~= "" and objectiveCfg.Param1 or nil
  self.param2 = objectiveCfg.Param2
  self.listParam = table.tolist(objectiveCfg.ListParam)
  self.numNeeded = objectiveCfg.RequiredCount or 0
  self.desc = objectiveCfg.ObjectiveDesc
  self.bMustComplete = objectiveCfg.ShouldMustbeCompleted
  self.bShowTracking = objectiveCfg.bShowTracking
  self.preObjectiveID = objectiveCfg.PrerequestObjectiveID
  self.bIsComplexPropObjective = objectiveCfg.IsComplexPropObjective
  self.bResetWhenQuestFailed = objectiveCfg.ResetWhenQuestFailed
  self.mapId = objectiveCfg.MapID
  self.timeLimit = objectiveCfg.TimeLimit
  self.ownerQuestInfo = ownerQuestInfo
  self.bUnLock = tonumber(self.preObjectiveID) == 0
  if complexPropObjTable then
    self:AddComplexPropObjective(complexPropObjTable)
  else
    self.complexPropRequirment = {}
  end
end

function QuestObjectiveStruct:GetQuestObjectDesc()
  local _, objDesc = UGPBlueprintUtils.CovertSpecialString(tostring(self.desc))
  return objDesc
end

function QuestObjectiveStruct:UpdateObjective(objectiveData, canNotify)
  canNotify = setdefault(canNotify, false)
  self.bAcceptedState = true
  local has_Delta = false
  if self.num ~= objectiveData.value then
    self.num = objectiveData.value
    has_Delta = true
  end
  if self.spendTime ~= objectiveData.spent_seconds then
    self.spendTime = objectiveData.spent_seconds
    has_Delta = true
  end
  if self.bIsFinsih ~= objectiveData.has_completed then
    self.bIsFinsih = objectiveData.has_completed
    has_Delta = true
  end
  if self.choice ~= objectiveData.choice then
    self.choice = objectiveData.choice
    has_Delta = true
  end
  self:UpdateTrack(objectiveData.has_marked)
  if has_Delta and canNotify then
    Server.QuestServer.Events.evtUpdateObjectiveState:Invoke(self, self.ownerQuestInfo)
  end
end

function QuestObjectiveStruct:UpdateTrack(bTracking)
  self.bTracking = bTracking
end

function QuestObjectiveStruct:ResetObjective()
  self.bAcceptedState = false
  self.num = 0
  self.bIsFinsih = false
  Server.QuestServer.Events.evtUpdateObjectiveState:Invoke(self, self.ownerQuestInfo)
end

function QuestObjectiveStruct:IsObjectiveItem(itemId, bindType)
  local targetBindType = tonumber(self.param2) or -1
  if bindType and targetBindType < PropBindingType.BindingBinded or bindType == targetBindType then
    if self.type == QuestObjectiveType.Submit or self.type == QuestObjectiveType.Gather or self.type == QuestObjectiveType.DSPickUpProp or self.type == QuestObjectiveType.PlaceProp then
      return self.param1 == tostring(itemId)
    elseif self.type == QuestObjectiveType.CarryOutProps or self.type == QuestObjectiveType.DSUserProp then
      for _, idInt in ipairs(self.listParam) do
        if idInt == itemId then
          return true
        end
      end
    end
  end
  return false
end

function QuestObjectiveStruct:AddComplexPropObjective(complexPropObjTable)
  self.complexPropRequirment = {
    itemType = tonumber(complexPropObjTable.ItemType),
    itemQuality = tonumber(complexPropObjTable.ItemQuality),
    bIsMoreThanQuality = complexPropObjTable.IsMoreThanQuality,
    itemPrice = tonumber(complexPropObjTable.ItemPrice),
    bIsMoreThanPrice = complexPropObjTable.IsMoreThanPrice,
    objectiveIcon = complexPropObjTable.ObjectiveIcon,
    complexPropName = complexPropObjTable.RuleName
  }
end

function QuestObjectiveStruct:IsNeedShowUpdateTip()
  if table.isInList(self.type, NtShowUpdateTipObjectType) then
    return false
  end
  return true
end

return QuestObjectiveStruct
