-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SettlementModule.Logic.MatchReviewData
-- Debug sources: @MatchReviewData.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MatchReviewData = {}

-- Original source @MatchReviewData.lua, lines 190-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.Logic.MatchReviewData][string:Ctor]
MatchReviewData.Ctor = function(self, poiList)
  self.poiList = poiList
  self.eventList = {}
  self.poiMap = {}
  self.eventMap = {}
  self.eventToPoiMap = {}
  self.specialEventIDs = {}
  for _, poiInfo in ipairs(self.poiList) do
    for _, event in ipairs(poiInfo.events) do
      table.insert(self.eventList, event)
      self.eventMap[event.pointID] = event
      self.eventToPoiMap[event.pointID] = poiInfo.poiID
      if event.type ~= 0 then
        table.insert(self.specialEventIDs, event.pointID)
      end
    end
  end
end

-- Original source @MatchReviewData.lua, lines 219-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.Logic.MatchReviewData][string:GetQuestName].<upvalue:QueryDatatable>
MatchReviewData.GetQuestName = function(tableKey, matchFieldName, matchFieldValue)
  local table = Facade.TableManager:GetTable(tableKey)
  if not table then
    return nil
  end
  for _, item in table:LessGCPairs() do
    if item[matchFieldName] == matchFieldValue then
      return item
    end
  end
end

-- Original source @MatchReviewData.lua, lines 232-293.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.Logic.MatchReviewData][string:GetMarkerDisplayInfoForEvent]
MatchReviewData.GetMarkerDisplayInfoForEvent = function(event)
  local type = event.type
  local iconPath = ""
  local colorType = MatchReviewData.MarkerColorType.Gray
  if type == MatchReviewEventType.KillPlayer then
    colorType = MarkerColorType.Yellow
    iconPath = IconSet.Kill
    if event.IsHitHead then
      iconPath = IconSet.KillHeadshot
    end
  elseif type == MatchReviewEventType.Start then
    colorType = MarkerColorType.Blue
    iconPath = IconSet.Start
  elseif type == MatchReviewEventType.Evacuate then
    colorType = MarkerColorType.Blue
    iconPath = IconSet.Evacuate
  elseif type == MatchReviewEventType.Dead then
    colorType = MarkerColorType.Red
    iconPath = IconSet.Dead
  elseif type == MatchReviewEventType.KillBoss then
    colorType = MarkerColorType.Red
    iconPath = IconSet.KillBoss1
  elseif type == MatchReviewEventType.Assist then
    colorType = MarkerColorType.Blue
    iconPath = IconSet.Assist
  elseif type == MatchReviewEventType.MandelBrick then
    colorType = MarkerColorType.Yellow
    iconPath = IconSet.MandelBrick
  elseif type == MatchReviewEventType.Contract then
    colorType = MarkerColorType.Blue
    iconPath = IconSet.Quest
    local bOverrideIconFound = false
    if event.OperationType & 2 > 0 then
      iconPath = IconSet.Quest2
      bOverrideIconFound = true
    end
    local iconTypeConfig = QueryDatatable("SOLContractIconConfig", "ContractID", event.ContractID)
    if iconTypeConfig then
      local iconConfig = QueryDatatable("SOL/SOLUIIconTable", "IconType", iconTypeConfig.IconType)
      if iconConfig then
        iconPath = iconConfig.IconPath:GetPath()
        bOverrideIconFound = true
      end
    end
    if not bOverrideIconFound then
      local rewardConfig = QueryDatatable("SOLContractRewardRow", "QuestID", event.ContractID)
      if rewardConfig and rewardConfig.IsHighReward then
        iconPath = IconSet.BigQuest
        bOverrideIconFound = true
      end
    end
  end
  return iconPath, colorType
end

-- Original source @MatchReviewData.lua, lines 295-303.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.Logic.MatchReviewData][string:GetQuestName]
MatchReviewData.GetQuestName__L295_303 = function(questID)
  local questRow = QueryDatatable("Quest", "QuestID", questID)
  if not questRow then
    return "Quest"
  end
  local name = questRow.Name
  return name
end

-- Original source @MatchReviewData.lua, lines 307-384.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.Logic.MatchReviewData][string:Dump]
MatchReviewData.Dump = function(data)
  local result = "{"
  for i, poiInfo in ipairs(data) do
    if 1 < i then
      result = result .. ",\n"
    end
    result = result .. "{"
    result = result .. "poiID = " .. tostring(poiInfo.poiID) .. ","
    result = result .. "poiName = \"" .. tostring(poiInfo.poiName) .. "\","
    result = result .. "enterTime = " .. tostring(poiInfo.enterTime) .. ","
    result = result .. "leaveTime = " .. tostring(poiInfo.leaveTime) .. ","
    result = result .. "events = {\n"
    for j, event in ipairs(poiInfo.events) do
      if 1 < j then
        result = result .. ",\n"
      end
      result = result .. "{"
      result = result .. "pointID = " .. tostring(event.pointID) .. ","
      result = result .. "type = " .. tostring(event.type) .. ","
      result = result .. "timePoint = " .. tostring(event.timePoint) .. ","
      result = result .. "locX = " .. tostring(event.locX) .. ","
      result = result .. "locY = " .. tostring(event.locY)
      if event.type == MatchReviewEventType.KillPlayer then
        result = result .. ",killedName = \"" .. tostring(event.killedName) .. "\","
        result = result .. "killedHeroId = " .. tostring(event.killedHeroId) .. ","
        result = result .. "killedLocX = " .. tostring(event.killedLocX) .. ","
        result = result .. "killedLocY = " .. tostring(event.killedLocY) .. ","
        result = result .. "IsHitHead = " .. tostring(event.IsHitHead)
      elseif event.type == MatchReviewEventType.Pickup then
        result = result .. ",itemId = " .. tostring(event.itemId) .. ","
        result = result .. "pickupSource = " .. tostring(event.pickupSource) .. ","
        result = result .. "sourceName = \"" .. tostring(event.sourceName) .. "\""
      elseif event.type == MatchReviewEventType.Evacuate then
        result = result .. ",evacuatePointName = \"" .. tostring(event.evacuatePointName) .. "\""
      elseif event.type == MatchReviewEventType.Dead then
        result = result .. ",killerName = \"" .. tostring(event.killerName) .. "\","
        result = result .. "accidentType = " .. tostring(event.accidentType) .. ","
        result = result .. "killerLocX = " .. tostring(event.killerLocX) .. ","
        result = result .. "killerLocY = " .. tostring(event.killerLocY)
      elseif event.type == MatchReviewEventType.KillBoss then
        result = result .. ",killedPoolName = \"" .. tostring(event.killedPoolName) .. "\","
        result = result .. "killedLocX = " .. tostring(event.killedLocX) .. ","
        result = result .. "killedLocY = " .. tostring(event.killedLocY) .. ","
        result = result .. "IsHitHead = " .. tostring(event.IsHitHead)
      elseif event.type == MatchReviewEventType.Assist then
        result = result .. ",bIsBoss = " .. tostring(event.bIsBoss) .. ","
        result = result .. "killedPoolName = \"" .. tostring(event.killedPoolName) .. "\","
        result = result .. "killedName = \"" .. tostring(event.killedName) .. "\","
        result = result .. "killedHeroId = " .. tostring(event.killedHeroId) .. ","
        result = result .. "killedLocX = " .. tostring(event.killedLocX) .. ","
        result = result .. "killedLocY = " .. tostring(event.killedLocY)
      elseif event.type == MatchReviewEventType.MandelBrick then
        result = result .. ",OperationType = " .. tostring(event.OperationType) .. ","
        result = result .. "DecipherLocX = " .. tostring(event.DecipherLocX) .. ","
        result = result .. "DecipherLocY = " .. tostring(event.DecipherLocY)
      elseif event.type == MatchReviewEventType.Contract then
        result = result .. ",OperationType = " .. tostring(event.OperationType) .. ","
        result = result .. "ContractID = " .. tostring(event.ContractID) .. ","
        result = result .. "ContractLocX = " .. tostring(event.ContractLocX) .. ","
        result = result .. "ContractLocY = " .. tostring(event.ContractLocY)
      end
      result = result .. "}"
    end
    result = result .. "}"
    result = result .. "}"
  end
  result = result .. "}"
  return result
end

-- Original source @MatchReviewData.lua, lines 388-391.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.Logic.MatchReviewData][string:Load]
MatchReviewData.Load = function(dump)
  local chunk = load(function()
    return "return " .. dump
  end)
  if chunk then
    return chunk()
  end
end

return MatchReviewData
