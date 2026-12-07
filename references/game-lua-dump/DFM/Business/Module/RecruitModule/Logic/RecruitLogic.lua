-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RecruitModule.Logic.RecruitLogic
-- Debug sources: @RecruitLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RecruitLogic = {}

-- Original source @RecruitLogic.lua, lines 12-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:DoSomeThingProcess]
RecruitLogic.DoSomeThingProcess = function(...)
end

-- Original source @RecruitLogic.lua, lines 18-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:ShowMainPanelProcess]
RecruitLogic.ShowMainPanelProcess = function(tabIndex)
  Module.Recruit:CloseMainPanel()

  local function OnCreateCallback(uiIns)
    Module.Recruit.Field:SetMainPanel(uiIns)
  end

  if DFHD_LUA == 1 then
    Facade.UIManager:AsyncShowUI(UIName2ID.RecruitSocialPanel, OnCreateCallback, nil, tabIndex)
  else
    Facade.UIManager:AsyncShowUI(UIName2ID.RecruitMainPanel_Mobile, OnCreateCallback, nil)
  end
end

-- Original source @RecruitLogic.lua, lines 30-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:OnMainPanelCreateFinished]
RecruitLogic.OnMainPanelCreateFinished = function(uiIns)
  Module.Recruit.Field:SetMainPanel(uiIns)
end

-- Original source @RecruitLogic.lua, lines 34-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:CloseMainPanelProcess]
RecruitLogic.CloseMainPanelProcess = function()
  local mainPanel = Module.Recruit.Field:GetMainPanel()
  if mainPanel then
    Facade.UIManager:CloseUI(mainPanel)
    Module.Recruit.Field:SetMainPanel(nil)
  end
end

-- Original source @RecruitLogic.lua, lines 42-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:IsInMp]
RecruitLogic.IsInMp = function()
  return Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Lobby
end

-- Original source @RecruitLogic.lua, lines 46-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:GetTeamMemberMaxNum]
RecruitLogic.GetTeamMemberMaxNum = function()
  return RecruitLogic.IsInMp() and Module.Recruit.Config.MPMaxMemberNum or Module.Recruit.Config.SOLMaxMemberNum
end

-- Original source @RecruitLogic.lua, lines 53-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:GetRecommendFilterMicChoice]
RecruitLogic.GetRecommendFilterMicChoice = function()
  local recommendFilterData = RecruitLogic.GetRecommendFilterData()
  return recommendFilterData.micChoice
end

-- Original source @RecruitLogic.lua, lines 58-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:SetRecommendFilterMicChoice]
RecruitLogic.SetRecommendFilterMicChoice = function(choice)
  local recommendFilterData = RecruitLogic.GetRecommendFilterData()
  recommendFilterData.micChoice = setdefault(choice, RecruitmentMicrophoneType.RecruitmentMicrophoneNoLimit)
  Module.Recruit.Config.Events.evtOnRecruitmentMicChoiceChanged:Invoke()
end

-- Original source @RecruitLogic.lua, lines 64-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:GetRecommendFilterRankDivisionChoice]
RecruitLogic.GetRecommendFilterRankDivisionChoice = function()
  local recommendFilterData = RecruitLogic.GetRecommendFilterData()
  return recommendFilterData.rankDivisionChoice
end

-- Original source @RecruitLogic.lua, lines 69-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:SetRecommendFilterRankDivisionChoice]
RecruitLogic.SetRecommendFilterRankDivisionChoice = function(choice)
  local recommendFilterData = RecruitLogic.GetRecommendFilterData()
  recommendFilterData.rankDivisionChoice = setdefault(choice, RecruitmentRankType.RecruitmentRankNoLimit)
  Module.Recruit.Config.Events.evtOnRecruitmentRankDivisionChoiceChanged:Invoke()
end

-- Original source @RecruitLogic.lua, lines 75-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:GetRecommendFilterMaps]
RecruitLogic.GetRecommendFilterMaps = function()
  local recommendFilterData = RecruitLogic.GetRecommendFilterData()
  return recommendFilterData.selectedMapIDs
end

-- Original source @RecruitLogic.lua, lines 80-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:ToggleRecommendFilterMap]
RecruitLogic.ToggleRecommendFilterMap = function(mapId)
  local recommendFilterData = RecruitLogic.GetRecommendFilterData()
  if recommendFilterData.selectedMapIDs[mapId] ~= nil then
    if table.nums(recommendFilterData.selectedMapIDs) <= 1 then
      Module.CommonTips:ShowSimpleTip(Module.Recruit.Config.Loc.MinMapHint)
    else
      recommendFilterData.selectedMapIDs[mapId] = nil
    end
  else
    recommendFilterData.selectedMapIDs[mapId] = true
  end
  Module.Recruit.Config.Events.evtOnRecruitmentMapChanged:Invoke()
end

-- Original source @RecruitLogic.lua, lines 94-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:ClearRecommendFilterMap]
RecruitLogic.ClearRecommendFilterMap = function()
  local recommendFilterData = RecruitLogic.GetRecommendFilterData()
  recommendFilterData.selectedMapIDs = {}
  Module.Recruit.Config.Events.evtOnRecruitmentMapChanged:Invoke()
end

-- Original source @RecruitLogic.lua, lines 100-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:IsRecommendFilterMapSelected]
RecruitLogic.IsRecommendFilterMapSelected = function(mapId)
  local recommendFilterData = RecruitLogic.GetRecommendFilterData()
  return recommendFilterData.selectedMapIDs[mapId] == true
end

-- Original source @RecruitLogic.lua, lines 105-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:GetRecommendFilterTargets]
RecruitLogic.GetRecommendFilterTargets = function()
  local recommendFilterData = RecruitLogic.GetRecommendFilterData()
  return recommendFilterData.selectedTargetIDs
end

-- Original source @RecruitLogic.lua, lines 110-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:ToggleRecommendFilterTarget]
RecruitLogic.ToggleRecommendFilterTarget = function(targetId)
  local recommendFilterData = RecruitLogic.GetRecommendFilterData()
  if recommendFilterData.selectedTargetIDs[targetId] ~= nil then
    if table.nums(recommendFilterData.selectedTargetIDs) <= 1 then
      Module.CommonTips:ShowSimpleTip(Module.Recruit.Config.Loc.MinTargetHint)
    else
      recommendFilterData.selectedTargetIDs[targetId] = nil
    end
  else
    recommendFilterData.selectedTargetIDs[targetId] = true
  end
  Module.Recruit.Config.Events.evtOnRecruitmentTargetChanged:Invoke()
end

-- Original source @RecruitLogic.lua, lines 124-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:ClearRecommendFilterTarget]
RecruitLogic.ClearRecommendFilterTarget = function()
  local recommendFilterData = RecruitLogic.GetRecommendFilterData()
  recommendFilterData.selectedTargetIDs = {}
  Module.Recruit.Config.Events.evtOnRecruitmentTargetChanged:Invoke()
end

-- Original source @RecruitLogic.lua, lines 130-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:AddRecommendFilterTarget]
RecruitLogic.AddRecommendFilterTarget = function(targetId)
  local recommendFilterData = RecruitLogic.GetRecommendFilterData()
  recommendFilterData.selectedTargetIDs[targetId] = true
  Module.Recruit.Config.Events.evtOnRecruitmentTargetChanged:Invoke()
end

-- Original source @RecruitLogic.lua, lines 136-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:RemoveRecommendFilterTarget]
RecruitLogic.RemoveRecommendFilterTarget = function(targetId)
  local recommendFilterData = RecruitLogic.GetRecommendFilterData()
  recommendFilterData.selectedTargetIDs[targetId] = nil
  Module.Recruit.Config.Events.evtOnRecruitmentTargetChanged:Invoke()
end

-- Original source @RecruitLogic.lua, lines 142-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:IsRecommendFilterTargetSelected]
RecruitLogic.IsRecommendFilterTargetSelected = function(targetId)
  local recommendFilterData = RecruitLogic.GetRecommendFilterData()
  return recommendFilterData.selectedTargetIDs[targetId] == true
end

-- Original source @RecruitLogic.lua, lines 147-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:GetRecommendFilterLabels]
RecruitLogic.GetRecommendFilterLabels = function()
  local recommendFilterData = RecruitLogic.GetRecommendFilterData()
  return recommendFilterData.selectedLabelIDs
end

-- Original source @RecruitLogic.lua, lines 152-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:ToggleRecommendFilterLabel]
RecruitLogic.ToggleRecommendFilterLabel = function(groupId, labelId)
  local recommendFilterData = RecruitLogic.GetRecommendFilterData()
  declare_if_nil(recommendFilterData.selectedLabelIDs, groupId, {})
  local currentNum = 0
  for groupId, labels in pairs(recommendFilterData.selectedLabelIDs) do
    currentNum = currentNum + table.nums(labels)
  end
  local bIsMutexGroup = table.contains(Module.Recruit.Config.LabelMutexGroupIds, groupId)
  if currentNum >= Module.Recruit.Config.labelMaxNum then
    if bIsMutexGroup then
      if recommendFilterData.selectedLabelIDs[groupId] == nil or table.isempty(recommendFilterData.selectedLabelIDs[groupId]) then
        Module.CommonTips:ShowSimpleTip(Module.Recruit.Config.Loc.MaxNumOfLabelHint)
      elseif recommendFilterData.selectedLabelIDs[groupId][labelId] ~= nil then
        table.empty(recommendFilterData.selectedLabelIDs[groupId])
      else
        table.empty(recommendFilterData.selectedLabelIDs[groupId])
        recommendFilterData.selectedLabelIDs[groupId][labelId] = 1
      end
    elseif recommendFilterData.selectedLabelIDs[groupId][labelId] ~= nil then
      recommendFilterData.selectedLabelIDs[groupId][labelId] = nil
      for key, value in pairs(recommendFilterData.selectedLabelIDs[groupId]) do
        if recommendFilterData.selectedLabelIDs[groupId][key] > table.nums(recommendFilterData.selectedLabelIDs[groupId]) then
          recommendFilterData.selectedLabelIDs[groupId][key] = table.nums(recommendFilterData.selectedLabelIDs[groupId])
        end
      end
    else
      Module.CommonTips:ShowSimpleTip(Module.Recruit.Config.Loc.MaxNumOfLabelHint)
    end
  elseif bIsMutexGroup then
    if recommendFilterData.selectedLabelIDs[groupId][labelId] ~= nil then
      table.empty(recommendFilterData.selectedLabelIDs[groupId])
    else
      table.empty(recommendFilterData.selectedLabelIDs[groupId])
      recommendFilterData.selectedLabelIDs[groupId][labelId] = 1
    end
  elseif recommendFilterData.selectedLabelIDs[groupId][labelId] ~= nil then
    recommendFilterData.selectedLabelIDs[groupId][labelId] = nil
    for key, value in pairs(recommendFilterData.selectedLabelIDs[groupId]) do
      if recommendFilterData.selectedLabelIDs[groupId][key] > table.nums(recommendFilterData.selectedLabelIDs[groupId]) then
        recommendFilterData.selectedLabelIDs[groupId][key] = table.nums(recommendFilterData.selectedLabelIDs[groupId])
      end
    end
  else
    recommendFilterData.selectedLabelIDs[groupId][labelId] = table.nums(recommendFilterData.selectedLabelIDs[groupId]) + 1
  end
  Module.Recruit.Config.Events.evtOnRecruitmentLabelChanged:Invoke()
end

-- Original source @RecruitLogic.lua, lines 208-211.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:ClearRecommendFilterLabel]
RecruitLogic.ClearRecommendFilterLabel = function()
  local recommendFilterData = RecruitLogic.GetRecommendFilterData()
  recommendFilterData.selectedLabelIDs = {}
end

-- Original source @RecruitLogic.lua, lines 213-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:IsRecommendFilterLabelSelected]
RecruitLogic.IsRecommendFilterLabelSelected = function(groupId, labelId)
  local recommendFilterData = RecruitLogic.GetRecommendFilterData()
  if recommendFilterData.selectedLabelIDs[groupId] ~= nil then
    return recommendFilterData.selectedLabelIDs[groupId][labelId] ~= nil
  else
    return false
  end
end

-- Original source @RecruitLogic.lua, lines 222-224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:SetRecommendFilterData]
RecruitLogic.SetRecommendFilterData = function(data)
  Module.Recruit.Field:SetFilterData("Recommend", data)
end

-- Original source @RecruitLogic.lua, lines 226-231.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:ResetRecommendFilterData]
RecruitLogic.ResetRecommendFilterData = function()
  local recommendFilterData = {}
  local lastRecommendFilterData = RecruitLogic.GetLastRecommendFilterData()
  deepcopy(recommendFilterData, lastRecommendFilterData)
  RecruitLogic.SetRecommendFilterData(recommendFilterData)
end

-- Original source @RecruitLogic.lua, lines 233-243.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:GetRecommendFilterData]
RecruitLogic.GetRecommendFilterData = function()
  local recommendFilterData = Module.Recruit.Field:GetFilterData("Recommend")
  recommendFilterData = setdefault(recommendFilterData, {})
  recommendFilterData.selectedMapIDs = setdefault(recommendFilterData.selectedMapIDs, {})
  recommendFilterData.selectedTargetIDs = setdefault(recommendFilterData.selectedTargetIDs, {})
  recommendFilterData.micChoice = setdefault(recommendFilterData.micChoice, RecruitmentMicrophoneType.RecruitmentMicrophoneNoLimit)
  recommendFilterData.rankDivisionChoice = setdefault(recommendFilterData.rankDivisionChoice, RecruitmentRankType.RecruitmentRankNoLimit)
  recommendFilterData.selectedLabelIDs = setdefault(recommendFilterData.selectedLabelIDs, {})
  RecruitLogic.SetRecommendFilterData(recommendFilterData)
  return recommendFilterData
end

-- Original source @RecruitLogic.lua, lines 245-250.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:UpdateLastRecommendFilterData]
RecruitLogic.UpdateLastRecommendFilterData = function()
  local recommendFilterData = RecruitLogic.GetRecommendFilterData()
  local lastRecommendFilterData = {}
  deepcopy(lastRecommendFilterData, recommendFilterData)
  RecruitLogic.SetLastRecommendFilterData(lastRecommendFilterData)
end

-- Original source @RecruitLogic.lua, lines 252-254.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:SetLastRecommendFilterData]
RecruitLogic.SetLastRecommendFilterData = function(data)
  Module.Recruit.Field:SetLastFilterData("Recommend", data)
end

-- Original source @RecruitLogic.lua, lines 256-286.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:GetLastRecommendFilterData]
RecruitLogic.GetLastRecommendFilterData = function()
  local recommendFilterData = Module.Recruit.Field:GetLastFilterData("Recommend")
  recommendFilterData = setdefault(recommendFilterData, {})
  recommendFilterData.selectedMapIDs = setdefault(recommendFilterData.selectedMapIDs, {})
  recommendFilterData.selectedTargetIDs = setdefault(recommendFilterData.selectedTargetIDs, {})
  recommendFilterData.micChoice = setdefault(recommendFilterData.micChoice, RecruitmentMicrophoneType.RecruitmentMicrophoneNoLimit)
  recommendFilterData.rankDivisionChoice = setdefault(recommendFilterData.rankDivisionChoice, RecruitmentRankType.RecruitmentRankNoLimit)
  recommendFilterData.selectedLabelIDs = setdefault(recommendFilterData.selectedLabelIDs, {})
  if RecruitLogic.CheckHasFilteredRecruitment() == false then
    local mapInfoList, targetInfoList
    if RecruitLogic.IsInMp() then
      mapInfoList = RecruitLogic.GetMPMaps()
    else
      mapInfoList = RecruitLogic.GetSOLMaps()
      targetInfoList = RecruitLogic.GetSOLTargets()
    end
    for index, mapInfo in ipairs(mapInfoList) do
      recommendFilterData.selectedMapIDs[mapInfo.id] = true
    end
    if targetInfoList and 0 < #targetInfoList then
      for index, targetInfo in ipairs(targetInfoList) do
        if RecruitLogic.IsTargetAvailable(targetInfo.id, recommendFilterData.selectedMapIDs) == true then
          recommendFilterData.selectedTargetIDs[targetInfo.id] = true
        end
      end
    end
  end
  RecruitLogic.SetLastRecommendFilterData(recommendFilterData)
  return recommendFilterData
end

-- Original source @RecruitLogic.lua, lines 288-291.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:ClearAllRecommendFilterData]
RecruitLogic.ClearAllRecommendFilterData = function()
  RecruitLogic.SetRecommendFilterData(nil)
  RecruitLogic.SetLastRecommendFilterData(nil)
end

-- Original source @RecruitLogic.lua, lines 299-302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:GetPublishFilterMicChoice]
RecruitLogic.GetPublishFilterMicChoice = function()
  local publishFilterData = RecruitLogic.GetPublishFilterData()
  return publishFilterData.micChoice
end

-- Original source @RecruitLogic.lua, lines 304-308.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:SetPublishFilterMicChoice]
RecruitLogic.SetPublishFilterMicChoice = function(choice)
  local publishFilterData = RecruitLogic.GetPublishFilterData()
  publishFilterData.micChoice = setdefault(choice, RecruitmentMicrophoneType.RecruitmentMicrophoneEnable)
  Module.Recruit.Config.Events.evtOnRecruitmentMicChoiceChanged:Invoke()
end

-- Original source @RecruitLogic.lua, lines 310-313.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:GetPublishFilterRankDivisionChoice]
RecruitLogic.GetPublishFilterRankDivisionChoice = function()
  local publishFilterData = RecruitLogic.GetPublishFilterData()
  return publishFilterData.rankDivisionChoice
end

-- Original source @RecruitLogic.lua, lines 315-319.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:SetPublishFilterRankDivisionChoice]
RecruitLogic.SetPublishFilterRankDivisionChoice = function(choice)
  local publishFilterData = RecruitLogic.GetPublishFilterData()
  publishFilterData.rankDivisionChoice = setdefault(choice, RecruitmentRankType.RecruitmentRankEnable)
  Module.Recruit.Config.Events.evtOnRecruitmentRankDivisionChoiceChanged:Invoke()
end

-- Original source @RecruitLogic.lua, lines 321-324.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:GetPublishFilterMaps]
RecruitLogic.GetPublishFilterMaps = function()
  local publishFilterData = RecruitLogic.GetPublishFilterData()
  return publishFilterData.selectedMapIDs
end

-- Original source @RecruitLogic.lua, lines 326-333.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:TogglePublishFilterMap]
RecruitLogic.TogglePublishFilterMap = function(mapId)
  local publishFilterData = RecruitLogic.GetPublishFilterData()
  if publishFilterData.selectedMapIDs[mapId] == nil then
    table.empty(publishFilterData.selectedMapIDs)
    publishFilterData.selectedMapIDs[mapId] = true
  end
  Module.Recruit.Config.Events.evtOnRecruitmentMapChanged:Invoke()
end

-- Original source @RecruitLogic.lua, lines 335-340.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:ClearPublishFilterMap]
RecruitLogic.ClearPublishFilterMap = function()
  local publishFilterData = RecruitLogic.GetPublishFilterData()
  publishFilterData.selectedMapIDs = {}
  Module.Recruit.Config.Events.evtOnRecruitmentMapChanged:Invoke()
  RecruitLogic.ClearPublishFilterTarget()
end

-- Original source @RecruitLogic.lua, lines 342-346.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:AddPublishFilterMap]
RecruitLogic.AddPublishFilterMap = function(mapId)
  local publishFilterData = RecruitLogic.GetPublishFilterData()
  publishFilterData.selectedMapIDs[mapId] = true
  Module.Recruit.Config.Events.evtOnRecruitmentMapChanged:Invoke()
end

-- Original source @RecruitLogic.lua, lines 348-351.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:IsPublishFilterMapSelected]
RecruitLogic.IsPublishFilterMapSelected = function(mapId)
  local publishFilterData = RecruitLogic.GetPublishFilterData()
  return publishFilterData.selectedMapIDs[mapId] == true
end

-- Original source @RecruitLogic.lua, lines 353-356.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:GetPublishFilterTargets]
RecruitLogic.GetPublishFilterTargets = function()
  local publishFilterData = RecruitLogic.GetPublishFilterData()
  return publishFilterData.selectedTargetIDs
end

-- Original source @RecruitLogic.lua, lines 358-365.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:TogglePublishFilterTarget]
RecruitLogic.TogglePublishFilterTarget = function(targetId)
  local publishFilterData = RecruitLogic.GetPublishFilterData()
  if publishFilterData.selectedTargetIDs[targetId] == nil then
    table.empty(publishFilterData.selectedTargetIDs)
    publishFilterData.selectedTargetIDs[targetId] = true
  end
  Module.Recruit.Config.Events.evtOnRecruitmentTargetChanged:Invoke()
end

-- Original source @RecruitLogic.lua, lines 367-371.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:ClearPublishFilterTarget]
RecruitLogic.ClearPublishFilterTarget = function()
  local publishFilterData = RecruitLogic.GetPublishFilterData()
  publishFilterData.selectedTargetIDs = {}
  Module.Recruit.Config.Events.evtOnRecruitmentTargetChanged:Invoke()
end

-- Original source @RecruitLogic.lua, lines 373-377.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:AddPublishFilterTarget]
RecruitLogic.AddPublishFilterTarget = function(targetId)
  local publishFilterData = RecruitLogic.GetPublishFilterData()
  publishFilterData.selectedTargetIDs[targetId] = true
  Module.Recruit.Config.Events.evtOnRecruitmentTargetChanged:Invoke()
end

-- Original source @RecruitLogic.lua, lines 379-383.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:RemovePublishFilterTarget]
RecruitLogic.RemovePublishFilterTarget = function(targetId)
  local publishFilterData = RecruitLogic.GetPublishFilterData()
  publishFilterData.selectedTargetIDs[targetId] = nil
  Module.Recruit.Config.Events.evtOnRecruitmentTargetChanged:Invoke()
end

-- Original source @RecruitLogic.lua, lines 385-388.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:IsPublishFilterTargetSelected]
RecruitLogic.IsPublishFilterTargetSelected = function(targetId)
  local publishFilterData = RecruitLogic.GetPublishFilterData()
  return publishFilterData.selectedTargetIDs[targetId] == true
end

-- Original source @RecruitLogic.lua, lines 390-393.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:GetPublishFilterLabels]
RecruitLogic.GetPublishFilterLabels = function()
  local publishFilterData = RecruitLogic.GetPublishFilterData()
  return publishFilterData.selectedLabelIDs
end

-- Original source @RecruitLogic.lua, lines 395-452.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:TogglePublishFilterLabel]
RecruitLogic.TogglePublishFilterLabel = function(groupId, labelId)
  local publishFilterData = RecruitLogic.GetPublishFilterData()
  declare_if_nil(publishFilterData.selectedLabelIDs, groupId, {})
  local currentNum = 0
  for groupId, labels in pairs(publishFilterData.selectedLabelIDs) do
    currentNum = currentNum + table.nums(labels)
  end
  local bIsMutexGroup = table.contains(Module.Recruit.Config.LabelMutexGroupIds, groupId)
  if currentNum >= Module.Recruit.Config.labelMaxNum then
    if bIsMutexGroup then
      if publishFilterData.selectedLabelIDs[groupId] == nil or table.isempty(publishFilterData.selectedLabelIDs[groupId]) then
        Module.CommonTips:ShowSimpleTip(Module.Recruit.Config.Loc.MaxNumOfLabelHint)
      elseif publishFilterData.selectedLabelIDs[groupId][labelId] ~= nil then
        table.empty(publishFilterData.selectedLabelIDs[groupId])
      else
        table.empty(publishFilterData.selectedLabelIDs[groupId])
        publishFilterData.selectedLabelIDs[groupId][labelId] = 1
      end
    elseif publishFilterData.selectedLabelIDs[groupId][labelId] ~= nil then
      publishFilterData.selectedLabelIDs[groupId][labelId] = nil
      for key, value in pairs(publishFilterData.selectedLabelIDs[groupId]) do
        if publishFilterData.selectedLabelIDs[groupId][key] > table.nums(publishFilterData.selectedLabelIDs[groupId]) then
          publishFilterData.selectedLabelIDs[groupId][key] = table.nums(publishFilterData.selectedLabelIDs[groupId])
        end
      end
    else
      Module.CommonTips:ShowSimpleTip(Module.Recruit.Config.Loc.MaxNumOfLabelHint)
    end
  elseif bIsMutexGroup then
    if publishFilterData.selectedLabelIDs[groupId][labelId] ~= nil then
      table.empty(publishFilterData.selectedLabelIDs[groupId])
    else
      table.empty(publishFilterData.selectedLabelIDs[groupId])
      publishFilterData.selectedLabelIDs[groupId][labelId] = 1
    end
  elseif publishFilterData.selectedLabelIDs[groupId][labelId] ~= nil then
    publishFilterData.selectedLabelIDs[groupId][labelId] = nil
    for key, value in pairs(publishFilterData.selectedLabelIDs[groupId]) do
      if publishFilterData.selectedLabelIDs[groupId][key] > table.nums(publishFilterData.selectedLabelIDs[groupId]) then
        publishFilterData.selectedLabelIDs[groupId][key] = table.nums(publishFilterData.selectedLabelIDs[groupId])
      end
    end
  else
    publishFilterData.selectedLabelIDs[groupId][labelId] = table.nums(publishFilterData.selectedLabelIDs[groupId]) + 1
  end
  if table.nums(publishFilterData.selectedLabelIDs[groupId]) == 0 then
    publishFilterData.selectedLabelIDs[groupId] = nil
  end
  Module.Recruit.Config.Events.evtOnRecruitmentLabelChanged:Invoke()
end

-- Original source @RecruitLogic.lua, lines 454-457.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:ClearPublishFilterLabel]
RecruitLogic.ClearPublishFilterLabel = function()
  local publishFilterData = RecruitLogic.GetPublishFilterData()
  publishFilterData.selectedLabelIDs = {}
end

-- Original source @RecruitLogic.lua, lines 459-466.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:IsPublishFilterLabelSelected]
RecruitLogic.IsPublishFilterLabelSelected = function(groupId, labelId)
  local publishFilterData = RecruitLogic.GetPublishFilterData()
  if publishFilterData.selectedLabelIDs[groupId] ~= nil then
    return publishFilterData.selectedLabelIDs[groupId][labelId] ~= nil
  else
    return false
  end
end

-- Original source @RecruitLogic.lua, lines 468-470.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:SetPublishFilterData]
RecruitLogic.SetPublishFilterData = function(data)
  Module.Recruit.Field:SetFilterData("Publish", data)
end

-- Original source @RecruitLogic.lua, lines 472-564.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:ResetPublishFilterData]
RecruitLogic.ResetPublishFilterData = function()
  local lastPublishFilterData = RecruitLogic.GetLastPublishFilterData()
  if Module.Recruit:IsRecruiting() == true then
    local publishFilterData = {}
    deepcopy(publishFilterData, lastPublishFilterData)
    RecruitLogic.SetPublishFilterData(publishFilterData)
  else
    RecruitLogic.ClearPublishFilterLabel()
    if RecruitLogic.CheckHasFilteredRecruitment() == true then
      local cachePublishFilterData = {}
      deepcopy(cachePublishFilterData, RecruitLogic.GetPublishFilterData())
      RecruitLogic.ClearPublishFilterMap()
      RecruitLogic.ClearPublishFilterTarget()
      local lastRecommendFilterData = RecruitLogic.GetLastRecommendFilterData()
      for mapId, value in pairs(cachePublishFilterData.selectedMapIDs) do
        if lastRecommendFilterData.selectedMapIDs[mapId] == true then
          RecruitLogic.TogglePublishFilterMap(mapId)
        end
      end
      if table.isempty(RecruitLogic.GetPublishFilterMaps()) then
        local mapIds = table.keys(lastRecommendFilterData.selectedMapIDs)
        table.sort(mapIds, function(a, b)
          return a < b
        end)
        for index, mapId in ipairs(mapIds) do
          RecruitLogic.TogglePublishFilterMap(mapId)
          break
        end
      end
      for targetId, value in pairs(cachePublishFilterData.selectedTargetIDs) do
        if lastRecommendFilterData.selectedTargetIDs[targetId] == true and RecruitLogic.IsTargetAvailable(targetId, RecruitLogic.GetPublishFilterMaps()) == true then
          RecruitLogic.TogglePublishFilterTarget(targetId)
        end
      end
      if table.isempty(RecruitLogic.GetPublishFilterTargets()) then
        local targetIds = table.keys(lastRecommendFilterData.selectedTargetIDs)
        table.sort(targetIds, function(a, b)
          return a < b
        end)
        for index, targetId in ipairs(targetIds) do
          if RecruitLogic.IsTargetAvailable(targetId, RecruitLogic.GetPublishFilterMaps()) == true then
            RecruitLogic.TogglePublishFilterTarget(targetId)
            break
          end
        end
      end
      if lastRecommendFilterData.micChoice == RecruitmentMicrophoneType.RecruitmentMicrophoneNoLimit then
        RecruitLogic.SetPublishFilterMicChoice(RecruitmentMicrophoneType.RecruitmentMicrophoneEnable)
      else
        RecruitLogic.SetPublishFilterMicChoice(lastRecommendFilterData.micChoice)
      end
      if lastRecommendFilterData.rankDivisionChoice == RecruitmentRankType.RecruitmentRankNoLimit then
        RecruitLogic.SetPublishFilterRankDivisionChoice(RecruitmentRankType.RecruitmentRankEnable)
      else
        RecruitLogic.SetPublishFilterRankDivisionChoice(lastRecommendFilterData.rankDivisionChoice)
      end
    else
      RecruitLogic.SetPublishFilterMicChoice(RecruitmentMicrophoneType.RecruitmentMicrophoneEnable)
      RecruitLogic.SetPublishFilterRankDivisionChoice(RecruitmentRankType.RecruitmentRankEnable)
    end
    if table.isempty(RecruitLogic.GetPublishFilterMaps()) then
      local mapInfo
      if RecruitLogic.IsInMp() then
        mapInfo = RecruitLogic.GetMPMaps()
      else
        mapInfo = RecruitLogic.GetSOLMaps()
      end
      if 0 < #mapInfo then
        RecruitLogic.TogglePublishFilterMap(mapInfo[1].id)
      end
    end
    if not RecruitLogic.IsInMp() and table.isempty(RecruitLogic.GetPublishFilterTargets()) then
      local targetInfo = RecruitLogic.GetSOLTargets()
      if targetInfo and 0 < #targetInfo then
        for index, target in ipairs(targetInfo) do
          if RecruitLogic.IsTargetAvailable(target.id, RecruitLogic.GetPublishFilterMaps()) == true then
            RecruitLogic.TogglePublishFilterTarget(target.id)
            break
          end
        end
      end
    end
    for groupId, groupData in pairs(lastPublishFilterData.selectedLabelIDs) do
      for labelId, value in pairs(groupData) do
        if value ~= nil then
          RecruitLogic.TogglePublishFilterLabel(groupId, labelId)
        end
      end
    end
  end
end

-- Original source @RecruitLogic.lua, lines 566-576.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:GetPublishFilterData]
RecruitLogic.GetPublishFilterData = function()
  local publishFilterData = Module.Recruit.Field:GetFilterData("Publish")
  publishFilterData = setdefault(publishFilterData, {})
  publishFilterData.selectedMapIDs = setdefault(publishFilterData.selectedMapIDs, {})
  publishFilterData.selectedTargetIDs = setdefault(publishFilterData.selectedTargetIDs, {})
  publishFilterData.micChoice = setdefault(publishFilterData.micChoice, RecruitmentMicrophoneType.RecruitmentMicrophoneEnable)
  publishFilterData.rankDivisionChoice = setdefault(publishFilterData.rankDivisionChoice, RecruitmentRankType.RecruitmentRankEnable)
  publishFilterData.selectedLabelIDs = setdefault(publishFilterData.selectedLabelIDs, {})
  RecruitLogic.SetPublishFilterData(publishFilterData)
  return publishFilterData
end

-- Original source @RecruitLogic.lua, lines 578-583.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:UpdateLastPublishFilterData]
RecruitLogic.UpdateLastPublishFilterData = function()
  local publishFilterData = RecruitLogic.GetPublishFilterData()
  local lastPublishFilterData = {}
  deepcopy(lastPublishFilterData, publishFilterData)
  RecruitLogic.SetLastPublishFilterData(lastPublishFilterData)
end

-- Original source @RecruitLogic.lua, lines 585-587.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:SetLastPublishFilterData]
RecruitLogic.SetLastPublishFilterData = function(data)
  Module.Recruit.Field:SetLastFilterData("Publish", data)
end

-- Original source @RecruitLogic.lua, lines 589-599.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:GetLastPublishFilterData]
RecruitLogic.GetLastPublishFilterData = function()
  local publishFilterData = Module.Recruit.Field:GetLastFilterData("Publish")
  publishFilterData = setdefault(publishFilterData, {})
  publishFilterData.selectedMapIDs = setdefault(publishFilterData.selectedMapIDs, {})
  publishFilterData.selectedTargetIDs = setdefault(publishFilterData.selectedTargetIDs, {})
  publishFilterData.micChoice = setdefault(publishFilterData.micChoice, RecruitmentMicrophoneType.RecruitmentMicrophoneUnable)
  publishFilterData.rankDivisionChoice = setdefault(publishFilterData.rankDivisionChoice, RecruitmentRankType.RecruitmentRankUnable)
  publishFilterData.selectedLabelIDs = setdefault(publishFilterData.selectedLabelIDs, {})
  RecruitLogic.SetLastPublishFilterData(publishFilterData)
  return publishFilterData
end

-- Original source @RecruitLogic.lua, lines 601-604.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:ClearAllPublishFilterData]
RecruitLogic.ClearAllPublishFilterData = function()
  RecruitLogic.SetPublishFilterData(nil)
  RecruitLogic.SetLastPublishFilterData(nil)
end

-- Original source @RecruitLogic.lua, lines 610-621.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:SetRefreshPendingTime]
RecruitLogic.SetRefreshPendingTime = function(seconds)
  seconds = seconds or 0
  RecruitLogic.StopRefreshTimer()
  if 0 < seconds then
    Module.Recruit.Field:SetRefreshPendingTime(seconds)
    local timerHandle = Timer:NewIns(1, 0)
    timerHandle:AddListener(RecruitLogic.RefreshPendingTick, self)
    Module.Recruit.Field:SetRefreshTimer(timerHandle)
    timerHandle:Start()
    Module.Recruit.Config.Events.evtOnRecruitmentRefreshPendingChanged:Invoke()
  end
end

-- Original source @RecruitLogic.lua, lines 623-625.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:GetRefreshPendingTime]
RecruitLogic.GetRefreshPendingTime = function()
  return Module.Recruit.Field:GetRefreshPendingTime()
end

-- Original source @RecruitLogic.lua, lines 627-634.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:RefreshPendingTick]
RecruitLogic.RefreshPendingTick = function()
  if Module.Recruit.Field:GetRefreshPendingTime() <= 0 then
    RecruitLogic.StopRefreshTimer()
  else
    Module.Recruit.Field:SetRefreshPendingTime(Module.Recruit.Field:GetRefreshPendingTime() - 1)
  end
  Module.Recruit.Config.Events.evtOnRecruitmentRefreshPendingChanged:Invoke()
end

-- Original source @RecruitLogic.lua, lines 636-643.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:StopRefreshTimer]
RecruitLogic.StopRefreshTimer = function()
  local timerHandle = Module.Recruit.Field:GetRefreshTimer()
  if isvalid(timerHandle) then
    timerHandle:Release()
    Module.Recruit.Field:SetRefreshTimer(nil)
  end
  Module.Recruit.Field:SetRefreshPendingTime(0)
end

-- Original source @RecruitLogic.lua, lines 647-658.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:SetRecruitmentLifeTime]
RecruitLogic.SetRecruitmentLifeTime = function(seconds)
  seconds = seconds or 0
  RecruitLogic.StopRecruitmentTimer()
  if 0 < seconds then
    Module.Recruit.Field:SetRecruitmentLifeTime(seconds)
    local timerHandle = Timer:NewIns(1, 0)
    timerHandle:AddListener(RecruitLogic.RecruitmentPendingTick, self)
    Module.Recruit.Field:SetRecruitmentTimer(timerHandle)
    timerHandle:Start()
    Module.Recruit.Config.Events.evtOnRecruitmentLifeTimeChanged:Invoke()
  end
end

-- Original source @RecruitLogic.lua, lines 660-662.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:GetRecruitmentLifeTime]
RecruitLogic.GetRecruitmentLifeTime = function()
  return Module.Recruit.Field:GetRecruitmentLifeTime()
end

-- Original source @RecruitLogic.lua, lines 664-674.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:RecruitmentPendingTick]
RecruitLogic.RecruitmentPendingTick = function()
  if Module.Recruit.Field:GetRecruitmentLifeTime() <= 0 then
    RecruitLogic.StopRecruitmentTimer()
    if Module.Recruit:IsRecruiting() == true then
      RecruitLogic.StopRecruitment()
    end
  else
    Module.Recruit.Field:SetRecruitmentLifeTime(Module.Recruit.Field:GetRecruitmentLifeTime() - 1)
  end
  Module.Recruit.Config.Events.evtOnRecruitmentLifeTimeChanged:Invoke()
end

-- Original source @RecruitLogic.lua, lines 676-683.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:StopRecruitmentTimer]
RecruitLogic.StopRecruitmentTimer = function()
  local timerHandle = Module.Recruit.Field:GetRecruitmentTimer()
  if isvalid(timerHandle) then
    timerHandle:Release()
    Module.Recruit.Field:SetRecruitmentTimer(nil)
    Module.Recruit.Field:SetRecruitmentLifeTime(0)
  end
end

-- Original source @RecruitLogic.lua, lines 687-694.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:SortMembersBySeat]
RecruitLogic.SortMembersBySeat = function(members)
  local memberList = {}
  for k, v in pairs(members) do
    table.insert(memberList, v)
  end
  table.sort(memberList, function(a, b)
    return a.Seat < b.Seat
  end)
  return memberList
end

-- Original source @RecruitLogic.lua, lines 696-708.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:GetSOLMaps]
RecruitLogic.GetSOLMaps = function()
  local maps = {}
  local sandBoxMapUtil = Module.SandBoxMap:GetSandBoxMapUtil()
  for key, entry in pairs(Module.Recruit.Config.SOLMapConfig) do
    if (entry.GameMode == 1 and entry.GameRuleType == 4 or entry.GameMode ~= 1) and Server.GameModeServer:CheckWorldntranceValid(entry.EntranceIdx) == true and sandBoxMapUtil.IsTargetPointLocked(entry) == false then
      table.insert(maps, {
        id = entry.EntranceIdx,
        name = entry.EntranceMainName
      })
    end
  end
  table.sort(maps, function(a, b)
    return a.id < b.id
  end)
  return maps
end

-- Original source @RecruitLogic.lua, lines 710-723.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:GetSOLTargets]
RecruitLogic.GetSOLTargets = function()
  local targets = Module.Recruit.Field:GetSOLTargets()
  targets = setdefault(targets, {})
  if table.isempty(targets) then
    for targetId, text in pairs(Module.Recruit.Config.TargetId2Text) do
      table.insert(targets, {id = targetId, name = text})
    end
  end
  table.sort(targets, function(a, b)
    return a.id < b.id
  end)
  Module.Recruit.Field:SetSOLTargets(targets)
  return targets
end

-- Original source @RecruitLogic.lua, lines 725-739.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:GetMPMaps]
RecruitLogic.GetMPMaps = function()
  local mapsDict = {}
  local availableMapGroups = Server.GameModeServer:GetAvailableTDMGroup()
  for index, groupId in ipairs(availableMapGroups) do
    local mapInfoList = Server.GameModeServer:GetOpenedMapInGroup(groupId)
    if mapInfoList and mapInfoList[1] then
      declare_if_nil(mapsDict, groupId, {
        id = groupId,
        name = Module.GameMode:GetTDMModeNameByGroupId(groupId)
      })
    end
  end
  local maps = table.values(mapsDict)
  table.sort(maps, function(a, b)
    return a.id < b.id
  end)
  return maps
end

-- Original source @RecruitLogic.lua, lines 741-763.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:GetSOLLabelGroups]
RecruitLogic.GetSOLLabelGroups = function()
  local labelGroup = Module.Recruit.Field:GetSOLLabelGroups()
  labelGroup = setdefault(labelGroup, {})
  if table.isempty(labelGroup) then
    local labelGroupDict = {}
    local groupId
    for index, labelId in ipairs(Module.Recruit.Config.SOLlabelIds) do
      local labelInfo = {}
      labelInfo.id = labelId
      labelInfo.name = Module.Recruit.Config.LabelId2Text[labelId]
      labelInfo.iconPath = Module.Recruit.Config.LabelId2IconPath[labelId]
      groupId = Module.Recruit.Config.LabelId2LabelGroupId[labelInfo.id]
      declare_if_nil(labelGroupDict, groupId, {
        groupId = groupId,
        labels = {}
      })
      table.insert(labelGroupDict[groupId].labels, labelInfo)
    end
    labelGroup = table.values(labelGroupDict)
    table.sort(labelGroup, function(a, b)
      return a.groupId < b.groupId
    end)
  end
  Module.Recruit.Field:SetSOLLabelGroups(labelGroup)
  return labelGroup
end

-- Original source @RecruitLogic.lua, lines 765-789.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:GetMPLabelGroups]
RecruitLogic.GetMPLabelGroups = function()
  local labelGroup = Module.Recruit.Field:GetMPLabelGroups()
  labelGroup = setdefault(labelGroup, {})
  if table.isempty(labelGroup) and table.isempty(labelGroup) then
    local labelGroupDict = {}
    local groupId
    for index, labelId in ipairs(Module.Recruit.Config.MPlabelIds) do
      local labelInfo = {}
      labelInfo.id = labelId
      labelInfo.name = Module.Recruit.Config.LabelId2Text[labelId]
      labelInfo.iconPath = Module.Recruit.Config.LabelId2IconPath[labelId]
      groupId = Module.Recruit.Config.LabelId2LabelGroupId[labelInfo.id]
      declare_if_nil(labelGroupDict, groupId, {
        groupId = groupId,
        labels = {}
      })
      table.insert(labelGroupDict[groupId].labels, labelInfo)
    end
    labelGroup = table.values(labelGroupDict)
    table.sort(labelGroup, function(a, b)
      return a.groupId < b.groupId
    end)
  end
  Module.Recruit.Field:SetMPLabelGroups(labelGroup)
  return labelGroup
end

-- Original source @RecruitLogic.lua, lines 791-826.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:GetFilterBtnTitle]
RecruitLogic.GetFilterBtnTitle = function()
  local recommendFilterData = RecruitLogic.GetLastRecommendFilterData()
  recommendFilterData = setdefault(recommendFilterData, {})
  local title = ""
  local selectedMapIds = setdefault(recommendFilterData.selectedMapIDs, {})
  local selectedTargetIds = setdefault(recommendFilterData.selectedTargetIDs, {})
  if RecruitLogic.IsInMp() then
    for groupId, value in pairs(selectedMapIds) do
      title = Module.GameMode:GetTDMModeNameByGroupId(groupId) or title
      if title ~= "" then
        break
      end
    end
  else
    for mapId, value in pairs(selectedMapIds) do
      local maps = {}
      maps[mapId] = true
      for targetId, value in pairs(selectedTargetIds) do
        if RecruitLogic.IsTargetAvailable(targetId, maps) == true then
          matchModeInfo = Server.GameModeServer:GetMatchModeInfoByIDAndSubMode(mapId, Module.Recruit.Config.TargetId2SubMode[targetId], 3)
          if isvalid(matchModeInfo) then
            title = Module.GameMode:GetStandardMapNameByMatchModeId(matchModeInfo.mode.match_mode_id) or title
            break
          end
        end
      end
      if title ~= "" then
        break
      end
    end
  end
  if table.nums(recommendFilterData.selectedMapIDs) > 1 then
    title = string.format(Module.Recruit.Config.Loc.Etc, title)
  end
  return title
end

-- Original source @RecruitLogic.lua, lines 828-841.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:IsTargetAvailable]
RecruitLogic.IsTargetAvailable = function(targetId, selectedMapIDs)
  logerror("[v_dzhanshen] RecruitLogic.IsTargetAvailable targetId=" .. tostring(targetId))
  for mapId, value in pairs(selectedMapIDs) do
    local options = Server.GameModeServer:GetEntranceDifficulty(mapId)
    for index, difficulty in ipairs(options) do
      logerror("[v_dzhanshen] RecruitLogic.IsTargetAvailable targetId=" .. tostring(targetId) .. " difficulty=" .. tostring(difficulty))
      logerror("[v_dzhanshen] RecruitLogic.IsTargetAvailable targetId=" .. tostring(targetId) .. " CheckIfEntranceDifficultyUnlocked=" .. tostring(Server.GameModeServer:CheckIfEntranceDifficultyUnlocked(mapId, difficulty)))
      if targetId == difficulty and Server.GameModeServer:CheckIfEntranceDifficultyUnlocked(mapId, difficulty) == true then
        return true
      end
    end
  end
  return false
end

-- Original source @RecruitLogic.lua, lines 843-855.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:CanPublishRecruitment]
RecruitLogic.CanPublishRecruitment = function()
  local publishFilterData = RecruitLogic.GetPublishFilterData()
  if table.nums(publishFilterData.selectedMapIDs) == 0 then
    return false
  elseif RecruitLogic.IsInMp() == false and table.nums(publishFilterData.selectedTargetIDs) == 0 then
    return false
  elseif Server.AccountServer:IsInRoom() then
    return false
  elseif Module.Recruit:IsRecruiting() == true then
    return RecruitLogic.NeedUpdatePublishFilter()
  end
  return true
end

-- Original source @RecruitLogic.lua, lines 857-859.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:SetFirstTimeOpenRecruitmentPanel]
RecruitLogic.SetFirstTimeOpenRecruitmentPanel = function(bFirstTime)
  Module.Recruit.Field:SetFirstTimeOpenRecruitmentPanel(bFirstTime)
end

-- Original source @RecruitLogic.lua, lines 861-863.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:CheckFirstTimeOpenRecruitmentPanel]
RecruitLogic.CheckFirstTimeOpenRecruitmentPanel = function()
  return Module.Recruit.Field:GetFirstTimeOpenRecruitmentPanel() == true
end

-- Original source @RecruitLogic.lua, lines 865-867.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:SetIsRecruiting]
RecruitLogic.SetIsRecruiting = function(bHasPublished)
  Module.Recruit.Field:SetIsRecruiting(bHasPublished)
end

-- Original source @RecruitLogic.lua, lines 869-871.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:IsRecruiting]
RecruitLogic.IsRecruiting = function()
  return Module.Recruit.Field:GetIsRecruiting() == true and Server.TeamServer:IsCaptial()
end

-- Original source @RecruitLogic.lua, lines 873-875.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:SetHasFilteredRecruitment]
RecruitLogic.SetHasFilteredRecruitment = function(bHasFiltered)
  Module.Recruit.Field:SetHasFilteredRecruitment(bHasFiltered)
end

-- Original source @RecruitLogic.lua, lines 877-879.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:CheckHasFilteredRecruitment]
RecruitLogic.CheckHasFilteredRecruitment = function()
  return Module.Recruit.Field:GetHasFilteredRecruitment() == true
end

-- Original source @RecruitLogic.lua, lines 881-951.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:PublishRecruitment]
RecruitLogic.PublishRecruitment = function()
  local publishFilterData = RecruitLogic.GetPublishFilterData()
  local serverData = RecruitLogic.localDataToServerData(publishFilterData)
  if serverData == nil then
    return
  end
  if Module.Recruit:IsRecruiting() == true then
    Server.RecruitServer:ReqEditRecruitment(serverData)
  elseif Server.AccountServer:IsInRoom() == false and Server.FrontEndChatServer:GetRoomId() ~= 0 then
    if Server.AccountServer:IsInTeam() then
      if IsPS5Family() then
        logwarning("[RecruitLogic] PublishRecruitment: Player is in team")
        
        local function callback(bSuccessful)
          if bSuccessful then
            Server.RecruitServer:ReqPublishRecruitment(serverData)
            local sessionId = Module.Team:GetSessionID()
            local teamId = Server.TeamServer:GetTeamID()
            Server.TeamServer:ReqUpdatePlatformSessionID(teamId, sessionId)
          end
        end
        
        Module.Social:ProcessPlatformSession(EPlatformSessionRestriction.Public, callback)
        return
      end
      Server.RecruitServer:ReqPublishRecruitment(serverData)
    elseif not Server.MatchServer:GetIsMatching() then
      if IsPS5Family() then
        logwarning("[RecruitLogic] PublishRecruitment: Player isn't in team")
        
        local function callback(bSuccessful)
          if bSuccessful then
            Module.Team:CreateTeam(2, function()
              if Server.AccountServer:IsInTeam() then
                Server.RecruitServer:ReqPublishRecruitment(serverData)
              end
            end)
          end
        end
        
        Module.Social:ProcessPlatformSession(EPlatformSessionRestriction.Public, callback)
        return
      end
      Module.Team:CreateTeam(2, function()
        if Server.AccountServer:IsInTeam() then
          Server.RecruitServer:ReqPublishRecruitment(serverData)
        end
      end)
    end
  end
end

-- Original source @RecruitLogic.lua, lines 953-957.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:StopRecruitment]
RecruitLogic.StopRecruitment = function(fCallback)
  if Server.FrontEndChatServer:GetRoomId() ~= 0 then
    Server.RecruitServer:ReqStopRecruitment(fCallback)
  end
end

-- Original source @RecruitLogic.lua, lines 959-978.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:LoadRecommendRecruitment]
RecruitLogic.LoadRecommendRecruitment = function()
  local recommendFilterData = RecruitLogic.GetLastRecommendFilterData()
  if table.nums(recommendFilterData.selectedMapIDs) == 0 then
    return
  end
  if not RecruitLogic.IsInMp() and table.nums(recommendFilterData.selectedTargetIDs) == 0 then
    return
  end
  local lastTeamIds = {}
  local listInfo = RecruitLogic.GetLastRecommendListInfo()
  if listInfo then
    for index, info in ipairs(listInfo) do
      table.insert(lastTeamIds, info.team_id)
    end
  end
  local serverData = RecruitLogic.localDataToServerData(recommendFilterData, true)
  Server.RecruitServer:ReqFetchRecommendRecruitment(serverData, lastTeamIds)
end

-- Original source @RecruitLogic.lua, lines 981-1000.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:ReloadRecommendRecruitment]
RecruitLogic.ReloadRecommendRecruitment = function(fCustomCallback)
  if table.nums(RecruitLogic.GetRecommendFilterMaps()) == 0 then
    return
  end
  if not RecruitLogic.IsInMp() and table.nums(RecruitLogic.GetRecommendFilterTargets()) == 0 then
    return
  end
  local lastTeamIds = {}
  local listInfo = RecruitLogic.GetLastRecommendListInfo()
  if listInfo then
    for index, info in ipairs(listInfo) do
      table.insert(lastTeamIds, info.team_id)
    end
  end
  local recommendFilterData = RecruitLogic.GetRecommendFilterData()
  local serverData = RecruitLogic.localDataToServerData(recommendFilterData, true)
  Server.RecruitServer:ReqFetchRecommendRecruitment(serverData, lastTeamIds, fCustomCallback)
end

-- Original source @RecruitLogic.lua, lines 1003-1013.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:LoadMiniChatRecruitment]
RecruitLogic.LoadMiniChatRecruitment = function(bNeedReset)
  local roomId = Server.FrontEndChatServer:GetRoomId()
  if roomId and roomId ~= 0 then
    if bNeedReset == true then
      RecruitLogic.SetLastMiniChatIndex(nil)
      RecruitLogic.SetMiniChatRecruitmentList(nil)
      RecruitLogic.SetAppendedMiniChatRecruitmentList(nil)
    end
    Server.RecruitServer:ReqFetchMiniChatRecruitment(RecruitLogic.GetLastMiniChatIndex(), roomId, RecruitLogic.IsInMp())
  end
end

-- Original source @RecruitLogic.lua, lines 1015-1022.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:UpdateRecommendRecruitment]
RecruitLogic.UpdateRecommendRecruitment = function()
  local listInfo = RecruitLogic.GetLastRecommendListInfo()
  local recommendFilterData = RecruitLogic.GetLastRecommendFilterData()
  local serverData = RecruitLogic.localDataToServerData(recommendFilterData, true)
  if table.nums(listInfo) > 0 then
    Server.RecruitServer:ReqUpdateRecommendRecruitment(listInfo, RecruitLogic.IsInMp(), serverData)
  end
end

-- Original source @RecruitLogic.lua, lines 1024-1074.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:NeedUpdatePublishFilter]
RecruitLogic.NeedUpdatePublishFilter = function()
  local publishFilterData = RecruitLogic.GetPublishFilterData()
  local lastPublishFilterData = RecruitLogic.GetLastPublishFilterData()
  if table.nums(publishFilterData.selectedMapIDs) ~= table.nums(lastPublishFilterData.selectedMapIDs) then
    return true
  end
  local keys = table.keys(publishFilterData.selectedMapIDs)
  local lastKeys = table.keys(lastPublishFilterData.selectedMapIDs)
  for index, key in pairs(keys) do
    if key ~= lastKeys[index] then
      return true
    end
  end
  if table.nums(publishFilterData.selectedTargetIDs) ~= table.nums(lastPublishFilterData.selectedTargetIDs) then
    return true
  end
  keys = table.keys(publishFilterData.selectedTargetIDs)
  lastKeys = table.keys(lastPublishFilterData.selectedTargetIDs)
  for index, key in pairs(keys) do
    if key ~= lastKeys[index] then
      return true
    end
  end
  if publishFilterData.micChoice ~= lastPublishFilterData.micChoice then
    return true
  end
  if publishFilterData.rankDivisionChoice ~= lastPublishFilterData.rankDivisionChoice then
    return true
  end
  for groupId, groupData in pairs(publishFilterData.selectedLabelIDs) do
    if lastPublishFilterData.selectedLabelIDs[groupId] == nil then
      return true
    end
    for labelId, value in pairs(groupData) do
      if lastPublishFilterData.selectedLabelIDs[groupId][labelId] == nil then
        return true
      end
    end
  end
  for groupId, groupData in pairs(lastPublishFilterData.selectedLabelIDs) do
    if publishFilterData.selectedLabelIDs[groupId] == nil then
      return true
    end
    for labelId, value in pairs(groupData) do
      if publishFilterData.selectedLabelIDs[groupId][labelId] == nil then
        return true
      end
    end
  end
  return false
end

-- Original source @RecruitLogic.lua, lines 1076-1131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:NeedUpdateRecommendFilter]
RecruitLogic.NeedUpdateRecommendFilter = function()
  local recommendFilterData = RecruitLogic.GetRecommendFilterData()
  local lastRecommendFilterData = RecruitLogic.GetLastRecommendFilterData()
  local selectedIds = {}
  for groupId, groupData in pairs(recommendFilterData.selectedLabelIDs) do
    for labelId, value in pairs(groupData) do
      if value == true then
        table.insert(selectedIds, labelId)
      end
    end
  end
  local lastSelectedIds = {}
  for groupId, groupData in pairs(lastRecommendFilterData.selectedLabelIDs) do
    for labelId, value in pairs(groupData) do
      if value == true then
        table.insert(lastSelectedIds, labelId)
      end
    end
  end
  if table.nums(selectedIds) ~= table.nums(lastSelectedIds) then
    return true
  else
    for index, labelId in ipairs(selectedIds) do
      if labelId ~= lastSelectedIds[index] then
        return true
      end
    end
  end
  if table.nums(recommendFilterData.selectedTargetIDs) ~= table.nums(lastRecommendFilterData.selectedTargetIDs) then
    return true
  end
  local keys = table.keys(recommendFilterData.selectedTargetIDs)
  local lastKeys = table.keys(lastRecommendFilterData.selectedTargetIDs)
  for index, key in pairs(keys) do
    if key ~= lastKeys[index] then
      return true
    end
  end
  if recommendFilterData.micChoice ~= lastRecommendFilterData.micChoice then
    return true
  end
  if recommendFilterData.rankDivisionChoice ~= lastRecommendFilterData.rankDivisionChoice then
    return true
  end
  if table.nums(recommendFilterData.selectedLabelIDs) ~= table.nums(lastRecommendFilterData.selectedLabelIDs) then
    return true
  end
  local keys = table.keys(recommendFilterData.selectedLabelIDs)
  local lastKeys = table.keys(lastRecommendFilterData.selectedLabelIDs)
  for index, key in pairs(keys) do
    if key ~= lastKeys[index] then
      return true
    end
  end
  return false
end

-- Original source @RecruitLogic.lua, lines 1133-1193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:serverDataToLocalData]
RecruitLogic.serverDataToLocalData = function(serverData)
  local localData = {}
  localData.bIsMP = false
  localData.selectedMapIDs = {}
  localData.selectedTargetIDs = {}
  localData.micChoice = RecruitmentMicrophoneType.RecruitmentMicrophoneEnable
  localData.rankDivisionChoice = RecruitmentRankType.RecruitmentRankEnable
  localData.selectedLabelIDs = {}
  localData.match_mode_id = serverData.match_mode_id
  localData.difficulty = serverData.difficulty
  localData.game_rule = serverData.game_rule
  localData.group_id = serverData.group_id
  if serverData == nil then
    return localData
  end
  localData.bIsMP = serverData.game_mode == 2
  if localData.bIsMP then
    if serverData.group_id then
      declare_if_nil(localData.selectedMapIDs, serverData.group_id, true)
    end
  else
    local subModeType, matchModeInfo, entryConfig
    for index, mapId in ipairs(serverData.point_id) do
      declare_if_nil(localData.selectedMapIDs, mapId, true)
    end
    for index, option in ipairs(serverData.difficulty) do
      declare_if_nil(localData.selectedTargetIDs, option, true)
    end
  end
  localData.micChoice = serverData.microphone_type or RecruitmentMicrophoneType.RecruitmentMicrophoneEnable
  localData.rankDivisionChoice = serverData.rank_type or RecruitmentRankType.RecruitmentRankEnable
  localData.selectedLabelIDs = {}
  local labelId
  labelId = Module.Recruit.Config.LabelTacticalType2Id[serverData.tactical_style]
  if labelId ~= nil then
    local groupId = Module.Recruit.Config.LabelId2LabelGroupId[labelId]
    declare_if_nil(localData.selectedLabelIDs, groupId, {})
    declare_if_nil(localData.selectedLabelIDs[groupId], labelId, 1)
  end
  labelId = nil
  labelId = Module.Recruit.Config.LabelEquipType2Id[serverData.equip_style]
  if labelId ~= nil then
    local groupId = Module.Recruit.Config.LabelId2LabelGroupId[labelId]
    declare_if_nil(localData.selectedLabelIDs, groupId, {})
    declare_if_nil(localData.selectedLabelIDs[groupId], labelId, 1)
  end
  if not table.isempty(serverData.armed_force_id_list) then
    for index, labelType in ipairs(serverData.armed_force_id_list) do
      labelId = nil
      labelId = Module.Recruit.Config.LabelArmedForceType2Id[labelType]
      if labelId ~= nil then
        local groupId = Module.Recruit.Config.LabelId2LabelGroupId[labelId]
        declare_if_nil(localData.selectedLabelIDs, groupId, {})
        declare_if_nil(localData.selectedLabelIDs[groupId], labelId, table.nums(localData.selectedLabelIDs[groupId]))
      end
    end
  end
  return localData
end

-- Original source @RecruitLogic.lua, lines 1195-1305.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:localDataToServerData]
RecruitLogic.localDataToServerData = function(localData, bKeepValidOption)
  loginfo("RecruitLogic.localDataToServerData")
  local filter = {}
  filter.game_mode = RecruitLogic.IsInMp() and 2 or 1
  local selectedMapIds = localData.selectedMapIDs
  local selectedTargetIds = localData.selectedTargetIDs
  filter.match_mode_id_list = {}
  filter.group_id = 0
  filter.group_id_list = {}
  filter.match_sub_mode = {}
  if RecruitLogic.IsInMp() then
    filter.game_rule = {}
    filter.point_id = {0}
    filter.difficulty = {0}
    local availableMapGroups = Server.GameModeServer:GetAvailableTDMGroup()
    logtable(selectedMapIds, true)
    for groupId, value in pairs(selectedMapIds) do
      if table.contains(availableMapGroups, groupId) then
        filter.group_id = groupId
        table.insert(filter.group_id_list, groupId)
      elseif not bKeepValidOption then
        Module.CommonTips:ShowSimpleTip(Module.Recruit.Config.Loc.InvalidMapToPublishRecruitment)
        return nil
      end
      local mapInfoList = Module.BattlefieldEntry:GetValidMapsByGroupId(groupId)
      if mapInfoList then
        for index, mapInfo in ipairs(mapInfoList) do
          if not table.contains(filter.game_rule, mapInfo.mode.game_rule) then
            table.insert(filter.game_rule, mapInfo.mode.game_rule)
          end
          if not table.contains(filter.match_sub_mode, mapInfo.mode.sub_mode) then
            table.insert(filter.match_sub_mode, mapInfo.mode.sub_mode)
          end
          filter.match_mode_id = mapInfo.mode.match_mode_id
          table.insert(filter.match_mode_id_list, mapInfo.mode.match_mode_id)
        end
      end
    end
  else
    local matchModeInfo
    filter.point_id = {}
    filter.difficulty = table.keys(selectedTargetIds)
    filter.game_rule = {4}
    local sandBoxMapUtil = Module.SandBoxMap:GetSandBoxMapUtil()
    local bValidMapId
    for mapId, value in pairs(selectedMapIds) do
      bValidMapId = true
      for key, entry in pairs(Module.Recruit.Config.SOLMapConfig) do
        if mapId == entry.EntranceIdx and (Server.GameModeServer:CheckWorldntranceValid(entry.EntranceIdx) ~= true or sandBoxMapUtil.IsTargetPointLocked(entry) == true) then
          if bKeepValidOption then
            bValidMapId = false
            break
          else
            Module.CommonTips:ShowSimpleTip(Module.Recruit.Config.Loc.InvalidMapToPublishRecruitment)
            return nil
          end
        end
      end
      if bValidMapId then
        table.insert(filter.point_id, mapId)
      end
    end
    for index, targetId in ipairs(filter.difficulty) do
      if RecruitLogic.IsTargetAvailable(targetId, selectedMapIds) == true then
        table.insert(filter.match_sub_mode, Module.Recruit.Config.TargetId2SubMode[targetId])
        for mapId, value in pairs(selectedMapIds) do
          matchModeInfo = Server.GameModeServer:GetMatchModeInfoByIDAndSubMode(mapId, Module.Recruit.Config.TargetId2SubMode[targetId], 3)
          if isvalid(matchModeInfo) then
            filter.match_mode_id = matchModeInfo.mode.match_mode_id
            table.insert(filter.match_mode_id_list, matchModeInfo.mode.match_mode_id)
          end
        end
      end
    end
  end
  filter.microphone_type = localData.micChoice
  filter.rank_type = localData.rankDivisionChoice
  local selectedLabelIDs = localData.selectedLabelIDs
  if selectedLabelIDs[1] ~= nil then
    for labelId, value in pairs(selectedLabelIDs[1]) do
      filter.tactical_style = Module.Recruit.Config.LabelId2Type[labelId]
      break
    end
  elseif selectedLabelIDs[3] ~= nil then
    for labelId, value in pairs(selectedLabelIDs[3]) do
      filter.tactical_style = Module.Recruit.Config.LabelId2Type[labelId]
      break
    end
  end
  if selectedLabelIDs[2] ~= nil then
    for labelId, value in pairs(selectedLabelIDs[2]) do
      filter.equip_style = Module.Recruit.Config.LabelId2Type[labelId]
      break
    end
  end
  filter.armed_force_id_list = {}
  if selectedLabelIDs[4] ~= nil then
    local posToId = {}
    for labelId, value in pairs(selectedLabelIDs[4]) do
      posToId[value] = labelId
    end
    local posList = table.keys(posToId)
    table.sort(posList, function(a, b)
      return a < b
    end)
    for index, pos in ipairs(posList) do
      table.insert(filter.armed_force_id_list, Module.Recruit.Config.LabelId2Type[posToId[pos]])
    end
  end
  return filter
end

-- Original source @RecruitLogic.lua, lines 1307-1323.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:LabelIDToOrderList]
RecruitLogic.LabelIDToOrderList = function(LabelIDGroups)
  local labelIdList = {}
  for groupId, labelMap in pairs(LabelIDGroups) do
    local posToId = {}
    for labelId, value in pairs(labelMap) do
      posToId[value] = labelId
    end
    local posList = table.keys(posToId)
    table.sort(posList, function(a, b)
      return a < b
    end)
    for index, pos in ipairs(posList) do
      table.insert(labelIdList, posToId[pos])
    end
  end
  return labelIdList
end

-- Original source @RecruitLogic.lua, lines 1325-1327.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:SetLastRecommendListInfo]
RecruitLogic.SetLastRecommendListInfo = function(listInfo)
  Module.Recruit.Field:SetLastRecommendListInfo(listInfo)
end

-- Original source @RecruitLogic.lua, lines 1329-1334.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:GetLastRecommendListInfo]
RecruitLogic.GetLastRecommendListInfo = function()
  local listInfo = Module.Recruit.Field:GetLastRecommendListInfo()
  listInfo = setdefault(listInfo, {})
  Module.Recruit.Field:SetLastRecommendListInfo(listInfo)
  return listInfo
end

-- Original source @RecruitLogic.lua, lines 1336-1338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:SetLastMiniChatIndex]
RecruitLogic.SetLastMiniChatIndex = function(index)
  Module.Recruit.Field:SetLastMiniChatIndex(index)
end

-- Original source @RecruitLogic.lua, lines 1340-1342.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:GetLastMiniChatIndex]
RecruitLogic.GetLastMiniChatIndex = function()
  return Module.Recruit.Field:GetLastMiniChatIndex()
end

-- Original source @RecruitLogic.lua, lines 1344-1346.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:SetRecruitmentList]
RecruitLogic.SetRecruitmentList = function(recruitmentList)
  Module.Recruit.Field:SetRecruitmentList(recruitmentList)
end

-- Original source @RecruitLogic.lua, lines 1348-1353.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:GetRecruitmentList]
RecruitLogic.GetRecruitmentList = function()
  local recruitmentList = Module.Recruit.Field:GetRecruitmentList()
  recruitmentList = setdefault(recruitmentList, {})
  Module.Recruit.Field:SetRecruitmentList(recruitmentList)
  return recruitmentList
end

-- Original source @RecruitLogic.lua, lines 1355-1357.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:SetMiniChatRecruitmentList]
RecruitLogic.SetMiniChatRecruitmentList = function(recruitmentList)
  Module.Recruit.Field:SetMiniChatRecruitmentList(recruitmentList)
end

-- Original source @RecruitLogic.lua, lines 1359-1364.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:GetMiniChatRecruitmentList]
RecruitLogic.GetMiniChatRecruitmentList = function()
  local recruitmentList = Module.Recruit.Field:GetMiniChatRecruitmentList()
  recruitmentList = setdefault(recruitmentList, {})
  Module.Recruit.Field:SetMiniChatRecruitmentList(recruitmentList)
  return recruitmentList
end

-- Original source @RecruitLogic.lua, lines 1366-1368.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:SetAppendedMiniChatRecruitmentList]
RecruitLogic.SetAppendedMiniChatRecruitmentList = function(recruitmentList)
  Module.Recruit.Field:SetAppendedMiniChatRecruitmentList(recruitmentList)
end

-- Original source @RecruitLogic.lua, lines 1370-1375.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:GetAppendedMiniChatRecruitmentList]
RecruitLogic.GetAppendedMiniChatRecruitmentList = function()
  local recruitmentList = Module.Recruit.Field:GetAppendedMiniChatRecruitmentList()
  recruitmentList = setdefault(recruitmentList, {})
  Module.Recruit.Field:SetMiniChatRecruitmentList(recruitmentList)
  return recruitmentList
end

-- Original source @RecruitLogic.lua, lines 1377-1379.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:AddTeamIdRequireMic]
RecruitLogic.AddTeamIdRequireMic = function(teamId)
  Module.Recruit.Field:AddTeamIdRequireMic(teamId)
end

-- Original source @RecruitLogic.lua, lines 1381-1383.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:CheckTeamIdRequireMic]
RecruitLogic.CheckTeamIdRequireMic = function(teamId)
  return Module.Recruit.Field:CheckTeamIdRequireMic(teamId)
end

-- Original source @RecruitLogic.lua, lines 1385-1387.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:ClearTeamIdRequireMic]
RecruitLogic.ClearTeamIdRequireMic = function()
  Module.Recruit.Field:ClearTeamIdRequireMic()
end

-- Original source @RecruitLogic.lua, lines 1390-1392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:OpenTeamCodePop]
RecruitLogic.OpenTeamCodePop = function()
  Facade.UIManager:AsyncShowUI(UIName2ID.RecruitTeamCodePop, function()
  end, {}, nil)
end

-- Original source @RecruitLogic.lua, lines 1395-1397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:GetLastTeamCodeInfo]
RecruitLogic.GetLastTeamCodeInfo = function()
  return Module.Recruit.Field:GetLastTeamCodeInfo()
end

-- Original source @RecruitLogic.lua, lines 1400-1449.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:SharedTeamCode]
RecruitLogic.SharedTeamCode = function(bCopy, callBack)
  local function onTeamCodeReady(teamID, res)
    if res then
      if res.result ~= 0 then
        Module.CommonTips:ShowSimpleTip(Module.Recruit.Config.Loc.SharedTeamCodeFailTip)
        
        return
      end
      Module.Recruit.Field:SetLastTeamCodeInfo(teamID, res.team_short_num_id, res.expire_time)
    end
    local _, lastTeamCode = Module.Recruit.Field:GetLastTeamCodeInfo()
    if bCopy then
      ULuautils.ClipboardCopy(tostring(lastTeamCode))
      Module.CommonTips:ShowSimpleTip(Module.Recruit.Config.Loc.TheTeamCodeHasBeenCopied)
    end
    if callBack then
      callBack()
    end
  end

  local function onTeamReady()
    local teamID = Server.TeamServer:GetTeamID()
    local lastTeamID, lastTeamCode, lastTeamCodeExpireTime = Module.Recruit.Field:GetLastTeamCodeInfo()
    if lastTeamID == 0 or lastTeamID ~= teamID or lastTeamCodeExpireTime <= Facade.ClockManager:GetLocalTimestamp() then
      Server.RecruitServer:ReqTeamCode(teamID, onTeamCodeReady)
    else
      onTeamCodeReady()
    end
  end

  local teamID = Server.TeamServer:GetTeamID()
  if teamID == 0 then
    if Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Lobby then
      Server.TeamServer:CreateTeamWithModeList(Module.BattlefieldEntry:GetSelectedModeList(), Module.BattlefieldEntry:GetGroupId(), nil, 1, onTeamReady, Module.Recruit.Config.Loc.SharedTeamCodeFailTip)
    else
      Server.TeamServer:CreateTeam(Server.GameModeServer:GetMatchModes(), nil, nil, onTeamReady, Module.Recruit.Config.Loc.SharedTeamCodeFailTip)
    end
  else
    onTeamReady()
  end
end

-- Original source @RecruitLogic.lua, lines 1452-1469.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:SharedRoomCode]
RecruitLogic.SharedRoomCode = function(bCopy, callBack)
  local roomID = Server.RoomServer:GetRoomId()
  if roomID ~= 0 then
    if bCopy then
      ULuautils.ClipboardCopy(tostring(roomID))
      Module.CommonTips:ShowSimpleTip(Module.Recruit.Config.Loc.TheTeamCodeHasBeenCopied)
    end
    if callBack then
      callBack()
    end
  else
    logerror("RecruitLogic.SharedRoomCode roomID is 0")
    Module.CommonTips:ShowSimpleTip(Module.Recruit.Config.Loc.SharedTeamCodeFailTip)
  end
end

-- Original source @RecruitLogic.lua, lines 1471-1473.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:RegisterTimerHandle]
RecruitLogic.RegisterTimerHandle = function(key, time, count, callBack, caller)
  Module.Recruit.Field:RegisterTimerHandle(key, time, count, callBack, caller)
end

-- Original source @RecruitLogic.lua, lines 1475-1477.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:UnRegisterTimerHandle]
RecruitLogic.UnRegisterTimerHandle = function(keyList)
  Module.Recruit.Field:UnRegisterTimerHandle(keyList)
end

-- Original source @RecruitLogic.lua, lines 1479-1481.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitLogic][string:CheckTimerHandleExistByKey]
RecruitLogic.CheckTimerHandleExistByKey = function(key)
  Module.Recruit.Field:CheckTimerHandleExistByKey(key)
end

return RecruitLogic
