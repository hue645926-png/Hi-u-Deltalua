-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SettlementModule.Logic.SettlementUtil
-- Debug sources: @SettlementUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SettlementUtil = {}

-- Original source @SettlementUtil.lua, lines 17-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.Logic.SettlementUtil][string:GetResultTextBySOLSubmodeAndResultType]
SettlementUtil.GetResultTextBySOLSubmodeAndResultType = function(submode, resultType)
  local index = _ResultType2Index[resultType] or 3
  return SettlementConfig.Loc.SOLEscapeResultTB[submode][index]
end

-- Original source @SettlementUtil.lua, lines 22-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.Logic.SettlementUtil][string:SetTextAndColorBySOLSubmodeAndResultType]
SettlementUtil.SetTextAndColorBySOLSubmodeAndResultType = function(textWidget, submode, resultType)
  local text = SettlementUtil.GetResultTextBySOLSubmodeAndResultType(submode, resultType)
  local color
  if resultType == EGspPlayerResultType.kGspPlayerResultEscaped then
    color = Facade.ColorManager:GetSlateColor("LightPositive")
  elseif resultType == EGspPlayerResultType.kGspPlayerResultKilled then
    color = Facade.ColorManager:GetSlateColor("LightNegative")
  else
    color = Facade.ColorManager:GetSlateColor("Basic_White")
  end
  textWidget:SetText(text)
  textWidget:SetColorAndOpacity(color)
end

-- Original source @SettlementUtil.lua, lines 39-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.Logic.SettlementUtil][string:GetSOLPeakRankTeamInfo]
SettlementUtil.GetSOLPeakRankTeamInfo = function(teamId)
  local config = Facade.TableManager:GetRowByKey("SOLPeakRanksTeamInformation", teamId)
  local teamName = config.TeamName or "?"
  local teamColor = config.TeamColor or FLinearColor(1, 1, 1, 1)
  teamName = string.format(SettlementConfig.Loc.SOLPeakTeamNameFormat, teamName)
  return teamName, teamColor
end

-- Original source @SettlementUtil.lua, lines 59-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.Logic.SettlementUtil][string:IsMPObjectiveDisplayable]
SettlementUtil.IsMPObjectiveDisplayable = function(data, optKnownActivityTasks)
  local EObjectiveSource = SettlementConfig.EObjectiveSource
  local source = data.source
  if source == EObjectiveSource.ObjectiveSource_Hero then
    return data.type == 1 or data.type == 2
  elseif source == EObjectiveSource.ObjectiveSource_Achievement then
    return HZAchievementTable[data.task_id] ~= nil
  elseif source == EObjectiveSource.ObjectiveSource_Collection then
    return GunSkinRewardsConfig[data.task_id] ~= nil
  elseif source == EObjectiveSource.ObjectiveSource_Quest then
    return true
  elseif source == EObjectiveSource.ObjectiveSource_Activity then
    return data.activity_name ~= "" or optKnownActivityTasks and optKnownActivityTasks[data.task_id]
  end
  return false
end

-- Original source @SettlementUtil.lua, lines 94-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.Logic.SettlementUtil][string:GroupMPObjectivesBySourceAndTask]
SettlementUtil.GroupMPObjectivesBySourceAndTask = function(objectives)
  local validObjectives = Filter.Filter(objectives, SettlementUtil.IsMPObjectiveDisplayable)
  local objectivesBySource = Table.Bin(validObjectives, "source")
  local objectivesBySourceAndTask = {}
  for source, group in pairs(objectivesBySource) do
    objectivesBySourceAndTask[source] = Table.Bin(group, "task_id")
  end
  local taskInfoBySourceAndTask = {}
  for source, taskBins in pairs(objectivesBySourceAndTask) do
    taskInfoBySourceAndTask[source] = {}
    for taskId, taskObjectives in pairs(taskBins) do
      local _, firstObjective = next(taskObjectives)
      taskInfoBySourceAndTask[source][taskId] = {
        source = source,
        taskID = taskId,
        activity_id = firstObjective.activity_id,
        type = firstObjective.type,
        priority_show = firstObjective.priority_show,
        activity_name = firstObjective.activity_name,
        item_id = firstObjective.item_id,
        objectives = Table.FlattenArrayByPath(taskObjectives, "id")
      }
    end
  end
  return taskInfoBySourceAndTask
end

return SettlementUtil
