-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.QuestStruct.QuestSeasonInvestigationBoardStruct
-- Debug source: @QuestSeasonInvestigationBoardStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/QuestStruct/QuestSeasonInvestigationBoardStruct.lua
-- Native chunk: module_bytecode/000099_QuestSeasonInvestigationBoardStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMQuest)
local BOARD_TYPE_MAIN = 1
local BOARD_TYPE_ENDING_1 = 2
local BOARD_TYPE_ENDING_2 = 3
local ENDING_BOARD_TYPE_ID = BOARD_TYPE_ENDING_1
local QuestSeasonInvestigationBoardStruct = class("QuestSeasonInvestigationBoardStruct", LuaObject)

function QuestSeasonInvestigationBoardStruct:Ctor()
  self.interactionMap = {}
  self.subItemMap = {}
  self.subId2MainIdMap = {}
  self.condGroupDataDict = {}
  self.questId2CondGroupIdsDict = {}
  self.cacheUnlock = {}
  self.cacheCondGroupEval = {}
  self._boardRowsByType = {}
end

function QuestSeasonInvestigationBoardStruct:InitData()
  self:_LoadInteractionRows()
  self:_LoadSubItemRows()
  self:_BuildSubIdToMainIdMap()
  self:_LoadCondGroupRows()
  self:_BuildCondGroupForwardRefs()
  self:_ExpandQuestIdsAndBuildReverseIndex()
  self:_LoadAllBoardRows()
end

function QuestSeasonInvestigationBoardStruct:_LoadInteractionRows()
  local allRows = Facade.TableManager:GetTable("Quest/SeasonQuestInteraction")
  if not allRows then
    logerror("QuestSeasonInvestigationBoardStruct: Quest/SeasonQuestInteraction table not found")
    return
  end
  for _, row in pairs(allRows) do
    self.interactionMap[row.InteractionConfigId] = {
      interactionId = row.InteractionConfigId,
      interactGroupID = row.InteractionUnlockGroupId,
      interactionSubIds = row.InteractionSubIds,
      img = row.DefaultImg,
      bIsChangeable = row.bIsVisualImageChangeable,
      visualUnlockConditions = row.VisualImageUnlockConditions,
      visualOptions = row.VisualImageOptions,
      clueBoardArea = row.ClueBoardArea,
      clueTitle = row.ClueTitle,
      clueTypeText = row.ClueTypeText
    }
  end
end

function QuestSeasonInvestigationBoardStruct:_LoadSubItemRows()
  local allRows = Facade.TableManager:GetTable("Quest/SeasonQuestInteractionSub")
  if not allRows then
    logerror("QuestSeasonInvestigationBoardStruct: Quest/SeasonQuestInteractionSub table not found")
    return
  end
  for _, row in pairs(allRows) do
    self.subItemMap[row.InteractionSubId] = {
      subId = row.InteractionSubId,
      interactGroupID = row.InteractionSubUnlockGroupId,
      subType = row.InteractionSubType,
      img = row.DefaultImg,
      title = row.InteractionSubTitle,
      textKeys = row.InteractionSubTextKey,
      texts = row.InteractionSubText,
      textUnlockConditions = row.TextUnlockConditions,
      cardTagsText = row.CardTagsText,
      cardTagsColor = row.CardTagsColor,
      cardItems = row.CardItems,
      cardContent = row.CardContent,
      cardSubtitle = row.CardSubtitle,
      voKey = row.VOKey,
      clueBoardArea = row.ClueBoardArea,
      clueTitle = row.ClueTitle,
      clueTypeText = row.ClueTypeText
    }
  end
end

function QuestSeasonInvestigationBoardStruct:_BuildSubIdToMainIdMap()
  for interactionId, interactionData in pairs(self.interactionMap) do
    if interactionData.interactionSubIds then
      for _, subId in ipairs(interactionData.interactionSubIds) do
        self.subId2MainIdMap[subId] = interactionId
      end
    end
  end
end

function QuestSeasonInvestigationBoardStruct:_LoadCondGroupRows()
  local allRows = Facade.TableManager:GetTable("Quest/SeasonQuestGroupCondition")
  if not allRows then
    logerror("QuestSeasonInvestigationBoardStruct: Quest/SeasonQuestGroupCondition table not found")
    return
  end
  for _, row in pairs(allRows) do
    self.condGroupDataDict[row.GroupId] = {
      type = row.ConditionType,
      rawConfig = row.ConditionValues,
      questIds = {},
      interactionIds = {},
      subItemRefs = {},
      cardRefs = {}
    }
  end
end

function QuestSeasonInvestigationBoardStruct:_BuildCondGroupForwardRefs()
  for interactionId, interactionData in pairs(self.interactionMap) do
    local condGroupId = interactionData.interactGroupID
    if condGroupId and condGroupId ~= 0 then
      local condData = self.condGroupDataDict[condGroupId]
      if condData then
        table.insert(condData.interactionIds, interactionId)
      else
        logwarning("QuestSeasonInvestigationBoardStruct: unknown condGroupId in interaction", interactionId, "condGroupId:", condGroupId)
      end
    end
  end
  for subId, subData in pairs(self.subItemMap) do
    local mainInteractionId = self.subId2MainIdMap[subId]
    if not mainInteractionId then
      logwarning("QuestSeasonInvestigationBoardStruct: subId has no mainInteractionId", subId)
    else
      for textIndex, condGroupId in ipairs(subData.textUnlockConditions) do
        local condData = self.condGroupDataDict[condGroupId]
        if condData then
          table.insert(condData.subItemRefs, {interactionId = mainInteractionId, textIndex = textIndex})
        else
          logwarning("QuestSeasonInvestigationBoardStruct: unknown condGroupId in subItem", subId, "textIndex:", textIndex, "condGroupId:", condGroupId)
        end
      end
    end
  end
  for subId, subData in pairs(self.subItemMap) do
    local mainInteractionId = self.subId2MainIdMap[subId]
    if mainInteractionId then
      local condGroupId = subData.interactGroupID
      if condGroupId and condGroupId ~= 0 then
        local condData = self.condGroupDataDict[condGroupId]
        if condData then
          if not table.contains(condData.cardRefs, mainInteractionId) then
            table.insert(condData.cardRefs, mainInteractionId)
          end
        else
          logwarning("QuestSeasonInvestigationBoardStruct: unknown condGroupId in subItem cardRef", subId, "condGroupId:", condGroupId)
        end
      end
    end
  end
end

function QuestSeasonInvestigationBoardStruct:_ExpandQuestIdsAndBuildReverseIndex()
  for condGroupId, data in pairs(self.condGroupDataDict) do
    if data.type == 1 then
      self:_ExpandType1(condGroupId, data)
    elseif data.type == 2 then
      self:_ExpandType2(condGroupId, data)
    end
  end
  for condGroupId, data in pairs(self.condGroupDataDict) do
    if data.type == 3 then
      self:_ExpandType3(condGroupId, data)
    end
  end
end

function QuestSeasonInvestigationBoardStruct:_ExpandType1(condGroupId, data)
  for _, questId in ipairs(data.rawConfig) do
    table.insert(data.questIds, questId)
    self:_RegisterQuestIdToCondGroup(questId, condGroupId)
  end
end

function QuestSeasonInvestigationBoardStruct:_ExpandType2(condGroupId, data)
  local targetStageId = data.rawConfig[1]
  if not targetStageId then
    logerror("QuestSeasonInvestigationBoardStruct: Type2 condGroup missing stageId", condGroupId)
    return
  end
  if not rawget(Server, "QuestServer") then
    logwarning("QuestSeasonInvestigationBoardStruct: QuestServer or lineInfoDict is nil, skip Type2 expand", condGroupId)
    return
  end
  local lineInfoDict = Server.QuestServer._solSeasonQuestLineId2LineDict
  for _, lineInfo in pairs(lineInfoDict) do
    lineInfo:ForechSetQuestData(function(questId, seasonLineId, questStageId, groupId)
      if questStageId == targetStageId and not table.contains(data.questIds, questId) then
        table.insert(data.questIds, questId)
        self:_RegisterQuestIdToCondGroup(questId, condGroupId)
      end
    end)
  end
end

function QuestSeasonInvestigationBoardStruct:_ExpandType3(condGroupId, data)
  for _, subCondGroupId in ipairs(data.rawConfig) do
    local subData = self.condGroupDataDict[subCondGroupId]
    if subData then
      if subData.type == 3 and #subData.questIds == 0 then
        self:_ExpandType3(subCondGroupId, subData)
      end
      for _, questId in ipairs(subData.questIds) do
        if not table.contains(data.questIds, questId) then
          table.insert(data.questIds, questId)
          self:_RegisterQuestIdToCondGroup(questId, condGroupId)
        end
      end
    else
      logwarning("QuestSeasonInvestigationBoardStruct: Type3 condGroup references unknown sub condGroupId", condGroupId, "sub:", subCondGroupId)
    end
  end
end

function QuestSeasonInvestigationBoardStruct:_RegisterQuestIdToCondGroup(questId, condGroupId)
  if not self.questId2CondGroupIdsDict[questId] then
    self.questId2CondGroupIdsDict[questId] = {}
  end
  if not table.contains(self.questId2CondGroupIdsDict[questId], condGroupId) then
    table.insert(self.questId2CondGroupIdsDict[questId], condGroupId)
  end
end

function QuestSeasonInvestigationBoardStruct:ComputeInitialUnlockStates()
  for interactionId, _ in pairs(self.interactionMap) do
    self.cacheUnlock[interactionId] = {
      mainUnlocked = self:_EvaluateMainUnlock(interactionId),
      currentImg = self:_EvaluateCurrentImg(interactionId)
    }
  end
  self.cacheCondGroupEval = {}
  for condGroupId, _ in pairs(self.condGroupDataDict) do
    self.cacheCondGroupEval[condGroupId] = self:_EvaluateCondGroup(condGroupId)
  end
end

function QuestSeasonInvestigationBoardStruct:UpdateCacheByCondGroup(condGroupId)
  local data = self.condGroupDataDict[condGroupId]
  if not data then
    return {}, {}, {}
  end
  local oldEval = self.cacheCondGroupEval[condGroupId]
  local newEval = self:_EvaluateCondGroup(condGroupId)
  local evalChanged = oldEval ~= nil and oldEval ~= newEval
  self.cacheCondGroupEval[condGroupId] = newEval
  local changedInteractions = {}
  local newlyMainUnlocked = {}
  local popupEntries = {}
  local popupItems = {}
  for _, interactionId in ipairs(data.interactionIds) do
    local cache = self.cacheUnlock[interactionId]
    if cache then
      local newMainUnlocked = self:_EvaluateMainUnlock(interactionId)
      if cache.mainUnlocked ~= newMainUnlocked then
        cache.mainUnlocked = newMainUnlocked
        table.insert(changedInteractions, interactionId)
        if newMainUnlocked then
          if not self:_IsEndingBoardOnlyElement(interactionId) then
            popupEntries[interactionId] = {interactionId = interactionId}
          end
          table.insert(newlyMainUnlocked, interactionId)
        end
      end
    end
  end
  if evalChanged then
    for _, ref in ipairs(data.subItemRefs) do
      if not table.contains(changedInteractions, ref.interactionId) then
        table.insert(changedInteractions, ref.interactionId)
      end
    end
    for _, interactionId in ipairs(data.cardRefs) do
      if not table.contains(changedInteractions, interactionId) then
        table.insert(changedInteractions, interactionId)
      end
      local cache = self.cacheUnlock[interactionId]
      if cache and cache.mainUnlocked and not self:_IsEndingBoardOnlyElement(interactionId) then
        local interactionData = self.interactionMap[interactionId]
        if interactionData and interactionData.interactionSubIds then
          for _, subId in ipairs(interactionData.interactionSubIds) do
            local subData = self.subItemMap[subId]
            if subData and subData.interactGroupID == condGroupId and not popupEntries[subId] then
              popupEntries[subId] = {interactionId = interactionId, subId = subId}
            end
          end
        end
      end
    end
  end
  local affected = {}
  for _, interactionId in ipairs(data.interactionIds) do
    affected[interactionId] = true
  end
  for _, ref in ipairs(data.subItemRefs) do
    affected[ref.interactionId] = true
  end
  for _, interactionId in ipairs(data.cardRefs) do
    affected[interactionId] = true
  end
  for interactionId, _ in pairs(affected) do
    local cache = self.cacheUnlock[interactionId]
    if cache then
      local newImg = self:_EvaluateCurrentImg(interactionId)
      if cache.currentImg ~= newImg then
        cache.currentImg = newImg
        if not table.contains(changedInteractions, interactionId) then
          table.insert(changedInteractions, interactionId)
        end
      end
    end
  end
  for _, entry in pairs(popupEntries) do
    local cache = self.cacheUnlock[entry.interactionId]
    if cache then
      local img = cache.currentImg or ""
      if entry.subId then
        local subData = self.subItemMap[entry.subId]
        if subData then
          img = subData.img or ""
        end
      end
      table.insert(popupItems, {
        interactionId = entry.interactionId,
        subId = entry.subId,
        img = img
      })
    end
  end
  table.sort(popupItems, function(a, b)
    local aIsMain = a.subId == nil
    local bIsMain = b.subId == nil
    if aIsMain ~= bIsMain then
      return aIsMain
    end
    if aIsMain then
      return (a.interactionId or 0) < (b.interactionId or 0)
    else
      return (a.subId or 0) < (b.subId or 0)
    end
  end)
  local newlyMainUnlockedSet = {}
  for _, id in ipairs(newlyMainUnlocked) do
    newlyMainUnlockedSet[id] = true
  end
  local newlyContentUnlocked = {}
  for _, interactionId in ipairs(changedInteractions) do
    if not newlyMainUnlockedSet[interactionId] then
      local cache = self.cacheUnlock[interactionId]
      if cache and cache.mainUnlocked then
        table.insert(newlyContentUnlocked, interactionId)
      end
    end
  end
  return changedInteractions, popupItems, newlyMainUnlocked, newlyContentUnlocked
end

function QuestSeasonInvestigationBoardStruct:_EvaluateMainUnlock(interactionId)
  local interactionData = self.interactionMap[interactionId]
  if not interactionData then
    return false
  end
  local condGroupId = interactionData.interactGroupID
  if not condGroupId or condGroupId == 0 then
    return true
  end
  return self:_EvaluateCondGroup(condGroupId)
end

function QuestSeasonInvestigationBoardStruct:_GetSubItemForInteraction(interactionId)
  local interactionData = self.interactionMap[interactionId]
  if not interactionData then
    logwarning("_GetSubItemForInteraction: interactionId not in interactionMap", interactionId)
    return nil
  end
  if not interactionData.interactionSubIds then
    logwarning("_GetSubItemForInteraction: interactionSubIds is nil, interactionId", interactionId)
    return nil
  end
  local subId = interactionData.interactionSubIds[1]
  if not subId then
    logwarning("_GetSubItemForInteraction: interactionSubIds[1] is nil, interactionId", interactionId, "type=", type(interactionData.interactionSubIds))
    return nil
  end
  local subData = self.subItemMap[subId]
  if not subData then
    logwarning("_GetSubItemForInteraction: subId not in subItemMap, interactionId", interactionId, "subId", subId)
  end
  return subData
end

function QuestSeasonInvestigationBoardStruct:_EvaluateCardUnlock(interactionId)
  local subData = self:_GetSubItemForInteraction(interactionId)
  if not subData then
    return false
  end
  local condGroupId = subData.interactGroupID
  if not condGroupId or condGroupId == 0 then
    return true
  end
  return self:_EvaluateCondGroup(condGroupId)
end

function QuestSeasonInvestigationBoardStruct:_EvaluateSubUnlock(interactionId)
  local subData = self:_GetSubItemForInteraction(interactionId)
  if not subData then
    return {}
  end
  local flags = {}
  for i, condGroupId in ipairs(subData.textUnlockConditions) do
    flags[i] = condGroupId == 0 or self:_EvaluateCondGroup(condGroupId)
  end
  return flags
end

function QuestSeasonInvestigationBoardStruct:_EvaluateCondGroup(condGroupId)
  local data = self.condGroupDataDict[condGroupId]
  if not data then
    return false
  end
  for _, questId in ipairs(data.questIds) do
    local questInfo = Server.QuestServer:GetQuestInfoById(questId)
    if questInfo == nil then
      return false
    end
    if questInfo.type == QuestType.SeasonGhostQuest then
      if questInfo.state < QuestState.Completed then
        return false
      end
    elseif questInfo.state < QuestState.Rewarded then
      return false
    end
  end
  return true
end

function QuestSeasonInvestigationBoardStruct:_EvaluateCurrentImg(interactionId)
  local interactionData = self.interactionMap[interactionId]
  if not interactionData then
    return nil
  end
  local conditions = interactionData.visualUnlockConditions
  local options = interactionData.visualOptions
  if conditions and options then
    for i = #conditions, 1, -1 do
      if self:_EvaluateCondGroup(conditions[i]) then
        return options[i]
      end
    end
  end
  return interactionData.img
end

function QuestSeasonInvestigationBoardStruct:_IsEndingBoardOnlyElement(interactionId)
  local interactionData = self.interactionMap[interactionId]
  if not interactionData then
    return false
  end
  local bt = interactionData.boardType
  return bt == BOARD_TYPE_ENDING_1 or bt == BOARD_TYPE_ENDING_2
end

function QuestSeasonInvestigationBoardStruct:GetQuestId2CondGroupIdsDict()
  return self.questId2CondGroupIdsDict
end

function QuestSeasonInvestigationBoardStruct:GetUnlockState(interactionId)
  return self.cacheUnlock[interactionId]
end

function QuestSeasonInvestigationBoardStruct:GetInteractionData(interactionId)
  return self.interactionMap[interactionId]
end

function QuestSeasonInvestigationBoardStruct:GetSubItemData(interactionId)
  return self:_GetSubItemForInteraction(interactionId)
end

function QuestSeasonInvestigationBoardStruct:GetSubItemDataById(subId)
  return self.subItemMap[subId]
end

function QuestSeasonInvestigationBoardStruct:GetActiveSubItemData(interactionId)
  local interactionData = self.interactionMap[interactionId]
  if not interactionData or not interactionData.interactionSubIds then
    logwarning("GetActiveSubItemData: no interactionData or interactionSubIds for interactionId", interactionId)
    return nil, nil
  end
  local activeSubData
  local activeSubIndex = 0
  local subIds = interactionData.interactionSubIds
  local totalSubCount = 0
  for _ in ipairs(subIds) do
    totalSubCount = totalSubCount + 1
  end
  for i, subId in ipairs(subIds) do
    local subData = self.subItemMap[subId]
    if subData then
      local condGroupId = subData.interactGroupID
      local cardUnlocked = not condGroupId or condGroupId == 0 or self:_EvaluateCondGroup(condGroupId)
      if cardUnlocked then
        activeSubData = subData
        activeSubIndex = i
      end
    else
      logwarning("GetActiveSubItemData: subId not found in subItemMap", subId, "interactionId", interactionId)
    end
  end
  if not activeSubData then
    logwarning("GetActiveSubItemData: no unlocked sub item for interactionId", interactionId)
    return nil, nil
  end
  local subState = {
    cardUnlocked = true,
    subUnlockedFlags = {},
    hasMoreSubItems = totalSubCount > activeSubIndex
  }
  if activeSubData.textUnlockConditions then
    for i, condGroupId in ipairs(activeSubData.textUnlockConditions) do
      subState.subUnlockedFlags[i] = condGroupId == 0 or self:_EvaluateCondGroup(condGroupId)
    end
  end
  return activeSubData, subState
end

function QuestSeasonInvestigationBoardStruct:BuildSubItemState(subData, hasMoreSubItems)
  local subState = {
    cardUnlocked = true,
    subUnlockedFlags = {},
    hasMoreSubItems = hasMoreSubItems or false
  }
  if subData.textUnlockConditions then
    for i, condGroupId in ipairs(subData.textUnlockConditions) do
      subState.subUnlockedFlags[i] = condGroupId == 0 or self:_EvaluateCondGroup(condGroupId)
    end
  end
  return subState
end

function QuestSeasonInvestigationBoardStruct:GetAllSubItemsData(interactionId)
  local interactionData = self.interactionMap[interactionId]
  if not interactionData or not interactionData.interactionSubIds then
    logwarning("GetAllSubItemsData: no interactionData or interactionSubIds for interactionId", interactionId)
    return {}
  end
  local result = {}
  for _, subId in ipairs(interactionData.interactionSubIds) do
    local subData = self.subItemMap[subId]
    if subData then
      local condGroupId = subData.interactGroupID
      local cardUnlocked = not condGroupId or condGroupId == 0 or self:_EvaluateCondGroup(condGroupId)
      table.insert(result, {subData = subData, cardUnlocked = cardUnlocked})
    else
      logwarning("GetAllSubItemsData: subId not found in subItemMap", subId, "interactionId", interactionId)
    end
  end
  return result
end

function QuestSeasonInvestigationBoardStruct:GetProgressCount()
  local totalCount = 0
  local unlockedCount = 0
  for interactionId, interactionData in pairs(self.interactionMap) do
    totalCount = totalCount + 1
    local cache = self.cacheUnlock[interactionId]
    if cache and cache.mainUnlocked then
      unlockedCount = unlockedCount + 1
    end
    if interactionData.interactionSubIds then
      for _, subId in ipairs(interactionData.interactionSubIds) do
        totalCount = totalCount + 1
        local subData = self.subItemMap[subId]
        if subData then
          local condGroupId = subData.interactGroupID
          local cardUnlocked = not condGroupId or condGroupId == 0 or self:_EvaluateCondGroup(condGroupId)
          if cardUnlocked then
            unlockedCount = unlockedCount + 1
          end
        end
      end
    end
  end
  return unlockedCount, totalCount
end

function QuestSeasonInvestigationBoardStruct:GetAllInteractionIds()
  return table.getkeys(self.interactionMap)
end

function QuestSeasonInvestigationBoardStruct:_LoadAllBoardRows()
  local allRows = Facade.TableManager:GetTable("Quest/QuestSeasonInvestigationBoard")
  if not allRows then
    logerror("QuestSeasonInvestigationBoardStruct: Quest/QuestSeasonInvestigationBoard table not found")
    return
  end
  self._boardRowsByType = {}
  for _, row in pairs(allRows) do
    local boardTypeId = row.BoardTypeId
    if boardTypeId then
      local elementIds = row.InteractionElementIds or {}
      local unlockTimestamps = row.UnlockTimestamps or {}
      local id2UnlockOffset = {}
      local elementSet = {}
      for i, elementId in ipairs(elementIds) do
        id2UnlockOffset[elementId] = unlockTimestamps[i] or 0
        elementSet[elementId] = true
      end
      self._boardRowsByType[boardTypeId] = {
        elementIds = elementIds,
        unlockTimestamps = unlockTimestamps,
        backgroundImg = row.BoardBackgroundImg or "",
        boardUnlockGroupId = row.BoardUnlockGroupId or 0,
        id2UnlockOffset = id2UnlockOffset,
        elementSet = elementSet
      }
      loginfo("QuestSeasonInvestigationBoardStruct: loaded board row | BoardTypeId =", boardTypeId, "| elementCount =", #elementIds)
    end
  end
  local mainRow = self._boardRowsByType[BOARD_TYPE_MAIN]
  if mainRow then
    for _, elementId in ipairs(mainRow.elementIds) do
      local interactionData = self.interactionMap[elementId]
      if interactionData then
        interactionData.boardType = BOARD_TYPE_MAIN
      end
    end
  end
  for _, boardTypeId in ipairs({BOARD_TYPE_ENDING_1, BOARD_TYPE_ENDING_2}) do
    local row = self._boardRowsByType[boardTypeId]
    if row then
      for _, elementId in ipairs(row.elementIds) do
        local interactionData = self.interactionMap[elementId]
        if interactionData and not interactionData.boardType then
          interactionData.boardType = boardTypeId
        end
      end
    end
  end
end

function QuestSeasonInvestigationBoardStruct:_ReadCurrentChoice()
  for _, boardTypeId in ipairs({BOARD_TYPE_ENDING_1, BOARD_TYPE_ENDING_2}) do
    local row = self._boardRowsByType[boardTypeId]
    if row and row.boardUnlockGroupId ~= 0 then
      local condData = self.condGroupDataDict[row.boardUnlockGroupId]
      if condData and 0 < #condData.questIds then
        local questInfo = Server.QuestServer:GetQuestInfoById(condData.questIds[1])
        if questInfo then
          for _, obj in ipairs(questInfo:GetAllQusetObjectives()) do
            if obj.choice and obj.choice ~= 0 then
              return obj.choice
            end
          end
        end
      end
    end
  end
  return 0
end

function QuestSeasonInvestigationBoardStruct:_GetCurrentEndingBoardRow()
  local choice = self:_ReadCurrentChoice()
  if choice == 0 then
    return nil
  end
  local boardTypeId = choice == 1 and BOARD_TYPE_ENDING_1 or BOARD_TYPE_ENDING_2
  return self._boardRowsByType[boardTypeId]
end

function QuestSeasonInvestigationBoardStruct:GetEndingBoardOpenData()
  local choice = 0
  local completeTime = 0
  local rawChoice = self:_ReadCurrentChoice()
  if 0 < rawChoice then
    local boardTypeId = rawChoice == 1 and BOARD_TYPE_ENDING_1 or BOARD_TYPE_ENDING_2
    local row = self._boardRowsByType[boardTypeId]
    if row and row.boardUnlockGroupId ~= 0 and self:_EvaluateCondGroup(row.boardUnlockGroupId) then
      local condData = self.condGroupDataDict[row.boardUnlockGroupId]
      if condData and 0 < #condData.questIds then
        local questInfo = Server.QuestServer:GetQuestInfoById(condData.questIds[1])
        if questInfo then
          choice = rawChoice
          completeTime = questInfo.complete_time
        end
      end
    end
  end
  return {choice = choice, completeTime = completeTime}
end

function QuestSeasonInvestigationBoardStruct:GetEndingUnlockOffset(elementId)
  local row = self:_GetCurrentEndingBoardRow()
  if not row then
    return 0
  end
  return row.id2UnlockOffset[elementId] or 0
end

function QuestSeasonInvestigationBoardStruct:GetEndingUnlockOffsetByChoice(elementId, choice)
  if choice ~= 1 and choice ~= 2 then
    return 0
  end
  local boardTypeId = choice == 1 and BOARD_TYPE_ENDING_1 or BOARD_TYPE_ENDING_2
  local row = self._boardRowsByType[boardTypeId]
  if not row then
    return 0
  end
  return row.id2UnlockOffset[elementId] or 0
end

function QuestSeasonInvestigationBoardStruct:GetEndingBackgroundImgByChoice(choice)
  if choice ~= 1 and choice ~= 2 then
    return ""
  end
  local boardTypeId = choice == 1 and BOARD_TYPE_ENDING_1 or BOARD_TYPE_ENDING_2
  local row = self._boardRowsByType[boardTypeId]
  if not row then
    return ""
  end
  return row.backgroundImg or ""
end

function QuestSeasonInvestigationBoardStruct:IsElementInCurrentVisibleBoards(elementId)
  local mainRow = self._boardRowsByType[BOARD_TYPE_MAIN]
  if mainRow and mainRow.elementSet[elementId] then
    return true
  end
  local endingRow = self:_GetCurrentEndingBoardRow()
  if endingRow and endingRow.elementSet[elementId] then
    return true
  end
  return false
end

return QuestSeasonInvestigationBoardStruct
